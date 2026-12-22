Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE91606A333
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 07:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u0dXaT56
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=72zcoRgxGHVWeSSUGx0HZOUH46xm8VElBDuJz/IcH9c=; b=u0dXaT56iTP6AZXlIQLR7hn6RY
	w3aa15pQmvgw0M+gXr/QDZwV/GXcPC96QmYx5wZz84A70YmlpTV3wm58H2Pwj4XBV1k380g7JI1GD
	Dqm5O+nT0nwlTIhy6b1+p/HWMKyB9W6Ys20SkLicr4cvkpRTTFL2rutPcJEGztjL+HRhe8sISuBF/
	6dhrLWDEl0n7colDU3z8uhLz4HROw1h1NGRARM0sBCGrlEUCKBY68r3ARai0SJgcYMjQAE1wKz2wU
	Zc/9vg8ekRBwLuUBAas7CfkdQ5q1tBB6QaupYsU6IpV/NRa7mqyTcsX+GuRf+AROAVh7EUSGJAjuk
	Ity1sGMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfu4B-00000009shT-1359;
	Tue, 22 Dec 2026 07:13:47 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfu49-00000009seK-0zHt
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 07:13:46 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 642BA68D1C; Tue, 22 Dec 2026 08:13:42 +0100 (CET)
Date: Tue, 22 Dec 2026 08:13:42 +0100
From: Christoph Hellwig <hch@lst.de>
To: Keith Busch <kbusch@meta.com>
Cc: linux-block@vger.kernel.org, linux-nvme@lists.infradead.org,
	axboe@kernel.dk, hch@lst.de, mkp@kernel.org, anuj20.g@samsung.com,
	cachen@purestorage.com, joshi.k@samsung.com,
	Keith Busch <kbusch@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH v2 02/11] blk-mq-dma: don't coalesce integrity mappings
Message-ID: <20261222071342.GB8115@lst.de>
References: <20261217162413.3308252-1-kbusch@meta.com> <20261217162413.3308252-3-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217162413.3308252-3-kbusch@meta.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_231345_435815_5BF12E6A 
X-CRM114-Status: GOOD (  11.66  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 08:24:04AM -0800, Keith Busch wrote:
> From: Keith Busch <kbusch@kernel.org>
> 
> The IOVA path requires every segment after the first to start and end on
> the IOMMU merge boundary. The request's gap mask only describes the data
> segments, so integrity segments that aren't aligned fail to link once
> the data allows coalescing. Map integrity segments directly instead.

And we don't want a metadata gap mask because we don't have space,
and metadata probably isn't chunked up in a way that makes coalescing
very useful given the small sizes.  Maybe expand the comment a bit
with somethign like that?

Otherwise this looks good.

