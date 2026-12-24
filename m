Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E709606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f38uGAMv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+zhXreM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FW5ZnTDGIj5BKN89iVLfapv0z4F6BlQQ4+cWyXbzalk=; b=f38uGAMvCEXQVr
	pt3Fbuu8G2wnbCAAIml3/olUjD+G9QqjtEp2F+joVLRP2B/SAmsIcfLH48v4YPrRoPtsgr0VxRJdd
	Fd78M56NcNYBAq0igKV2uL98ClGIBzuEyb54ZN+6ASf/GDtj1ZMZ2QH20qiEVum4k4whme7Whr23B
	5q3N8MQIzDIOoLvkiEc8n9qxsVtKYbKToshqBCNwXpi/SdX0+GofCnL2B4zthtSN8BL24NKbYy6wk
	+wiErFuIH0BcP/qLzS23fetnAOKvc54PEWtyzkHJTitL7CgmmXkcloXOO4K7cO/wCqr4SU577ODbj
	26hFRlWSZh+g/Y3Qu12g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgag5-0000000EURy-1jYF;
	Thu, 24 Dec 2026 04:43:45 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgag3-0000000EURq-45si
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:43:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B00E241191;
	Thu, 24 Dec 2026 04:43:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 770341F000D9;
	Thu, 24 Dec 2026 04:43:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798087423;
	bh=FW5ZnTDGIj5BKN89iVLfapv0z4F6BlQQ4+cWyXbzalk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n+zhXreMCvOTy9fkEDGZBArixBNUdUCBrCXRCBhFbrL82NVIm2nlR1prz7DsqaYbF
	 m+oHkl6FAkCeTh0zX2r/arN+Tl5pzI1CWjOZUDfEZKFQ5ib35x0ubj+7B7mGp7smv3
	 kYYG0DblZgCLa/E9dACVwMjNoJgIedMPXXBEgYVXFOU2L7LqS4edcLPf62Eef4A6Q6
	 JkFuOE0C5cP8npctQ8UWSp6XmAn6z8q27VUSw+duK01uvmI7bVYIxiTZpEbtbNhG+V
	 64l6qWoEX+oE47q6RseWDqJURuCOj+2Fd2tEWBTrtvaSOQSle8UQWZUiZiy8trWttA
	 sokoT/38uw8eQ==
Message-ID: <sashiko-outbox-286874@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 13/17] nvme-fc: perform error recovery directly from
 ioerr_work
To: "Mohamed Khalfella" <mkhalfella@purestorage.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261224041350.4091690-14-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-14-mkhalfella@purestorage.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 04:43:43 +0000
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

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] nvme-fc: missing nvme_auth_stop() in nvme_fc_ctrl_ioerr_work()
- [High] nvme-fc: connect_work can re-arm anatt_timer after
  nvme_mpath_stop()
- [Medium] nvme-fc: commit message contradicts diff and sibling error
  recovery
- [Medium] nvme-fc: nvme_fc_ctrl_ioerr_work() queues connect_work
  without state check
- [Medium] nvme-fc: Disconnect Association LS ignored during CONNECTING
  state
- [Medium] nvme-fc: UAF from unlocked queue_work() in
  nvme_fc_start_ioerr_recovery()
- [Medium] nvme-fc: missing nvme_mpath_stop() in ioerr_work races ANA
  log buffer free
- [Medium] nvme-fc: flush_work() on ioerr_work from reset_work on same
  nvme_reset_wq
- [Low] nvme-fc: splitting ioerr_work recovery from parent commit breaks
  bisect
--

commit 5c66085439eb97c806927c26c7625fd4fc5bb48f
Author: Mohamed Khalfella <mkhalfella@purestorage.com>

nvme-fc: perform error recovery directly from ioerr_work

This commit performs error recovery directly inside nvme_fc_ctrl_ioerr_work=
()
instead of calling nvme_fc_error_recovery(), and adds nvme_fc_stop_ctrl() to
flush ioerr_work and cancel connect_work during controller stop.

> Now that nvme_fc_start_ioerr_recovery() moves the controller to
> RESETTING before queueing ioerr_work, the nvme_reset_ctrl() call in
> nvme_fc_error_recovery() fails with -EBUSY and no recovery runs.

[ ... ]

> The work is only ever queued right after a successful transition to
> RESETTING, so when it runs it owns the controller: a reset or a
> firmware activation holding RESETTING cannot be in progress at the
> same time, and the work does not need to re-check the state.
>
> The reset used to run in reset_work, which nvme_do_delete_ctrl()
> flushes before it tears the controller down. ioerr_work is not covered
> by that, so add a ->stop_ctrl that flushes ioerr_work and then cancels
> connect_work, as rdma and tcp do. nvme_stop_ctrl() runs before the
> namespaces are removed, so a delete waits for the recovery to finish,
> and a reconnect queued by it cannot run on a controller that is being
> torn down. ioerr_work does not call nvme_stop_ctrl() itself, as that
> would now make it flush itself; like the rdma and tcp error recovery
> work it only stops the keep-alive and the AEN work.

[Severity: Medium]
Are these descriptions in the commit message accurate?

Both nvme_rdma_error_recovery_work() and nvme_tcp_error_recovery_work()
also call nvme_auth_stop() (and tcp revokes TLS keys when needed), rather
than only stopping keep-alive and AEN work.  Relying on that premise here
leads nvme_fc_ctrl_ioerr_work() to omit nvme_auth_stop(&ctrl->ctrl).

In the removed nvme_fc_error_recovery(), the guard checking
state !=3D NVME_CTRL_LIVE returned before nvme_reset_ctrl() was ever called,
so nvme_reset_ctrl() did not fail with -EBUSY.

At this commit, nvme_fc_init_ctrl() also exposes ctrl on rport->ctrl_list
while in NVME_CTRL_NEW before transitioning to NVME_CTRL_CONNECTING, and
nvme_change_ctrl_state() allows NEW -> RESETTING -> CONNECTING, so
nvme_fc_unregister_remoteport() can queue ioerr_work concurrently with the
initial connect.  Later commit "nvme-fc: Use CCR to recover controller that
hits an error" closes that NEW transition by moving to NVME_CTRL_FENCING.

> diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> index 2f2bd6371b3c8..002a0f8d46a68 100644
> --- a/drivers/nvme/host/fc.c
> +++ b/drivers/nvme/host/fc.c

[ ... ]

> @@ -1878,7 +1879,24 @@ nvme_fc_ctrl_ioerr_work(struct work_struct *work)
>  	struct nvme_fc_ctrl *ctrl =3D
>  			container_of(work, struct nvme_fc_ctrl, ioerr_work);
> =20
> -	nvme_fc_error_recovery(ctrl, "transport detected io error");
> +	nvme_stop_keep_alive(&ctrl->ctrl);
> +	flush_work(&ctrl->ctrl.async_event_work);
> +
> +	/* will block while waiting for io to terminate */
> +	nvme_fc_delete_association(ctrl);

[Severity: Low]
Does splitting this change from commit "nvme-fc: start error recovery
instead of aborting timed out IOs" break git bisect?

That preceding commit moves the controller to NVME_CTRL_RESETTING before
queueing ioerr_work while leaving ioerr_work calling
nvme_fc_error_recovery(), which returns immediately when not LIVE and
leaves NVMe-FC controllers wedged in RESETTING on any error.  Combining the
two patches or reordering them would keep error recovery working across
every commit.

[Severity: High]
Does omitting nvme_auth_stop(&ctrl->ctrl) here let DH-HMAC-CHAP
re-authentication race with reconnect authentication?

Previously, error recovery ran nvme_reset_ctrl() -> nvme_stop_ctrl() ->
nvme_auth_stop().  If nvme_ctrl_auth_work() passes its NVME_CTRL_LIVE check
before error recovery starts, it continues running on nvme_wq concurrently
with connect_work -> nvme_fc_create_association() ->
nvmf_connect_admin_queue() / nvmf_connect_io_queue().

Both paths access ctrl->dhchap_ctxs[] unlocked and call
nvme_auth_reset_dhchap(), causing use-after-free, double free, or NULL
pointer dereference on chap->buf and key buffers, or clearing chap->error
before nvme_auth_wait() reads it.  Calling nvme_auth_stop(&ctrl->ctrl)
after nvme_fc_delete_association(ctrl), as rdma and tcp do, would prevent
this race.

[Severity: Medium]
Can omitting nvme_mpath_stop(&ctrl->ctrl) here cause a use-after-free on
ctrl->ana_log_buf during reconnect?

Previously, error recovery called nvme_stop_ctrl() -> nvme_mpath_stop() to
stop ctrl->ana_work before reconnecting.  Without it, a queued
nvme_ana_work() that passed its NVME_CTRL_LIVE check before recovery starts
can run nvme_read_ana_log() concurrently with reconnect's
nvme_mpath_init_identify().

If nvme_mpath_init_identify() takes its out_uninit path (for instance when
nvme_read_ana_log() fails on reconnect with
ana_log_size <=3D ctrl->ana_log_size), nvme_mpath_uninit() frees and nulls
ctrl->ana_log_buf without stopping ana_work or holding ctrl->ana_lock,
leaving nvme_ana_work() to use a freed or NULL buffer.

> +	/* Do not reconnect if controller is being deleted */
> +	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_CONNECTING)) {
> +		dev_err(ctrl->ctrl.device,
> +			"NVME-FC{%d}: error_recovery: Couldn't change state "
> +			"to CONNECTING\n", ctrl->cnum);
> +		return;
> +	}
> +
> +	if (ctrl->rport->remoteport.port_state =3D=3D FC_OBJSTATE_ONLINE)
> +		queue_delayed_work(nvme_wq, &ctrl->connect_work, 0);
> +	else
> +		nvme_fc_reconnect_or_delete(ctrl, -ENOTCONN);

[Severity: Medium]
Can queueing connect_work here without re-checking that the controller is
still in NVME_CTRL_CONNECTING start association creation on a deleting or
re-tearing-down controller?

If nvme_delete_ctrl() moves CONNECTING -> DELETING between
nvme_change_ctrl_state() and queue_delayed_work(), nvme_fc_stop_ctrl()
blocks in flush_work(&ioerr_work) while ioerr_work queues delay-0
connect_work.  nvme_fc_connect_ctrl_work() -> nvme_fc_create_association()
does not check CONNECTING at entry and can run on a DELETING controller
before cancel_delayed_work_sync(&connect_work) runs, leaking hardware I/O
queues on the out_term_aen_ops failure path.

Similarly, if nvme_fc_resume_controller() moves the controller to LIVE and
a subsequent error starts teardown while ioerr_work is preempted before
queueing connect_work, nvme_fc_create_association() can run concurrently
with nvme_fc_delete_association() and corrupt ctrl->queues[] and
ctrl->association_id.

[ ... ]

> @@ -2418,6 +2436,13 @@ nvme_fc_ctrl_get(struct nvme_fc_ctrl *ctrl)
>  	return kref_get_unless_zero(&ctrl->ref);
>  }
> =20
> +static void
> +nvme_fc_stop_ctrl(struct nvme_ctrl *nctrl)
> +{
> +	flush_work(&to_fc_ctrl(nctrl)->ioerr_work);
> +	cancel_delayed_work_sync(&to_fc_ctrl(nctrl)->connect_work);
> +}

[Severity: High]
Can connect_work re-arm ctrl->anatt_timer after nvme_mpath_stop() has
already run during controller deletion, causing a use-after-free when the
timer fires?

nvme_stop_ctrl() calls nvme_mpath_stop() before ctrl->ops->stop_ctrl():

CPU0 (delete_work)                CPU1 (nvme_reset_wq / nvme_wq)
nvme_do_delete_ctrl()
  nvme_stop_ctrl()
    nvme_mpath_stop()
      timer_delete_sync(&anatt_timer)
    nvme_fc_stop_ctrl()
      flush_work(&ioerr_work)
                                  nvme_fc_ctrl_ioerr_work()
                                    queue_delayed_work(&connect_work, 0)
                                  nvme_fc_connect_ctrl_work()
                                    nvme_fc_create_association()
                                      ... -> nvme_read_ana_log()
                                        mod_timer(&anatt_timer, ...)
      cancel_delayed_work_sync(...)
  nvme_uninit_ctrl()
    ... -> nvme_mpath_uninit()
    kfree(ctrl)                   <-- freed with anatt_timer armed

When an ANA group is in NVME_ANA_CHANGE, nvme_read_ana_log() re-arms
ctrl->anatt_timer.  nvme_fc_create_association() then fails the transition
to LIVE without calling nvme_mpath_stop(), and nvme_mpath_uninit() does not
delete anatt_timer, so nvme_anatt_timeout() dereferences freed memory.

[Severity: Medium]
Can nvme_fc_ctrl_ioerr_work() run after ctrl is freed because
nvme_fc_start_ioerr_recovery() queues ioerr_work without holding a
reference or synchronizing with nvme_fc_stop_ctrl()?

nvme_fc_start_ioerr_recovery() releases ctrl->ctrl.lock after moving to
RESETTING, logs via dev_warn(), and then calls queue_work() without holding
a ctrl->ref for ioerr_work:

CPU0 (lsrcv_work)               CPU1 (delete_work)
nvme_fc_ls_disconnect_assoc()
  nvme_fc_start_ioerr_recovery()
    nvme_change_ctrl_state(...)
    dev_warn(...)
                                nvme_delete_ctrl() (RESETTING -> DELETING)
                                nvme_do_delete_ctrl()
                                  nvme_fc_stop_ctrl()
                                    flush_work(&ioerr_work)
                                  nvme_fc_delete_ctrl()
                                    cancel_work_sync(&ioerr_work)
                                  nvme_uninit_ctrl() -> nvme_put_ctrl()
    queue_work(nvme_reset_wq,
               &ioerr_work)
  nvme_fc_ctrl_put(ctrl)
    kfree(ctrl)
                                <nvme_reset_wq>
                                nvme_fc_ctrl_ioerr_work()  <-- use-after-fr=
ee

Because ioerr_work is not queued yet when flush_work() and
cancel_work_sync() run, both return immediately and ctrl can be freed as
soon as nvme_fc_ls_disconnect_assoc() drops its transient reference.

[Severity: Medium]
Does calling flush_work(&to_fc_ctrl(nctrl)->ioerr_work) here trigger a
lockdep recursive-locking warning when invoked from nvme_fc_reset_ctrl_work=
()
on nvme_reset_wq?

Both ioerr_work and reset_work run on nvme_reset_wq, which is allocated
with WQ_MEM_RECLAIM:

Worker 1 (nvme_reset_wq)          Worker 2 (nvme_reset_wq)
process_one_work(ioerr_work)
  nvme_fc_ctrl_ioerr_work()
    nvme_change_ctrl_state(CONNECTING)
    queue_delayed_work(&connect_work)
  (connect_work -> LIVE, reset queued)
                                  process_one_work(reset_work)
                                    lock_map_acquire(nvme_reset_wq)
                                    nvme_fc_reset_ctrl_work()
                                      nvme_stop_ctrl()
                                        nvme_fc_stop_ctrl()
                                          flush_work(&ioerr_work)
                                            touch_wq_lockdep_map(...)
                                              <-- recursive lockdep warning
  hash_del(&worker->hentry)

If the controller reconnects to LIVE and starts a reset before Worker 1
leaves pool->busy_hash in process_one_work(), start_flush_work() sees
Worker 1 active on nvme_reset_wq and re-acquires nvme_reset_wq->lockdep_map
while Worker 2 already holds it.

[ ... ]

> @@ -2526,39 +2551,6 @@ __nvme_fc_abort_outstanding_ios(struct nvme_fc_ctr=
l *ctrl, bool start_queues)
>  		nvme_unquiesce_admin_queue(&ctrl->ctrl);
>  }
> =20
> -static void
> -nvme_fc_error_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg)
> -{
> -	enum nvme_ctrl_state state =3D nvme_ctrl_state(&ctrl->ctrl);
> -
> -	/*
> -	 * if an error (io timeout, etc) while (re)connecting, the remote
> -	 * port requested terminating of the association (disconnect_ls)
> -	 * or an error (timeout or abort) occurred on an io while creating
> -	 * the controller.  Abort any ios on the association and let the
> -	 * create_association error path resolve things.
> -	 */
> -	if (state =3D=3D NVME_CTRL_CONNECTING) {
> -		__nvme_fc_abort_outstanding_ios(ctrl, true);
> -		dev_warn(ctrl->ctrl.device,
> -			"NVME-FC{%d}: transport error during (re)connect\n",
> -			ctrl->cnum);
> -		return;
> -	}

[Severity: Medium]
Does removing this NVME_CTRL_CONNECTING handling leave a Disconnect
Association LS unanswered when it arrives during association setup?

nvme_fc_ls_disconnect_assoc() saves lsop in ctrl->rcv_disconn, calls
nvme_fc_start_ioerr_recovery() (which is a no-op in NVME_CTRL_CONNECTING),
and returns false without setting ASSOC_FAILED.  In-flight connect commands
are no longer aborted, stalling until timeout.

If the Disconnect LS arrives after the last connect command completes
before CONNECTING -> LIVE, nvme_fc_create_association() only checks
ASSOC_FAILED and not ctrl->rcv_disconn, moving a target-disconnected
association to LIVE while pinning the LLDD receive exchange and DMA mapping
indefinitely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224041350.4091=
690-1-mkhalfella@purestorage.com?part=3D13

