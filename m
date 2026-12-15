Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC1B606A31D
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 08:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t4bt2HtB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=t4bt2HtB854q573XRKAMO8rwaU
	KP5jI2I3klamEdj+v+Pgze0T+Xk9p1l2njesPMlgpj961d4AE2ZEji3G2jHxAssNa7N2Xn9ExWVqs
	4lugF/S6Rd0/bEZh3rI6fLrI8wXNlj8G8a+PhHTQ01oE7QIar6Gsn163jALkRNQ4AOyXuFqwEqAK7
	p77EaH1uVBQZaKYm4mt21faIfx1Spla1+U4m/srAwL640oC14Fqcj8b9wofIaCCO5ABeH/460qotx
	sK8CHGC/NtyUOt3bPAmx5DtgJwmOMCpBMse8VQ7M3eDIGtvTLf3bWIrP3mWPU3/Srf3GMOAw16fkd
	2d3aGeUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdO3x-00000009vHX-0A46;
	Tue, 15 Dec 2026 08:39:09 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdO3u-00000009vH0-3nFA
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 08:39:08 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 83D0268D13; Tue, 15 Dec 2026 09:39:03 +0100 (CET)
Date: Tue, 15 Dec 2026 09:39:03 +0100
From: Christoph Hellwig <hch@lst.de>
To: Diangang Li <diangangli@gmail.com>
Cc: kbusch@kernel.org, axboe@kernel.dk, hch@lst.de, sagi@grimberg.me,
	ming.lei@redhat.com, cachen@purestorage.com,
	linux-nvme@lists.infradead.org,
	Diangang Li <lidiangang@bytedance.com>
Subject: Re: [PATCH] nvme-pci: serialize retry queue deletion with
 shutdown_lock
Message-ID: <20261215083903.GB29747@lst.de>
References: <20261214123347.1199519-1-diangangli@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214123347.1199519-1-diangangli@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_003907_087164_7183C4EE 
X-CRM114-Status: UNSURE (   8.41  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>


