Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619B2606A31F
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 20:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3KP0TwW/;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Bx+ivvGx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ej0yYb65/VuruJYXE7LlmfRHPDKvEUfYZQxiqaCwRxo=; b=3KP0TwW/beWqoeiPdobVD264V+
	gxIkt5tPtgxTmkds2hZqjRwdMazwXpuRPZ82r8EoM0vMcMsHjRqhGZXL3801cr33rix4W7ZHbKerT
	2zT0fR5JDi32T6YmEPVga+QwFPC8sWTRTAgNpqHrXtZDgqUZ3EEy1fY7p+EtfjPP3/b1GFYeetgu2
	ZAi5g7f5rOD3OC9KAJzxupvyaq+6MkZwFLnK/EYzKN8BERspiOkRseAbE+b2E+wrrniMp9zxw8oHd
	Xindi2+eKOju1jHDm8ZzDM+LtwtrNrOmAR9homYC1+a6yP/9fjznHQYfT1cDV/n2yLYVlUqTdficF
	rNNHB1bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xida3-00000004WK5-1Im0;
	Tue, 29 Dec 2026 20:13:59 +0000
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidZz-00000004WJG-3wyB
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 20:13:58 +0000
Received: by mail-dl1-x122b.google.com with SMTP id a92af1059eb24-1d6231bbce7so676722c88.0
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 12:13:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798575235; x=1799180035; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ej0yYb65/VuruJYXE7LlmfRHPDKvEUfYZQxiqaCwRxo=;
        b=Bx+ivvGxgy/aD8gogSHMtOMlXrrLptiBk6qC0BI3QDZunXwFy3Jm0w1+qinBO8LUEK
         S0KdRwGIrOb34vZuiW+WDqCtOX8PQlnPsHukxgBvE0rVsfwopNbZ7mk5wUVguZSPv0pX
         cUWvpSGkWVMPkkYBmGRBYyajwMnfSOFE74LOz+m/2vEwTvxvcb2YR0cXy2FUgGnF04Zn
         0x4UFyswXK8/vImqULyBJrISeoscFHOWsDTiLxOA4HktgZENDfFtHTgFtKTcKmmtFz4K
         i8yaRXkwYSVlBHuwryuM2Rw3oCeOLtirnfocM/7kSg7dZxjxYKxFd0aG2SckhqRWGvPM
         FzwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575235; x=1799180035;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ej0yYb65/VuruJYXE7LlmfRHPDKvEUfYZQxiqaCwRxo=;
        b=IOCmUgXmPSj4EaLs/xLC/idJblWn+6tExfnGiEukuSq7kRTAyAY5odaJTNqxF1p41f
         /HafHthE9YEQC6POIjiAeYsK3d36z5bfG8NTVFULFUtflS2SnauzvuQUUIzImMJZkE/t
         B9eZuAg60drjfosh/lf8CjFjY1nDb32wcbMLRIwxIG1T3exiZJyKnO/9/r7p7cSjJ61L
         AqzOI4GYqFIN/S8KUkdL6MjPCCmi3WZQqs8YsH/UcZGABO5mBQOVpxi9nEQcMN13sGzu
         rS77qbwwPFdtFIXNz6soBdBbzBrwOweSKVdYDpm0+pXfDnDWujEwh72sc5so+zzAM5lX
         JIrw==
X-Gm-Message-State: AB4q+uEANM9z7VBUQJZQDuFbLW0tpLz9qXjDEn1S5HFYW782sTC/knB0
	qyMoUnZyQexcFZhHgy/D3d/+RlHehLEZ322vV+rU8P6nfNyne2+G5OzJY9GRyC+kCfxOk6xjZ3S
	u0mWF
X-Gm-Gg: AZFdTZfAXNxsXZMEEW4l4K0GktW+rcU4tN6HPkX74UjqILTr8iIvn/8gFebDFhtelUF
	cqRvKFzQu5rGK840uZvVmT4TxNT17ae1pC99RV3b++nKDA4bdLX1imLhB9B5RQnJMCA6dKTGMpg
	n3TJEk9rBYNuFVQOS1NjHEyLwqPmoPnRhLbFvOJitXin3hpF9ZNrYKbiJQRwouKbbNehYX48Cjt
	uREh7tXcvjaGQKVeGfNsbTg761hr+9lZn7Yd2FebCHloOZHLd6YCAStsrHUIBoM/Yq0YYcR74Rz
	xUA4kq6tkIgAw5KTiC1ZPx60zSP0oFHNhv+DemgEK8vBz2BVnEl4FQOK30fQTQFdBk7jImtJO5w
	rkLcgyy5xOr7LH4o02fMejjsH72e4HtjDottNpwEHr5SUGpMWpqzJ44Y1nJy2J45RGve8dW+nmL
	BE184atJvrtPFCEUcDq0ucQdoV2IYyDMRg0QmgdRx/c+v+bvRxEKikQP8vo5LifVmUrMhY8oW5o
	f5fssnaSRWWnFT6PAKA0jyptGS+UEw5SPgPwaS6cS45jCCHPu7qDH3PIfDACF8EtyjovRddpMs9
	utUKsk7LqkgOuxPt8cFVQdSQiKR5KwlTjg/S/YTJDlm6qHp9C9MKIEWzMbSwDoEaGXuhm1nC
X-Received: by 2002:a05:701a:8152:10b0:1b6:2d35:8630 with SMTP id a92af1059eb24-1c9b373832dmr23274910c88.2.1798575234499;
        Tue, 29 Dec 2026 12:13:54 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c160189a4csm91528182c88.13.2026.12.29.12.13.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:13:54 -0800 (PST)
Date: Tue, 29 Dec 2026 12:13:53 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 07/17] nvme: Introduce FENCING and FENCED controller
 states
Message-ID: <20261229201353.GD1108563-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-8-mkhalfella@purestorage.com>
 <sashiko-outbox-286863@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-286863@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_121356_152790_5A522899 
X-CRM114-Status: GOOD (  37.65  )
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

On Thu 2026-12-24 04:33:02 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] nvme: failfast_work re-armed after fencing expiry and cleared
>   on reset
> - [Medium] nvme: FENCING to FENCED wakeup lets nvme_wait_reset() wedge
>   controller
> - [Medium] nvme: unlocked nvme_start_failfast_work() on FENCING races
>   with delete
> - [Medium] nvme: unlocked nvme_stop_failfast_work() cancels new fencing
>   timer
> - [Medium] nvme: deleting from FENCING re-enables live queues in
>   nvme_check_ready()
> --
> 
> commit 8eded73de814fd74a4c29a66bfa02c19c46356f4
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme: Introduce FENCING and FENCED controller states
> 
> This commit adds NVME_CTRL_FENCING and NVME_CTRL_FENCED to the NVMe
> controller state machine, updates failfast timer handling and readiness
> checks for these states, and exposes them through the sysfs state
> attribute.
> 
> > diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> > index 01f11d2ff1426..b613a8e1689d3 100644
> > --- a/drivers/nvme/host/core.c
> > +++ b/drivers/nvme/host/core.c
> 
> [ ... ]
> 
> > @@ -596,10 +603,29 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
> >  			break;
> >  		}
> >  		break;
> > +	case NVME_CTRL_FENCING:
> > +		switch (old_state) {
> > +		case NVME_CTRL_LIVE:
> > +			changed = true;
> > +			fallthrough;
> > +		default:
> > +			break;
> > +		}
> > +		break;
> > +	case NVME_CTRL_FENCED:
> > +		switch (old_state) {
> > +		case NVME_CTRL_FENCING:
> > +			changed = true;
> > +			fallthrough;
> > +		default:
> > +			break;
> > +		}
> > +		break;
> >  	case NVME_CTRL_RESETTING:
> >  		switch (old_state) {
> >  		case NVME_CTRL_NEW:
> >  		case NVME_CTRL_LIVE:
> > +		case NVME_CTRL_FENCED:
> >  			changed = true;
> >  			atomic_long_inc(&ctrl->nr_reset);
> >  			fallthrough;
> 
> [Severity: Medium]
> Can nvme_wait_reset() steal the NVME_CTRL_FENCED to NVME_CTRL_RESETTING
> transition from the fencing completion handler and wedge the controller?
> 
> Because nvme_change_ctrl_state() calls wake_up_all(&ctrl->state_wq) on
> NVME_CTRL_FENCING to NVME_CTRL_FENCED, a waiter in nvmf_subsystem_reset()
> wakes up immediately and races with the fencing handler:
> 
> CPU0                              CPU1
> fencing completion work           nvmf_subsystem_reset()
>   ...                               nvme_wait_reset()
>                                       wait_event(&ctrl->state_wq, ...)
>   nvme_change_ctrl_state(FENCED)
>     wake_up_all(&ctrl->state_wq)
>                                       nvme_change_ctrl_state(RESETTING)
>                                         -> succeeds
>   nvme_change_ctrl_state(RESETTING)
>     -> fails, skips error recovery
>                                     reg_write32(NVME_REG_NSSR)
>                                       -> fails, returns without
>                                          nvme_try_sched_reset()  <-- wedged
> 
> When reg_write32() fails on the broken or fenced controller,
> nvmf_subsystem_reset() returns the error without scheduling
> ctrl->reset_work, leaving the controller permanently stuck in
> NVME_CTRL_RESETTING until manually deleted.  A concurrent nvme_reset_ctrl()
> can also steal NVME_CTRL_FENCED to NVME_CTRL_RESETTING and queue
> ctrl->reset_work instead of transport error recovery.

This was raised on v7 [1]. nvmf_subsystem_reset() leaving the
controller in RESETTING after a failed NSSR write is a pre-existing
issue, not specific to FENCED. If nvme_reset_ctrl() wins instead, the
fence is already over, so it does not matter which path resets the
controller.

[1] https://lore.kernel.org/all/20261118022945.GI1670230-mkhalfella@purestorage.com/

> 
> > @@ -622,6 +648,8 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
> >  		case NVME_CTRL_LIVE:
> >  		case NVME_CTRL_RESETTING:
> >  		case NVME_CTRL_CONNECTING:
> > +		case NVME_CTRL_FENCING:
> > +		case NVME_CTRL_FENCED:
> >  			changed = true;
> >  			fallthrough;
> >  		default:
> 
> [Severity: Medium]
> Does allowing NVME_CTRL_FENCING and NVME_CTRL_FENCED to transition directly
> to NVME_CTRL_DELETING re-enable I/O dispatch to a broken controller while
> nvme_stop_ctrl() waits for fencing to finish?
> 
> While fencing, TCP and RDMA leave transport queues marked live and rely on
> __nvme_check_ready() returning false and nvme_path_get_state() returning
> NVME_PATH_DISABLED_CTRL_DOWN to keep new requests off the controller.  Once
> nvme_delete_ctrl() transitions the controller to NVME_CTRL_DELETING,
> nvme_do_delete_ctrl() blocks in nvme_stop_ctrl() flushing fencing work
> before nvme_remove_namespaces() sets NVME_CTRL_DELETING_NOIO and
> ops->delete_ctrl() stops the queues.
> 
> Throughout that multi-second wait, nvme_path_get_state() treats
> NVME_CTRL_DELETING as NVME_PATH_ENABLED and nvme_check_ready() returns
> queue_live (true) for fabrics controllers, routing multipath and
> non-multipath I/O back onto the broken controller while it is still being
> fenced.
> 
> > @@ -664,8 +692,9 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
> >  		if (old_state == NVME_CTRL_CONNECTING)
> >  			nvme_stop_failfast_work(ctrl);
> >  		nvme_kick_requeue_lists(ctrl);

This was raised on v7 [1]. I/O in DELETING was allowed by commit
ecca390e8056 ("nvme: fix deadlock in disconnect during scan_work
and/or ana_work"). Deleting a controller while fencing is a known
limitation described in the cover letter.

[1] https://lore.kernel.org/all/20261118005710.GF1670230-mkhalfella@purestorage.com/

> 
> [Severity: Medium]
> Can nvme_stop_failfast_work() race with an immediate NVME_CTRL_LIVE to
> NVME_CTRL_FENCING transition and cancel the new fencing timer?
> 
> During reconnect (for example in nvme_tcp_setup_ctrl()), transport queues
> and error callbacks are already live before nvme_change_ctrl_state() is
> called for NVME_CTRL_LIVE:
> 
> CPU0                              CPU1
> nvme_tcp_setup_ctrl()
>   nvme_change_ctrl_state(LIVE)
>     WRITE_ONCE(state, LIVE)
>     spin_unlock(&ctrl->lock)
>                                   transport error callback
>                                     nvme_change_ctrl_state(FENCING)
>                                       WRITE_ONCE(state, FENCING)
>                                       nvme_start_failfast_work()
>   nvme_stop_failfast_work()  <-- cancels new fencing timer
> 
> Because ctrl->lock is dropped before nvme_stop_failfast_work(), CPU0 can
> cancel ctrl->failfast_work and clear NVME_CTRL_FAILFAST_EXPIRED while the
> controller is already in NVME_CTRL_FENCING, defeating fast_io_fail_tmo for
> the entire fencing and reset window until NVME_CTRL_CONNECTING starts a
> fresh timeout.
> 
> > -	} else if (new_state == NVME_CTRL_CONNECTING &&
> > -		old_state == NVME_CTRL_RESETTING) {
> > +	} else if (new_state == NVME_CTRL_FENCING ||
> > +		   (new_state == NVME_CTRL_CONNECTING &&
> > +		    old_state == NVME_CTRL_RESETTING)) {
> >  		nvme_start_failfast_work(ctrl);
> >  	}
> 


Yes, this can happen. I moved the failfast changes to a separate patch,
and nvme_change_ctrl_state() now stops the timer before the controller
goes LIVE. FENCING can only be entered from LIVE, so the stop can not
cancel the timer started for the new fence.

> [Severity: Medium]
> Will nvme_start_failfast_work() re-arm ctrl->failfast_work on
> NVME_CTRL_RESETTING to NVME_CTRL_CONNECTING even after failfast already
> expired during fencing?
> 
> Because nvme_failfast_work() now expires in NVME_CTRL_FENCING,
> NVME_CTRL_FENCED, and NVME_CTRL_RESETTING, a fence longer than
> fast_io_fail_tmo sets NVME_CTRL_FAILFAST_EXPIRED, logs "failfast expired",
> and kicks requeue lists.  When transport error recovery later moves
> NVME_CTRL_RESETTING to NVME_CTRL_CONNECTING, nvme_start_failfast_work()
> schedules a second full timeout without checking NVME_CTRL_FAILFAST_EXPIRED,
> causing a duplicate timer wakeup, log message, and nvme_kick_requeue_lists()
> walk.
> 
> In addition, if ctrl->reset_work runs from NVME_CTRL_FENCED to
> NVME_CTRL_RESETTING, nvme_stop_ctrl() calls nvme_stop_failfast_work() and
> clears NVME_CTRL_FAILFAST_EXPIRED, reverting already-expired failfast state
> back to queueing before NVME_CTRL_CONNECTING starts a fresh timeout.  Also,
> the commit message says teardown counted towards fast_io_fail_tmo when going
> straight to NVME_CTRL_RESETTING, whereas direct NVME_CTRL_LIVE to
> NVME_CTRL_RESETTING transitions never started ctrl->failfast_work.

Yes. I changed nvme_start_failfast_work() to not start the timer again
if it has already expired, and fixed the commit message.

If a reset wins the race in FENCED, it still clears the expired flag
and starts a new timeout. FENCED is short-lived, so I will leave that
as is.

> 
> [Severity: Medium]
> Can calling nvme_start_failfast_work() after releasing ctrl->lock on
> NVME_CTRL_FENCING cause a use-after-free of struct nvme_ctrl if the
> controller is deleted concurrently?
> 
> CPU0                              CPU1
> nvme_change_ctrl_state(FENCING)
>   WRITE_ONCE(state, FENCING)
>   spin_unlock(&ctrl->lock)
>                                   nvme_delete_ctrl()
>                                     nvme_change_ctrl_state(DELETING)
>                                     nvme_do_delete_ctrl()
>                                       nvme_stop_ctrl()
>                                         nvme_stop_failfast_work()
>   nvme_start_failfast_work()
>     schedule_delayed_work(...)
>                                       ops->delete_ctrl()
>                                       nvme_uninit_ctrl()
>                                       ...
>                                       ops->free_ctrl(ctrl)
> nvme_failfast_work()  <-- use-after-free of ctrl
> 
> nvme_stop_ctrl() is the only teardown path that cancels ctrl->failfast_work,
> and it runs before ops->stop_ctrl() and ops->delete_ctrl().  Neither
> nvme_uninit_ctrl() nor nvme_free_ctrl() cancels the delayed work, so
> scheduling it after dropping ctrl->lock can leave the timer armed on freed
> memory.  Moving nvme_start_failfast_work() inside ctrl->lock and cancelling
> ctrl->failfast_work again after ops->delete_ctrl() would avoid this race.

Yes. I changed nvme_change_ctrl_state() to start the timer with
ctrl->lock held, so it can not be started after the controller has
moved to DELETING. If it was started before that, nvme_stop_ctrl()
cancels it, so there is no need to cancel it again after
->delete_ctrl().

