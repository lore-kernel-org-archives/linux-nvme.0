Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B58606A31F
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 22:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YCGCduKQ;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=bhE8Pv+m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gxvYa9xRet2Vv030xVIvxMWRguOOxozGLXbTKROnVoQ=; b=YCGCduKQ0JZNvu+R3mYrlWiKgP
	sk0DakDpMIiAEdm3vwDos8yMk7hL8e1w1xGg/Eia4yKVfYkrgrG1uvYzY1smhElPawDpQamayxaNL
	sy73+Iv/JkR6tc3T+faUlKeftIF8X0cPenz4HAnyTYyDQaBJt95B8l6N6mPGDLOKccrDDqd9jV5Wy
	YFG2I85B8C/AS8K1CcxwfgoQgzV8Ni8Qj8/rBEwJuPD9ywouiPd5YCX2mRw1IEa6Wv73gTGS2vRi2
	CZJ8gyQ9/4EmToFnjJHkwH9UClrYv6NGiMPCCuRJ2Sav9tjzRKJk5t87N7MuTlvITbzPJjXyS5ykR
	gr9wXWsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xifkx-00000004iVt-42y2;
	Tue, 29 Dec 2026 22:33:23 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xifku-00000004iVQ-3mCe
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 22:33:22 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-38adaf3b69aso7133103eec.0
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 14:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798583600; x=1799188400; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gxvYa9xRet2Vv030xVIvxMWRguOOxozGLXbTKROnVoQ=;
        b=bhE8Pv+mFtQmVZibaLLJ9OY/X8CjHvRTPCrUXOEsjZ+QoLYhI1fd6O18Bcrsyiv4Zu
         q1nPW6CGbaYS3U04ov/MUJ9Fw8fGZh7zMUBuQ3HHjfbXT/qbvqh7u87MXpK6uErnHKo/
         3iUDjEa6CXQKCYsm6CvR41HrHQdyFDBourAOaUFl4RN6ZQR/At2cOt0caqLQH/Qp/WkJ
         2myA5uJPV5r81/lqp+ZZMncF8EMEzEMo3wYXlHBivPpDDoyS4QUa7W9c9wS8JwWYlIKs
         7P4mD4EaZ8vpyhSAidowfrP5VFOjyZnscIYfGCBRH1vAzLipbmKO1loob2EJy/CHyB+e
         Mg7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583600; x=1799188400;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gxvYa9xRet2Vv030xVIvxMWRguOOxozGLXbTKROnVoQ=;
        b=YcmL2eWl85E4wLe4c3efLI/axb/JtYrLtc4fOdtqQVLH043FPx0vS1RFNwkpS8vnhs
         of2b0Ww6I6NNC/41/84b0Drgqw0QDkFm5B16zTAY6FEioNoFlYJlWUG8Z7SLaN9poWy5
         cJ58+g29zQdyIUsLPAJ6EkKybHcvdYBI4HTJH/k68RmenCxF04B+yp0ljTotzATloDtE
         KVPJBu+jZZE1+vsADQbNfnXQoIuuwNLZwyVINL30qknzaDmZV+XS7Q7Jiu4s+qkKAqZo
         8uG+t3EYnKvnyCFZgpU4olQDFTN+IH54ZAUr9pHODTPwFi/3WBxkYVFw7wVQv6v1r4Ll
         hnhg==
X-Gm-Message-State: AB4q+uG8doGXNR0oaXfmM29Xwxxc76VXElOGPcHVFSgJn6ehLEP1y8O6
	0y18UVsbvpxjvL6Z4saEP3WYtPnaZx4tKMn7oBe685BhefrBCJ76RrqMed5MaPEVlI8=
X-Gm-Gg: AZFdTZff2EBWF4T4gxWmR1iI3HQgyYSR+T2E0zXyUrtUUAtGk8iaYRlUkPFC44JbInj
	LKonBLCpZyEJZHsiJnTMVaykTd7Gpfgr/O1XYHhNM2XMx3RCTZr7rXPoFArQrOXa7I6TRGTA2LB
	1DMdOwSR7EDpVseuMZ37GnBn9sVORgDuVQ04PYq7Kf8p3DCXZofoYo5M0uff+mvR5Z835ryLpdT
	dzohBX2GA/IRQRnM51RJx6zHM/QZ4TU8ztBv4/2BbGYXz2407Wj8VyW6MzXHhcmWf2mMhZ1DCML
	395XzSqBebOQWhZ+SriQFJMaKbohK6nYy03PAz33bEBu5b+VQAKzKpvK0YCzZv4voqe9X1gqNbj
	MXhzI5Z7DTV5d7SbJrlPtABlQ1j3KgxQaIFYmRKE0zj3+eehCVWBShy5e5YKi3RAgamqCfjT5mc
	3bD1Vhe3yPtxh0/R4umA6UVSg+41NvRp//QQi2Y0hBtmicMhO1yezfRDyZu/iyfARI2GH6N9DYU
	chqNG9HqlH/BxXc7dP8z7klFZaoPbut9DeLXHw/wcth5+j2oFgeJAvBMgsEJa8smHMjnMznJ83U
	R1mPswX5QW2NCcxmY6dEH+8IvTwm8O58TxZc7cBGHC+o6CifB1V0H5lfBzOCrw4GL9EYLdkj
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr33279244eec.22.1798583599374;
        Tue, 29 Dec 2026 14:33:19 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm40696695eec.6.2026.12.29.14.33.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:33:18 -0800 (PST)
Date: Tue, 29 Dec 2026 14:33:18 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 11/17] nvme-rdma: Use CCR to recover controller that
 hits an error
Message-ID: <20261229223318.GH1108563-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-12-mkhalfella@purestorage.com>
 <sashiko-outbox-286859@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286859@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_143320_977245_F894CF02 
X-CRM114-Status: GOOD (  44.25  )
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

On Thu 2026-12-24 04:28:24 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] nvme-rdma: nvme_rdma_timeout() completes I/O during fencing if
>   deleted
> - [Medium] nvme: nvme_find_ctrl_ccr() skips lower-cntlid controllers in
>   unsorted list
> - [Medium] nvme: missing try_module_get() in nvme_find_ctrl_ccr() allows
>   UAF on unload
> - [Medium] nvme-rdma: fencing_work on nvme_wq stalls ccr_work under
>   reclaim/load
> - [Low] nvme: 32-bit overflow in nvme_fence_timeout_ms() and
>   msecs_to_jiffies()
> --
> 
> commit e18e4e4fd37845a3e819de1d0836fb08b7bbfcb0
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme-rdma: Use CCR to recover controller that hits an error
> 
> This commit transitions a live nvme-rdma controller to NVME_CTRL_FENCING on
> error and runs nvme_fence_ctrl() from ctrl->fencing_work before starting
> error recovery.  It also rearms timed-out requests while in
> NVME_CTRL_FENCING and flushes fencing_work in nvme_rdma_stop_ctrl().
> 
> > diff --git a/drivers/nvme/host/rdma.c b/drivers/nvme/host/rdma.c
> > index c45e45dec2878..66988c17755c4 100644
> > --- a/drivers/nvme/host/rdma.c
> > +++ b/drivers/nvme/host/rdma.c
> 
> [ ... ]
> 
> > @@ -1147,6 +1149,26 @@ static void nvme_rdma_reconnect_ctrl_work(struct work_struct *work)
> >  	nvme_rdma_reconnect_or_remove(ctrl, ret);
> >  }
> >  
> > +static void nvme_rdma_fencing_work(struct work_struct *work)
> > +{
> > +	struct nvme_rdma_ctrl *rdma_ctrl = container_of(work,
> > +			struct nvme_rdma_ctrl, fencing_work);
> > +	struct nvme_ctrl *ctrl = &rdma_ctrl->ctrl;
> > +	unsigned long rem;
> > +
> > +	/* Skip fencing if the controller has been deleted */
> > +	if (nvme_ctrl_state(ctrl) != NVME_CTRL_FENCING)
> > +		return;
> > +
> > +	rem = nvme_fence_ctrl(ctrl);
> > +	if (rem)
> > +		dev_info(ctrl->device, "CCR failed, starting error recovery\n");
> > +
> > +	nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED);
> > +	if (nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
> > +		queue_work(nvme_reset_wq, &rdma_ctrl->err_work);
> > +}
> 
> [Severity: Medium]
> Can nvme_fence_ctrl() skip remaining live source controllers when CCR fails
> on the first candidate?
> 
> nvme_init_subsystem() appends controllers to subsys->ctrls in connection
> order via list_add_tail(), so the list is not sorted by cntlid.  However,
> nvme_find_ctrl_ccr() breaks on the first live entry with
> ctrl->cntlid >= min_cntlid, and nvme_fence_ctrl() advances
> min_cntlid = sctrl->cntlid + 1 after a failed attempt.
> 
> If subsys->ctrls holds cntlid 10 followed by cntlid 5 and CCR fails on 10,
> min_cntlid becomes 11 and the next lookup skips cntlid 5 instead of trying
> it, causing CCR fencing to fail prematurely.  Selecting the candidate with
> the smallest cntlid >= min_cntlid across the full list (or keeping
> subsys->ctrls sorted) would avoid this.

This is the same issue reported on patch 8. A controller can only be
missed after CCR has already failed on another one, and in that case we
fall back to time-based recovery. I will address it in a follow-up
patch.

> 
> [Severity: Medium]
> Can nvme_put_ctrl_ccr() trigger a use-after-free in unloaded module memory
> if the source controller belongs to another transport module?
> 
> nvme_find_ctrl_ccr() pins the source controller with nvme_get_ctrl() and
> blk_get_queue(), but does not take a module reference with
> try_module_get(ctrl->ops->module).  In a mixed-transport subsystem (for
> example, nvme-rdma fencing via an nvme-tcp controller), unloading the
> source transport module can complete while nvme_issue_wait_ccr() sleeps:
> 
> kworker (nvme-rdma)               rmmod nvme_tcp
> nvme_rdma_fencing_work()
>   nvme_fence_ctrl()
>     nvme_find_ctrl_ccr()
>       nvme_get_ctrl(sctrl)
>     wait_for_completion_timeout()
>                                   nvme_tcp_cleanup_module()
>                                     nvme_delete_ctrl(sctrl)
>                                     flush_workqueue(nvme_delete_wq)
>                                       nvme_put_ctrl(sctrl)  /* ref > 0 */
>                                   /* nvme_tcp.ko unloads */
>     nvme_put_ctrl_ccr(sctrl)
>       nvme_put_ctrl(sctrl)
>         nvme_free_ctrl(sctrl)
>           sctrl->ops->free_ctrl()  <-- use-after-free
> 
> Pinning ctrl->ops->module with try_module_get() in nvme_find_ctrl_ccr() and
> releasing it in nvme_put_ctrl_ccr() would keep the transport module loaded
> until fencing is done with sctrl.

This is the same issue reported on patch 10. I changed
nvme_find_ctrl_ccr() to take a reference on the source controller's
transport module, and nvme_put_ctrl_ccr() to drop it.

> 
> [Severity: Low]
> Can nvme_fence_timeout_ms() overflow 32-bit arithmetic or get truncated by
> msecs_to_jiffies() for large keep_alive_tmo values?
> 
> nvmf_parse_options() allows keep_alive_tmo up to INT_MAX, stored in the
> unsigned int ctrl->kato.  In drivers/nvme/host/nvme.h,
> nvme_fence_timeout_ms() computes 3 * ctrl->kato * 1000 (or 2 * ctrl->kato
> * 1000) in 32-bit unsigned int arithmetic before widening to unsigned long,
> so large kato values wrap modulo 2^32 to a tiny timeout and abort fencing
> prematurely.
> 
> Even without wrapping, nvme_fence_ctrl() passes the unsigned long timeout
> to msecs_to_jiffies(), which truncates to unsigned int and returns
> MAX_JIFFY_OFFSET whenever bit 31 is set, leaving an effectively infinite
> fencing deadline.

This is the same issue reported on patch 8. It takes a KATO of more than
16 days for this to overflow. That is not a realistic value, so I will
leave this as is.

> 
> [ ... ]
> 
> > @@ -1174,11 +1196,11 @@ static void nvme_rdma_error_recovery_work(struct work_struct *work)
> >  
> >  static void nvme_rdma_error_recovery(struct nvme_rdma_ctrl *ctrl)
> >  {
> > -	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_RESETTING))
> > +	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_FENCING))
> >  		return;
> >  
> > -	dev_warn(ctrl->ctrl.device, "starting error recovery\n");
> > -	queue_work(nvme_reset_wq, &ctrl->err_work);
> > +	dev_warn(ctrl->ctrl.device, "starting controller fencing\n");
> > +	queue_work(nvme_wq, &ctrl->fencing_work);
> >  }
> 
> [Severity: Medium]
> Can queuing ctrl->fencing_work onto nvme_wq stall CCR completion under
> memory reclaim or heavy load?
> 
> nvme_rdma_fencing_work() runs on nvme_wq and blocks in
> nvme_issue_wait_ccr() waiting for ccr.complete, which is only completed by
> nvme_ccr_work().  However, nvme_handle_aen_notice() queues sctrl->ccr_work
> onto the same nvme_wq.
> 
> Because nvme_wq has WQ_MEM_RECLAIM, under memory pressure it falls back to
> a single rescuer thread, so a running fencing_work blocks ccr_work until
> wait_for_completion_timeout() expires (up to kato seconds per path) and
> also starves ka_work and async_event_work on healthy controllers.  Queuing
> fencing_work on a separate WQ_UNBOUND | WQ_MEM_RECLAIM workqueue avoids
> this same-workqueue wait dependency.

This is the same issue reported on patch 10. It needs the system to be
so low on memory that nvme_wq falls back to its rescuer thread. Even
then the wait for CCR completion is bounded by KATO. I do not think this
justifies adding a new workqueue.

> 
> [ ... ]
> 
> > @@ -1985,17 +2007,19 @@ static enum blk_eh_timer_return nvme_rdma_timeout(struct request *rq)
> >  	struct nvme_rdma_ctrl *ctrl = queue->ctrl;
> >  	struct nvme_command *cmd = req->req.cmd;
> >  	int qid = nvme_rdma_queue_idx(queue);
> > +	enum nvme_ctrl_state state;
> >  
> >  	dev_warn(ctrl->ctrl.device,
> >  		 "I/O tag %d (%04x) opcode %#x (%s) QID %d timeout\n",
> >  		 rq->tag, nvme_cid(rq), cmd->common.opcode,
> >  		 nvme_fabrics_opcode_str(qid, cmd), qid);
> >  
> > -	if (nvme_ctrl_state(&ctrl->ctrl) != NVME_CTRL_LIVE) {
> > +	state = nvme_ctrl_state(&ctrl->ctrl);
> > +	if (state != NVME_CTRL_LIVE && state != NVME_CTRL_FENCING) {
> >  		/*
> > -		 * If we are resetting, connecting or deleting we should
> > -		 * complete immediately because we may block controller
> > -		 * teardown or setup sequence
> > +		 * If fencing has finished or we are resetting, connecting,
> > +		 * or deleting we should complete immediately because we may
> > +		 * block controller teardown or setup sequence
> >  		 * - ctrl disable/shutdown fabrics requests
> >  		 * - connect requests
> >  		 * - initialization admin requests
> > @@ -2011,7 +2035,9 @@ static enum blk_eh_timer_return nvme_rdma_timeout(struct request *rq)
> >  
> >  	/*
> >  	 * LIVE state should trigger the normal error recovery which will
> > -	 * handle completing this request.
> > +	 * handle completing this request. In FENCING state the request must
> > +	 * not be completed before fencing has finished, so just rearm the
> > +	 * timer and let the error recovery pick it up.
> >  	 */
> >  	nvme_rdma_error_recovery(ctrl);
> >  	return BLK_EH_RESET_TIMER;
> 
> [Severity: High]
> Can nvme_rdma_timeout() complete an in-flight request before fencing
> finishes if the controller is deleted concurrently?
> 
> nvme_change_ctrl_state() allows an immediate transition from
> NVME_CTRL_FENCING to NVME_CTRL_DELETING (for instance during HCA removal in
> nvme_rdma_remove_one() or an administrative disconnect).  While
> nvme_rdma_stop_ctrl() then waits in flush_work(&ctrl->fencing_work),
> nvme_rdma_timeout() sees NVME_CTRL_DELETING instead of NVME_CTRL_FENCING:
> 
> CPU0                              CPU1
> nvme_rdma_fencing_work()
>   nvme_fence_ctrl()
>     /* waiting on CCR */
>                                   nvme_delete_ctrl()
>                                     nvme_change_ctrl_state(DELETING)
>                                     nvme_rdma_stop_ctrl()
>                                       flush_work(&ctrl->fencing_work)
> <timeout work>
> nvme_rdma_timeout(rq)
>   state == NVME_CTRL_DELETING
>   nvme_rdma_complete_timed_out(rq)  <-- completes while unfenced
> 
> nvmf_complete_timed_out_request() completes rq with
> NVME_SC_HOST_ABORTED_CMD, which nvme_decide_disposition() treats as a path
> error and fails over immediately to another multipath controller.  Retrying
> an in-flight write on another path before CCR completes can cause silent
> data corruption.

Yes, this is the known limitation described in the cover letter and in
the commit message of patch 7. Requests of a controller deleted while
fencing complete as in any other delete. This is not specific to RDMA
and will be addressed separately.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=11

