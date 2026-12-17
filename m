Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41A6606A321
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 04:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ytqr8eIV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iv9GqzPh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zEMwtffezagExRpG7o4P4PbC/apy5SvYfR01wkK13/Q=; b=Ytqr8eIV5QOI/m
	6u+GQvcbbKK2nwNEExpdshWCaDRW7XEpQAfNvL3+gSQ4+4R2qKZkK8wZ3RJWBPV8nQyS1e8JbZRar
	aQgYa5zOpo3Cidt+Gbb4qZsgpm8zCWAHan80Wvxl+rxBMLGAwp2RFh6Hs77ZAXwpaHAVv8I9y8ceD
	D812DVEeVlEV0i/ROr+al8LQ8epWmCQY5OirpY93OOg5MqBHVf8TwtYfEZScfpxgnchv771rqu6ZT
	qF9k9aEXoQnCbcezOtc/7Ip0CUwR8g+yNG0fyMkXtjwM4U4niXf4nBQUSO2dcl3FGLfXSNCTKi55R
	wsBUfL3rBlECage+RKig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3Pe-0000000Fh6U-2peb;
	Thu, 17 Dec 2026 04:48:18 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3Pd-0000000Fh6M-2gZI
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 04:48:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D17F660D46;
	Thu, 17 Dec 2026 04:48:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 040DC1F00936;
	Thu, 17 Dec 2026 04:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797482896;
	bh=zEMwtffezagExRpG7o4P4PbC/apy5SvYfR01wkK13/Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=iv9GqzPhwF1snK/5+KVUorL4i6bnQK9IkbCioIW0/xlIEF8ldkrEXhWfuseFKkXg8
	 pumYvGm0Gs4gDBbZIWxbreS98MGMDz85dt3Cuti7RftMjYX9/EcoyxQEmKai997t0x
	 rvtdQ80liFVv/+fzG1HBYSBGWhJfWQPbP8Ihx5pL1ZDdIPkgmWD8ov/qzRBgc1DBHX
	 JZ1bNTIcOTU4FOryjpCnJF2MMIDB2bekZ6MeWYUsnerKz9NoRmtLZJue88mGut6pa4
	 RXUfuma/3ds2DYUeG8Shs1Siq9qHmGhny0qnZjsOO9h6QRsVX9zWOFXqufyk4s2ZMl
	 kXKgBOMT4TCfQ==
Message-ID: <8b117275-ee9f-4acb-a05e-2bcb3f16812d@kernel.org>
Date: Thu, 17 Dec 2026 13:48:12 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nvmet: pci-epf: complete commands on the SQ's bound CQ
To: Andrew Stellman <bugs@stellman-greene.com>, Christoph Hellwig
 <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261216151916.84147-1-bugs@stellman-greene.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261216151916.84147-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 00:19, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> The endpoint records which CQ an SQ is bound to but uses the SQ ID to
> select the CQ when allocating an IOD. If SQ 2 is bound to CQ 1, the IOD
> ends up on CQ 2 instead of CQ 1. Use the CQ bound to the SQ when
> allocating the IOD.
> 
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
> 
> Fixes: 94ee8708c91f ("nvmet: support completion queue sharing")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested only with pci-epf.c compiled into a userspace test on mainline
> 368c8aaaef5e; no PCI endpoint hardware.
> 
> A reproducer is available on request.
> 
>  drivers/nvme/target/pci-epf.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
> index 4199fead04ff..d9f502c00e95 100644
> --- a/drivers/nvme/target/pci-epf.c
> +++ b/drivers/nvme/target/pci-epf.c
> @@ -664,7 +664,8 @@ nvmet_pci_epf_alloc_iod(struct nvmet_pci_epf_queue *sq)
>  	iod->req.port = ctrl->port;
>  	iod->ctrl = ctrl;
>  	iod->sq = sq;
> -	iod->cq = &ctrl->cq[sq->qid];
> +	iod->cq = container_of(sq->nvme_sq.cq, struct nvmet_pci_epf_queue,
> +			       nvme_cq);

Good catch, but:

	iod->cq = &ctrl->cq[sq->nvme_sq->cq->qid];

is a little easier to understand, no?

>  	INIT_LIST_HEAD(&iod->link);
>  	iod->dma_dir = DMA_NONE;
>  	INIT_WORK(&iod->work, nvmet_pci_epf_exec_iod_work);


-- 
Damien Le Moal
Western Digital Research

