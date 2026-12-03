Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B26606A322
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 07:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CZHy5eSJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VokGimzoD311fXv+6ffyqUl86Juvdwv1g5n0o4FId+A=; b=CZHy5eSJpPHA3JdqFskzwHPoSR
	yfdTBA4cJO9ycCrUMS0wnoxWHdMaXhdwjn6z6pu31WxI4XPaHSNmA12HmQ1FvLW3egzYvSrUUzsvZ
	Z1k/jONWUunfCGfjOrvY+HrgwLH/HsH0XH73SHpVOFbyL47d5kxewD0MVB9LUmzixBCT41R5YTuM5
	TzEUnuJg1zzVxDrdP5eeFrKNx5+rMe/hLik5AWClTFlCYDmkPjuRPj9c1cz1Ub4/fn5V5vSnrt06C
	LkNVJxXRAJG9JYFqsAnCugW3edLNtXwQ6rtOsHi8YuyinnYBzqPO9NiJYzfTUGcxAODx+10DWCmBQ
	fXDTB2Dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1jD-0000000Dn2V-2qFx;
	Thu, 03 Dec 2026 07:59:43 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1j7-0000000Dn0r-0WZf
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 07:59:39 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 1982968BFE; Thu,  3 Dec 2026 08:59:28 +0100 (CET)
Date: Thu, 3 Dec 2026 08:59:27 +0100
From: Christoph Hellwig <hch@lst.de>
To: moncef.mechri@gmail.com
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	Mario Limonciello <mario.limonciello@amd.com>,
	linux-pci@vger.kernel.org
Subject: Re: [PATCH v2] nvme-pci: Ignore StorageD3Enable on Dell XPS 13 7390
Message-ID: <20261203075927.GA29002@lst.de>
References: <20261130-nvme-xps13-7390-quirk-v2-1-fe966855ee42@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-nvme-xps13-7390-quirk-v2-1-fe966855ee42@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_235937_319057_9198E047 
X-CRM114-Status: GOOD (  10.33  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Assuming we don't get any feedback that implicies this should be keyed
off the PCH:

Reviewed-by: Christoph Hellwig <hch@lst.de>

