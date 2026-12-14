Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAFC606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 07:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OY9ukChL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CRZeGCV6fnHLBkL3GZhh4th29gtoPAoAC46411Pvqz4=; b=OY9ukChLAMfpDuJCJHjIbEfymt
	SClU08uT8fdCGySPTFiBy5k+iDCaS1OtgkWQmz/NRehkGS5+mX0d7Fx5aoMLNlHVlrZDdUtgTJwf1
	l4eDkmdi61PtyR6Md7qCv4RAytgFX8cfs+CaegEMcTM2mY7WqbOZ6Lf3URfaesm3ClQ/5ccQaBeaz
	Z2iy2K9G0+o/qI42nSsXyYrI76C66mxMmbN0taZgDH0cZcK9ViN9cNa571yhhmkGStYGiooCcKXV3
	yyf7A+wIfBIWCZJYKYmbo4nBFBIfL4zTto0w86Aar6WRG7wZMWUj5+JSdslyk2YbzX0FzEXOwIbzV
	5M9vI5Pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0YM-00000006VGF-3Sct;
	Mon, 14 Dec 2026 07:32:58 +0000
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0YK-00000006VEX-2wWP;
	Mon, 14 Dec 2026 07:32:56 +0000
Date: Sun, 13 Dec 2026 23:32:56 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: linux-nvme@lists.infradead.org, Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Surabhi Gogte <sgogte@purestorage.com>
Subject: Re: [PATCH v3 2/4] nvmet-rdma: repost SRQ receive buffers of dropped
 commands
Message-ID: <ax-bqNxUF5HPS_oB@infradead.org>
References: <20261213105846.1389508-1-shinichiro.kawasaki@wdc.com>
 <20261213105846.1389508-3-shinichiro.kawasaki@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213105846.1389508-3-shinichiro.kawasaki@wdc.com>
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I think the Sashiko finding about nvmet_rdma_drop_rsp is spot on,
and the suggested fix also sounds reasonable.


