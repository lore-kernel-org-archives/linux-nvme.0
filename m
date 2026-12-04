Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B47B606A32D
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 01:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=stH/BpT/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5BLREKl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xMPvwKQ5SoOpLy30UqrVBdeXegqwOAlzRrDmTOwBraw=; b=stH/BpT/eZqiEcY/evMBUl0II3
	2iB/yMn16a4tL6fU4Qijn/MXLb+R77FihNnoog/AoBtiTXsFSdo0p7cr2R44gJmE5fZZgxSWIKO+v
	yqe4S3CGeXzc60k147zjz/9fbqz69YymVbgf6TzGZDfeHuJh/KjD4RoDLJtSGt7qY7MSjl+4Wk5tr
	eTyn2Ir2KtQZKm/tC75AHKNCEG4GJ4AzGJ1NZJEDhUV1itLO/gqdNy9mNTXGYzL4Ukf8VTb7N+KqP
	3JiuL710cCN8uWr0MqghMYrUEWc/VTK1WIUuFL6s4lIMosLccH1QOxjqXX9X7CeVP7p1yyypRfeIT
	sBDhOBDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZILx-0000000GMVn-2yvk;
	Fri, 04 Dec 2026 01:44:49 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZILw-0000000GMVZ-1gPR
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 01:44:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D4AB7442B5;
	Fri,  4 Dec 2026 01:44:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9733F1F000C2;
	Fri,  4 Dec 2026 01:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796348687;
	bh=xMPvwKQ5SoOpLy30UqrVBdeXegqwOAlzRrDmTOwBraw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I5BLREKl1y6aRpG3JaT2UJWu7iRuIFH62QvN9N9jjLL//esnFfKA4gzUVTlRBrBEu
	 UrCXYudgc70EC1iXXcuBHMZtosS3Y8l9Rt+3tYuUB50NPaBcdAs0dJ2v/MKo6+2mmL
	 taDyo/PEPELsrEU759OV58AE0TlDNGLz939QV4iIlth7GbK3Soz2POsPfoy8+DCOFR
	 IqKfne8LtuDIEJG5iFjyonLhCGr3tmj3FzegJPbRDemzsi4Ntb/cc2PSd7lFIsbgwC
	 Cb1eTSDGddjZ7VPEVgDQMy5FFXwRdsAynExauUMn4Rvy4WCNk3JEMTzL0M9+HUxnmF
	 mGaw+wTYMJNRw==
Date: Thu, 3 Dec 2026 18:44:45 -0700
From: Keith Busch <kbusch@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: hch@lst.de, linux-nvme@lists.infradead.org
Subject: Re: [GIT PULL] nvme fixes for Linux 7.4
Message-ID: <axIbDRMZgzidDgZP@kbusch-mbp>
References: <axHe9XzdY9nOR5ok@kbusch-mbp>
 <cf57e131-9b80-412d-b82c-3697f30775f2@kernel.dk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cf57e131-9b80-412d-b82c-3697f30775f2@kernel.dk>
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 05:13:05PM -0700, Jens Axboe wrote:
> I pulled it, but this is getting way too large for 7.4. 90% or more
> of this is AI findings, most/all of that can go to 7.5 at this
> point. If it's not fixing 7.4 issues, then it really should go to
> 7.5. I'm assuming this has seen all the testing etc?

Sorry about that. There's a bit of a backlog here as I was out last week
for the US holiday, but you're right, much of these address older bugs
that could just as well have gone to stable through the next window.

On testing beyond the usual blktests, many of the LLM ones came with
before/after reproducers, like the QEMU with KASAN and fault injection
scenarios.

