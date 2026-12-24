Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1209F606A680
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PvusbHrH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzoW8LlP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kEjSN4FFkCcDjzbHSzuB46RuBkZAu0/XzonPvktMoVM=; b=PvusbHrHVvvITU
	3W37ZuPY2ciY3ZqRE55NG2jB1WE81MH1tqxlLM8B+JufDfNWryb0lxs49PwcnmeBDLogM5RbL/WYA
	ToGB7QeUu3nlJJJWWAj+hbm5EZlIQXISWVeaZhPgnwI5TnKn0QgbTW+u0Ji0IUGJ9fEpDgzGZ/NTP
	Bos3ls7ebLVppS3SopX1cGgYWvD617ZAy6MXpCC+W/TnUsPxSnpg4MGEMNy0vp6589dGqRizCcbJj
	bp9tRjrq9qOOfvVujz6m1x9/j6/zfQtWjLbqVp7Eu/5e+SCr8Ay/EC7tdU+riegkUrUoIAWjPFkGz
	zNuWOxhalyrlKiZOlhWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaWm-0000000ETC0-2v1K;
	Thu, 24 Dec 2026 04:34:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaWk-0000000ETBL-3CQU
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:34:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 01EC46014B;
	Thu, 24 Dec 2026 04:34:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 919311F000D9;
	Thu, 24 Dec 2026 04:34:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798086845;
	bh=kEjSN4FFkCcDjzbHSzuB46RuBkZAu0/XzonPvktMoVM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lzoW8LlPUmqQVj2VXob9jr1Eik9OFfoDVE/9I4rQPgi5wwit6UdArhtbWbioLA5KY
	 2yI5dp6OUNX18QgF4IoY41IVj8umX71MCVEq/EnLBswKV9wRosJyaU3GfokURJF/1+
	 XsEU865evzZfE7q4Ls6V4H2TFJrY1Xf0eusDQ082mP3tV8TzfOJKW7sr3SyE4rIJZv
	 TQtt0cbFrsbMQxHHsnPdnzWoVbzTuo35PRoqJ6x9KmAao09DwbB9A3UGc+PL6XbwPH
	 q58n1KnvVSpsWIO/C8BvUBQRCgWrO54Oi8g5o6JpmBSbP8ClgWPajOd8pNapbdlWYd
	 gWPPPTMFD4BYg==
Message-ID: <sashiko-outbox-286866@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 10/17] nvme-tcp: Use CCR to recover controller that
 hits an error
To: "Mohamed Khalfella" <mkhalfella@purestorage.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261224041350.4091690-11-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-11-mkhalfella@purestorage.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 04:34:05 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] nvme-tcp: nvme_tcp_try_send() fails in-flight writes during
  NVME_CTRL_FENCING
- [High] nvme-tcp: two-step FENCED->RESETTING race in
  nvme_tcp_fencing_work()
- [Medium] nvme: nvme_find_ctrl_ccr() skips lower-cntlid controllers in
  unsorted list
- [Medium] nvme-tcp: delete during NVME_CTRL_FENCING skips err_work and
  stalls teardown
- [Medium] nvme: integer overflow and truncation in
  nvme_fence_timeout_ms()
- [Medium] nvme-tcp: uncancelled failfast_work UAF on delete racing with
  error recovery
- [Medium] nvme: missing module ref in nvme_find_ctrl_ccr() allows
  unload UAF
- [Medium] nvme-tcp: queueing fencing_work on nvme_wq can starve
  nvme_ccr_work()
--

commit e38331269160c09e9b455cd60155d213b395a384
Author: Mohamed Khalfella <mkhalfella@purestorage.com>

nvme-tcp: Use CCR to recover controller that hits an error

This commit updates NVMe-TCP error recovery to transition a live controller
to NVME_CTRL_FENCING and attempt Cross-Controller Reset (CCR) in
fencing_work before moving to NVME_CTRL_RESETTING.  It also rearms timed-out
requests during fencing and flushes fencing_work when stopping the
controller.

> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
> index 66adac8808172..3ae6bad7b49e2 100644
> --- a/drivers/nvme/host/tcp.c
> +++ b/drivers/nvme/host/tcp.c

[ ... ]

> @@ -672,11 +673,11 @@ static void nvme_tcp_init_recv_ctx(struct nvme_tcp_=
queue *queue)
> =20
>  static void nvme_tcp_error_recovery(struct nvme_ctrl *ctrl)
>  {
> -	if (!nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
> +	if (!nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCING))
>  		return;
> =20
> -	dev_warn(ctrl->device, "starting error recovery\n");
> -	queue_work(nvme_reset_wq, &to_tcp_ctrl(ctrl)->err_work);
> +	dev_warn(ctrl->device, "starting controller fencing\n");
> +	queue_work(nvme_wq, &to_tcp_ctrl(ctrl)->fencing_work);
>  }

[Severity: Medium]
Can queueing fencing_work on nvme_wq starve nvme_ccr_work() under memory
pressure?

nvme_tcp_fencing_work() sleeps in nvme_issue_wait_ccr() waiting on
ccr.complete, which is signaled by nvme_ccr_work() on the same nvme_wq
(WQ_MEM_RECLAIM) workqueue.  When memory reclaim stalls worker creation and
falls back to nvme_wq's single rescuer thread, blocking the rescuer in
fencing_work prevents nvme_ccr_work() from running until the timeout
expires and starves keep-alive work on healthy sibling controllers.

Queueing fencing_work (or ccr_work) on a separate WQ_MEM_RECLAIM workqueue
would avoid sharing a rescuer between waiter and waker.

[ ... ]

> @@ -3005,6 +3006,26 @@ static void nvme_tcp_reconnect_ctrl_work(struct wo=
rk_struct *work)
>  	nvme_tcp_reconnect_or_remove(ctrl, ret);
>  }
> =20
> +static void nvme_tcp_fencing_work(struct work_struct *work)
> +{
> +	struct nvme_tcp_ctrl *tcp_ctrl =3D container_of(work,
> +			struct nvme_tcp_ctrl, fencing_work);
> +	struct nvme_ctrl *ctrl =3D &tcp_ctrl->ctrl;
> +	unsigned long rem;
> +
> +	/* Skip fencing if the controller has been deleted */
> +	if (nvme_ctrl_state(ctrl) !=3D NVME_CTRL_FENCING)
> +		return;
> +
> +	rem =3D nvme_fence_ctrl(ctrl);

[Severity: Medium]
Will nvme_fence_ctrl() prematurely abandon CCR when sibling controllers are
not ordered by cntlid?

nvme_init_subsystem() appends controllers to subsys->ctrls in connection
order via list_add_tail(), but nvme_find_ctrl_ccr() breaks on the first
matching controller with ctrl->cntlid >=3D min_cntlid rather than selecting
the minimum eligible cntlid.  If CCR fails on a higher-cntlid controller
listed before a lower-cntlid sibling (for example cntlid 5 before cntlid 2),
advancing min_cntlid to sctrl->cntlid + 1 skips the untried lower-cntlid
controller and abandons CCR even though a healthy source path exists.

[Severity: Medium]
Could large keep_alive_tmo values overflow the fencing timeout calculations?

nvmf_parse_options() accepts any non-negative int for keep_alive_tmo, but
nvme_fence_timeout_ms() computes 3 * ctrl->kato * 1000 (or 2 * ctrl->kato *
1000) in 32-bit unsigned int arithmetic before widening to unsigned long,
which can wrap to a tiny timeout and abort fencing early.

In addition, nvme_fence_ctrl() passes that unsigned long to
msecs_to_jiffies(unsigned int), truncating upper bits and mapping values
with bit 31 set to MAX_JIFFY_OFFSET, and secs_to_jiffies(ictrl->kato) in
nvme_issue_wait_ccr() overflows 32-bit unsigned int when
kato > UINT_MAX / HZ.

[Severity: Medium]
Is there a use-after-free if a cross-transport source controller's module
is unloaded during CCR?

nvme_find_ctrl_ccr() pins sctrl with blk_get_queue() and nvme_get_ctrl()
without taking a module reference via try_module_get(ctrl->ops->module):

CPU0                                CPU1
nvme_tcp_fencing_work()
  nvme_find_ctrl_ccr()
    nvme_get_ctrl(sctrl)
  nvme_issue_wait_ccr()
    wait_for_completion_timeout()
                                    rmmod nvme_rdma
                                      nvme_rdma_cleanup_module()
                                        nvme_delete_ctrl(sctrl)
                                        flush_workqueue(nvme_delete_wq)
                                      module memory freed
  nvme_put_ctrl_ccr(sctrl)
    nvme_put_ctrl(sctrl)
      nvme_free_ctrl(sctrl)
        ctrl->ops->free_ctrl(sctrl)  <-- use-after-free

Taking a module reference in nvme_find_ctrl_ccr() and releasing it in
nvme_put_ctrl_ccr() would keep the source transport module pinned while CCR
is in flight.

> +	if (rem)
> +		dev_info(ctrl->device, "CCR failed, starting error recovery\n");
> +
> +	nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED);
> +	if (nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
> +		queue_work(nvme_reset_wq, &tcp_ctrl->err_work);
> +}

[Severity: High]
Can another caller steal the NVME_CTRL_FENCED to NVME_CTRL_RESETTING
transition between these two nvme_change_ctrl_state() calls and prevent
err_work from being queued?

nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED) wakes ctrl->state_wq and
drops ctrl->lock, allowing a waiter such as nvmf_subsystem_reset() to claim
NVME_CTRL_RESETTING first:

CPU0                                CPU1
                                    nvmf_subsystem_reset()
                                      nvme_wait_reset(ctrl)
                                        wait on ctrl->state_wq
nvme_tcp_fencing_work()
  nvme_change_ctrl_state(FENCED)
    wake_up_all(&ctrl->state_wq)
                                        nvme_change_ctrl_state(RESETTING)
                                        reg_write32(NSSR) fails
                                        returns without scheduling reset
  nvme_change_ctrl_state(RESETTING)
    returns false; err_work skipped  <-- ctrl stuck in RESETTING

An arriving NVME_AER_NOTICE_FW_ACT_STARTING AEN or a concurrent
nvme_reset_ctrl() can hit the same gap, either bouncing the fenced
controller straight back to NVME_CTRL_LIVE in nvme_fw_act_work() or running
nvme_reset_ctrl_work() on the broken socket instead of err_work.

[ ... ]

> @@ -3045,6 +3066,7 @@ static void nvme_tcp_teardown_ctrl(struct nvme_ctrl=
 *ctrl, bool shutdown)
>  static void nvme_tcp_delete_ctrl(struct nvme_ctrl *ctrl)
>  {
>  	nvme_tcp_teardown_ctrl(ctrl, true);
> +	cancel_work_sync(&to_tcp_ctrl(ctrl)->fencing_work);
>  }

[Severity: Medium]
Does deleting a controller while nvme_tcp_error_recovery() is running leave
ctrl->failfast_work armed after the controller is freed?

nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCING) calls
nvme_start_failfast_work() after dropping ctrl->lock, so a concurrent
delete can pass nvme_stop_failfast_work() in the same preemption window
that cancel_work_sync(&fencing_work) handles:

CPU0                                CPU1
nvme_tcp_io_work()
  nvme_tcp_error_recovery()
    nvme_change_ctrl_state(FENCING)
      spin_unlock(&ctrl->lock)
                                    nvme_delete_ctrl()
                                      nvme_change_ctrl_state(DELETING)
                                      nvme_stop_ctrl()
                                        nvme_stop_failfast_work()
      nvme_start_failfast_work()
    queue_work(&fencing_work)
                                      nvme_tcp_delete_ctrl()
                                        nvme_tcp_teardown_ctrl()
                                        cancel_work_sync(&fencing_work)
                                      nvme_uninit_ctrl()
                                        nvme_put_ctrl() -> kfree(ctrl)
                                    failfast_work fires  <-- use-after-free

Cancelling ctrl->failfast_work here (or in nvme_uninit_ctrl()) after
teardown drains error-recovery callers would prevent the use-after-free.

[ ... ]

> @@ -3080,6 +3102,7 @@ static void nvme_reset_ctrl_work(struct work_struct=
 *work)
> =20
>  static void nvme_tcp_stop_ctrl(struct nvme_ctrl *ctrl)
>  {
> +	flush_work(&to_tcp_ctrl(ctrl)->fencing_work);
>  	flush_work(&to_tcp_ctrl(ctrl)->err_work);
>  	cancel_delayed_work_sync(&to_tcp_ctrl(ctrl)->connect_work);
>  }

[Severity: Medium]
Will deleting a controller during NVME_CTRL_FENCING skip err_work and stall
teardown until request timeouts expire?

When nvme_delete_ctrl() transitions the controller from NVME_CTRL_FENCING
to NVME_CTRL_DELETING, nvme_tcp_fencing_work() either returns early or
fails nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING), so err_work is
never queued.  nvme_tcp_stop_ctrl() then returns with dead TCP queues still
marked NVME_TCP_Q_LIVE and in-flight requests uncancelled.

nvme_do_delete_ctrl() next blocks in nvme_remove_namespaces() waiting for
stuck I/O to time out (up to io_timeout), and nvme_tcp_teardown_ctrl() ->
nvme_disable_ctrl() submits a synchronous Property Set on the dead admin
socket (up to admin_timeout).

[ ... ]

> @@ -3182,17 +3205,19 @@ static enum blk_eh_timer_return nvme_tcp_timeout(=
struct request *rq)
>  	struct nvme_tcp_cmd_pdu *pdu =3D nvme_tcp_req_cmd_pdu(req);
>  	struct nvme_command *cmd =3D &pdu->cmd;
>  	int qid =3D nvme_tcp_queue_id(req->queue);
> +	enum nvme_ctrl_state state;
> =20
>  	dev_warn(ctrl->device,
>  		 "I/O tag %d (%04x) type %d opcode %#x (%s) QID %d timeout\n",
>  		 rq->tag, nvme_cid(rq), pdu->hdr.type, cmd->common.opcode,
>  		 nvme_fabrics_opcode_str(qid, cmd), qid);
> =20
> -	if (nvme_ctrl_state(ctrl) !=3D NVME_CTRL_LIVE) {
> +	state =3D nvme_ctrl_state(ctrl);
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
> @@ -3208,7 +3233,9 @@ static enum blk_eh_timer_return nvme_tcp_timeout(st=
ruct request *rq)
> =20
>  	/*
>  	 * LIVE state should trigger the normal error recovery which will
> -	 * handle completing this request.
> +	 * handle completing this request. In FENCING state the request must
> +	 * not be completed before fencing has finished, so just rearm the
> +	 * timer and let the error recovery pick it up.
>  	 */
>  	nvme_tcp_error_recovery(ctrl);
>  	return BLK_EH_RESET_TIMER;

[Severity: High]
Does nvme_tcp_try_send() still complete in-flight write requests during
NVME_CTRL_FENCING before CCR finishes?

Because TCP queues remain active until err_work tears them down, a send
error in nvme_tcp_try_send() triggers fencing and immediately fails the
request with NVME_SC_HOST_PATH_ERROR:

drivers/nvme/host/tcp.c:nvme_tcp_try_send() {
	...
	if ((req->offset || req->state !=3D NVME_TCP_SEND_CMD_PDU) &&
	    !(READ_ONCE(queue->sock->sk->sk_shutdown) & SEND_SHUTDOWN)) {
		WRITE_ONCE(queue->wr_enabled, false);
		nvme_tcp_error_recovery(&queue->ctrl->ctrl);
	}
	nvme_tcp_fail_request(queue->request);
	nvme_tcp_done_send_req(queue);
	...
}

The same happens in the !queue->wr_enabled branch earlier in
nvme_tcp_try_send().  For a multi-PDU or multi-R2T write whose command and
earlier H2CData PDUs already reached the target, nvme_decide_disposition()
immediately fails the request over to another path before CCR completes,
violating the fencing invariant and risking data corruption.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224041350.4091=
690-1-mkhalfella@purestorage.com?part=3D10

