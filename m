Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B043606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 05:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KtDeIsKf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=KtDeIsKfYSPKhk3TwgQIx8QFsP
	fni93K77TkMdIoQLBCt3fYcK/1NUCisJWnd9sWGSbcixZI1UaKMPDkradMHY5k7Tb8L/+PhmTtc+q
	c8BFpbJIxmN4/gZoH8/zDutthfTBW8M7qIay/4Z7bTOrGkow9g0baEuCfZq4Q0755wdvDc+3WAnpW
	YaBZ1GOdPgSu9/zmyivNHlw5CbndtO1iOKC9gwlo3DXQSo+Bsc/H3DttYgQz4aKd/0P0BisVbDsEw
	mPMEgWwD9SGXhHYbbFQLDnuXoyWuimYaf4+p+GUclggBs1ITcsj8oidY3GmKlHKlg8UPGoV3iFuZ3
	BBNO1UNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhvd-0000000CeVt-1TOf;
	Wed, 16 Dec 2026 05:51:53 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhva-0000000CeTo-2lNP
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 05:51:52 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 701AD68D31; Wed, 16 Dec 2026 06:51:46 +0100 (CET)
Date: Wed, 16 Dec 2026 06:51:45 +0100
From: Christoph Hellwig <hch@lst.de>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>, linux-nvme@lists.infradead.org
Subject: Re: [PATCH v2] nvme-loop: overlap the grace periods of the I/O
 queue teardown
Message-ID: <20261216055145.GA19841@lst.de>
References: <20261215-feat-nvme-loop-sq-kill-v2-1-23e6a209b99a@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-feat-nvme-loop-sq-kill-v2-1-23e6a209b99a@linux.dev>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_215151_012938_9600388C 
X-CRM114-Status: UNSURE (   9.00  )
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>


