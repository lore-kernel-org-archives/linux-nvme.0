Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA01606A333
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J2+f4wzH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJeN34EQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VZtlEaGzKMNJYSKwEP5XGePRwZwsDwCsDecZCylvQCg=; b=J2+f4wzHE+Uz4M
	W5iV01h1UA/hGYhyyWlPe480Wts5Qz8vN7tz9ho61qzGSaYCA0CqskrGuOWlcDWLKHlK9JoFwTixb
	TlEbXaZ4qnSChml8cxZSGBbFSRzaHR5gyCnw373Q9KigTfrXaw6wXP3UarF8q6UMzP8v5PpkGN4gv
	5Qhtj07yDMDIBsHxRhToZPuCqvyr9fQXdXwMQizWsxSyZ4dujX2cR96KoWDCDcwRrEbZoxRJ5m9Nt
	PPuRRvgcD38b9juzGvFomjWzqg04jsxO4bduDWvnn60PuB4vEaB+A5/ZKDI8a8THMfdjpKBNEKtN4
	b1D/Ou/oPSLAiRn6H38g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgal4-0000000EV2N-0Mbz;
	Thu, 24 Dec 2026 04:48:54 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgal2-0000000EV23-1aaW
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:48:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DA739447A8;
	Thu, 24 Dec 2026 04:48:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA24E1F000D9;
	Thu, 24 Dec 2026 04:48:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798087731;
	bh=VZtlEaGzKMNJYSKwEP5XGePRwZwsDwCsDecZCylvQCg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oJeN34EQNpGycK1WEY7NUCN7NU3jrHFZOGQB8H6OhYkRwcipUjFs+4ZmUGL32ZGwc
	 kgd5vjw/8FyfcVjGm/73CHaWx+2Vlp10dg8sJ+HudK3/9dtT0nXFGSY1A9bUODq41E
	 460idOoKi0iFOvJKPs5m+yOTiI3AbWKaGErwQJfjV/6EySbkG8LE80HX4JVxYU2qaA
	 Wlcov67mMKIoZZ5E1riRwmPmd9bw37TwG9vWxlCCEnhlCHx7paMsac0QqDDRvENQS4
	 KNxsWf7rOXZ1VNaPg02BgQruNQp+QhZAxcFYDv76y2iaNqFbutTr2X8L8ubjnp7r2H
	 mAYcVVsj9bbEw==
Message-ID: <sashiko-outbox-286879@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 15/17] nvme-fc: Hold inflight requests while in
 FENCING state
To: "Mohamed Khalfella" <mkhalfella@purestorage.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261224041350.4091690-16-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-16-mkhalfella@purestorage.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 04:48:51 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] nvme-fc: fencing_work races with delete causing UAF and double
  completion
- [Medium] nvme-fc: AEN error races with teardown and reinit in
  nvme_fc_fcpio_done()
- [Medium] nvme-fc: held requests keep streaming DMA mappings past
  localport_delete()
- [Medium] nvme-fc: nvme_fc_fencing_work() runs nvme_fence_ctrl() after
  ctrl deletion
--

commit 57ff698482f19a264e4e7e0e2f7f930004cf145c
Author: Mohamed Khalfella <mkhalfella@purestorage.com>

nvme-fc: Hold inflight requests while in FENCING state

This commit splits nvme_fc_delete_association() into association teardown a=
nd
a separate flush of held requests so that inflight requests failing while t=
he
controller is in NVME_CTRL_FENCING are held in FCPOP_STATE_HELD until
nvme_fence_ctrl() finishes.

> diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> index dba0dbb062c9d..e2174eb45607b 100644
> --- a/drivers/nvme/host/fc.c
> +++ b/drivers/nvme/host/fc.c

[ ... ]

> @@ -1890,12 +1900,14 @@ static void nvme_fc_fencing_work(struct work_stru=
ct *work)
>  	 */
>  	nvme_stop_keep_alive(ctrl);
>  	cancel_work_sync(&ctrl->async_event_work);
> -	nvme_fc_delete_association(fc_ctrl);
> +	if (test_and_clear_bit(ASSOC_ACTIVE, &fc_ctrl->flags))
> +		__nvme_fc_teardown_association(fc_ctrl);
> =20
>  	rem =3D nvme_fence_ctrl(ctrl);
>  	if (rem)
>  		dev_info(ctrl->device, "CCR failed, starting error recovery\n");

[Severity: Medium]
Should nvme_fc_fencing_work() skip nvme_fence_ctrl() if the controller has
already moved out of NVME_CTRL_FENCING?

If nvme_delete_ctrl() (for instance from nvme_fc_unregister_remoteport()
with dev_loss_tmo =3D=3D 0) transitions the controller to NVME_CTRL_DELETING
while __nvme_fc_teardown_association() is waiting on ioabort_wait,
nvme_fence_ctrl() still runs.  That stalls earlier-held requests, leaves
queues quiesced, and blocks nvme_do_delete_ctrl() in nvme_fc_stop_ctrl()
for up to the full CCR/CQT timeout.

Checking nvme_ctrl_state(ctrl) !=3D NVME_CTRL_FENCING after teardown and
jumping straight to nvme_fc_flush_held_requests() would avoid the stall
and align with nvme_tcp_fencing_work() and nvme_rdma_fencing_work().

> =20
> +	nvme_fc_flush_held_requests(fc_ctrl);

[Severity: High]
Can nvme_fc_fencing_work() race with controller deletion and cause a
use-after-free of fc_ctrl and its tagsets, or double-complete held
requests?

nvme_fc_start_ioerr_recovery() transitions to NVME_CTRL_FENCING, logs
dev_warn(), and only then queues fencing_work without pinning a
controller reference.  Because NVME_CTRL_FENCING -> NVME_CTRL_DELETING is
allowed, a concurrent delete can flush fencing_work before it is queued,
and nvme_fc_delete_ctrl() never calls cancel_work_sync(&ctrl->fencing_work):

CPU0                                CPU1
nvme_fc_start_ioerr_recovery()
  nvme_change_ctrl_state(FENCING)
  dev_warn(...)
                                    nvme_delete_ctrl() -> DELETING
                                    nvme_do_delete_ctrl()
                                      nvme_fc_stop_ctrl()
                                        flush_work(&fencing_work)
                                      nvme_fc_delete_ctrl()
                                        nvme_fc_delete_association()
                                        nvme_remove_io_tag_set()
                                        nvme_remove_admin_tag_set()
                                      nvme_uninit_ctrl() / put_ctrl()
  queue_work(..., &fencing_work)
  nvme_fc_ctrl_put(ctrl)            <-- ctrl freed
                                    nvme_fc_fencing_work()
                                      nvme_fc_flush_held_requests()
                                        <-- use-after-free

Even if fc_ctrl stays alive (e.g. an open char device),
nvme_remove_io_tag_set() and nvme_remove_admin_tag_set() free the tagsets
and destroy admin_q without clearing ctrl->tagset or ctrl->admin_tagset,
so the unconditional nvme_fc_flush_held_requests() still dereferences freed
structures.

If fencing_work instead runs concurrently with nvme_fc_delete_association(),
it skips teardown, unquiesces queues mid-teardown, and races
nvme_fc_cancel_held_request() on FCPOP_STATE_HELD ops: the cmpxchg from
COMPLETE to IDLE leaves op->state as FCPOP_STATE_HELD, so both threads can
call nvme_cancel_request() on the same request.

[ ... ]

> @@ -2104,22 +2116,63 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
>  	terminate_assoc =3D false;
> =20
>  done:
> +	/*
> +	 * Start recovery before completing or holding anything. A held
> +	 * request is only completed by nvme_fc_flush_held_requests(), which
> +	 * fencing_work runs once the fence is over, so a request may only be
> +	 * held once FENCING has been claimed and fencing_work is guaranteed
> +	 * to run. If the claim fails because a reset or a delete already owns
> +	 * the controller, the request is completed below and that owner
> +	 * tears the association down.
> +	 */
> +	if (terminate_assoc) {
> +		nvme_fc_start_ioerr_recovery(ctrl, "io error");
> +		hold =3D nvme_ctrl_state(&ctrl->ctrl) =3D=3D NVME_CTRL_FENCING;
> +	}
> +
>  	if (op->flags & FCOP_FLAGS_AEN) {
>  		nvme_complete_async_event(&queue->ctrl->ctrl, status, &result);
> -		__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
> +		op_term =3D __nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
>  		atomic_set(&op->state, FCPOP_STATE_IDLE);
>  		op->flags =3D FCOP_FLAGS_AEN;	/* clear other flags */
> +		if (op_term)
> +			__nvme_fc_fcpop_count_one_down(ctrl);
>  		nvme_fc_ctrl_put(ctrl);
> -		goto check_error;
> +		return;
>  	}

[Severity: Medium]
Can starting error recovery before the FCOP_FLAGS_AEN check race with
teardown and reinitialization of aen_op?

For a non-aborted AEN transport error, op->state was already exchanged to
FCPOP_STATE_COMPLETE at entry, so nvme_fc_abort_aen_ops() does not
increment ctrl->iocnt and teardown does not wait for nvme_fc_fcpio_done():

CPU0                                CPU1
nvme_fc_fcpio_done(aen_op)
  atomic_xchg(&op->state, COMPLETE)
  nvme_fc_start_ioerr_recovery()
                                    nvme_fc_fencing_work()
                                      __nvme_fc_teardown_association()
                                        nvme_fc_abort_aen_ops()
                                          (state !=3D ACTIVE, not waited)
                                        nvme_fc_term_aen_ops()
                                      ... -> nvme_fc_create_association()
                                        nvme_fc_init_aen_ops()
                                          memset(op, 0, sizeof(*op))
  if (op->flags & FCOP_FLAGS_AEN)
    (false; falls through)
  nvme_try_complete_req(NULL, ...)  <-- NULL pointer dereference

If CPU0 resumes after a new AEN is submitted, setting op->state to
FCPOP_STATE_IDLE overwrites FCPOP_STATE_ACTIVE, letting a later teardown
free aen_op->fcp_req.private while the LLDD still owns it.  Since AEN ops
are never held, starting recovery after handling FCOP_FLAGS_AEN avoids this.

[ ... ]

> +	if (hold && atomic_cmpxchg(&op->state, FCPOP_STATE_COMPLETE,
> +				   FCPOP_STATE_HELD) =3D=3D FCPOP_STATE_COMPLETE)
> +		goto check_op_term;

[Severity: Medium]
Does jumping straight to check_op_term leave streaming DMA mappings active
past localport_delete()?

Skipping nvme_fc_complete_rq() defers nvme_fc_unmap_data() until
nvme_fc_flush_held_requests() runs after fencing, while decrementing
ctrl->iocnt lets __nvme_fc_teardown_association() invoke
nvme_fc_ctlr_inactive_on_rport() and localport_delete() immediately.

If the HBA unbinds or is hot-removed once localport_delete() completes,
DMA-API debug flags pending mappings and PCI removal can release the IOMMU
domain before fc_dma_unmap_sg() runs.  Calling nvme_fc_unmap_data() before
holding the op avoids keeping DMA mappings past teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224041350.4091=
690-1-mkhalfella@purestorage.com?part=3D15

