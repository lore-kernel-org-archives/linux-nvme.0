Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B547606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 21:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sJYBb3de;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=BFE6hsbv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sXVBoQyRR6gpIKwk45Zg+0dn237ttnUnhS1QseiuCmU=; b=sJYBb3deuK7i0csLJ8jorEbH9p
	QS4VUTbWFqc+QJN3owK3GFmI6A2U7CDxw55sFEuNPhKAFgkW46uCWg3wK2gUM2CD79ja7nmnp2cUu
	6w0jcfjUZrzPNV2r53152411XbX8393AUKAY4WTpVpDNT9vXF2+mK3xezX+O7aVxtDhNr6trao6iO
	XZ4oL0FfVdTVBu5DfBbzW7KBdz5hqusiH6Ja7CgLNck/oPBuAeit2IMpRlfE6f4nc+RYy6966qcp1
	yJrIB68KkJqfF5/62oDBaFLk/o0rV6kdtcpq+rCrKKRgJNh8NtWi87188aQDpkSrCLSPNy5d058LH
	Pq7Y/kVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1Hf-00000006QZT-2bgw;
	Wed, 30 Dec 2026 21:32:35 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1Hc-00000006QYt-1dag
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 21:32:34 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38ab58f2d41so17820488eec.0
        for <linux-nvme@lists.infradead.org>; Wed, 30 Dec 2026 13:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798666351; x=1799271151; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sXVBoQyRR6gpIKwk45Zg+0dn237ttnUnhS1QseiuCmU=;
        b=BFE6hsbv9t65TWojxceg8hhnuszokulRjoCPmceEt03uut6JJBoWHwDwb+o/nkeiNZ
         D8bmszzYs5YN1zsIkJYd0cH+EfydgRLEnxyXKTuoFgwdYdBIAkXJ8MqVfFryn5Tmroc1
         aLyT19EHP0uoXPsQo7kcR88a62MpJPjT2tyzCkcs5LJtz0ggrg5zTyCtBnhLeQqbsRob
         ZOj5WAL4YIExC3CKJkJUawj/cmjSxfdJ1akINCOU0rYCCUR80a/2i3UzQTaEi83QcbX5
         K+66yKA9G3LCnAFL8rB08SDNmaftdxqqd4KNbSDdk9JaBrKT9H22OFXO8dPzUwiRM+3Y
         Zicg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798666351; x=1799271151;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sXVBoQyRR6gpIKwk45Zg+0dn237ttnUnhS1QseiuCmU=;
        b=N2Z0E/YV6X2z/5R0a5rhQvR5gr4ymym8qg7R4qTWuWDdPY2uQsA/vRz7GMipttzqfE
         p1vsowcZOGKypa2fHCx0JWFnqllaFl2cclF4AB1K0Gx4AqeY6dk//Kq+2lep7RE3eeWB
         DMY+9Ss47+h8GHvU9BX5X90fVagdQcjuaJzcJUQbtRdF0pILyVTOt8Vv0u9SjSth2A9+
         4KZAdFF0L/w12WJI+y6HFzC8fAPYJ99N5fSR/PB1mcsaq8CcYCXCk/OIf+ZN5ZWM+lcq
         mtXVPwYt1PCxyYyNbmmQakx+IFQHdBhiAqcfMDVpzbvDFonAi6Y5uBhrD6Ue5HcRY638
         +jqw==
X-Gm-Message-State: AB4q+uG5KTxs/L6ZR0YIowvSrWjbXV5HKAMBB5bZ1/Dg+Bw0heimtnqE
	jcYfld1me+7HFvKIaoQYTwTBUNVaPKHN0A6VDNwddVfAMNKsLSl2nFd/xFWfsCpkfDfjCO44Rm4
	/W6m4
X-Gm-Gg: AZFdTZdPPKxwSO3JbK3DC46R+jDC+WrbV0nTToEliOGEGqmalMOwq/ClQ4gYzf3U/2Z
	qWBUUU6lf3lKneje2kYNsGd58Up9K2dRqLWOBzavulS+xPYpT+YdlMZ1R73ISjIYO+bXRx4dCHJ
	4R9nQA7nIH3oDMUD21/vHrmDM/EpevkNZomfLc3aIZQzeT5W758Ww7zSjaErGCbHbWnlAUvdQcQ
	eIWp2UIPyzoDMRdSfGz5b8NoIeDvaHdWyM5wbZVBzNmFuQ5qikzRREJp++Myjq87Ze7/8jWj6Zp
	EUr0XKYYJylIZKU98LnR6AbmqOIwaAyW+ZKAJTz2SLDaUmWQUAOUoNcbiZOBzHWghgoOwXFqVgu
	6+n34CoD5Q13VOmUwTjc1N+qPvILll32Tr2Uc9+XWvkeepD5xeMGQm9GpVTQBtdpZAifcyiM6im
	1xRxil1pOc1OADwQ6pYBbbrooME/bFbLMgAvXq1Ct/lZWRFkj7I77HMp45yLYFBT3zJKuSfid5T
	geXlQwKpwsiOcjEpFwIj5eOFFy/etdmq1ME/0pYP/T9e7pPRForfzC5QBRytVaq2U84/Q5DwSOO
	JDTPGHeVR6lwwWuB0Ng953iZ/Fwy02RoAie2IrHf0EXdRLk1Qdz8+I/7BqLGoSxY6CwNvm71U+n
	KYDCATzBJLLfV+VhD
X-Received: by 2002:a05:7300:4349:b0:386:636f:c25e with SMTP id 5a478bee46e88-38b278ce674mr36533760eec.12.1798666350731;
        Wed, 30 Dec 2026 13:32:30 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d267a474csm64267477eec.22.2026.12.30.13.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:32:30 -0800 (PST)
Date: Wed, 30 Dec 2026 13:32:29 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 14/17] nvme-fc: Use CCR to recover controller that
 hits an error
Message-ID: <20261230213229.GK1108563-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-15-mkhalfella@purestorage.com>
 <sashiko-outbox-286870@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286870@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_133232_643668_2C309C8B 
X-CRM114-Status: GOOD (  47.29  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 2026-12-24 04:41:02 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [Medium] nvme-fc: nvme_fc_fencing_work() runs CCR on already-deleting
>   controller
> - [Medium] nvme-fc: race between fencing_work and deletion causes tagset
>   and ctrl UAF
> - [Medium] nvme-fc: nvmf_subsystem_reset() wedges controller in
>   RESETTING after fence
> - [Medium] nvme-fc: flush_work() on ioerr_work from reset_work recurses
>   on nvme_reset_wq
> - [Medium] nvme-fc: queueing nvme_fc_fencing_work() on nvme_wq risks CCR
>   stall
> - [Medium] nvme-fc: missing fencing_work cancellation in
>   nvme_fc_init_ctrl() error path
> --
> 
> commit 66e630043a37a6424c5e697ad53a509bd878df35
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme-fc: Use CCR to recover controller that hits an error
> 
> This commit switches nvme-fc error recovery to move a live controller to
> NVME_CTRL_FENCING and run ctrl->fencing_work to tear down the association
> and attempt Cross-Controller Reset (CCR) before transitioning to
> NVME_CTRL_RESETTING.
> 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index 002a0f8d46a68..dba0dbb062c9d 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> 
> [ ... ]
> 
> > @@ -1873,6 +1874,33 @@ __nvme_fc_fcpop_chk_teardowns(struct nvme_fc_ctrl *ctrl,
> >  	}
> >  }
> >  
> > +static void nvme_fc_fencing_work(struct work_struct *work)
> > +{
> > +	struct nvme_fc_ctrl *fc_ctrl =
> > +			container_of(work, struct nvme_fc_ctrl, fencing_work);
> > +	struct nvme_ctrl *ctrl = &fc_ctrl->ctrl;
> > +	unsigned long rem;
> > +
> > +	/*
> > +	 * Tear down the association before fencing starts. Fencing can take
> > +	 * a long time and the LLDD can't finish unregistering the
> > +	 * remoteport/localport until all associations on it are gone.
> > +	 * Inflight requests are held and only completed once fencing has
> > +	 * finished.
> > +	 */
> > +	nvme_stop_keep_alive(ctrl);
> > +	cancel_work_sync(&ctrl->async_event_work);
> > +	nvme_fc_delete_association(fc_ctrl);
> > +
> > +	rem = nvme_fence_ctrl(ctrl);
> 
> [Severity: Medium]
> Can nvme_fc_fencing_work() run CCR on a controller that is already being
> deleted?
> 
> nvme_change_ctrl_state() allows NVME_CTRL_FENCING -> NVME_CTRL_DELETING, so
> a concurrent nvme_delete_ctrl() can transition the controller before or
> while nvme_fc_fencing_work() is blocked in nvme_fc_delete_association().
> Unlike nvme_tcp_fencing_work() and nvme_rdma_fencing_work(), this function
> does not check whether nvme_ctrl_state(ctrl) is still NVME_CTRL_FENCING
> before calling nvme_fence_ctrl(), which stalls controller deletion in
> nvme_fc_stop_ctrl() -> flush_work(&fencing_work) for up to
> nvme_fence_timeout_ms().

The check would not change much. If delete starts right after it, the
fence still runs and delete waits for it in ->stop_ctrl. This is intended,
and the wait is bounded by nvme_fence_timeout_ms(). I will leave this as
is.

> 
> > +	if (rem)
> > +		dev_info(ctrl->device, "CCR failed, starting error recovery\n");
> > +
> > +	nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED);
> > +	if (nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
> > +		queue_work(nvme_reset_wq, &fc_ctrl->ioerr_work);
> > +}
> 
> [Severity: Medium]
> Can a concurrent nvmf_subsystem_reset() wedge the controller in
> NVME_CTRL_RESETTING here?
> 
> nvme_fc_delete_association() has already torn down queue 0 and cleared
> NVME_FC_Q_LIVE before NVME_CTRL_FENCED wakes ctrl->state_wq:
> 
> CPU0 (nvme_fc_fencing_work)       CPU1 (nvmf_subsystem_reset)
> nvme_fc_delete_association()
>   nvme_fc_free_queue(&queues[0])
>                                   nvme_wait_reset()
> nvme_change_ctrl_state(FENCED)
>   wake_up_all(&ctrl->state_wq)
>                                   nvme_change_ctrl_state(RESETTING)
> nvme_change_ctrl_state(RESETTING)
>   /* fails, skips ioerr_work */
>                                   reg_write32(NVME_REG_NSSR)
>                                     /* fails on dead admin queue */
>                                   return ret;  <-- stuck in RESETTING
> 
> Because nvmf_subsystem_reset() returns on the reg_write32() error without
> calling nvme_try_sched_reset(), neither ioerr_work nor reset_work is
> scheduled, leaving the controller stuck in NVME_CTRL_RESETTING until
> manually deleted.

This is a pre-existing issue in nvmf_subsystem_reset(), it is not specific
to fencing or nvme-fc. If reg_write32() fails it returns without
scheduling a reset and leaves the controller in RESETTING. The same can
happen today on a LIVE controller. It should be fixed there, in a separate
patch.

> 
> [ ... ]
> 
> > @@ -1918,16 +1946,19 @@ char *nvme_fc_io_getuuid(struct nvmefc_fcp_req *req)
> >  EXPORT_SYMBOL_GPL(nvme_fc_io_getuuid);
> >  
> >  /*
> > - * Start recovery only if this caller can claim it with a state change.
> > + * Start recovery only if this caller can claim it by moving the controller
> > + * from LIVE to FENCING.
> >   */
> >  static void
> >  nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg)
> >  {
> > -	if (nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_RESETTING)) {
> > -		dev_warn(ctrl->ctrl.device, "NVME-FC{%d}: starting error recovery %s\n",
> > -			 ctrl->cnum, errmsg);
> > -		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
> > -	}
> > +	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_FENCING))
> > +		return;
> > +
> > +	dev_warn(ctrl->ctrl.device,
> > +		 "NVME-FC{%d}: starting controller fencing %s\n",
> > +		 ctrl->cnum, errmsg);
> > +	queue_work(nvme_wq, &ctrl->fencing_work);
> >  }
> 
> [Severity: Medium]
> Can queueing fencing_work on nvme_wq starve CCR completions and other
> controller work?
> 
> nvme_fc_fencing_work() sleeps in nvme_fence_ctrl() -> nvme_issue_wait_ccr()
> waiting for ccr.complete, which is only signaled by nvme_ccr_work() queued
> on the same nvme_wq by nvme_handle_aen_notice().  Under memory pressure
> when nvme_wq falls back to its single WQ_MEM_RECLAIM rescuer, or when
> nvme_wq is saturated during a fabric outage, fencing_work blocks the worker
> needed to run ccr_work, causing CCR to time out while stalling ka_work,
> ana_work, and connect_work for healthy controllers.  Queueing fencing_work
> on a dedicated workqueue would avoid this dependency.

rdma and tcp do the same. fencing_work sleeps while it waits for CCR, so
the workqueue runs ccr_work on another worker. This can only be a problem
under memory pressure, when no new worker can be created and the rescuer
is used. Even then the wait is bounded by nvme_fence_timeout_ms(). CCR
times out and recovery continues as if CCR had failed, so this is not a
deadlock. I will leave this as is.

> 
> [ ... ]
> 
> > @@ -2439,6 +2470,7 @@ nvme_fc_ctrl_get(struct nvme_fc_ctrl *ctrl)
> >  static void
> >  nvme_fc_stop_ctrl(struct nvme_ctrl *nctrl)
> >  {
> > +	flush_work(&to_fc_ctrl(nctrl)->fencing_work);
> 
> [Severity: Medium]
> Can fencing_work race with controller deletion and cause a use-after-free
> on ctrl or its tagsets?
> 
> nvme_fc_start_ioerr_recovery() releases ctrl->ctrl.lock after moving to
> NVME_CTRL_FENCING, calls dev_warn(), and then calls queue_work() without
> pinning ctrl.  Unlike nvme_tcp_delete_ctrl() and nvme_rdma_delete_ctrl(),
> nvme_fc_delete_ctrl() cancels ioerr_work but never cancels or disables
> fencing_work:
> 
> CPU0 (nvme_fc_ls_disconnect_assoc) CPU1 (nvme_do_delete_ctrl)
> nvme_fc_start_ioerr_recovery()
>   nvme_change_ctrl_state(FENCING)
>                                    nvme_change_ctrl_state(DELETING)
>                                    nvme_fc_stop_ctrl()
>                                      flush_work(&fencing_work)
>                                    nvme_fc_delete_ctrl()
>                                      nvme_fc_delete_association()
>                                      cancel_work_sync(&ioerr_work)
>                                      nvme_remove_io_tag_set()
>                                    nvme_uninit_ctrl()
>   queue_work(nvme_wq,
>              &ctrl->fencing_work)
> nvme_fc_ctrl_put(ctrl)
>   nvme_fc_ctrl_free()
>     kfree(ctrl)
> nvme_fc_fencing_work()             <-- use-after-free on ctrl
> 
> Even if fencing_work starts before nvme_fc_delete_ctrl(), if it clears
> ASSOC_ACTIVE first, nvme_fc_delete_ctrl()'s nvme_fc_delete_association()
> returns immediately and destroys tag_set and admin_tag_set while
> fencing_work is still aborting requests on them.  Calling
> disable_work_sync(&ctrl->fencing_work) in nvme_fc_delete_ctrl() before
> removing tagsets would close both races.
> 
> >  	flush_work(&to_fc_ctrl(nctrl)->ioerr_work);
> >  	cancel_delayed_work_sync(&to_fc_ctrl(nctrl)->connect_work);
> >  }

--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -3485,6 +3485,7 @@ nvme_fc_delete_ctrl(struct nvme_ctrl *nctrl)
         * waiting for io to terminate
         */
        nvme_fc_delete_association(ctrl);
+       disable_work_sync(&ctrl->fencing_work);
        cancel_work_sync(&ctrl->ioerr_work);

        if (ctrl->ctrl.tagset)

Right. nvme_fc_delete_ctrl() now calls disable_work_sync() on fencing_work
after nvme_fc_delete_association() and before the tagsets are removed. This
waits for a running fencing_work, and one that is queued late does not run.

> 
> [Severity: Medium]
> Can flush_work() on ioerr_work here trigger lockdep recursion or a rescuer
> deadlock on nvme_reset_wq?
> 
> nvme_fc_reset_ctrl_work() runs on nvme_reset_wq (allocated with
> WQ_MEM_RECLAIM) and calls nvme_stop_ctrl() -> nvme_fc_stop_ctrl() ->
> flush_work(&ioerr_work).  Since nvme_fc_fencing_work() also queues
> ioerr_work on nvme_reset_wq, if ioerr_work queues connect_work, the
> controller reconnects to NVME_CTRL_LIVE, and nvme_fc_reset_ctrl_work() runs
> before ioerr_work finishes returning, start_flush_work() recursively
> acquires nvme_reset_wq->lockdep_map and can deadlock if nvme_reset_wq falls
> back to its rescuer thread.

Same as the comment on patch 13. Right, lockdep can warn here, and rdma and
tcp have the same issue today with err_work.

It is not a real deadlock, also with the rescuer. Reset can only start
after ioerr_work has queued connect_work and the controller is LIVE again.
At that point ioerr_work is already running on its own worker and is about
to return, so it does not wait for reset_work or for another worker. If
this needs to be fixed, it should be fixed for all three transports in a
separate patch. I will leave this as is.

> 
> [ ... ]
> 
> > @@ -3530,6 +3566,7 @@ nvme_fc_alloc_ctrl(struct device *dev, struct nvmf_ctrl_options *opts,
> >  
> >  	INIT_WORK(&ctrl->ctrl.reset_work, nvme_fc_reset_ctrl_work);
> >  	INIT_DELAYED_WORK(&ctrl->connect_work, nvme_fc_connect_ctrl_work);
> > +	INIT_WORK(&ctrl->fencing_work, nvme_fc_fencing_work);
> >  	INIT_WORK(&ctrl->ioerr_work, nvme_fc_ctrl_ioerr_work);
> >  	spin_lock_init(&ctrl->lock);
> 
> [Severity: Medium]
> Does the fail_ctrl error path in nvme_fc_init_ctrl() also need to cancel
> ctrl->fencing_work?
> 
> nvme_fc_init_ctrl() exposes the controller via nvme_add_ctrl() and adds it
> to rport->ctrl_list before moving to NVME_CTRL_CONNECTING and queueing
> connect_work.  If a concurrent sysfs reset_controller brings the controller
> to NVME_CTRL_LIVE and an error queues ctrl->fencing_work before
> nvme_fc_init_ctrl() jumps to fail_unlist -> fail_ctrl, fail_ctrl cancels
> ioerr_work, reset_work, and connect_work but not fencing_work, freeing ctrl
> via nvme_uninit_ctrl() and nvme_put_ctrl() while fencing_work is still
> queued or running on nvme_wq (use-after-free).

Right. This needs a sysfs reset while the controller is still being created,
so it is very unlikely. I added a flush of fencing_work to the fail_ctrl
path, before the other works are cancelled.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=14

