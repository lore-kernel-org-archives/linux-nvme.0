Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742C4606A33B
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 02:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UN6YTCq7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKreYWuw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=umMC+icGjIEPl7qP1PV8O6XHcFICKhyZo/aTdox+TOQ=; b=UN6YTCq7ORm6cI
	T5FxyjLRuwHnBsFJB/JkX6ZY9GYTRtggIFYgO03H2ARFgIo2ZLelQ1wgZi9irWoTUQbjUv9Q+fieF
	8uPfAQ5X+1xdAA8P0syCoD7GMn2qfqktZgO5siDww+eRGLG+rsBhS90bTuriHbmsXWx8sBX26zEK7
	kM4VmfV2OxbOk1NweNwQtvoYQJL/AUJ9FFn4YLJ5TH0yoeNH1kvDTVuIViL3YHZXTIb2iYDMyCyj0
	+7Q5wwMXsMZNwV+C+WBum0oQUQ5my7yDdYhCsL/PcAFSYpGF7ma4DL5I94kb68Qs/j/3iO5TIwFIM
	fiT/SW2IW8HOKdynaYBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdew9-0000000C7ch-0BEx;
	Wed, 16 Dec 2026 02:40:13 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdew7-0000000C7cW-1aim
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 02:40:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CBF4141981;
	Wed, 16 Dec 2026 02:40:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C2111F00936;
	Wed, 16 Dec 2026 02:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797388810;
	bh=umMC+icGjIEPl7qP1PV8O6XHcFICKhyZo/aTdox+TOQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DKreYWuwZ0bR6kEFHRNdeIoEppS7FJ5U2TVitVdgu/MDu80bP33ZBifJzU3iG6ujy
	 C6KHRyZi48nf/1m//aj79f8lJL2juFDOfXLJrSJhLrRosBH/H2zzvrJzXmtKy5c5dq
	 Xn5NXMDtCK/eRWcx1Jdm0fMm0xkN8q+Cf8DfjB+V86bwbyb0inR/q27Gk3X3RReFuv
	 d0YoPmmuaBwtNb8uXbMTHD5t/Fc38wuOcG0gh7gxGT9ZZ1pJpWZqRUErw/Fq2GZgB2
	 XbTStFXGQ3PN4tlTynqbGYVowz7nrzpOdXSFIrqpmuzK77I84i7tBcrtGKXEb4xigj
	 /DaylptdQY85g==
Message-ID: <sashiko-outbox-271896@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] nvmet-rdma: handle commands of established queue
 outside the CM handler
To: =?utf-8?b?U2hpbidpY2hpcm8gS2F3YXNha2k=?= <shinichiro.kawasaki@wdc.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261216022639.1927754-4-shinichiro.kawasaki@wdc.com>
References: <20261216022639.1927754-1-shinichiro.kawasaki@wdc.com>
 <20261216022639.1927754-4-shinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 02:40:10 +0000
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvmet-rdma: unconditional nvmet_wq deferral in
  nvmet_rdma_queue_established()
--

commit f66ccd1aa01b9e0ab4e206628d6a1d58fb29c6fc
Author: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>

nvmet-rdma: handle commands of established queue outside the CM handler

This commit adds a new NVMET_RDMA_Q_ESTABLISHED queue state and defers the
transition to NVMET_RDMA_Q_LIVE and execution of queued commands on
rsp_wait_list to nvmet_wq, avoiding a lock inversion between rdma_cm's
handler_mutex and nvmet locks.

Link: https://lore.kernel.org/linux-rdma/av-vJXx2CZppcnAW@shinmob/

> diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
> index dd2aa6d40a4b8..e51d39a49f095 100644
> --- a/drivers/nvme/target/rdma.c
> +++ b/drivers/nvme/target/rdma.c

[ ... ]

> @@ -1715,10 +1726,31 @@ static void nvmet_rdma_queue_established(struct n=
vmet_rdma_queue *queue)
>  	spin_unlock_irqrestore(&queue->state_lock, flags);
>  }
> =20
> +static void nvmet_rdma_queue_established(struct nvmet_rdma_queue *queue)
> +{
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&queue->state_lock, flags);
> +	if (queue->state !=3D NVMET_RDMA_Q_CONNECTING) {
> +		pr_warn("trying to establish a connected queue\n");
> +		goto out_unlock;
> +	}
> +
> +	/*
> +	 * Defer the command execution and the transition to the LIVE state to
> +	 * nvmet_wq. This avoids acquiring nvmet locks here.
> +	 */
> +	queue->state =3D NVMET_RDMA_Q_ESTABLISHED;
> +	queue_work(nvmet_wq, &queue->establish_work);
> +
> +out_unlock:
> +	spin_unlock_irqrestore(&queue->state_lock, flags);
> +}

[Severity: Low]
Does nvmet_rdma_queue_established() need to defer to nvmet_wq when
queue->rsp_wait_list is empty?

When no commands are waiting, transitioning directly to NVMET_RDMA_Q_LIVE
under queue->state_lock executes no commands and takes no nvmet locks, so
the lock inversion is still avoided.

Unconditionally queueing establish_work adds a kworker wakeup to every
queue setup and pushes early capsules off the lockless fast path in
nvmet_rdma_recv_done().  Because nvmet_wq is shared with blocking work
like nvmet_file_flush_work(), queue bring-up can also stall under load.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216022639.1927=
754-1-shinichiro.kawasaki@wdc.com?part=3D3

