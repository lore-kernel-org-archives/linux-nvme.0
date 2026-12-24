Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F4E606A333
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y0P5LO9/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHeHhfaS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NRwUIn9D9FrJlMCiSgEsB74H3TtJjaUHlDZ+DBKQd/0=; b=y0P5LO9/C54kLN
	ebLEsvWFitvQnQn+av2/grCZVVRLB7RBfcFugQSeXfnM9WQs7Sv/4+of6Qd9OylS4G7OHIZzNjynY
	fu0rhFxua2p8VtOorr1903kmAyE9rvXwjgekDzIvxuQvkSMQxXFJXHwKsqrdWjwabG1Mcj+Wb6E//
	JUwBDLTcrzb/J2csUtDI9ckvki6dfOp2X2NYw+vVZ4fY5JQk8lYZImpxtPR7xfLbIr1gBF1unV9a5
	ygRFe5DlbTcBiBQ54ezr0g0bnYKYE5rI9by59BmysPJN4KMf1sSZyrMSwr31yy0J+DNvPljgLi4L+
	Xo4Z/bUmg14Kt6t08D9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaRG-0000000ERw7-0F1b;
	Thu, 24 Dec 2026 04:28:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaRF-0000000ERvc-1sUD
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:28:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E385C6062C;
	Thu, 24 Dec 2026 04:28:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86D4F1F000DA;
	Thu, 24 Dec 2026 04:28:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798086504;
	bh=NRwUIn9D9FrJlMCiSgEsB74H3TtJjaUHlDZ+DBKQd/0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZHeHhfaSgAlpvfDXgbDRB1IMOuP6NibvMCmxNF/ndrfYSmd/N8jMiPoKr939ZZkJd
	 9ITpGJe4z8P/ZG1NtkOduSCvBvC9bDg4ZaLX2EdPuG2csmEpT6qQRwmhPUJY8rCyZf
	 EpmEWPf9CM5MXHkAw3tjPMCSNn47Y7IdxAHdaptHhtKQxeoht69bPpnXArLnrZ0Gnd
	 A67eEGEHCYIr8YH7KoOMJruLq3YUTluFQuSMaLhgAs1FhabsZnDOHnLicp3ZlXX3Kc
	 1HV9vAkoD4w8eTORq/EWwLqweIZd0vJ48DTJjhwGWdrYZ34fPEtgZKUULj+YMRz7Ea
	 PIviKNAoykP2A==
Message-ID: <sashiko-outbox-286859@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 11/17] nvme-rdma: Use CCR to recover controller that
 hits an error
To: "Mohamed Khalfella" <mkhalfella@purestorage.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261224041350.4091690-12-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-12-mkhalfella@purestorage.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 04:28:24 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] nvme-rdma: nvme_rdma_timeout() completes I/O during fencing if
  deleted
- [Medium] nvme: nvme_find_ctrl_ccr() skips lower-cntlid controllers in
  unsorted list
- [Medium] nvme: missing try_module_get() in nvme_find_ctrl_ccr() allows
  UAF on unload
- [Medium] nvme-rdma: fencing_work on nvme_wq stalls ccr_work under
  reclaim/load
- [Low] nvme: 32-bit overflow in nvme_fence_timeout_ms() and
  msecs_to_jiffies()
--

commit e18e4e4fd37845a3e819de1d0836fb08b7bbfcb0
Author: Mohamed Khalfella <mkhalfella@purestorage.com>

nvme-rdma: Use CCR to recover controller that hits an error

This commit transitions a live nvme-rdma controller to NVME_CTRL_FENCING on
error and runs nvme_fence_ctrl() from ctrl->fencing_work before starting
error recovery.  It also rearms timed-out requests while in
NVME_CTRL_FENCING and flushes fencing_work in nvme_rdma_stop_ctrl().

> diff --git a/drivers/nvme/host/rdma.c b/drivers/nvme/host/rdma.c
> index c45e45dec2878..66988c17755c4 100644
> --- a/drivers/nvme/host/rdma.c
> +++ b/drivers/nvme/host/rdma.c

[ ... ]

> @@ -1147,6 +1149,26 @@ static void nvme_rdma_reconnect_ctrl_work(struct w=
ork_struct *work)
>  	nvme_rdma_reconnect_or_remove(ctrl, ret);
>  }
> =20
> +static void nvme_rdma_fencing_work(struct work_struct *work)
> +{
> +	struct nvme_rdma_ctrl *rdma_ctrl =3D container_of(work,
> +			struct nvme_rdma_ctrl, fencing_work);
> +	struct nvme_ctrl *ctrl =3D &rdma_ctrl->ctrl;
> +	unsigned long rem;
> +
> +	/* Skip fencing if the controller has been deleted */
> +	if (nvme_ctrl_state(ctrl) !=3D NVME_CTRL_FENCING)
> +		return;
> +
> +	rem =3D nvme_fence_ctrl(ctrl);
> +	if (rem)
> +		dev_info(ctrl->device, "CCR failed, starting error recovery\n");
> +
> +	nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED);
> +	if (nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
> +		queue_work(nvme_reset_wq, &rdma_ctrl->err_work);
> +}

[Severity: Medium]
Can nvme_fence_ctrl() skip remaining live source controllers when CCR fails
on the first candidate?

nvme_init_subsystem() appends controllers to subsys->ctrls in connection
order via list_add_tail(), so the list is not sorted by cntlid.  However,
nvme_find_ctrl_ccr() breaks on the first live entry with
ctrl->cntlid >=3D min_cntlid, and nvme_fence_ctrl() advances
min_cntlid =3D sctrl->cntlid + 1 after a failed attempt.

If subsys->ctrls holds cntlid 10 followed by cntlid 5 and CCR fails on 10,
min_cntlid becomes 11 and the next lookup skips cntlid 5 instead of trying
it, causing CCR fencing to fail prematurely.  Selecting the candidate with
the smallest cntlid >=3D min_cntlid across the full list (or keeping
subsys->ctrls sorted) would avoid this.

[Severity: Medium]
Can nvme_put_ctrl_ccr() trigger a use-after-free in unloaded module memory
if the source controller belongs to another transport module?

nvme_find_ctrl_ccr() pins the source controller with nvme_get_ctrl() and
blk_get_queue(), but does not take a module reference with
try_module_get(ctrl->ops->module).  In a mixed-transport subsystem (for
example, nvme-rdma fencing via an nvme-tcp controller), unloading the
source transport module can complete while nvme_issue_wait_ccr() sleeps:

kworker (nvme-rdma)               rmmod nvme_tcp
nvme_rdma_fencing_work()
  nvme_fence_ctrl()
    nvme_find_ctrl_ccr()
      nvme_get_ctrl(sctrl)
    wait_for_completion_timeout()
                                  nvme_tcp_cleanup_module()
                                    nvme_delete_ctrl(sctrl)
                                    flush_workqueue(nvme_delete_wq)
                                      nvme_put_ctrl(sctrl)  /* ref > 0 */
                                  /* nvme_tcp.ko unloads */
    nvme_put_ctrl_ccr(sctrl)
      nvme_put_ctrl(sctrl)
        nvme_free_ctrl(sctrl)
          sctrl->ops->free_ctrl()  <-- use-after-free

Pinning ctrl->ops->module with try_module_get() in nvme_find_ctrl_ccr() and
releasing it in nvme_put_ctrl_ccr() would keep the transport module loaded
until fencing is done with sctrl.

[Severity: Low]
Can nvme_fence_timeout_ms() overflow 32-bit arithmetic or get truncated by
msecs_to_jiffies() for large keep_alive_tmo values?

nvmf_parse_options() allows keep_alive_tmo up to INT_MAX, stored in the
unsigned int ctrl->kato.  In drivers/nvme/host/nvme.h,
nvme_fence_timeout_ms() computes 3 * ctrl->kato * 1000 (or 2 * ctrl->kato
* 1000) in 32-bit unsigned int arithmetic before widening to unsigned long,
so large kato values wrap modulo 2^32 to a tiny timeout and abort fencing
prematurely.

Even without wrapping, nvme_fence_ctrl() passes the unsigned long timeout
to msecs_to_jiffies(), which truncates to unsigned int and returns
MAX_JIFFY_OFFSET whenever bit 31 is set, leaving an effectively infinite
fencing deadline.

[ ... ]

> @@ -1174,11 +1196,11 @@ static void nvme_rdma_error_recovery_work(struct =
work_struct *work)
> =20
>  static void nvme_rdma_error_recovery(struct nvme_rdma_ctrl *ctrl)
>  {
> -	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_RESETTING))
> +	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_FENCING))
>  		return;
> =20
> -	dev_warn(ctrl->ctrl.device, "starting error recovery\n");
> -	queue_work(nvme_reset_wq, &ctrl->err_work);
> +	dev_warn(ctrl->ctrl.device, "starting controller fencing\n");
> +	queue_work(nvme_wq, &ctrl->fencing_work);
>  }

[Severity: Medium]
Can queuing ctrl->fencing_work onto nvme_wq stall CCR completion under
memory reclaim or heavy load?

nvme_rdma_fencing_work() runs on nvme_wq and blocks in
nvme_issue_wait_ccr() waiting for ccr.complete, which is only completed by
nvme_ccr_work().  However, nvme_handle_aen_notice() queues sctrl->ccr_work
onto the same nvme_wq.

Because nvme_wq has WQ_MEM_RECLAIM, under memory pressure it falls back to
a single rescuer thread, so a running fencing_work blocks ccr_work until
wait_for_completion_timeout() expires (up to kato seconds per path) and
also starves ka_work and async_event_work on healthy controllers.  Queuing
fencing_work on a separate WQ_UNBOUND | WQ_MEM_RECLAIM workqueue avoids
this same-workqueue wait dependency.

[ ... ]

> @@ -1985,17 +2007,19 @@ static enum blk_eh_timer_return nvme_rdma_timeout=
(struct request *rq)
>  	struct nvme_rdma_ctrl *ctrl =3D queue->ctrl;
>  	struct nvme_command *cmd =3D req->req.cmd;
>  	int qid =3D nvme_rdma_queue_idx(queue);
> +	enum nvme_ctrl_state state;
> =20
>  	dev_warn(ctrl->ctrl.device,
>  		 "I/O tag %d (%04x) opcode %#x (%s) QID %d timeout\n",
>  		 rq->tag, nvme_cid(rq), cmd->common.opcode,
>  		 nvme_fabrics_opcode_str(qid, cmd), qid);
> =20
> -	if (nvme_ctrl_state(&ctrl->ctrl) !=3D NVME_CTRL_LIVE) {
> +	state =3D nvme_ctrl_state(&ctrl->ctrl);
> +	if (state !=3D NVME_CTRL_LIVE && state !=3D NVME_CTRL_FENCING) {
>  		/*
> -		 * If we are resetting, connecting or deleting we should
> -		 * complete immediately because we may block controller
> -		 * teardown or setup sequence
> +		 * If fencing has finished or we are resetting, connecting,
> +		 * or deleting we should complete immediately because we may
> +		 * block controller teardown or setup sequence
>  		 * - ctrl disable/shutdown fabrics requests
>  		 * - connect requests
>  		 * - initialization admin requests
> @@ -2011,7 +2035,9 @@ static enum blk_eh_timer_return nvme_rdma_timeout(s=
truct request *rq)
> =20
>  	/*
>  	 * LIVE state should trigger the normal error recovery which will
> -	 * handle completing this request.
> +	 * handle completing this request. In FENCING state the request must
> +	 * not be completed before fencing has finished, so just rearm the
> +	 * timer and let the error recovery pick it up.
>  	 */
>  	nvme_rdma_error_recovery(ctrl);
>  	return BLK_EH_RESET_TIMER;

[Severity: High]
Can nvme_rdma_timeout() complete an in-flight request before fencing
finishes if the controller is deleted concurrently?

nvme_change_ctrl_state() allows an immediate transition from
NVME_CTRL_FENCING to NVME_CTRL_DELETING (for instance during HCA removal in
nvme_rdma_remove_one() or an administrative disconnect).  While
nvme_rdma_stop_ctrl() then waits in flush_work(&ctrl->fencing_work),
nvme_rdma_timeout() sees NVME_CTRL_DELETING instead of NVME_CTRL_FENCING:

CPU0                              CPU1
nvme_rdma_fencing_work()
  nvme_fence_ctrl()
    /* waiting on CCR */
                                  nvme_delete_ctrl()
                                    nvme_change_ctrl_state(DELETING)
                                    nvme_rdma_stop_ctrl()
                                      flush_work(&ctrl->fencing_work)
<timeout work>
nvme_rdma_timeout(rq)
  state =3D=3D NVME_CTRL_DELETING
  nvme_rdma_complete_timed_out(rq)  <-- completes while unfenced

nvmf_complete_timed_out_request() completes rq with
NVME_SC_HOST_ABORTED_CMD, which nvme_decide_disposition() treats as a path
error and fails over immediately to another multipath controller.  Retrying
an in-flight write on another path before CCR completes can cause silent
data corruption.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224041350.4091=
690-1-mkhalfella@purestorage.com?part=3D11

