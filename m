Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA6E606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 22:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VPJSW9ZV;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=LONJURDh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=okVn6ZwE7y5ZNHW9Y2vma5x+QPIqqoFQFlJxMtujk3M=; b=VPJSW9ZVewkCHuaioVh98G/2an
	QHwdqObpiAsoAHeeiZPVfoZ3V9A44kPZICbr+TZ+n0L3u+4H2hyZKpM0ObYnflNjjZUism+p7Pv7S
	Xx8is6ricXywKd11uwlHJBVpY7FacAgFUL3LL96ev6DJF/EmSaiYvYaLEpCZO2Lznou6RFwoWQgA0
	mwaYoZ2JOc8JImBBdcZXfLxNg+TdYQGrSvXtC2VP3lJzxsaOo3o9M8UBm1/yJhBtJY6q+E27rIEvw
	pjqy9MccZZMhhY/rCdvIEvloHQP7N5v4HUaFXGW/7m9GQ5NVHbnxU37RVu5RfaIVUNA0kRF5tIte8
	h5Y/FVrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1uO-00000006S6X-3UnF;
	Wed, 30 Dec 2026 22:12:36 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1uL-00000006S69-2QGS
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 22:12:35 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38aa42d64daso12716690eec.0
        for <linux-nvme@lists.infradead.org>; Wed, 30 Dec 2026 14:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798668753; x=1799273553; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=okVn6ZwE7y5ZNHW9Y2vma5x+QPIqqoFQFlJxMtujk3M=;
        b=LONJURDh6mib22klk/JtPftwmpADVC6cjEDB4xZt1CIMugokeSMYPXiewO+qygnHB+
         RpNRgYIOeFwzQLD22DmUpkXQtlK/2noFdgodhH/nfdEd2ug1pQ1owhpRrX6igFjOZ01r
         fSgQTAEFPUk/wMyyDADkBV4L4lvmD23FCjHDEmM5UE74sSq95Rkr5mIHvF9X9p96bw4u
         G148g9v8KduPfT/VEJZ63vZwT5p5otAgXHhktPOsGVrJmb/597QNUNyMkm8MHoLLsx2D
         UM9Qn9Bl55AeGUsaTXMo+rfOCEF/cdFaFLElnxDKOglllQbYNMT6zdP8cIjkJj6RZM47
         goiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798668753; x=1799273553;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=okVn6ZwE7y5ZNHW9Y2vma5x+QPIqqoFQFlJxMtujk3M=;
        b=rbFDMT2VSiDr1kJdG/GwopaXSlAmo/JY+ydwj2YBEaLKnK8kz47nM8Gf6vIIf+Nm2e
         eyIYHTfiQJPJTqQian2bnBQXYMZA/R2C2DJgAYHDwTswNIMeetOFXoYy/OsIVpXmMsFs
         tB1IZhI8nOTTiLYI8L90ZLelFWTXnfQlGlQHU5tAkSmPn9LvkkpMKZBltYqOCrC0fpRj
         3ZxX2E1I//TbjzLm51qVbyGojRDQaXaoSBpb9l8bl9JZHU/He6ePKOoj8lQFu5+ZWfls
         lI3FYcurAnLDWW48bd1sD8fncjCr9lAy9er9xHsXztYXP3tBRKzlMA2DDTeWzBCf0N5k
         qUhw==
X-Gm-Message-State: AB4q+uH6s5QKkSxLFtNXGRmxIL4/jfJBqNXYrPa/jGJUizzOX5GzMQ/b
	f9FQYTO2Yydh9t9OCifGuxDmEe/Lofn/san+MO6yhhSmezTFRyLdI+wxU2LRz3Oi1nWf+DvtA04
	RDgzd
X-Gm-Gg: AZFdTZcWuU5JQ+8yijvG82t3flwM1c/9Rvza7eheM56Aclf+B8QPDRPC8+o6NrIIFxG
	6Z1cUpdBojZp17BHMlSLcqRcSlB1hMxMzyAlts00yHNQMF0zGNWYJ40iJJuqoRfz6lXm131AAU6
	Y2/Evmame+CRKYcpyNVW9n5VpdSl5gvxA7XtjAtiQVxU+0l0tLa8Q+hcRtVpeciKRjoubE8YtKx
	uvEecHZV4q7S2/9lqctCW/n8uWvAThVJ49xUPdQRXp6Xy6DiyT8tkkgQxyd0MHgKTHYKKMqpR16
	+Qp8R8Wu38eIkz1T4EEaHMIL/AS+lRhquowExhSFiXMY4zofQOMhLOVBHGxStX5ak3Ohja+Ci8O
	dlL5zo1kagN3kc9n71u7ECACWvxCtIAQ8W1LR76ByvSY4mrYV1C6Jb96c2SYgXotqdLW0RDFpWd
	JJaZzsrXwujhPQI62ccl2alHZhEDdk6eCK1040PBKBO7o46JVcFleOdwJdNtVglV23/IMcuudeP
	4bPFdsKNthfAAgNteC5kS6Q6SuBeeCerh/WvPIAn/MWjroWJCL3yrJm2JDao5AgQtxl89QLWC41
	jQap1OebbiQacozkneajJnUGeDlvFJpeBmqEW/qYLNJ707pKhARfsDz7YhOqQfom1nxQQiY=
X-Received: by 2002:a05:7022:b18b:10b0:187:c940:21b9 with SMTP id a92af1059eb24-1c9b96c91c5mr25531759c88.30.1798668752123;
        Wed, 30 Dec 2026 14:12:32 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm102556776c88.6.2026.12.30.14.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:12:31 -0800 (PST)
Date: Wed, 30 Dec 2026 14:12:30 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 15/17] nvme-fc: Hold inflight requests while in
 FENCING state
Message-ID: <20261230221230.GL1108563-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-16-mkhalfella@purestorage.com>
 <sashiko-outbox-286879@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286879@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_141233_648917_16D72B87 
X-CRM114-Status: GOOD (  34.78  )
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

On Thu 2026-12-24 04:48:51 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] nvme-fc: fencing_work races with delete causing UAF and double
>   completion
> - [Medium] nvme-fc: AEN error races with teardown and reinit in
>   nvme_fc_fcpio_done()
> - [Medium] nvme-fc: held requests keep streaming DMA mappings past
>   localport_delete()
> - [Medium] nvme-fc: nvme_fc_fencing_work() runs nvme_fence_ctrl() after
>   ctrl deletion
> --
> 
> commit 57ff698482f19a264e4e7e0e2f7f930004cf145c
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme-fc: Hold inflight requests while in FENCING state
> 
> This commit splits nvme_fc_delete_association() into association teardown and
> a separate flush of held requests so that inflight requests failing while the
> controller is in NVME_CTRL_FENCING are held in FCPOP_STATE_HELD until
> nvme_fence_ctrl() finishes.
> 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index dba0dbb062c9d..e2174eb45607b 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> 
> [ ... ]
> 
> > @@ -1890,12 +1900,14 @@ static void nvme_fc_fencing_work(struct work_struct *work)
> >  	 */
> >  	nvme_stop_keep_alive(ctrl);
> >  	cancel_work_sync(&ctrl->async_event_work);
> > -	nvme_fc_delete_association(fc_ctrl);
> > +	if (test_and_clear_bit(ASSOC_ACTIVE, &fc_ctrl->flags))
> > +		__nvme_fc_teardown_association(fc_ctrl);
> >  
> >  	rem = nvme_fence_ctrl(ctrl);
> >  	if (rem)
> >  		dev_info(ctrl->device, "CCR failed, starting error recovery\n");
> 
> [Severity: Medium]
> Should nvme_fc_fencing_work() skip nvme_fence_ctrl() if the controller has
> already moved out of NVME_CTRL_FENCING?
> 
> If nvme_delete_ctrl() (for instance from nvme_fc_unregister_remoteport()
> with dev_loss_tmo == 0) transitions the controller to NVME_CTRL_DELETING
> while __nvme_fc_teardown_association() is waiting on ioabort_wait,
> nvme_fence_ctrl() still runs.  That stalls earlier-held requests, leaves
> queues quiesced, and blocks nvme_do_delete_ctrl() in nvme_fc_stop_ctrl()
> for up to the full CCR/CQT timeout.
> 
> Checking nvme_ctrl_state(ctrl) != NVME_CTRL_FENCING after teardown and
> jumping straight to nvme_fc_flush_held_requests() would avoid the stall
> and align with nvme_tcp_fencing_work() and nvme_rdma_fencing_work().

Same as the comment on patch 14. The check would not change much. If delete
starts right after it, the fence still runs and delete waits for it in
->stop_ctrl.

> 
> >  
> > +	nvme_fc_flush_held_requests(fc_ctrl);
> 
> [Severity: High]
> Can nvme_fc_fencing_work() race with controller deletion and cause a
> use-after-free of fc_ctrl and its tagsets, or double-complete held
> requests?
> 
> nvme_fc_start_ioerr_recovery() transitions to NVME_CTRL_FENCING, logs
> dev_warn(), and only then queues fencing_work without pinning a
> controller reference.  Because NVME_CTRL_FENCING -> NVME_CTRL_DELETING is
> allowed, a concurrent delete can flush fencing_work before it is queued,
> and nvme_fc_delete_ctrl() never calls cancel_work_sync(&ctrl->fencing_work):
> 
> CPU0                                CPU1
> nvme_fc_start_ioerr_recovery()
>   nvme_change_ctrl_state(FENCING)
>   dev_warn(...)
>                                     nvme_delete_ctrl() -> DELETING
>                                     nvme_do_delete_ctrl()
>                                       nvme_fc_stop_ctrl()
>                                         flush_work(&fencing_work)
>                                       nvme_fc_delete_ctrl()
>                                         nvme_fc_delete_association()
>                                         nvme_remove_io_tag_set()
>                                         nvme_remove_admin_tag_set()
>                                       nvme_uninit_ctrl() / put_ctrl()
>   queue_work(..., &fencing_work)
>   nvme_fc_ctrl_put(ctrl)            <-- ctrl freed
>                                     nvme_fc_fencing_work()
>                                       nvme_fc_flush_held_requests()
>                                         <-- use-after-free
> 
> Even if fc_ctrl stays alive (e.g. an open char device),
> nvme_remove_io_tag_set() and nvme_remove_admin_tag_set() free the tagsets
> and destroy admin_q without clearing ctrl->tagset or ctrl->admin_tagset,
> so the unconditional nvme_fc_flush_held_requests() still dereferences freed
> structures.
> 
> If fencing_work instead runs concurrently with nvme_fc_delete_association(),
> it skips teardown, unquiesces queues mid-teardown, and races
> nvme_fc_cancel_held_request() on FCPOP_STATE_HELD ops: the cmpxchg from
> COMPLETE to IDLE leaves op->state as FCPOP_STATE_HELD, so both threads can
> call nvme_cancel_request() on the same request.

Right. nvme_fc_delete_ctrl() now calls disable_work_sync() on fencing_work
before nvme_fc_delete_association(). A fencing_work that is queued late does
not run, and one that is already running finishes before the association and
the tagsets are torn down. So the two can not flush the held requests at the
same time.

> 
> [ ... ]
> 
> > @@ -2104,22 +2116,63 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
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
> > +		op_term = __nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
> >  		atomic_set(&op->state, FCPOP_STATE_IDLE);
> >  		op->flags = FCOP_FLAGS_AEN;	/* clear other flags */
> > +		if (op_term)
> > +			__nvme_fc_fcpop_count_one_down(ctrl);
> >  		nvme_fc_ctrl_put(ctrl);
> > -		goto check_error;
> > +		return;
> >  	}
> 
> [Severity: Medium]
> Can starting error recovery before the FCOP_FLAGS_AEN check race with
> teardown and reinitialization of aen_op?
> 
> For a non-aborted AEN transport error, op->state was already exchanged to
> FCPOP_STATE_COMPLETE at entry, so nvme_fc_abort_aen_ops() does not
> increment ctrl->iocnt and teardown does not wait for nvme_fc_fcpio_done():
> 
> CPU0                                CPU1
> nvme_fc_fcpio_done(aen_op)
>   atomic_xchg(&op->state, COMPLETE)
>   nvme_fc_start_ioerr_recovery()
>                                     nvme_fc_fencing_work()
>                                       __nvme_fc_teardown_association()
>                                         nvme_fc_abort_aen_ops()
>                                           (state != ACTIVE, not waited)
>                                         nvme_fc_term_aen_ops()
>                                       ... -> nvme_fc_create_association()
>                                         nvme_fc_init_aen_ops()
>                                           memset(op, 0, sizeof(*op))
>   if (op->flags & FCOP_FLAGS_AEN)
>     (false; falls through)
>   nvme_try_complete_req(NULL, ...)  <-- NULL pointer dereference
> 
> If CPU0 resumes after a new AEN is submitted, setting op->state to
> FCPOP_STATE_IDLE overwrites FCPOP_STATE_ACTIVE, letting a later teardown
> free aen_op->fcp_req.private while the LLDD still owns it.  Since AEN ops
> are never held, starting recovery after handling FCOP_FLAGS_AEN avoids this.

Right. AEN ops are never held, so there is no need to start recovery before
handling them. nvme_fc_fcpio_done() now starts recovery for an AEN op after
it is done with the op, and before it drops the controller reference.

> 
> [ ... ]
> 
> > +	if (hold && atomic_cmpxchg(&op->state, FCPOP_STATE_COMPLETE,
> > +				   FCPOP_STATE_HELD) == FCPOP_STATE_COMPLETE)
> > +		goto check_op_term;
> 
> [Severity: Medium]
> Does jumping straight to check_op_term leave streaming DMA mappings active
> past localport_delete()?
> 
> Skipping nvme_fc_complete_rq() defers nvme_fc_unmap_data() until
> nvme_fc_flush_held_requests() runs after fencing, while decrementing
> ctrl->iocnt lets __nvme_fc_teardown_association() invoke
> nvme_fc_ctlr_inactive_on_rport() and localport_delete() immediately.
> 
> If the HBA unbinds or is hot-removed once localport_delete() completes,
> DMA-API debug flags pending mappings and PCI removal can release the IOMMU
> domain before fc_dma_unmap_sg() runs.  Calling nvme_fc_unmap_data() before
> holding the op avoids keeping DMA mappings past teardown.

Right. nvme_fc_fcpio_done() now calls nvme_fc_unmap_data() before it holds
the request, so the data is unmapped before the teardown stops waiting for
the aborted requests.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=15

