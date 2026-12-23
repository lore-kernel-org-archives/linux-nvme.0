Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3B2606A31A
	for <linux-nvme@archiver.kernel.org>; Wed, 23 Dec 2026 00:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BJRynp+/;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=GPNFvRwA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cOPXudeZjudGTaeUTHqmX0B522NygzuCGheQYPEpxDU=; b=BJRynp+/wZ5848CCtUwiu+Ll6K
	LFC34N46er7rZOzNseBeMh/KCgs0MsVZtO+K/Zhs4GbIPUa8HPtEWsW4k9V6gyWCB7aIQd50JJD5Y
	LSiwTVp4RlNYxELKSrSUiQzQ/M3iJ6tz7/p1HDRyDZFf4wiYBXVMiNeAocr55l4alh6+0ebqid2iX
	1IOBv5SM2y3z6zhPWbkCSPYMWbxrodBeJ6xmFWKAolhhdkIC80KblhJESI7y6BREVikwWO6PsFj5b
	Wd2lJvRIrXy7zM4dn5rem7YfQDJU9WcH8VH8gZp/Z8K0wcuvsyh5uKOwkacQLGhAevuJSNZzeiNhH
	EFx17tlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA2l-0000000Bolh-2wr1;
	Wed, 23 Dec 2026 00:17:23 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA2i-0000000Bokp-3yIR
	for linux-nvme@lists.infradead.org;
	Wed, 23 Dec 2026 00:17:22 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-33fb4680717so3190319eec.1
        for <linux-nvme@lists.infradead.org>; Tue, 22 Dec 2026 16:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797985040; x=1798589840; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cOPXudeZjudGTaeUTHqmX0B522NygzuCGheQYPEpxDU=;
        b=GPNFvRwAOR8gxO63R/dcyEsioaOgzJNSgv36JQ4CEww1t1gm3RtKMAEusCd2Agmcjq
         ZNcz6EMGqqOE4DQ9RBz/Aencl0JAfZ38CVHjVBPyCBXWIxyXm56OK5qN1MCpk6xxXQY6
         8zCEptgc0XtKaPjxwacYQDwBzHHjmZmnzoH5hkKSNGQshUn2ZibAIPp+9WaLTkS4o7fR
         ZFOoaT7QijJc6FvimdybLEW+3Tje+rorktwMwH5Tkx6YqZnkMrWkrugDVdp51VJM35gd
         RQ1/7c59cnumOhL5MdRv2xHnfNfeonOiOPgjKu5WxRA/PAlUzsNhDDBWs78HW86H4Coh
         O8HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985040; x=1798589840;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cOPXudeZjudGTaeUTHqmX0B522NygzuCGheQYPEpxDU=;
        b=J63W1NQOX/Z4C3C/RMQvMkfZdjcUHS4Ufre5j0awIKelJ29rRZlXjCQlULKXGgbSSa
         I52+WZTuomBB2eyO1Z+q4nr+vvLKW1HUXw/YAdHteoAK6JTSwRw1qn7plbIxhQwQKZAG
         LE60eXNzIWSKkl74OEcRTwVIWkMXNMYreAM6ckkANU/9APXvY6Bvj5bXawLxT9lOfvDL
         7cJo8Q2xmpYo0zEQsUOBF93RJaIXIRlg5lTIMLm7GEeUPvGp/Zt0AjQ7Rqeor29J41Rm
         Zd9+ixzY3HICaFixqJ/NkBOVXMOG7uehAcr4qcP8J7VTjc/2lakury+Bp+hbuaQB3txj
         zzAw==
X-Gm-Message-State: AB4q+uFVk01F64PTl36D8/jOJjwzJ0P3nSOz75oe81tOItwpkdzRvAfY
	/oHPQMmimM81EwKzEMN0TMtakmHdInV8SG4PD4kh7JV66a7gr06e0Fi0eNgCyaqcDbBYc+7nd1V
	aKI8u
X-Gm-Gg: AZFdTZeVypLwoLJWLSR4ltuXPMLqC5wZcsLOCUKo9yBHSGB7Wz8iNj5upWJWCpcMVva
	hf7GK2IwO3YtDPfIttFyaki5buTAITsyhfuk8ocERltZx8U959txKEhxj+4kC1EuKoXNgsJ04ti
	96guiENzOgnrelzA7rMd1p7aeU0TkqqyQ19SVOk8uhNk1zpUL7KrEqR9PVPdt5gzXus9qVMThO+
	Avll9MGMLlOX4dtAoF7M7hI3WoJyJTy+JkRVkmyib8BRdIvXGT4HeWfiKJAx5j0+dlG0wmPQJ3/
	dqrKl4i4FmPQycQtooW5QAs4OxjXCQvNVqNQEIvC0VsNtp1arI4D2JVyBjPv9t5VdyceEDQikDY
	tc+WX2UcgOQBVrdwxtyR3sV/4skXDpPYveUJ6XmwmGvfRq7BtDe3ElBZ2Vs9MX6OfQ9gkjW4iJy
	RWTXhEoLbqRoKTanbNy8WqhwbFB+jGeZqWMxVnp2gC27mRSLcd89bjIvHdanXhN3z1F38wHOYnh
	YR2EP7AovdFYKL82s3CerkEJf6cctDY1ONTl//ml6ieR864BJmGS2+AKnIPZ1XT2OGauzdWvQQE
	5nEnKaDc6F+PNK/nUEW4ZykF7jRfZiZMQqnrmJRTIhjWrSscMJa/pGCpwb3zPl+a0cOIQAE=
X-Received: by 2002:a05:7300:50a:b0:385:ce95:2e14 with SMTP id 5a478bee46e88-38b27b0042amr5158871eec.30.1797985039414;
        Tue, 22 Dec 2026 16:17:19 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm31054318eec.4.2026.12.22.16.17.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:18 -0800 (PST)
Date: Tue, 22 Dec 2026 16:17:17 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v7 15/17] nvme-fc: Hold inflight requests while in
 FENCING state
Message-ID: <20261223001717.GG724369-mkhalfella@purestorage.com>
References: <20261114030454.2836543-1-mkhalfella@purestorage.com>
 <20261114030454.2836543-16-mkhalfella@purestorage.com>
 <sashiko-outbox-214135@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-214135@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_161721_017525_6235A4BE 
X-CRM114-Status: GOOD (  46.00  )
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

On Sat 2026-11-14 04:06:48 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] nvme-fc: use-after-free on ctrl in nvme_fc_fcpio_done() after
>   completing rq
> - [High] nvme-fc: missing drain of completing ops in
>   nvme_fc_fcpio_done()
> --
> 
> commit 37b80917265ea84d22dcb27e9731ac42994f67a4
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme-fc: Hold inflight requests while in FENCING state
> 
> This commit splits nvme_fc_delete_association() into teardown and request
> flushing helpers, tracks held requests with FCPOP_STATE_HELD, and delays
> completing in-flight requests until controller fencing finishes.
> 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index 095adc9011ccd..5e8977ad51cf8 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> [ ... ]
> > @@ -2113,22 +2125,58 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
> >  	terminate_assoc = false;
> >  
> >  done:
> > +	/*
> > +	 * Start recovery before completing or holding anything. A held
> > +	 * request is only completed by nvme_fc_flush_held_requests(), which
> > +	 * fencing_work runs once the fence is over, so a request may only be
> > +	 * held once FENCING has been claimed and fencing_work is guaranteed
> > +	 * to run. If the claim fails because a reset or a delete already owns
> > +	 * the controller, the request is completed below and that owner
> > +	 * tears the association down.
> > +	 */
> > +	if (terminate_assoc) {
> > +		nvme_fc_start_ioerr_recovery(ctrl, "io error");
> > +		hold = nvme_ctrl_state(&ctrl->ctrl) == NVME_CTRL_FENCING;
> > +	}
> > +
> >  	if (op->flags & FCOP_FLAGS_AEN) {
> >  		nvme_complete_async_event(&queue->ctrl->ctrl, status, &result);
> > -		__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
> > +		if (__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate))
> > +			__nvme_fc_fcpop_count_one_down(ctrl);
> >  		atomic_set(&op->state, FCPOP_STATE_IDLE);
> >  		op->flags = FCOP_FLAGS_AEN;	/* clear other flags */
> >  		nvme_fc_ctrl_put(ctrl);
> > -		goto check_error;
> > +		return;
> >  	}
> >  
> > -	__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
> > +	/*
> > +	 * We can not access op after the request is completed because it can
> > +	 * be reused immediately. At the same time we want to wakeup the thread
> > +	 * waiting for ongoing IOs _after_ requests are completed. This is
> > +	 * necessary because that thread will start canceling inflight IOs
> > +	 * and we want to avoid request completion racing with cancellation.
> > +	 */
> > +	op_term = __nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
> > +
> > +	/*
> > +	 * If the controller is FENCING, do not complete this request now.
> > +	 * Move the op to HELD and let nvme_fc_cancel_held_requests() cancel
> > +	 * it when it is safe to do so. HELD is only reachable from COMPLETE
> > +	 * through this cmpxchg: if the cancellation has already walked the
> > +	 * tagset it moved the op out of COMPLETE, the cmpxchg fails and the
> > +	 * request is completed here instead. Either way exactly one path
> > +	 * completes it.
> > +	 */
> > +	if (hold && atomic_cmpxchg(&op->state, FCPOP_STATE_COMPLETE,
> > +				   FCPOP_STATE_HELD) == FCPOP_STATE_COMPLETE)
> > +		goto check_op_term;
> > +
> >  	if (!nvme_try_complete_req(rq, status, result))
> >  		nvme_fc_complete_rq(rq);
> >  
> > -check_error:
> > -	if (terminate_assoc)
> > -		nvme_fc_start_ioerr_recovery(ctrl, "io error");
> > +check_op_term:
> > +	if (op_term)
> > +		__nvme_fc_fcpop_count_one_down(ctrl);
> >  }
> 
> [Severity: High]
> Can __nvme_fc_fcpop_count_one_down(ctrl) cause a use-after-free on ctrl
> when a non-held aborted request completes?
> 
> nvme_fc_complete_rq(rq) drops the FCP op's reference via
> nvme_fc_ctrl_put(ctrl) before check_op_term runs.  When
> __nvme_fc_fcpop_count_one_down() then decrements ctrl->iocnt to 0, a
> concurrent controller deletion can finish teardown and free ctrl before
> wake_up(&ctrl->ioabort_wait) runs:
> 
> CPU0                                  CPU1
> nvme_fc_fcpio_done()                  nvme_do_delete_ctrl()
>   nvme_fc_complete_rq(rq)               nvme_fc_delete_ctrl()
>     nvme_fc_ctrl_put(ctrl)                ...
>   __nvme_fc_fcpop_count_one_down()          wait_event(..., iocnt == 0)
>     atomic_dec_return(&ctrl->iocnt)
>                                           ...
>                                         nvme_uninit_ctrl()
>                                         nvme_put_ctrl()
>                                           ...
>                                             kfree(ctrl)
>     wake_up(&ctrl->ioabort_wait)  <-- use-after-free
> 
> Acquiring an extra reference on ctrl around
> __nvme_fc_fcpop_count_one_down(ctrl), or dropping the op's ctrl reference
> only after check_op_term when the request is completed, would keep ctrl
> alive across the wakeup.

 CPU0                                            CPU1
  nvme_fc_fcpio_done(admin op)
    __nvme_fc_fcpop_chk_teardowns()
      --iocnt == 0 -> wake_up                     wait returns, teardown continues
    nvme_try_complete_req() == false
    nvme_fc_complete_rq(rq)
      nvme_complete_rq(rq)  -> request freed      (admin queue teardown no longer waits
      nvme_fc_ctrl_put(ctrl) <- op ref gone        for this request)
    ~~~ stall ~~~                                 ... tag sets removed, uninit, kfree(ctrl)
  check_error:
    nvme_ctrl_state(&ctrl->ctrl)  <- use-after-free

This is a pre-existing issue. Similar use-after-free can be hit by
execution paths above. This is rare to hit because it takes long delay
on nvme_fc_fcpio_done() for the controller to be freed. I think the
proper fix need to come from LLDD by implementing something to drain
inflight ops, similar to ib_drain_qp() in RDMA. For this series, since I
will take the easy path and keep maintain a reference of the controller
in case we know that we are about to terminate this op.

+++ b/drivers/nvme/host/fc.c
@@ -2181,6 +2181,8 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
         * and we want to avoid request completion racing with cancellation.
         */
        op_term = __nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
+       if (op_term)
+               nvme_fc_ctrl_get(ctrl);

        /*
         * If the controller is FENCING, do not complete this request now.
@@ -2199,8 +2201,10 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
                nvme_fc_complete_rq(rq);

 check_op_term:
-       if (op_term)
+       if (op_term) {
                __nvme_fc_fcpop_count_one_down(ctrl);
+               nvme_fc_ctrl_put(ctrl);
+       }
 }

The diff above should fix the issue for now.


> 
> [ ... ]
> 
> > @@ -3323,13 +3372,71 @@ nvme_fc_delete_association(struct nvme_fc_ctrl *ctrl)
> >  	__nvme_fc_delete_hw_queue(ctrl, &ctrl->queues[0], 0);
> >  	nvme_fc_free_queue(&ctrl->queues[0]);
> >  
> > +	nvme_fc_ctlr_inactive_on_rport(ctrl);
> > +}
> > +
> > +static bool
> > +nvme_fc_cancel_held_request(struct request *req, void *data)
> > +{
> > +	struct nvme_fc_fcp_op *op = blk_mq_rq_to_pdu(req);
> > +	struct nvme_ctrl *ctrl = data;
> > +
> > +	/*
> > +	 * A single cmpxchg decides who completes this request. If the op is
> > +	 * HELD, nvme_fc_fcpio_done() is done with it and we cancel it. If it
> > +	 * is still COMPLETE, nvme_fc_fcpio_done() has not decided yet: move
> > +	 * it to IDLE so its own cmpxchg to HELD fails and it completes the
> > +	 * request itself (nvme_fc_complete_rq() sets IDLE anyway). Doing this
> > +	 * as read-then-cmpxchg would let the op become HELD in between and
> > +	 * leave it with no one to complete it.
> > +	 */
> > +	if (atomic_cmpxchg(&op->state, FCPOP_STATE_COMPLETE,
> > +			   FCPOP_STATE_IDLE) == FCPOP_STATE_HELD)
> > +		nvme_cancel_request(req, ctrl);
> > +
> > +	return true;
> > +}
> > +
> > +static void
> > +nvme_fc_cancel_held_requests(struct nvme_ctrl *ctrl, struct blk_mq_tag_set *set)
> > +{
> > +	if (!set)
> > +		return;
> > +
> > +	blk_mq_tagset_busy_iter(set, nvme_fc_cancel_held_request, ctrl);
> > +	blk_mq_tagset_wait_completed_request(set);
> > +}
> 
> [Severity: High]
> Does nvme_fc_cancel_held_requests() return without waiting when it wins
> the cmpxchg against an in-progress nvme_fc_fcpio_done()?
> 
> When nvme_fc_fcpio_done() exchanges op->state to FCPOP_STATE_COMPLETE
> before __nvme_fc_abort_op() runs, ctrl->iocnt is not incremented for that
> op.  If nvme_fc_cancel_held_request() then runs before nvme_fc_fcpio_done()
> reaches the hold cmpxchg, it moves op->state from FCPOP_STATE_COMPLETE to
> FCPOP_STATE_IDLE without calling nvme_cancel_request().  Because
> blk_mq_tagset_wait_completed_request() only waits for requests in
> MQ_RQ_COMPLETE state, and rq is still MQ_RQ_IN_FLIGHT until
> nvme_fc_fcpio_done() calls nvme_try_complete_req(), the flush and fence
> can finish while nvme_fc_fcpio_done() is still executing:
> 
> CPU0                                  CPU1
> nvme_fc_fcpio_done()
>   atomic_xchg(&op->state, COMPLETE)
>   dev_info(...)
>                                       nvme_fc_fencing_work()
>                                         __nvme_fc_teardown_association()
>                                         nvme_fence_ctrl()
>                                         nvme_fc_flush_held_requests()
>                                           nvme_fc_cancel_held_request()
>                                             cmpxchg(COMPLETE -> IDLE)
>                                           blk_mq_tagset_wait_completed_request()
>                                         ...
>                                         /* reconnects to NVME_CTRL_LIVE */
>   nvme_fc_start_ioerr_recovery()
>     /* enters NVME_CTRL_FENCING */
>   cmpxchg(COMPLETE -> HELD) /* fails */
>   nvme_try_complete_req(rq, ...)  <-- completes rq during FENCING
> 
> A late nvme_fc_fcpio_done() from the old association can then trigger
> nvme_fc_start_ioerr_recovery() on the new association and complete rq
> immediately while in NVME_CTRL_FENCING because op->state is already
> FCPOP_STATE_IDLE.

An nvme_fc_fcpio_done() that has already moved the op to COMPLETE is not
counted and not waited for, but that is not new. The old teardown had
the same gap like shown above. A late completion queued ioerr_Work on
the next association just as it would now start error recovery.
Completing such request while the next association in FENCING is safe
because it belongs to the old association, which has already been
fenced, and the command is not expected to still be running on the
target.

> 
> In addition, for AEN ops in nvme_fc_fcpio_done(), calling
> __nvme_fc_fcpop_count_one_down() before resetting op->state and op->flags
> lets __nvme_fc_teardown_association() proceed to nvme_fc_term_aen_ops() ->
> __nvme_fc_exit_request() (which unmaps DMA and sets FCPOP_STATE_UNINIT)
> while nvme_fc_fcpio_done() is still accessing the AEN op and subsequently
> overwrites op->state back to FCPOP_STATE_IDLE.

__nvme_fc_fcpop_chk_teardowns() before this series decremented iocnt and
woke the waiter before op->state and op->flags were reset. This is a
pre-existing issue. The fix is easy though. Use op_term for AEN ops just
like we do for requests.

+++ b/drivers/nvme/host/fc.c
@@ -2165,10 +2165,11 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)

        if (op->flags & FCOP_FLAGS_AEN) {
                nvme_complete_async_event(&queue->ctrl->ctrl, status, &result);
-               if (__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate))
-                       __nvme_fc_fcpop_count_one_down(ctrl);
+               op_term = __nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
                atomic_set(&op->state, FCPOP_STATE_IDLE);
                op->flags = FCOP_FLAGS_AEN;     /* clear other flags */
+               if (op_term)
+                       __nvme_fc_fcpop_count_one_down(ctrl);
                nvme_fc_ctrl_put(ctrl);
                return;
        }

The diff above should address the issue

