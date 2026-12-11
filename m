Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D154606A325
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 06:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lRbzAvuz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XGguZxNV8/i26Nal2/JoP76TMfz5zLAUf/Gfv2C1iAw=; b=lRbzAvuzwGNWCF2Bq2pfyeZvfJ
	Glb/q8lgdglkU/SXKldoY2Ky9FWjmPROnEfI1L0otSr4egL5x74x3r5MVQrQ0G3NEe29fcV3X2yVr
	9PKk1TlhjmbRHWGqGNFjPSKRYyV60gbNeLeJCz6q32SnYk43G1TuU+K/HGx+Qr6P5+weth1ZzPG0c
	py60XG7QGF3DBFoDqAHoP+jtnHnAOOHQizwj6Y223dGsgMgQw7/CNuHCfrq9ZBfkTYmgg+94mFtcx
	AmL8qzkGwFxnHoyhwDGmGMCAPjnzixwtgoXfn/B0c6rwEK49h/cV7wvpfh2yKvESAuYaVVilHNrZO
	XhqIQLQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuSL-0000000HTEn-1bV6;
	Fri, 11 Dec 2026 06:50:13 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuSI-0000000HTDi-3wx1
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 06:50:12 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 9AAFF68BEB; Fri, 11 Dec 2026 07:50:07 +0100 (CET)
Date: Fri, 11 Dec 2026 07:50:07 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
	Jens Axboe <axboe@kernel.dk>, linux-nvme@lists.infradead.org,
	David Hildenbrand <david@kernel.org>, Josef Bacik <josef@bacik.io>,
	Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] nvme-tcp: stop sending after a truncated PDU
Message-ID: <20261211065007.GE26950@lst.de>
References: <20261210192717.31744-1-mason@kernel.org> <20261210192717.31744-4-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210192717.31744-4-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_225011_146739_C840A067 
X-CRM114-Status: UNSURE (   8.99  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I think Sashiko is right when it asks for WRITE_ONCE here, but otherwise
this looks fine.


