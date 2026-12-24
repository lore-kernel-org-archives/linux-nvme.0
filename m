Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AF8606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fFd0plGp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcY3HS6n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ktIk6sIEx7pPPQEQ8Jqpw7F5O3bsLXDJvtw37PN1zzk=; b=fFd0plGp+AKJM/
	7gd5AMbiFENZpp/9/Iid8ZRXEM3UhuE7rRHMMbaj1Nm0fDnglVvICCPhUFfVpS6RUQyWysXx7wKLY
	7t8Z+N0C/5+5mxR/b9cDT/L1LHs3A+ECv33fqvfIFz1chGwzozCkpz12FIvACr3IcQRJ0C1rSZUPZ
	5umLpkpfIO1me1bVF2wxS/LYNafEC3/oapi0Wb2sKcq78srdc+8QI0Q7rRHmKlTPvst01Jw9GQUWo
	QhCrZ+bhiwVFSjaZXLQO8sh8L5/FJ8LPrZVjUdgeIVuFCH6MN3iP7710fK9ewTLHxcGjM6YWubRXo
	KM/FEnWUF9wtZzQ68fJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaeD-0000000EUIs-3N5u;
	Thu, 24 Dec 2026 04:41:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaeA-0000000EUHy-0qnA
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:41:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6511660111;
	Thu, 24 Dec 2026 04:41:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A7851F000D9;
	Thu, 24 Dec 2026 04:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798087305;
	bh=ktIk6sIEx7pPPQEQ8Jqpw7F5O3bsLXDJvtw37PN1zzk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VcY3HS6nxs29LoSwC9sf3vo0GAjH1JxKS+CI5hWQBeqp/LIMVwZNqc54XpVqlTzFW
	 TrOcDTXIgKNgKKiEIdwDdh2hZaewdGcQvJNg5WlYGTWFxA1yBLlBObGd2e/2yIrfVS
	 vbuLC745CDzNGZyGvPW5ksPip+tBCN1uuiua6m/eWKVR8Z68EBqsHISuMOr1t/3da8
	 UNfF+xdwtw+V8JDZcN6OT/KwFO1DOPItBtiAPduekzgn2q0VTKkqe69w1FXYrKK9XG
	 DQIRLsBOPw7i7fRXF7qRuu1nUo2g4jA1mKGpnMxPyiSpTfTSEmnv37DoJa4Q3Rjhtu
	 2yMwIk9Fsbqog==
Message-ID: <sashiko-outbox-286872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 12/17] nvme-fc: start error recovery instead of
 aborting timed out IOs
To: "Mohamed Khalfella" <mkhalfella@purestorage.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261224041350.4091690-13-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-13-mkhalfella@purestorage.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 04:41:44 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] nvme-fc: error recovery permanently wedges LIVE controllers in
  RESETTING
- [High] nvme-fc: hardware I/O queues deleted before aborting I/Os on
  reconnect fail
- [High] nvme-fc: TOCTOU in nvme_fc_start_ioerr_recovery() allows work
  UAF on delete
- [Medium] nvme-fc: Disconnect LS and I/O errors ignored in CONNECTING
  state
- [Medium] nvme-fc: __nvme_fc_abort_op() sticky NVME_REQ_CANCELLED
  breaks auth retries
- [Low] nvme-fc: nvme_fc_fcpio_done() acquires ctrl->ctrl.lock on every
  error/abort
--

commit 38d309a30a3eb68ba80dc05c95e549e58a017dfb
Author: Mohamed Khalfella <mkhalfella@purestorage.com>

nvme-fc: start error recovery instead of aborting timed out IOs

This commit changes NVMe-FC timeout handling on live controllers to start
error recovery instead of aborting individual commands, counts all aborted
operations in ctrl->iocnt, sets NVME_REQ_CANCELLED on aborted requests, and
routes error recovery callers through nvme_fc_start_ioerr_recovery().

Link: https://lore.kernel.org/all/20250529214928.2112990-1-mkhalfella@pures=
torage.com/

> diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> index 0b9ff50d26ff3..2f2bd6371b3c8 100644
> --- a/drivers/nvme/host/fc.c
> +++ b/drivers/nvme/host/fc.c

[ ... ]

> @@ -1569,7 +1571,8 @@ nvme_fc_ls_disconnect_assoc(struct nvmefc_ls_rcv_op=
 *lsop)
>  	 */
> =20
>  	/* fail the association */
> -	nvme_fc_error_recovery(ctrl, "Disconnect Association LS received");
> +	nvme_fc_start_ioerr_recovery(ctrl,
> +				     "Disconnect Association LS received");
> =20
>  	/* release the reference taken by nvme_fc_match_disconn_ls() */
>  	nvme_fc_ctrl_put(ctrl);

[Severity: Medium]
Can a Disconnect Association LS arriving during NVME_CTRL_CONNECTING leave
the LS ACC response unanswered and allow the controller to transition to
NVME_CTRL_LIVE?

nvme_fc_match_disconn_ls() stores the request in ctrl->rcv_disconn and
nvme_fc_ls_disconnect_assoc() returns false, expecting teardown to send the
ACC response.  In NVME_CTRL_CONNECTING, nvme_fc_start_ioerr_recovery() is a
no-op because NVME_CTRL_CONNECTING cannot transition to NVME_CTRL_RESETTING,
and unlike nvme_fc_ctrl_connectivity_loss(), ASSOC_FAILED is not set.  If
the LS arrives after the last connect command finishes,
nvme_fc_create_association() sees ASSOC_FAILED clear, transitions to
NVME_CTRL_LIVE, and leaves ctrl->rcv_disconn pending.

Transport errors in nvme_fc_fcpio_done() have a similar gap during
NVME_CTRL_CONNECTING: they complete with positive NVME_SC_HOST_PATH_ERROR
without setting ASSOC_FAILED or clearing NVME_FC_Q_LIVE, so an error on
keep-alive or an optional nvme_init_ctrl_finish() step (such as
nvme_configure_apst()) is ignored and lets an out-of-sync association go
live.

[ ... ]

> @@ -1807,31 +1810,36 @@ nvme_fc_exit_request(struct blk_mq_tag_set *set, =
struct request *rq,
>  	return __nvme_fc_exit_request(to_fc_ctrl(set->driver_data), op);
>  }
> =20
> -static int
> +static void
>  __nvme_fc_abort_op(struct nvme_fc_ctrl *ctrl, struct nvme_fc_fcp_op *op)
>  {
>  	unsigned long flags;
>  	int opstate;
> =20
> +	/*
> +	 * Every abort is counted, not only those issued by the association
> +	 * teardown: the teardown waits for iocnt to drop to zero before it
> +	 * deletes the hw queues, and an abort issued earlier, by
> +	 * nvme_fc_timeout() while deleting or by the CONNECTING recovery
> +	 * path, must not still be in progress in the LLDD then.
> +	 */
>  	spin_lock_irqsave(&ctrl->lock, flags);
> -	opstate =3D atomic_xchg(&op->state, FCPOP_STATE_ABORTED);
> -	if (opstate !=3D FCPOP_STATE_ACTIVE)
> -		atomic_set(&op->state, opstate);
> -	else if (test_bit(FCCTRL_TERMIO, &ctrl->flags)) {
> +	opstate =3D atomic_cmpxchg(&op->state, FCPOP_STATE_ACTIVE,
> +				 FCPOP_STATE_ABORTED);
> +	if (opstate =3D=3D FCPOP_STATE_ACTIVE) {
>  		op->flags |=3D FCOP_FLAGS_TERMIO;
> +		op->nreq.flags |=3D NVME_REQ_CANCELLED;
>  		ctrl->iocnt++;
>  	}
>  	spin_unlock_irqrestore(&ctrl->lock, flags);

[Severity: Medium]
Can setting NVME_REQ_CANCELLED here remain sticky across retries and fail
authentication commands even if a retry succeeds?

During NVME_CTRL_CONNECTING, nvme_auth_submit() submits auth_send and
auth_receive with NVME_SUBMIT_RETRY, which clears REQ_FAILFAST_DRIVER.  If
such a command times out, nvme_fc_timeout() aborts it here and
nvme_fc_fcpio_done() completes it with NVME_SC_HOST_ABORTED_CMD and no
NVME_STATUS_DNR.  Because nvme_decide_disposition() does not check
NVME_REQ_CANCELLED, it retries the request.

On retry, nvme_setup_cmd() skips nvme_clear_nvme_request() because
RQF_DONTPREP is already set, so NVME_REQ_CANCELLED stays set and
nvme_execute_rq() returns -EINTR even if the retry succeeds.  Against a dead
target, this also stalls connect for up to nvme_max_retries + 1 timeouts.

[ ... ]

> @@ -1892,6 +1899,19 @@ char *nvme_fc_io_getuuid(struct nvmefc_fcp_req *re=
q)
>  }
>  EXPORT_SYMBOL_GPL(nvme_fc_io_getuuid);
> =20
> +/*
> + * Start recovery only if this caller can claim it with a state change.
> + */
> +static void
> +nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg)
> +{
> +	if (nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_RESETTING)) {
> +		dev_warn(ctrl->ctrl.device, "NVME-FC{%d}: starting error recovery %s\n=
",
> +			 ctrl->cnum, errmsg);
> +		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
> +	}
> +}

[Severity: High]
Does transitioning to NVME_CTRL_RESETTING here permanently wedge live
controllers in NVME_CTRL_RESETTING at this commit?

ctrl->ioerr_work still invokes nvme_fc_ctrl_ioerr_work() ->
nvme_fc_error_recovery(), which returns immediately whenever
ctrl->ctrl.state is not NVME_CTRL_LIVE.  Any I/O timeout, transport error,
Disconnect Association LS, or connectivity loss therefore leaves the
controller stuck in NVME_CTRL_RESETTING with in-flight I/Os stalled and
manual resets rejected.

This is fixed later in the series by commit "nvme-fc: perform error recovery
directly from ioerr_work", but it breaks git bisect and creates a stable
backport hazard since this commit carries Fixes: 52793d62a696 ("nvme-fc: fix
io timeout to abort I/O") while the follow-up does not.  Folding that change
into this commit or ordering it first would keep each commit functional.

[Severity: High]
Can racing nvme_fc_start_ioerr_recovery() with controller deletion cause a
use-after-free of struct nvme_fc_ctrl when ioerr_work runs?

NVME_CTRL_RESETTING can transition directly to NVME_CTRL_DELETING, and
ioerr_work holds no ctrl->ref reference.  Because dev_warn() runs between
nvme_change_ctrl_state() and queue_work(), a concurrent deletion can finish
cancel_work_sync(&ctrl->ioerr_work) before the work is queued:

CPU0                              CPU1
nvme_fc_ls_disconnect_assoc()
  nvme_fc_start_ioerr_recovery()
    nvme_change_ctrl_state(...,
      NVME_CTRL_RESETTING)
    dev_warn(...)
                                  nvme_delete_ctrl()
                                    nvme_change_ctrl_state(...,
                                      NVME_CTRL_DELETING)
                                    nvme_do_delete_ctrl()
                                      nvme_fc_delete_ctrl()
                                        cancel_work_sync(&ctrl->ioerr_work)
                                      nvme_uninit_ctrl()
                                      nvme_put_ctrl()
    queue_work(nvme_reset_wq,
      &ctrl->ioerr_work)
  nvme_fc_ctrl_put(ctrl)
    nvme_fc_ctrl_free(ctrl)
      kfree(ctrl)
                                  nvme_fc_ctrl_ioerr_work()
                                    ctrl->...  <-- use-after-free

Once nvme_fc_ls_disconnect_assoc() drops its reference, nvme_fc_ctrl_free()
frees ctrl while ioerr_work is still pending on nvme_reset_wq.  Taking a
ctrl->ref reference before queueing ioerr_work (or using disable_work_sync()
in teardown) would close the window.

[ ... ]

> @@ -2049,9 +2069,8 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
>  		nvme_fc_complete_rq(rq);
> =20
>  check_error:
> -	if (terminate_assoc &&
> -	    nvme_ctrl_state(&ctrl->ctrl) !=3D NVME_CTRL_RESETTING)
> -		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
> +	if (terminate_assoc)
> +		nvme_fc_start_ioerr_recovery(ctrl, "io error");
>  }

[Severity: Low]
Does removing the lockless state check here add unnecessary ctrl->ctrl.lock
contention on every failed or aborted I/O completion?

nvme_fc_start_ioerr_recovery() unconditionally calls
nvme_change_ctrl_state(), which takes spin_lock_irqsave(&ctrl->ctrl.lock).
During link loss or association teardown with many in-flight I/Os completing
across MSI-X vectors, every completion bounces ctrl->ctrl.lock across CPUs
and slows multipath failover drain.  Checking
nvme_ctrl_state(&ctrl->ctrl) =3D=3D NVME_CTRL_LIVE first would skip the lock
once recovery has started.

[ ... ]

> @@ -3180,6 +3207,15 @@ nvme_fc_create_association(struct nvme_fc_ctrl *ct=
rl)
>  	dev_warn(ctrl->ctrl.device,
>  		"NVME-FC{%d}: create_assoc failed, assoc_id %llx ret %d\n",
>  		ctrl->cnum, ctrl->association_id, ret);
> +	/*
> +	 * A failed connect step has already completed its request, but
> +	 * other requests, such as keep-alive, may still be outstanding in
> +	 * LLDD. Abort these requests and wait for them.
> +	 */
> +	__nvme_fc_abort_outstanding_ios(ctrl, true);
> +	spin_lock_irq(&ctrl->lock);
> +	wait_event_lock_irq(ctrl->ioabort_wait, ctrl->iocnt =3D=3D 0, ctrl->loc=
k);
> +	spin_unlock_irq(&ctrl->lock);
>  	/* send a Disconnect(association) LS to fc-nvme target */
>  	nvme_fc_xmt_disconnect_assoc(ctrl);
>  	spin_lock_irqsave(&ctrl->lock, flags);

[Severity: High]
Can this wait_event_lock_irq() hang forever when
nvme_fc_recreate_io_queues() fails partway through reconnecting I/O queues?

During reconnect, namespace I/O queues are unquiesced and
nvme_fc_connect_io_queues() sets NVME_FC_Q_LIVE on each queue as it
connects.  Because __nvme_check_ready() allows I/O on live queues in
NVME_CTRL_CONNECTING, requests can be in flight on earlier I/O queues when
connecting a later queue fails.  nvme_fc_recreate_io_queues() then jumps to
out_delete_hw_queues and calls nvme_fc_delete_hw_io_queues(), freeing the
LLDD hardware queues and setting queue->lldd_handle to NULL before returning
here.

__nvme_fc_abort_outstanding_ios() then walks ctrl->tag_set, increments
ctrl->iocnt in __nvme_fc_abort_op(), and calls fcp_abort() with a NULL
lldd_handle.  lpfc_nvme_fcp_abort() returns without issuing an ABTS when
hw_queue_handle is NULL, so against an unresponsive target ctrl->iocnt never
drops to zero and connect_work blocks indefinitely.

Deleting the hardware queues before clearing NVME_FC_Q_LIVE and quiescing
I/O queues can also pass a freed or NULL lldd_handle from concurrent
nvme_fc_queue_rq() into LLDD fcp_io() handlers such as ibmvfc_nvme_fcp_io(),
which dereferences hw_queue_handle unconditionally.  Aborting and draining
outstanding I/Os before deleting the hardware queues would avoid both
issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224041350.4091=
690-1-mkhalfella@purestorage.com?part=3D12

