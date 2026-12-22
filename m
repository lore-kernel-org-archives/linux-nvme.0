Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C17606A338
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 07:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1wIeATLr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T2iS7v5AmanFL1AEshUqZSXU1Ali/ECcPA08138u2eM=; b=1wIeATLryEYyeUO5xbaHyUnfWy
	po6pLTHEIhY9tFc6OzROi2/Td801k6uM0B00U8ko3qr9NjrPUGh8LXa9eAnm0y6qTs//y/S9np1ZF
	k/CuAHA4iK24Dp0Qr0rKtIbQtzou2AO9t5xHnJCRwinbOSopZ85paoYULzYrd7s/6Cfmap7e3YU6O
	GRQzIdL1Bzq6WVnW/APFFbOGFVM+6buq5ImEBIBqFu5FQ1/NcRd92rQYpLbhsaYKLOcdkSUnCWhmQ
	tDsRLHP8nFJmf3iphncXaeG0DV77bGd2Pj+RaZ8LjYBJ1EWbZ9pN+nP00p9OKFgtgBra95W79w10l
	q+EbUZ9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfuCQ-00000009wEr-3jAR;
	Tue, 22 Dec 2026 07:22:18 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfuCN-00000009wDH-1vtQ
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 07:22:17 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 8073568D1C; Tue, 22 Dec 2026 08:22:12 +0100 (CET)
Date: Tue, 22 Dec 2026 08:22:12 +0100
From: Christoph Hellwig <hch@lst.de>
To: Keith Busch <kbusch@meta.com>
Cc: linux-block@vger.kernel.org, linux-nvme@lists.infradead.org,
	axboe@kernel.dk, hch@lst.de, mkp@kernel.org, anuj20.g@samsung.com,
	cachen@purestorage.com, joshi.k@samsung.com,
	Keith Busch <kbusch@kernel.org>
Subject: Re: [PATCH v2 10/11] block: cache the integrity segment gaps
Message-ID: <20261222072212.GI8115@lst.de>
References: <20261217162413.3308252-1-kbusch@meta.com> <20261217162413.3308252-11-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217162413.3308252-11-kbusch@meta.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_232215_650149_6BAAB276 
X-CRM114-Status: GOOD (  15.66  )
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

On Thu, Dec 17, 2026 at 08:24:12AM -0800, Keith Busch wrote:
> From: Keith Busch <kbusch@kernel.org>
> 
> Record the lowest set bit of the gaps between integrity segments, and of
> the payload's end offset, while counting the segments. DMA mapping can
> use these to decide if the integrity payload may be coalesced without
> walking it again.
> 
> The new fields fill the rest of the hole in bio_integrity_payload, so
> the struct size doesn't change.

Hmm, so we're actually getting the segments gaps here?

Is the earlier patch intended as a backportable fix only?

It might be worth to just get the important fixes into a separate
series for the next round and try to push them in.


