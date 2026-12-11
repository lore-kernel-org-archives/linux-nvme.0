Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BC0606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 06:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TW1O4nS5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=TW1O4nS5N2oVMzDZPmcUJ5bJBe
	8zQFg7Q/ocMvHqt09WAGmDyYy5wNjF1iaqwXrIBbJM1UobTm9OmpiVo5ecsX5bwiKj62+o7Qvcjyw
	mxK0Noltxcg2q9RaQ/2BfyysFCvWXFCmR6AKvaCd41pym83SUpSi8DFxtfhORxDeeXMxCtl6GKvOO
	pAn1SZjVtlbRYDrv26EfN+7EhOLZBv6yu9jpdmgtlrNBXgW6NoEhqKMeplq55N1e2kypdFIfFhmoK
	0HQ2NEQzCxSASSeHRAiGIo2VqXd+rBB2Uk+1BP5WN6J6lempj4KUrj08rzkaZwLp+/hDbPxPgs2CN
	sxYjA9Wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuLG-0000000HSJM-0AIZ;
	Fri, 11 Dec 2026 06:42:54 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuLC-0000000HSIv-41ZY
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 06:42:52 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id ACF1368BEB; Fri, 11 Dec 2026 07:42:47 +0100 (CET)
Date: Fri, 11 Dec 2026 07:42:47 +0100
From: Christoph Hellwig <hch@lst.de>
To: weidongw@illinois.edu
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Jens Axboe <axboe@kernel.dk>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvmet: read the subsystem pointer before dropping
 nvmet_config_sem
Message-ID: <20261211064247.GB26950@lst.de>
References: <20261210-kbug-l2563-v1-1-74034b0a3e56@illinois.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-kbug-l2563-v1-1-74034b0a3e56@illinois.edu>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_224251_142228_9FE08ECF 
X-CRM114-Status: UNSURE (   9.07  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>


