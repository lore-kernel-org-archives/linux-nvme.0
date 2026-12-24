Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FFB606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CZdYa1C1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZ/4EfB8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9bH4EiS2YzpZjDR1+9vv8/WHbX862l6kBD603eyg9Ic=; b=CZdYa1C1CYV9D1
	Xn3lrwwZZ/FCfivnmYGCzAEfPlHUPvIxIsJk6aBwtipUpR5GVk1rDGfCkVQ5qG1DTXAsWEWqANUEb
	Q2whE0UOwJm5iJKhDTy/2bMOlpggGSFYwzsXa/GY10xB+w2IjOzk9cVCrBkV7AcOeBDzFnoeAIevJ
	pYZTx2D1wxq/meIiTrWAzFS7tJNKpAiGmM2G6Kir9V/ZhnKC1TpHIDXXL0zKlcqPM0WTjcG5Lx6WC
	TbEN1u9+C204Fh9yLD29bAmtUJbmWIWqWS5AoujuJ/8hpgLTx1wuKysbNIposNrPR2dqBVR6Iczhp
	cOwU3smyzZEKbHd2NVMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgadT-0000000EU7s-44cZ;
	Thu, 24 Dec 2026 04:41:03 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgadS-0000000EU7P-3YMn
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:41:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 99DC4404B7;
	Thu, 24 Dec 2026 04:41:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 686901F000D9;
	Thu, 24 Dec 2026 04:41:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798087262;
	bh=9bH4EiS2YzpZjDR1+9vv8/WHbX862l6kBD603eyg9Ic=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CZ/4EfB8S2F+onKAjiYpurMDeiwhciqqDfFYy/kVKgP4mrFGemv391KB+EyoMbRUn
	 2Zrh6M92uLEYsQL+8w5dlua27u+tvi2GXLEe0LFqjXDeKsVbbg5/zJ7VlLsEm8ccsf
	 JdDQJf8eelUxyeYIWH8quuHdVS7o99iANJAlv1STMOV2DRK52Wu51kGQNHbUricxyg
	 IGVbzdnn9276GlJJ478GUFNnIH69XM2BRAqvwgTEh7KCihJJ19j8JCPJWijwGRL11v
	 tRlVZ4CiQQDtn8CIVCQwLXpAw1Bl3AIVuNqEmr9LO11IFR2RLEDDvdcniRmDicpGEE
	 TJZI2uBKcByDQ==
Message-ID: <sashiko-outbox-286870@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 14/17] nvme-fc: Use CCR to recover controller that
 hits an error
To: "Mohamed Khalfella" <mkhalfella@purestorage.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261224041350.4091690-15-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-15-mkhalfella@purestorage.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 04:41:02 +0000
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
- [Medium] nvme-fc: nvme_fc_fencing_work() runs CCR on already-deleting
  controller
- [Medium] nvme-fc: race between fencing_work and deletion causes tagset
  and ctrl UAF
- [Medium] nvme-fc: nvmf_subsystem_reset() wedges controller in
  RESETTING after fence
- [Medium] nvme-fc: flush_work() on ioerr_work from reset_work recurses
  on nvme_reset_wq
- [Medium] nvme-fc: queueing nvme_fc_fencing_work() on nvme_wq risks CCR
  stall
- [Medium] nvme-fc: missing fencing_work cancellation in
  nvme_fc_init_ctrl() error path
--

commit 66e630043a37a6424c5e697ad53a509bd878df35
Author: Mohamed Khalfella <mkhalfella@purestorage.com>

nvme-fc: Use CCR to recover controller that hits an error

This commit switches nvme-fc error recovery to move a live controller to
NVME_CTRL_FENCING and run ctrl->fencing_work to tear down the association
and attempt Cross-Controller Reset (CCR) before transitioning to
NVME_CTRL_RESETTING.

> diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> index 002a0f8d46a68..dba0dbb062c9d 100644
> --- a/drivers/nvme/host/fc.c
> +++ b/drivers/nvme/host/fc.c

[ ... ]

> @@ -1873,6 +1874,33 @@ __nvme_fc_fcpop_chk_teardowns(struct nvme_fc_ctrl =
*ctrl,
>  	}
>  }
> =20
> +static void nvme_fc_fencing_work(struct work_struct *work)
> +{
> +	struct nvme_fc_ctrl *fc_ctrl =3D
> +			container_of(work, struct nvme_fc_ctrl, fencing_work);
> +	struct nvme_ctrl *ctrl =3D &fc_ctrl->ctrl;
> +	unsigned long rem;
> +
> +	/*
> +	 * Tear down the association before fencing starts. Fencing can take
> +	 * a long time and the LLDD can't finish unregistering the
> +	 * remoteport/localport until all associations on it are gone.
> +	 * Inflight requests are held and only completed once fencing has
> +	 * finished.
> +	 */
> +	nvme_stop_keep_alive(ctrl);
> +	cancel_work_sync(&ctrl->async_event_work);
> +	nvme_fc_delete_association(fc_ctrl);
> +
> +	rem =3D nvme_fence_ctrl(ctrl);

[Severity: Medium]
Can nvme_fc_fencing_work() run CCR on a controller that is already being
deleted?

nvme_change_ctrl_state() allows NVME_CTRL_FENCING -> NVME_CTRL_DELETING, so
a concurrent nvme_delete_ctrl() can transition the controller before or
while nvme_fc_fencing_work() is blocked in nvme_fc_delete_association().
Unlike nvme_tcp_fencing_work() and nvme_rdma_fencing_work(), this function
does not check whether nvme_ctrl_state(ctrl) is still NVME_CTRL_FENCING
before calling nvme_fence_ctrl(), which stalls controller deletion in
nvme_fc_stop_ctrl() -> flush_work(&fencing_work) for up to
nvme_fence_timeout_ms().

> +	if (rem)
> +		dev_info(ctrl->device, "CCR failed, starting error recovery\n");
> +
> +	nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED);
> +	if (nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
> +		queue_work(nvme_reset_wq, &fc_ctrl->ioerr_work);
> +}

[Severity: Medium]
Can a concurrent nvmf_subsystem_reset() wedge the controller in
NVME_CTRL_RESETTING here?

nvme_fc_delete_association() has already torn down queue 0 and cleared
NVME_FC_Q_LIVE before NVME_CTRL_FENCED wakes ctrl->state_wq:

CPU0 (nvme_fc_fencing_work)       CPU1 (nvmf_subsystem_reset)
nvme_fc_delete_association()
  nvme_fc_free_queue(&queues[0])
                                  nvme_wait_reset()
nvme_change_ctrl_state(FENCED)
  wake_up_all(&ctrl->state_wq)
                                  nvme_change_ctrl_state(RESETTING)
nvme_change_ctrl_state(RESETTING)
  /* fails, skips ioerr_work */
                                  reg_write32(NVME_REG_NSSR)
                                    /* fails on dead admin queue */
                                  return ret;  <-- stuck in RESETTING

Because nvmf_subsystem_reset() returns on the reg_write32() error without
calling nvme_try_sched_reset(), neither ioerr_work nor reset_work is
scheduled, leaving the controller stuck in NVME_CTRL_RESETTING until
manually deleted.

[ ... ]

> @@ -1918,16 +1946,19 @@ char *nvme_fc_io_getuuid(struct nvmefc_fcp_req *r=
eq)
>  EXPORT_SYMBOL_GPL(nvme_fc_io_getuuid);
> =20
>  /*
> - * Start recovery only if this caller can claim it with a state change.
> + * Start recovery only if this caller can claim it by moving the control=
ler
> + * from LIVE to FENCING.
>   */
>  static void
>  nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg)
>  {
> -	if (nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_RESETTING)) {
> -		dev_warn(ctrl->ctrl.device, "NVME-FC{%d}: starting error recovery %s\n=
",
> -			 ctrl->cnum, errmsg);
> -		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
> -	}
> +	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_FENCING))
> +		return;
> +
> +	dev_warn(ctrl->ctrl.device,
> +		 "NVME-FC{%d}: starting controller fencing %s\n",
> +		 ctrl->cnum, errmsg);
> +	queue_work(nvme_wq, &ctrl->fencing_work);
>  }

[Severity: Medium]
Can queueing fencing_work on nvme_wq starve CCR completions and other
controller work?

nvme_fc_fencing_work() sleeps in nvme_fence_ctrl() -> nvme_issue_wait_ccr()
waiting for ccr.complete, which is only signaled by nvme_ccr_work() queued
on the same nvme_wq by nvme_handle_aen_notice().  Under memory pressure
when nvme_wq falls back to its single WQ_MEM_RECLAIM rescuer, or when
nvme_wq is saturated during a fabric outage, fencing_work blocks the worker
needed to run ccr_work, causing CCR to time out while stalling ka_work,
ana_work, and connect_work for healthy controllers.  Queueing fencing_work
on a dedicated workqueue would avoid this dependency.

[ ... ]

> @@ -2439,6 +2470,7 @@ nvme_fc_ctrl_get(struct nvme_fc_ctrl *ctrl)
>  static void
>  nvme_fc_stop_ctrl(struct nvme_ctrl *nctrl)
>  {
> +	flush_work(&to_fc_ctrl(nctrl)->fencing_work);

[Severity: Medium]
Can fencing_work race with controller deletion and cause a use-after-free
on ctrl or its tagsets?

nvme_fc_start_ioerr_recovery() releases ctrl->ctrl.lock after moving to
NVME_CTRL_FENCING, calls dev_warn(), and then calls queue_work() without
pinning ctrl.  Unlike nvme_tcp_delete_ctrl() and nvme_rdma_delete_ctrl(),
nvme_fc_delete_ctrl() cancels ioerr_work but never cancels or disables
fencing_work:

CPU0 (nvme_fc_ls_disconnect_assoc) CPU1 (nvme_do_delete_ctrl)
nvme_fc_start_ioerr_recovery()
  nvme_change_ctrl_state(FENCING)
                                   nvme_change_ctrl_state(DELETING)
                                   nvme_fc_stop_ctrl()
                                     flush_work(&fencing_work)
                                   nvme_fc_delete_ctrl()
                                     nvme_fc_delete_association()
                                     cancel_work_sync(&ioerr_work)
                                     nvme_remove_io_tag_set()
                                   nvme_uninit_ctrl()
  queue_work(nvme_wq,
             &ctrl->fencing_work)
nvme_fc_ctrl_put(ctrl)
  nvme_fc_ctrl_free()
    kfree(ctrl)
nvme_fc_fencing_work()             <-- use-after-free on ctrl

Even if fencing_work starts before nvme_fc_delete_ctrl(), if it clears
ASSOC_ACTIVE first, nvme_fc_delete_ctrl()'s nvme_fc_delete_association()
returns immediately and destroys tag_set and admin_tag_set while
fencing_work is still aborting requests on them.  Calling
disable_work_sync(&ctrl->fencing_work) in nvme_fc_delete_ctrl() before
removing tagsets would close both races.

>  	flush_work(&to_fc_ctrl(nctrl)->ioerr_work);
>  	cancel_delayed_work_sync(&to_fc_ctrl(nctrl)->connect_work);
>  }

[Severity: Medium]
Can flush_work() on ioerr_work here trigger lockdep recursion or a rescuer
deadlock on nvme_reset_wq?

nvme_fc_reset_ctrl_work() runs on nvme_reset_wq (allocated with
WQ_MEM_RECLAIM) and calls nvme_stop_ctrl() -> nvme_fc_stop_ctrl() ->
flush_work(&ioerr_work).  Since nvme_fc_fencing_work() also queues
ioerr_work on nvme_reset_wq, if ioerr_work queues connect_work, the
controller reconnects to NVME_CTRL_LIVE, and nvme_fc_reset_ctrl_work() runs
before ioerr_work finishes returning, start_flush_work() recursively
acquires nvme_reset_wq->lockdep_map and can deadlock if nvme_reset_wq falls
back to its rescuer thread.

[ ... ]

> @@ -3530,6 +3566,7 @@ nvme_fc_alloc_ctrl(struct device *dev, struct nvmf_=
ctrl_options *opts,
> =20
>  	INIT_WORK(&ctrl->ctrl.reset_work, nvme_fc_reset_ctrl_work);
>  	INIT_DELAYED_WORK(&ctrl->connect_work, nvme_fc_connect_ctrl_work);
> +	INIT_WORK(&ctrl->fencing_work, nvme_fc_fencing_work);
>  	INIT_WORK(&ctrl->ioerr_work, nvme_fc_ctrl_ioerr_work);
>  	spin_lock_init(&ctrl->lock);

[Severity: Medium]
Does the fail_ctrl error path in nvme_fc_init_ctrl() also need to cancel
ctrl->fencing_work?

nvme_fc_init_ctrl() exposes the controller via nvme_add_ctrl() and adds it
to rport->ctrl_list before moving to NVME_CTRL_CONNECTING and queueing
connect_work.  If a concurrent sysfs reset_controller brings the controller
to NVME_CTRL_LIVE and an error queues ctrl->fencing_work before
nvme_fc_init_ctrl() jumps to fail_unlist -> fail_ctrl, fail_ctrl cancels
ioerr_work, reset_work, and connect_work but not fencing_work, freeing ctrl
via nvme_uninit_ctrl() and nvme_put_ctrl() while fencing_work is still
queued or running on nvme_wq (use-after-free).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224041350.4091=
690-1-mkhalfella@purestorage.com?part=3D14

