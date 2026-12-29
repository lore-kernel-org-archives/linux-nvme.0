Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A42606A689
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 23:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3xMfBqNH;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=OY+clEOM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DcJUvJGo/flr7UaR3bMLkI72q02nOH0yt1Qf8g7YE8E=; b=3xMfBqNHZuFoQsnn+T5V5SE45t
	1t3u8VOsWrPuE2WLQ3zI63Bws8SXYJ8hFEZMTA7JaexYC9kdbOg5vnmXNO95z8tvnz5mX4LWV6Pwr
	6ZGGgkcUrqOFkRfvP8tupF9Acnr+F7k7e9cbTBoV+QpbVfadubNf6Zvf9X3rhhwKjWthpxL7ogNfA
	Ex/vZKL+5RFsQJmUlFLzhqBqwVdGrflcrPXvMHiHPwxdPj7oJvXAj5mezqGsBYOaAKQAncJSeQPu1
	oaMml39cuTuSpOYtuFex3T6dUoXDFCvO2MDdLKpeZN4v9ydOcTLsjv17+pB11J93+J8MtZiPrDXF5
	fIBDaxtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xigUB-00000004kyi-23al;
	Tue, 29 Dec 2026 23:20:07 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xigU8-00000004kyJ-2UTC
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 23:20:06 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38aa42d64daso11225981eec.0
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 15:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798586403; x=1799191203; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DcJUvJGo/flr7UaR3bMLkI72q02nOH0yt1Qf8g7YE8E=;
        b=OY+clEOMcmPXtanD6uly6Mi91mavw6pu+id3J6MdPP6+pnQjcsXMAt1qP/5nCS16lE
         V+dwQIuyz1jMGz307iRkSjkqnIVdRqY/cA2ekidOwiv7B7yqzpZEZBkbAo/dPwfZtpqY
         SYMpMlxy4W3pxtfxKmo8t5IUR/zkAJOXwBLvZoLJcXDVLvor/1bpSozvwCX3+P71bNnz
         Z7oT/13B1PWhay+mq48YCsTtEavpgWm9e5qUFslgDXjjSJk3WW/+Ed8gExyl7VO2NHn/
         E6Fn2kb9ELlCUf97jdwZSlCRiv6l63yP6o8x6eGBj3KOJeivh3dKq2eMsyRN3vIgTHAP
         YFMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798586403; x=1799191203;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DcJUvJGo/flr7UaR3bMLkI72q02nOH0yt1Qf8g7YE8E=;
        b=dRToWdmNpo9yjZzVwfmnKFMqj+pkSyUtSRGRbseVVNyJnv074EK4syHqmrMfA8pFNN
         ZKrBVBIwFS/WCOa5il1bNArhGCsy9i8orr62Um2hj2nN106i7IWUFShONZJ+Gg4Y1E9R
         1jl0rNfX3HGbOIppTtLSf3EKaQPZ/ObGARlHzMSjM3dMuCO4caO+TYKbOmU37/IuTxFO
         uMzOyCx3fDctiZYeDHyk73hi3ggUTIDV6PvpliddEXeTbEpe+iS7Q3YRM+jAv6TjA++U
         6/ufmEj58ZN+4vLYBdLUEqwUeDhRuu5LFoc16CUlMAMnlGU/+dR9fPRkrOk09rM+me0n
         tbhg==
X-Gm-Message-State: AB4q+uGGtZaLS1hi0m31fl4fhcj32EdKAt/+t8ukMZuKfr2ll71x+FcO
	ZVC2Bv4dlWtVSeUwsB9qWWhIL+xMse9CpofwugdyE1nBpqHGKNco34IY+jVLPWJ9V3GHL43NAs5
	moetR
X-Gm-Gg: AZFdTZfIfcx/AM6Jvls7fo7XU2N4EtF8yL4GCxSnEhKeCy9RrToWfVZv+O7SVagFYMX
	fQeAcbAa6eKPjB131+qAlLoLcaqeVMFuxVN0rvvUHtUAKqfm7rKsgKzsry5wty2NoFNTDXZss7M
	OjhzmFnCVeAy1fF5CcOd5AN+bRhIX3SMUkTWhIf4SV7TvDTbsILkK6P0MvN8AL/t1l7XWoSy1Yt
	gC3PwYcG/3oxl7fta2cYpGSm/lmP+MSr5+9fvBGegBBfxC36PAt4DrckleyOd+R0r6PBQZfCTTB
	0bPo1HBVLN5f1fcBxIjnGCjPefHJFj30Vbbdm/Hwuy8D65xpYdbH12hkuWl0Ctd9hCNM1TQ53Ek
	yaUrCs40Nv875udP8+0Dq52ymd3T+JEfmIjvA8qskyC56l0sZadjv/FClMibcI2ByYrhAXcQDzf
	KaBIfSTrvYmTVZgDRB9garaEzWUM7PCVybCFcCT3Hsek3G2Zda/hJdPb+/+c/GLsRD0NgcqmaKB
	0VbIbXMw4EJAHfNRjlNZ9ktlYYdp7xmcntiPfY0Q/cepeBqovu0APOpM0RQmqbDD0vFv4KvUyf4
	jysLDV++ALGFuTgLX8PrdecCF/z1jibSNhTm4ARnkgxAJhDsd4Z2o/Eipynunc+sxALD3UA=
X-Received: by 2002:a05:7300:6d23:b0:38d:19f9:e12f with SMTP id 5a478bee46e88-38d19f9e351mr25911558eec.23.1798586403062;
        Tue, 29 Dec 2026 15:20:03 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm45962020eec.26.2026.12.29.15.20.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:20:02 -0800 (PST)
Date: Tue, 29 Dec 2026 15:20:01 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 12/17] nvme-fc: start error recovery instead of
 aborting timed out IOs
Message-ID: <20261229232001.GI1108563-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-13-mkhalfella@purestorage.com>
 <sashiko-outbox-286872@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286872@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_152004_833898_CD8234CA 
X-CRM114-Status: GOOD (  44.85  )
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 2026-12-24 04:41:44 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [High] nvme-fc: error recovery permanently wedges LIVE controllers in
>   RESETTING
> - [High] nvme-fc: hardware I/O queues deleted before aborting I/Os on
>   reconnect fail
> - [High] nvme-fc: TOCTOU in nvme_fc_start_ioerr_recovery() allows work
>   UAF on delete
> - [Medium] nvme-fc: Disconnect LS and I/O errors ignored in CONNECTING
>   state
> - [Medium] nvme-fc: __nvme_fc_abort_op() sticky NVME_REQ_CANCELLED
>   breaks auth retries
> - [Low] nvme-fc: nvme_fc_fcpio_done() acquires ctrl->ctrl.lock on every
>   error/abort
> --
> 
> commit 38d309a30a3eb68ba80dc05c95e549e58a017dfb
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme-fc: start error recovery instead of aborting timed out IOs
> 
> This commit changes NVMe-FC timeout handling on live controllers to start
> error recovery instead of aborting individual commands, counts all aborted
> operations in ctrl->iocnt, sets NVME_REQ_CANCELLED on aborted requests, and
> routes error recovery callers through nvme_fc_start_ioerr_recovery().
> 
> Link: https://lore.kernel.org/all/20250529214928.2112990-1-mkhalfella@purestorage.com/
> 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index 0b9ff50d26ff3..2f2bd6371b3c8 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> 
> [ ... ]
> 
> > @@ -1569,7 +1571,8 @@ nvme_fc_ls_disconnect_assoc(struct nvmefc_ls_rcv_op *lsop)
> >  	 */
> >  
> >  	/* fail the association */
> > -	nvme_fc_error_recovery(ctrl, "Disconnect Association LS received");
> > +	nvme_fc_start_ioerr_recovery(ctrl,
> > +				     "Disconnect Association LS received");
> >  
> >  	/* release the reference taken by nvme_fc_match_disconn_ls() */
> >  	nvme_fc_ctrl_put(ctrl);
> 
> [Severity: Medium]
> Can a Disconnect Association LS arriving during NVME_CTRL_CONNECTING leave
> the LS ACC response unanswered and allow the controller to transition to
> NVME_CTRL_LIVE?
> 
> nvme_fc_match_disconn_ls() stores the request in ctrl->rcv_disconn and
> nvme_fc_ls_disconnect_assoc() returns false, expecting teardown to send the
> ACC response.  In NVME_CTRL_CONNECTING, nvme_fc_start_ioerr_recovery() is a
> no-op because NVME_CTRL_CONNECTING cannot transition to NVME_CTRL_RESETTING,
> and unlike nvme_fc_ctrl_connectivity_loss(), ASSOC_FAILED is not set.  If
> the LS arrives after the last connect command finishes,
> nvme_fc_create_association() sees ASSOC_FAILED clear, transitions to
> NVME_CTRL_LIVE, and leaves ctrl->rcv_disconn pending.
> 
> Transport errors in nvme_fc_fcpio_done() have a similar gap during
> NVME_CTRL_CONNECTING: they complete with positive NVME_SC_HOST_PATH_ERROR
> without setting ASSOC_FAILED or clearing NVME_FC_Q_LIVE, so an error on
> keep-alive or an optional nvme_init_ctrl_finish() step (such as
> nvme_configure_apst()) is ignored and lets an out-of-sync association go
> live.

This was discussed on v7 [1]. It matches nvme-tcp and nvme-rdma, where
error recovery is also a no-op while CONNECTING. If the association is
broken then the next required connect command fails and so does the
connect. If the error arrives after the last connect command, the
controller goes LIVE, the first command after that fails and starts
error recovery. The response to the Disconnect LS is sent when the
association is torn down.

[1] https://lore.kernel.org/all/20261221232830.GB724369-mkhalfella@purestorage.com/

> 
> [ ... ]
> 
> > @@ -1807,31 +1810,36 @@ nvme_fc_exit_request(struct blk_mq_tag_set *set, struct request *rq,
> >  	return __nvme_fc_exit_request(to_fc_ctrl(set->driver_data), op);
> >  }
> >  
> > -static int
> > +static void
> >  __nvme_fc_abort_op(struct nvme_fc_ctrl *ctrl, struct nvme_fc_fcp_op *op)
> >  {
> >  	unsigned long flags;
> >  	int opstate;
> >  
> > +	/*
> > +	 * Every abort is counted, not only those issued by the association
> > +	 * teardown: the teardown waits for iocnt to drop to zero before it
> > +	 * deletes the hw queues, and an abort issued earlier, by
> > +	 * nvme_fc_timeout() while deleting or by the CONNECTING recovery
> > +	 * path, must not still be in progress in the LLDD then.
> > +	 */
> >  	spin_lock_irqsave(&ctrl->lock, flags);
> > -	opstate = atomic_xchg(&op->state, FCPOP_STATE_ABORTED);
> > -	if (opstate != FCPOP_STATE_ACTIVE)
> > -		atomic_set(&op->state, opstate);
> > -	else if (test_bit(FCCTRL_TERMIO, &ctrl->flags)) {
> > +	opstate = atomic_cmpxchg(&op->state, FCPOP_STATE_ACTIVE,
> > +				 FCPOP_STATE_ABORTED);
> > +	if (opstate == FCPOP_STATE_ACTIVE) {
> >  		op->flags |= FCOP_FLAGS_TERMIO;
> > +		op->nreq.flags |= NVME_REQ_CANCELLED;
> >  		ctrl->iocnt++;
> >  	}
> >  	spin_unlock_irqrestore(&ctrl->lock, flags);
> 
> [Severity: Medium]
> Can setting NVME_REQ_CANCELLED here remain sticky across retries and fail
> authentication commands even if a retry succeeds?
> 
> During NVME_CTRL_CONNECTING, nvme_auth_submit() submits auth_send and
> auth_receive with NVME_SUBMIT_RETRY, which clears REQ_FAILFAST_DRIVER.  If
> such a command times out, nvme_fc_timeout() aborts it here and
> nvme_fc_fcpio_done() completes it with NVME_SC_HOST_ABORTED_CMD and no
> NVME_STATUS_DNR.  Because nvme_decide_disposition() does not check
> NVME_REQ_CANCELLED, it retries the request.
> 
> On retry, nvme_setup_cmd() skips nvme_clear_nvme_request() because
> RQF_DONTPREP is already set, so NVME_REQ_CANCELLED stays set and
> nvme_execute_rq() returns -EINTR even if the retry succeeds.  Against a dead
> target, this also stalls connect for up to nvme_max_retries + 1 timeouts.

Yes, the flag stays set and the auth command returns -EINTR even if the
retry succeeds. In that case the connect attempt fails and we reconnect.

> 
> [ ... ]
> 
> > @@ -1892,6 +1899,19 @@ char *nvme_fc_io_getuuid(struct nvmefc_fcp_req *req)
> >  }
> >  EXPORT_SYMBOL_GPL(nvme_fc_io_getuuid);
> >  
> > +/*
> > + * Start recovery only if this caller can claim it with a state change.
> > + */
> > +static void
> > +nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg)
> > +{
> > +	if (nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_RESETTING)) {
> > +		dev_warn(ctrl->ctrl.device, "NVME-FC{%d}: starting error recovery %s\n",
> > +			 ctrl->cnum, errmsg);
> > +		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
> > +	}
> > +}
> 
> [Severity: High]
> Does transitioning to NVME_CTRL_RESETTING here permanently wedge live
> controllers in NVME_CTRL_RESETTING at this commit?
> 
> ctrl->ioerr_work still invokes nvme_fc_ctrl_ioerr_work() ->
> nvme_fc_error_recovery(), which returns immediately whenever
> ctrl->ctrl.state is not NVME_CTRL_LIVE.  Any I/O timeout, transport error,
> Disconnect Association LS, or connectivity loss therefore leaves the
> controller stuck in NVME_CTRL_RESETTING with in-flight I/Os stalled and
> manual resets rejected.
> 
> This is fixed later in the series by commit "nvme-fc: perform error recovery
> directly from ioerr_work", but it breaks git bisect and creates a stable
> backport hazard since this commit carries Fixes: 52793d62a696 ("nvme-fc: fix
> io timeout to abort I/O") while the follow-up does not.  Folding that change
> into this commit or ordering it first would keep each commit functional.

This is not a real issue, the next patch fixes it. Patches 12 and 13
were one change, I split them to make the review easier. The commit
message of patch 12 mentions that the next patch completes the change.

> 
> [Severity: High]
> Can racing nvme_fc_start_ioerr_recovery() with controller deletion cause a
> use-after-free of struct nvme_fc_ctrl when ioerr_work runs?
> 
> NVME_CTRL_RESETTING can transition directly to NVME_CTRL_DELETING, and
> ioerr_work holds no ctrl->ref reference.  Because dev_warn() runs between
> nvme_change_ctrl_state() and queue_work(), a concurrent deletion can finish
> cancel_work_sync(&ctrl->ioerr_work) before the work is queued:
> 
> CPU0                              CPU1
> nvme_fc_ls_disconnect_assoc()
>   nvme_fc_start_ioerr_recovery()
>     nvme_change_ctrl_state(...,
>       NVME_CTRL_RESETTING)
>     dev_warn(...)
>                                   nvme_delete_ctrl()
>                                     nvme_change_ctrl_state(...,
>                                       NVME_CTRL_DELETING)
>                                     nvme_do_delete_ctrl()
>                                       nvme_fc_delete_ctrl()
>                                         cancel_work_sync(&ctrl->ioerr_work)
>                                       nvme_uninit_ctrl()
>                                       nvme_put_ctrl()
>     queue_work(nvme_reset_wq,
>       &ctrl->ioerr_work)
>   nvme_fc_ctrl_put(ctrl)
>     nvme_fc_ctrl_free(ctrl)
>       kfree(ctrl)
>                                   nvme_fc_ctrl_ioerr_work()
>                                     ctrl->...  <-- use-after-free
> 
> Once nvme_fc_ls_disconnect_assoc() drops its reference, nvme_fc_ctrl_free()
> frees ctrl while ioerr_work is still pending on nvme_reset_wq.  Taking a
> ctrl->ref reference before queueing ioerr_work (or using disable_work_sync()
> in teardown) would close the window.

This window is not new. nvme_reset_ctrl(), which was called here before,
also changes the state first and then queues reset_work, so it can race
with delete the same way. To hit this, the whole delete has to finish
between the state change and queue_work(). I will leave this as is.

> 
> [ ... ]
> 
> > @@ -2049,9 +2069,8 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
> >  		nvme_fc_complete_rq(rq);
> >  
> >  check_error:
> > -	if (terminate_assoc &&
> > -	    nvme_ctrl_state(&ctrl->ctrl) != NVME_CTRL_RESETTING)
> > -		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
> > +	if (terminate_assoc)
> > +		nvme_fc_start_ioerr_recovery(ctrl, "io error");
> >  }
> 
> [Severity: Low]
> Does removing the lockless state check here add unnecessary ctrl->ctrl.lock
> contention on every failed or aborted I/O completion?
> 
> nvme_fc_start_ioerr_recovery() unconditionally calls
> nvme_change_ctrl_state(), which takes spin_lock_irqsave(&ctrl->ctrl.lock).
> During link loss or association teardown with many in-flight I/Os completing
> across MSI-X vectors, every completion bounces ctrl->ctrl.lock across CPUs
> and slows multipath failover drain.  Checking
> nvme_ctrl_state(&ctrl->ctrl) == NVME_CTRL_LIVE first would skip the lock
> once recovery has started.

This is the error path, so I do not think the lock contention matters
here. nvme-tcp and nvme-rdma also change the state directly without
checking it first. I will leave this as is.

> 
> [ ... ]
> 
> > @@ -3180,6 +3207,15 @@ nvme_fc_create_association(struct nvme_fc_ctrl *ctrl)
> >  	dev_warn(ctrl->ctrl.device,
> >  		"NVME-FC{%d}: create_assoc failed, assoc_id %llx ret %d\n",
> >  		ctrl->cnum, ctrl->association_id, ret);
> > +	/*
> > +	 * A failed connect step has already completed its request, but
> > +	 * other requests, such as keep-alive, may still be outstanding in
> > +	 * LLDD. Abort these requests and wait for them.
> > +	 */
> > +	__nvme_fc_abort_outstanding_ios(ctrl, true);
> > +	spin_lock_irq(&ctrl->lock);
> > +	wait_event_lock_irq(ctrl->ioabort_wait, ctrl->iocnt == 0, ctrl->lock);
> > +	spin_unlock_irq(&ctrl->lock);
> >  	/* send a Disconnect(association) LS to fc-nvme target */
> >  	nvme_fc_xmt_disconnect_assoc(ctrl);
> >  	spin_lock_irqsave(&ctrl->lock, flags);
> 
> [Severity: High]
> Can this wait_event_lock_irq() hang forever when
> nvme_fc_recreate_io_queues() fails partway through reconnecting I/O queues?
> 
> During reconnect, namespace I/O queues are unquiesced and
> nvme_fc_connect_io_queues() sets NVME_FC_Q_LIVE on each queue as it
> connects.  Because __nvme_check_ready() allows I/O on live queues in
> NVME_CTRL_CONNECTING, requests can be in flight on earlier I/O queues when
> connecting a later queue fails.  nvme_fc_recreate_io_queues() then jumps to
> out_delete_hw_queues and calls nvme_fc_delete_hw_io_queues(), freeing the
> LLDD hardware queues and setting queue->lldd_handle to NULL before returning
> here.
> 
> __nvme_fc_abort_outstanding_ios() then walks ctrl->tag_set, increments
> ctrl->iocnt in __nvme_fc_abort_op(), and calls fcp_abort() with a NULL
> lldd_handle.  lpfc_nvme_fcp_abort() returns without issuing an ABTS when
> hw_queue_handle is NULL, so against an unresponsive target ctrl->iocnt never
> drops to zero and connect_work blocks indefinitely.
> 
> Deleting the hardware queues before clearing NVME_FC_Q_LIVE and quiescing
> I/O queues can also pass a freed or NULL lldd_handle from concurrent
> nvme_fc_queue_rq() into LLDD fcp_io() handlers such as ibmvfc_nvme_fcp_io(),
> which dereferences hw_queue_handle unconditionally.  Aborting and draining
> outstanding I/Os before deleting the hardware queues would avoid both
> issues.

Yes, this can happen. I changed nvme_fc_recreate_io_queues() to abort
the outstanding requests and wait for them before deleting the hw
queues. This also clears NVME_FC_Q_LIVE first, so no new requests are
sent to the queues being deleted.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=12

