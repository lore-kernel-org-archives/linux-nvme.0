Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8777A606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 05:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jp0BpoUH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2A6o2ZS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZRrs4QdkMgMApEAU7eG/krL4K+RZnoBojsVVRb7TfBM=; b=Jp0BpoUHeZa5QQ
	fI/kFAxsQ4fXOh82Q+JErukhOR1qM8w4SRp8TtBgrRes2sPj4YRNMkV83x6EqMu6Lz3oOmWWwS5pd
	hK89BLXphHuO+A+wO9TzwZLy3diQXG+8/7olpKzViLFSIPWcUdIypf8gatP0H5spxrRoUJbyKjdyw
	l74Hcln1PxZvicGTjhjvX+gEJoiPbxWT2u7c+FYx8ZeM+6ONyhU90elhJT1vI8nQjsG3j21IvcRr1
	0peNJ7tCKH9OyygZbc3MrlGLBa0bxTEoww3y8TbopToahItkKNI50zm/nuLlMXUTFz86YodOw+dLm
	m1FghcnTlDwIAde3tZpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcycU-00000006GCT-4AH3;
	Mon, 14 Dec 2026 05:29:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcycT-00000006GCN-0GXL
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 05:29:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7242140209;
	Mon, 14 Dec 2026 05:29:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40A891F00936;
	Mon, 14 Dec 2026 05:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797226144;
	bh=ZRrs4QdkMgMApEAU7eG/krL4K+RZnoBojsVVRb7TfBM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=d2A6o2ZSfWNLVePC7n04Vg2a9a87JEEdXoRrjOwwAzCQpB+JALjYWYE+dpACYdUJY
	 jobweBmaMBmbr7fzhxwxR5Y+Qp0eISL4i4rFxAyWnPJLzEYCEgSGrVrrrO7CYxbMg9
	 0NvD4I6YDsIYJwlR04uWQ2iPLXoMgVXghD2eZVHsVNEkHTJFM4qaBfi7Cir5qdAXq2
	 lPTHx0gWMADeQrV6L354xBIIjtE1LrHO5NszqoneY2An8a3OZBwUPuCFfjOMCdKpLa
	 Qufjm5CoPz0qmLfUbQaJRSzobdsymaviL2ng8NKyTnMm3PmFydDM8sJTruFYu7s2+5
	 zZz0NSOlZl6UQ==
Message-ID: <7f6f71d8-a2ba-4396-aa0e-580d1ff7c3ce@kernel.org>
Date: Mon, 14 Dec 2026 14:29:01 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nvmet: pci-epf: cap queue IDs to the allocated queues
To: Andrew Stellman <bugs@stellman-greene.com>, Christoph Hellwig
 <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261211184454.74089-1-bugs@stellman-greene.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261211184454.74089-1-bugs@stellman-greene.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 03:44, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> nvmet_pci_epf_create_ctrl() allocates min(max_qid + 1, max_nr_queues)
> queues, but nvmet_check_sqid() and nvmet_check_io_cqid() accept IDs up
> to max_qid. A host can then send a Create I/O SQ or CQ command that
> indexes past ctrl->sq or ctrl->cq. Set max_qid to nr_queues - 1, which
> also lowers the Number of Queues reported to the host to the number of
> I/O queues allocated.
> 
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; I reviewed both of them.
> 
> Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research

