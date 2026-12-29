Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC126606A31F
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 22:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lLMLh9F9;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=TFNWAddi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=n34zKcsWvKCP18lqQ1fs5uojrIir/CW9a0MeG/V1YcA=; b=lLMLh9F97WVbmFDio3w1xnsGQP
	zWwnB2ODkDi0WE20oAsrTPZvrFrruW56iQ6thKp5DOpBiftYS99nxbfCp0AJSXXHg2m8MBJF3U5pT
	Ay43IHj050yjmVXoSEZmoXEoc6L+fTD9li8ThOmrRAH7aB2PjOf2kRE2FIRYoA2SRdm339gRNO6Kd
	UDQtE3MA6VfBN1rVGn+3ASUxyK8k4uIKsyswIEMkzLAZZsJE5/7N4bfYxOkf76xAWAGeBk71TBZX0
	dbj6Gvy0Z3MuWEFJx5sBpGx24wnZQKQTykACUMf8xVlJir7yNE/DxdK85Tj9tL5uLFSR+Rix0Yr5M
	W//EIxpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xifhU-00000004hvl-05NW;
	Tue, 29 Dec 2026 22:29:48 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xifhR-00000004hvM-1YMW
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 22:29:47 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38aa699ce1cso11184201eec.1
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 14:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798583384; x=1799188184; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n34zKcsWvKCP18lqQ1fs5uojrIir/CW9a0MeG/V1YcA=;
        b=TFNWAddieTAUCN7PihO9aTLxmfsCHCfff5dNo9p//R/wcf77dI8uW6EuhsDg/jHmUk
         XqIsKpqJzE+nPZh6URkbD0DbKloB4iDr3xOPE+0D+cOokK7IWTAIvpJBqkeFbWHOLB97
         KBS7PCA+PMlLrFVY7ii0G7cPcQHPlEQk+sNOLwt+NO8xpaWRzHNG54LGjcPzc3vU55kq
         uU2TT55MW4v8aWG9zUZDiGCKjk3XxXq6Q3D8IIw2u+UqbCR0SBMndfJgsBjAdoelehsG
         Fzv9PGQfbr/6QbqYTbBA8vdl8Q9Q+vj+kQS2I/ueCD0yRKffKLr33T7xsyGso2Iamk6A
         /sVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583384; x=1799188184;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n34zKcsWvKCP18lqQ1fs5uojrIir/CW9a0MeG/V1YcA=;
        b=rlC6ZN2YQoWYnTHY8tHSYqU1/z1USGu526FqeKZ32rUtpBbtzNpgVAKx9EPefaRU5/
         gW4ZxSEiOT4SixQr8dVtIszsVpkqpunOewWe7pD/x5rTZKvNAOO1Wviq3PCszqa4l9Nd
         ww3FqUyR94GFkMGDXepxy8i/J3laUfndJpu15Hwv+33nKfe9ygXRFPaI+9bgdAEgGJTs
         XYjyojCKYItF4xUccbCDqvjOKnrGtdkzedZEtV0mvH/2AzZLjSeqt8uiDDERBRbEWFlt
         XlHo1MgbsB9xO9lN//ZUx4AnaUiXqQbPfzklhsAWg6U50hsgt6miTCraBtcVPXz8SEAT
         3Nhg==
X-Gm-Message-State: AB4q+uFPRtvnsdBHdmBobRhcPCJak12FcBsrSqajcfpaDAKeyxNQmMah
	k8fRJ0mFORORh9br9Avjylv/q4gOzkLVxTGRq6jJoOIjl/KUgVFW4Sp/LrTRgwB6SUbii56Mcck
	By7IH
X-Gm-Gg: AZFdTZepbKupFCONVuNJXGs+2hFkh7SxrYBzWgsM27sXh43ViOuRE/IuNNtd+tgOQ+v
	V7Womm5QJeYlBte456yaj2fExFVhmJ3vKPoLARuI+AVw6jJpM3fI8rMzvsYJLET+OyVfjbPrS1Y
	MYTtAFFYmtM5RAGDIn99mCMLtbOe6esyJE35IY6Z7XMX+g+UrJmPA5S4qibLKs9zkw9dKyvH4ZG
	h7hyAvC3zgxutGLIE/oQKka6pdo9MYuAPKK2F7jf2kCH7bqNFJE7a975A+kLKHEXnUEk6CS/Rif
	aEU1ESiebNqlQdGRiik/wHjezbT0Re3qYzFUfgYNtdnMchLrvINjaZNaFPHSkJVVw32ncN9hfob
	CJpR3Zvw44qVj4rZbjjAoQo9GJc3JSP77DyNPADpGDDZBXDADFtjWPyVL2Fpq+58YmFsZIfG2DU
	bIcI22QZKgUN2483VeNJgfDjzmSGab4JIER7mea0GhXQcLXa9RhtpTwNQyLHIin/PT7czENYdJi
	O57ppt1zrv+xE0bq3+s2YfVHxEkGQeaZ7TItYZkHMckNi3WnQWi/fzEWON8NlYaLu4J9StE5VIw
	bdoWhMUh1Hva25XsDrJ7iikZjOgTcjzdrm8JrWxMM2/PmaFFSD6Y9HrAT1ODWX5mD4snRWY=
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id 5a478bee46e88-38b27845c59mr34781654eec.10.1798583383502;
        Tue, 29 Dec 2026 14:29:43 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm100268911eec.4.2026.12.29.14.29.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:29:42 -0800 (PST)
Date: Tue, 29 Dec 2026 14:29:41 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 10/17] nvme-tcp: Use CCR to recover controller that
 hits an error
Message-ID: <20261229222941.GG1108563-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-11-mkhalfella@purestorage.com>
 <sashiko-outbox-286866@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286866@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_142945_553037_7A27105F 
X-CRM114-Status: GOOD (  42.12  )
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

On Thu 2026-12-24 04:34:05 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [High] nvme-tcp: nvme_tcp_try_send() fails in-flight writes during
>   NVME_CTRL_FENCING
> - [High] nvme-tcp: two-step FENCED->RESETTING race in
>   nvme_tcp_fencing_work()
> - [Medium] nvme: nvme_find_ctrl_ccr() skips lower-cntlid controllers in
>   unsorted list
> - [Medium] nvme-tcp: delete during NVME_CTRL_FENCING skips err_work and
>   stalls teardown
> - [Medium] nvme: integer overflow and truncation in
>   nvme_fence_timeout_ms()
> - [Medium] nvme-tcp: uncancelled failfast_work UAF on delete racing with
>   error recovery
> - [Medium] nvme: missing module ref in nvme_find_ctrl_ccr() allows
>   unload UAF
> - [Medium] nvme-tcp: queueing fencing_work on nvme_wq can starve
>   nvme_ccr_work()
> --
> 
> commit e38331269160c09e9b455cd60155d213b395a384
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme-tcp: Use CCR to recover controller that hits an error
> 
> This commit updates NVMe-TCP error recovery to transition a live controller
> to NVME_CTRL_FENCING and attempt Cross-Controller Reset (CCR) in
> fencing_work before moving to NVME_CTRL_RESETTING.  It also rearms timed-out
> requests during fencing and flushes fencing_work when stopping the
> controller.
> 
> > diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
> > index 66adac8808172..3ae6bad7b49e2 100644
> > --- a/drivers/nvme/host/tcp.c
> > +++ b/drivers/nvme/host/tcp.c
> 
> [ ... ]
> 
> > @@ -672,11 +673,11 @@ static void nvme_tcp_init_recv_ctx(struct nvme_tcp_queue *queue)
> >  
> >  static void nvme_tcp_error_recovery(struct nvme_ctrl *ctrl)
> >  {
> > -	if (!nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
> > +	if (!nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCING))
> >  		return;
> >  
> > -	dev_warn(ctrl->device, "starting error recovery\n");
> > -	queue_work(nvme_reset_wq, &to_tcp_ctrl(ctrl)->err_work);
> > +	dev_warn(ctrl->device, "starting controller fencing\n");
> > +	queue_work(nvme_wq, &to_tcp_ctrl(ctrl)->fencing_work);
> >  }
> 
> [Severity: Medium]
> Can queueing fencing_work on nvme_wq starve nvme_ccr_work() under memory
> pressure?
> 
> nvme_tcp_fencing_work() sleeps in nvme_issue_wait_ccr() waiting on
> ccr.complete, which is signaled by nvme_ccr_work() on the same nvme_wq
> (WQ_MEM_RECLAIM) workqueue.  When memory reclaim stalls worker creation and
> falls back to nvme_wq's single rescuer thread, blocking the rescuer in
> fencing_work prevents nvme_ccr_work() from running until the timeout
> expires and starves keep-alive work on healthy sibling controllers.
> 
> Queueing fencing_work (or ccr_work) on a separate WQ_MEM_RECLAIM workqueue
> would avoid sharing a rescuer between waiter and waker.

This needs the system to be so low on memory that nvme_wq falls back to
its rescuer thread. Even then the wait for CCR completion is bounded by
KATO, after that we try another path or fall back to time-based
recovery. I do not think this justifies adding a new workqueue.

> 
> [ ... ]
> 
> > @@ -3005,6 +3006,26 @@ static void nvme_tcp_reconnect_ctrl_work(struct work_struct *work)
> >  	nvme_tcp_reconnect_or_remove(ctrl, ret);
> >  }
> >  
> > +static void nvme_tcp_fencing_work(struct work_struct *work)
> > +{
> > +	struct nvme_tcp_ctrl *tcp_ctrl = container_of(work,
> > +			struct nvme_tcp_ctrl, fencing_work);
> > +	struct nvme_ctrl *ctrl = &tcp_ctrl->ctrl;
> > +	unsigned long rem;
> > +
> > +	/* Skip fencing if the controller has been deleted */
> > +	if (nvme_ctrl_state(ctrl) != NVME_CTRL_FENCING)
> > +		return;
> > +
> > +	rem = nvme_fence_ctrl(ctrl);
> 
> [Severity: Medium]
> Will nvme_fence_ctrl() prematurely abandon CCR when sibling controllers are
> not ordered by cntlid?
> 
> nvme_init_subsystem() appends controllers to subsys->ctrls in connection
> order via list_add_tail(), but nvme_find_ctrl_ccr() breaks on the first
> matching controller with ctrl->cntlid >= min_cntlid rather than selecting
> the minimum eligible cntlid.  If CCR fails on a higher-cntlid controller
> listed before a lower-cntlid sibling (for example cntlid 5 before cntlid 2),
> advancing min_cntlid to sctrl->cntlid + 1 skips the untried lower-cntlid
> controller and abandons CCR even though a healthy source path exists.

This is the same issue reported on patch 8. A controller can only be
missed after CCR has already failed on another one, and in that case we
fall back to time-based recovery. I will address it in a follow-up
patch.

> 
> [Severity: Medium]
> Could large keep_alive_tmo values overflow the fencing timeout calculations?
> 
> nvmf_parse_options() accepts any non-negative int for keep_alive_tmo, but
> nvme_fence_timeout_ms() computes 3 * ctrl->kato * 1000 (or 2 * ctrl->kato *
> 1000) in 32-bit unsigned int arithmetic before widening to unsigned long,
> which can wrap to a tiny timeout and abort fencing early.
> 
> In addition, nvme_fence_ctrl() passes that unsigned long to
> msecs_to_jiffies(unsigned int), truncating upper bits and mapping values
> with bit 31 set to MAX_JIFFY_OFFSET, and secs_to_jiffies(ictrl->kato) in
> nvme_issue_wait_ccr() overflows 32-bit unsigned int when
> kato > UINT_MAX / HZ.

This is the same issue reported on patch 8. It takes a KATO of more than
16 days for this to overflow. That is not a realistic value, so I will
leave this as is.

> 
> [Severity: Medium]
> Is there a use-after-free if a cross-transport source controller's module
> is unloaded during CCR?
> 
> nvme_find_ctrl_ccr() pins sctrl with blk_get_queue() and nvme_get_ctrl()
> without taking a module reference via try_module_get(ctrl->ops->module):
> 
> CPU0                                CPU1
> nvme_tcp_fencing_work()
>   nvme_find_ctrl_ccr()
>     nvme_get_ctrl(sctrl)
>   nvme_issue_wait_ccr()
>     wait_for_completion_timeout()
>                                     rmmod nvme_rdma
>                                       nvme_rdma_cleanup_module()
>                                         nvme_delete_ctrl(sctrl)
>                                         flush_workqueue(nvme_delete_wq)
>                                       module memory freed
>   nvme_put_ctrl_ccr(sctrl)
>     nvme_put_ctrl(sctrl)
>       nvme_free_ctrl(sctrl)
>         ctrl->ops->free_ctrl(sctrl)  <-- use-after-free
> 
> Taking a module reference in nvme_find_ctrl_ccr() and releasing it in
> nvme_put_ctrl_ccr() would keep the source transport module pinned while CCR
> is in flight.

Yes, this can happen if the two controllers use different transports. I
changed nvme_find_ctrl_ccr() to take a reference on the source
controller's transport module, and nvme_put_ctrl_ccr() to drop it.

> 
> > +	if (rem)
> > +		dev_info(ctrl->device, "CCR failed, starting error recovery\n");
> > +
> > +	nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED);
> > +	if (nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
> > +		queue_work(nvme_reset_wq, &tcp_ctrl->err_work);
> > +}
> 
> [Severity: High]
> Can another caller steal the NVME_CTRL_FENCED to NVME_CTRL_RESETTING
> transition between these two nvme_change_ctrl_state() calls and prevent
> err_work from being queued?
> 
> nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED) wakes ctrl->state_wq and
> drops ctrl->lock, allowing a waiter such as nvmf_subsystem_reset() to claim
> NVME_CTRL_RESETTING first:
> 
> CPU0                                CPU1
>                                     nvmf_subsystem_reset()
>                                       nvme_wait_reset(ctrl)
>                                         wait on ctrl->state_wq
> nvme_tcp_fencing_work()
>   nvme_change_ctrl_state(FENCED)
>     wake_up_all(&ctrl->state_wq)
>                                         nvme_change_ctrl_state(RESETTING)
>                                         reg_write32(NSSR) fails
>                                         returns without scheduling reset
>   nvme_change_ctrl_state(RESETTING)
>     returns false; err_work skipped  <-- ctrl stuck in RESETTING
> 
> An arriving NVME_AER_NOTICE_FW_ACT_STARTING AEN or a concurrent
> nvme_reset_ctrl() can hit the same gap, either bouncing the fenced
> controller straight back to NVME_CTRL_LIVE in nvme_fw_act_work() or running
> nvme_reset_ctrl_work() on the broken socket instead of err_work.

This was raised on v7 [1]. nvmf_subsystem_reset() leaving the controller
in RESETTING after a failed NSSR write is a pre-existing issue. If
nvme_reset_ctrl() wins instead, the fence is already over, so it does
not matter which path resets the controller. A firmware activation AEN
can race with error recovery the same way today.

[1] https://lore.kernel.org/all/20261118022945.GI1670230-mkhalfella@purestorage.com/

> 
> [ ... ]
> 
> > @@ -3045,6 +3066,7 @@ static void nvme_tcp_teardown_ctrl(struct nvme_ctrl *ctrl, bool shutdown)
> >  static void nvme_tcp_delete_ctrl(struct nvme_ctrl *ctrl)
> >  {
> >  	nvme_tcp_teardown_ctrl(ctrl, true);
> > +	cancel_work_sync(&to_tcp_ctrl(ctrl)->fencing_work);
> >  }
> 
> [Severity: Medium]
> Does deleting a controller while nvme_tcp_error_recovery() is running leave
> ctrl->failfast_work armed after the controller is freed?
> 
> nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCING) calls
> nvme_start_failfast_work() after dropping ctrl->lock, so a concurrent
> delete can pass nvme_stop_failfast_work() in the same preemption window
> that cancel_work_sync(&fencing_work) handles:
> 
> CPU0                                CPU1
> nvme_tcp_io_work()
>   nvme_tcp_error_recovery()
>     nvme_change_ctrl_state(FENCING)
>       spin_unlock(&ctrl->lock)
>                                     nvme_delete_ctrl()
>                                       nvme_change_ctrl_state(DELETING)
>                                       nvme_stop_ctrl()
>                                         nvme_stop_failfast_work()
>       nvme_start_failfast_work()
>     queue_work(&fencing_work)
>                                       nvme_tcp_delete_ctrl()
>                                         nvme_tcp_teardown_ctrl()
>                                         cancel_work_sync(&fencing_work)
>                                       nvme_uninit_ctrl()
>                                         nvme_put_ctrl() -> kfree(ctrl)
>                                     failfast_work fires  <-- use-after-free
> 
> Cancelling ctrl->failfast_work here (or in nvme_uninit_ctrl()) after
> teardown drains error-recovery callers would prevent the use-after-free.

This is the same issue reported on patch 7. I changed
nvme_change_ctrl_state() to start the timer with ctrl->lock held, so it
can not be started after the controller has moved to DELETING. If it was
started before that, nvme_stop_ctrl() cancels it.

> 
> [ ... ]
> 
> > @@ -3080,6 +3102,7 @@ static void nvme_reset_ctrl_work(struct work_struct *work)
> >  
> >  static void nvme_tcp_stop_ctrl(struct nvme_ctrl *ctrl)
> >  {
> > +	flush_work(&to_tcp_ctrl(ctrl)->fencing_work);
> >  	flush_work(&to_tcp_ctrl(ctrl)->err_work);
> >  	cancel_delayed_work_sync(&to_tcp_ctrl(ctrl)->connect_work);
> >  }
> 
> [Severity: Medium]
> Will deleting a controller during NVME_CTRL_FENCING skip err_work and stall
> teardown until request timeouts expire?
> 
> When nvme_delete_ctrl() transitions the controller from NVME_CTRL_FENCING
> to NVME_CTRL_DELETING, nvme_tcp_fencing_work() either returns early or
> fails nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING), so err_work is
> never queued.  nvme_tcp_stop_ctrl() then returns with dead TCP queues still
> marked NVME_TCP_Q_LIVE and in-flight requests uncancelled.
> 
> nvme_do_delete_ctrl() next blocks in nvme_remove_namespaces() waiting for
> stuck I/O to time out (up to io_timeout), and nvme_tcp_teardown_ctrl() ->
> nvme_disable_ctrl() submits a synchronous Property Set on the dead admin
> socket (up to admin_timeout).

Yes, but this only delays the delete. In DELETING state
nvme_tcp_timeout() completes the requests as they time out, so the delay
is bounded by the I/O and admin timeouts. The same happens today when a
LIVE controller is deleted while its connection is broken. I will leave
this as is.

> 
> [ ... ]
> 
> > @@ -3182,17 +3205,19 @@ static enum blk_eh_timer_return nvme_tcp_timeout(struct request *rq)
> >  	struct nvme_tcp_cmd_pdu *pdu = nvme_tcp_req_cmd_pdu(req);
> >  	struct nvme_command *cmd = &pdu->cmd;
> >  	int qid = nvme_tcp_queue_id(req->queue);
> > +	enum nvme_ctrl_state state;
> >  
> >  	dev_warn(ctrl->device,
> >  		 "I/O tag %d (%04x) type %d opcode %#x (%s) QID %d timeout\n",
> >  		 rq->tag, nvme_cid(rq), pdu->hdr.type, cmd->common.opcode,
> >  		 nvme_fabrics_opcode_str(qid, cmd), qid);
> >  
> > -	if (nvme_ctrl_state(ctrl) != NVME_CTRL_LIVE) {
> > +	state = nvme_ctrl_state(ctrl);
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
> > @@ -3208,7 +3233,9 @@ static enum blk_eh_timer_return nvme_tcp_timeout(struct request *rq)
> >  
> >  	/*
> >  	 * LIVE state should trigger the normal error recovery which will
> > -	 * handle completing this request.
> > +	 * handle completing this request. In FENCING state the request must
> > +	 * not be completed before fencing has finished, so just rearm the
> > +	 * timer and let the error recovery pick it up.
> >  	 */
> >  	nvme_tcp_error_recovery(ctrl);
> >  	return BLK_EH_RESET_TIMER;
> 
> [Severity: High]
> Does nvme_tcp_try_send() still complete in-flight write requests during
> NVME_CTRL_FENCING before CCR finishes?
> 
> Because TCP queues remain active until err_work tears them down, a send
> error in nvme_tcp_try_send() triggers fencing and immediately fails the
> request with NVME_SC_HOST_PATH_ERROR:
> 
> drivers/nvme/host/tcp.c:nvme_tcp_try_send() {
> 	...
> 	if ((req->offset || req->state != NVME_TCP_SEND_CMD_PDU) &&
> 	    !(READ_ONCE(queue->sock->sk->sk_shutdown) & SEND_SHUTDOWN)) {
> 		WRITE_ONCE(queue->wr_enabled, false);
> 		nvme_tcp_error_recovery(&queue->ctrl->ctrl);
> 	}
> 	nvme_tcp_fail_request(queue->request);
> 	nvme_tcp_done_send_req(queue);
> 	...
> }
> 
> The same happens in the !queue->wr_enabled branch earlier in
> nvme_tcp_try_send().  For a multi-PDU or multi-R2T write whose command and
> earlier H2CData PDUs already reached the target, nvme_decide_disposition()
> immediately fails the request over to another path before CCR completes,
> violating the fencing invariant and risking data corruption.

This was raised on v7 [1]. The request that fails here has not been
completely sent to the target, so the target can not finish processing
it because it is missing data. It is okay to complete the request
immediately.

[1] https://lore.kernel.org/all/20261118022945.GI1670230-mkhalfella@purestorage.com/

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=10

