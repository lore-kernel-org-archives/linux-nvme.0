Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B63606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 15:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ke4F1cu6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYXHc/Xl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pfx7A8kNFiR0Qoj5rz36FEp01DEGKR+dDnNz1ocQJFE=; b=Ke4F1cu6vm5y2n
	M7m7ap7di2wvmOuwEK+hK15h3im9DkJ/uPlSDGx1Toid/CIwDB981Y79MlL6CAs1D9vPUS7igouqb
	lfWiFhixBKT2gN7SG0fOQz0PPp9Qq8qT8TmcwFjntiKIpaEKhs6p9hwVdqsKtcz5JO0KzxWhTQTct
	03hUXB/eeVce8/XKe/y+FSM8EijJ2LQ2Dx05PBSEOnQ6Mw66j4koe89YRTNx/cO6jMMgSehWiia24
	fGyhLg4fzCY8HjIBKSHHuY4GQ7/ojtLx6lWlcU+cVKJC9WUqEGv620uXHclU6zeO0+yLej83dS6mM
	xdVKKxyDL/GH6O6aI7KQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk1Tp-00000002hA8-2Wax;
	Sat, 02 Jan 2027 15:57:17 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk1To-00000002hA1-0WTa
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 15:57:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1C82960123;
	Sat,  2 Jan 2027 15:57:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5D991F000CA;
	Sat,  2 Jan 2027 15:57:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798905434;
	bh=pfx7A8kNFiR0Qoj5rz36FEp01DEGKR+dDnNz1ocQJFE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nYXHc/XlM8BavmiDUA92Ve4BzUGh8wt0Z/PXrM+/Pa/gncITYT50PNla/rawXs1aB
	 mrCcEa1FYDN69nU0uPmvWeELzPKnHRKE5cFxJ2WlVlDb7JoHoP/UUvDVLadyEbAoWm
	 cVDleL2X9O29Fz9AZVW2sx9+vIYKwJ7l7LGc6uZ25tDh9CKMnm2VC0FkfYk4wTCMha
	 UOurRw0y3EaKMCPwTsuY73vMztVO5l724ItDxT64ewXKQmLMp+UBM6N+pmZFC3LeQu
	 wOwm5Wgdabz02ilhoNUnltJlgobw/xyOIWVytTpx+QZOZ2CvyBpBaudmN4F9vEEs/t
	 2OXrkGiNLIYNQ==
Message-ID: <sashiko-outbox-295606@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] nvme-pci: don't reap completion queues of a
 cancelled tagset
To: "waltuh ." <Petv11@hotmail.com>
Cc: =?utf-8?b?bGludXgtbnZtZUBsaXN0cy5pbmZyYWRlYWQub3Jn?= <linux-nvme@lists.infradead.org>
In-Reply-To: <1798903349.3108.882317466@petv11.hotmail.com>
References: <1798903348.3107.882317465@petv11.hotmail.com>
 <1798903349.3108.882317466@petv11.hotmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 15:57:14 +0000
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvme-pci: NVMEQ_CQES_STALE cleared early and unrestored on
  setup error paths
- [Low] nvme-pci: missing Fixes trailer for commit fa46c6fb5d61
--

commit 329bd6f69a08b5ffcc10af5c349daddff1ee77af
Author: Mahmoud Ahmed <petv11@hotmail.com>

> nvme-pci: don't reap completion queues of a cancelled tagset
>
> nvme_dev_disable() reaps the I/O completion queues before it cancels the
> tagset, so that a command the controller already completed is reported
> with its real status instead of NVME_SC_HOST_ABORTED_CMD.  That is only
> valid while requests can still be in flight.
>
> A second nvme_dev_disable() pass on the same controller does not have
> that property.  nvme_reset_work() disables the controller before
> re-enabling it and disables it again when the re-enable fails, and
> nvme_remove() disables it a second time when the device is gone.  The
> first pass already ran nvme_cancel_tagset(), which completed and freed
> every request, but their completion queue entries can still be in the
> rings: nothing in the dead path stops the controller, so it can post a
> completion after the first pass reaped the rings.
>
> Reaping such an entry hands nvme_find_rq() a request that has already
> been completed and freed.  The genctr check does not catch it, because
> nvme_cancel_request() completes the request without bumping genctr, and
> blk_mq_free_request() has cleared req->mq_hctx, so the nvme_sq tracepoint
> dereferences it:
>
>   BUG: KASAN: null-ptr-deref in range [0x218-0x21f]
>   pc : nvme_req_qid drivers/nvme/host/nvme.h:283 [inline]
>   pc : trace_event_raw_event_nvme_sq drivers/nvme/host/trace.h:141
>   nvme_handle_cqe
>   nvme_poll_cq
>   nvme_reap_pending_cqes
>   nvme_dev_disable
>   nvme_reset_work
>   nvme nvme0: Disabling device after reset failure: -19
>
> Record on each I/O queue that its completion queue belongs to a cancelled
> tagset and skip it in nvme_reap_pending_cqes().  nvme_init_queue() clears
> the mark together with the ring, so reaping resumes as soon as the queue
> is set up again.
>
> Skipping the reap cannot leave a request uncompleted: the cancel that
> follows it is what completes requests, and it is unchanged.  The only
> thing not processed is a completion for a request the driver has already
> given up on.
>
> Reported-by: syzbot+3b1e06f40c5c8709a288@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D3b1e06f40c5c8709a288
> Signed-off-by: Mahmoud Ahmed <petv11@hotmail.com>

[Severity: Low]
This fixes a crash introduced when nvme_reap_pending_cqes() was added to
nvme_dev_disable().  Should this include:

  Fixes: fa46c6fb5d61 ("nvme/pci: move cqe check after device shutdown")

> diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
> index d594160b14e51..5758e2727d939 100644
> --- a/drivers/nvme/host/pci.c
> +++ b/drivers/nvme/host/pci.c

[ ... ]

> @@ -2430,6 +2439,7 @@ static void nvme_init_queue(struct nvme_queue *nvme=
q, u16 qid)
>  	nvmeq->cq_phase =3D 1;
>  	nvmeq->q_db =3D &dev->dbs[qid * 2 * dev->db_stride];
>  	memset((void *)nvmeq->cqes, 0, CQ_SIZE(nvmeq));
> +	clear_bit(NVMEQ_CQES_STALE, &nvmeq->flags);
>  	nvme_dbbuf_init(dev, nvmeq, qid);
>  	dev->online_queues++;
>  	wmb(); /* ensure the first interrupt sees the initialization */

[Severity: Medium]
Can clearing NVMEQ_CQES_STALE in nvme_init_queue() still let
nvme_reap_pending_cqes() poll queues against a cancelled tagset on a
failing reset?

nvme_init_queue() clears NVMEQ_CQES_STALE before queue_request_irq() runs
and while I/O queues remain quiesced.  If queue_request_irq() fails in
nvme_create_queue() or nvme_setup_io_queues() unwinds partially created
queues, NVMEQ_CQES_STALE stays clear.

The subsequent nvme_dev_disable(dev, true) in nvme_reset_work() then reaps
those queues against the already-cancelled tagset.  A CQE posted for a
cancelled command_id can still dereference NULL req->mq_hctx in
nvme_req_qid().

Sampling dev->online_queues before nvme_suspend_io_queues() in
nvme_dev_disable() and reaping only queues 1..online_queues - 1 would skip
repeated disable passes and failed or suspended queues without needing
NVMEQ_CQES_STALE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798903348.3107.882=
317465@petv11.hotmail.com?part=3D1

