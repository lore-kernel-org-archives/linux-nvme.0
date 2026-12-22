Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B06606A333
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 07:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YURupIZj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dBHGxuW1BccBq1mtrq2mehd9TsbXQLPBfFGEgJZkFCk=; b=YURupIZjxyKdoO+cOmUK/HEZyr
	xzCjr7FTdH/v5wf2axl5zTa6aDjr59qYAWCrvN97oJ8pr1L12OCMmTtZwAggguswfrj+Su5vs0TAR
	XxkuH8pGcwkPwLLzCqoMLP/DCPrHT77O0wYTQakINMbSARo8s8G33Ra5FCShE5KO+Yxtq6OlaFe7M
	dRTN0P6+Rmleu3RT33cZ63f0p4OpspBZjg21ZNlxpuPzJrtl3VJmU8pjRlQ+Q/RJYV5G61avVHpVU
	Jc0lImg1Phn5/Ts1d5Szt9eEHg8lAHbsxVWz6zW2SGNZ5kAfSTofwhR54Fo5iwzdk5SJuH2GygAoq
	oEY41UFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfuBT-00000009vxN-1umi;
	Tue, 22 Dec 2026 07:21:19 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfuBQ-00000009vx0-3EJh
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 07:21:17 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id F268C68D1C; Tue, 22 Dec 2026 08:21:13 +0100 (CET)
Date: Tue, 22 Dec 2026 08:21:13 +0100
From: Christoph Hellwig <hch@lst.de>
To: Keith Busch <kbusch@meta.com>
Cc: linux-block@vger.kernel.org, linux-nvme@lists.infradead.org,
	axboe@kernel.dk, hch@lst.de, mkp@kernel.org, anuj20.g@samsung.com,
	cachen@purestorage.com, joshi.k@samsung.com,
	Keith Busch <kbusch@kernel.org>
Subject: Re: [PATCH v2 09/11] block: cap direct I/O bios to the mappable
 integrity size
Message-ID: <20261222072113.GH8115@lst.de>
References: <20261217162413.3308252-1-kbusch@meta.com> <20261217162413.3308252-10-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217162413.3308252-10-kbusch@meta.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_232116_972577_1BD6354E 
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

On Thu, Dec 17, 2026 at 08:24:11AM -0800, Keith Busch wrote:
> From: Keith Busch <kbusch@kernel.org>
> 
> bio_integrity_map_user() can map at most BIO_MAX_VECS pages of user
> integrity, which a large direct I/O can exceed with registered buffers
> or multi-page bvecs. Limit each bio to the data whose integrity fits.
> 
> A capped bvec or dma-buf bio no longer consumes the whole iterator, and
> bio_iov_vecs_to_alloc() returns 0 for those, so end the submission loop
> on an empty iterator instead.

Does this need a Fixes tag?


