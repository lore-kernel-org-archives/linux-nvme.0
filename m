Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7B8606A330
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 08:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IGIidWIs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=PcBBL3o/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=IGIidWIssDCYeM/X46Qj4FHVJs
	YFUEb+kIjtSsoCpffdweRP/LGrMR4igt4jMwImHirNq0gZuR58HlvBbF03Fxu/DXnH0jIUtVSFr7n
	gBErfXwnrUU8TIqjUyj2Isw9QV9p5Cq+AKzC+IGTfz77SBCQSXzFsL5NxqFcT02ukHmQ4+PxrUW45
	A8idnPfICOH0fs6Az1G02Zf/k4DDdnpjLUvpP6YNKCvPJg9pKvlZaNPbOZ25yM7NasMDJqaOs264+
	TdSusP2bedbDBZt7mBgwdcoxdj2dVrazU0pDjqTSfu0Oi/yILWD4oQMEzGvqrtAU3p0WF7mlzd7Vb
	HYS1Q4cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOXr-0000000H6BK-1Ghl;
	Fri, 04 Dec 2026 08:21:31 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOXm-0000000H66p-15Di
	for linux-nvme@bombadil.infradead.org;
	Fri, 04 Dec 2026 08:21:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=PcBBL3o/VLrVj9a4UrkrY8G3nK
	e6wpKurJlYCXc77QuLYJxWaUKtjKaDUI9WpI44PD5peld/odgXlUAdE1/lKliwVyEUig/K/FRE9rt
	HxFcxC5z06308YQNsbspfT8TivF7PDEptSuAFc1ay85T2xcOYnKoGRZf8OPA9ynf9rxvUYjd2SK7a
	xYzgwjPtJEN7spmxy66xykfsXgrgtCY34YCVSByWc633+ghFYYjqlUkMx5k06flohIgvqnJBDBrqb
	eyw/vBCJlADnRtf4hxXerZKwhXHwmwccdo18FDvbOI9KVmoySoxmt+N+aKcdb3+9G77B38Tqy2wAY
	yzkHHjyA==;
Received: from verein.lst.de ([213.95.11.211])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOXj-0000000E9vR-2afo
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 08:21:25 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id BBB9A68B05; Fri,  4 Dec 2026 09:21:17 +0100 (CET)
Date: Fri, 4 Dec 2026 09:21:17 +0100
From: Christoph Hellwig <hch@lst.de>
To: kq5y <kq5y@proton.me>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Max Gurtovoy <mgurtovoy@nvidia.com>,
	"linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>
Subject: Re: [PATCH] nvmet: bound the admin queue size of a Connect
Message-ID: <20261204082117.GD17125@lst.de>
References: <20261204064802.42918-1-kq5y@proton.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204064802.42918-1-kq5y@proton.me>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_082123_519885_8B4E5839 
X-CRM114-Status: GOOD (  10.54  )
X-Spam-Score: -0.0 (/)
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>


