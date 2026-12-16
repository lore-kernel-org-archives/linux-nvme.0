Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178F0606A327
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 05:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nTfA8H2x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=nTfA8H2xZnzq3LjK4UQXYR5gYn
	VK37WuILusMh/QRY6bCgbwt07WnuLAMHacKg4HwDcRm19/b1570Rz6i5CtDEHh7NC957mGqziUw/g
	PmN3MmPeKnOwCSJNPGHUOtXxxePeoFtE5hxBpzzqTBO0oxV2OnkYIAOsRRT/gXiTJ4Dlsu+J7b9L1
	bh9PPifGUsyL8gWNeIMNDqEZFmrcPOrM7WfFjlyJaCA4CbvuTqCx7PJ+3szqbWu62mSvpgEDkI52K
	WUAjPTLekMRCnnR9z97csW74RswdJaPgHIgZnw9xgCxptYDJQc+jOkFGTVKFcpRFxFO/DvPCbE1ll
	BBofaYrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhxo-0000000Cf0T-3IC1;
	Wed, 16 Dec 2026 05:54:08 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhxl-0000000CezI-0mbp
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 05:54:07 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id D3C6B68D0D; Wed, 16 Dec 2026 06:54:01 +0100 (CET)
Date: Wed, 16 Dec 2026 06:54:01 +0100
From: Christoph Hellwig <hch@lst.de>
To: Ruozhu Li <david.li@jaguarmicro.com>
Cc: linux-nvme@lists.infradead.org, hch@lst.de, sagi@grimberg.me,
	kch@nvidia.com
Subject: Re: [PATCH] nvmet-rdma: avoid reading the command buffer after
 reposting it
Message-ID: <20261216055401.GC19841@lst.de>
References: <20261216032639.45932-1-david.li@jaguarmicro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216032639.45932-1-david.li@jaguarmicro.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_215405_367635_A414E222 
X-CRM114-Status: UNSURE (   8.67  )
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


