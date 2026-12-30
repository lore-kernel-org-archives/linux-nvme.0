Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF33B606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 22:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4M3eGuhx;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=YyycxRLH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=064Ax4dK6h3Wc+gPhGk0B3Yrc2kvW09rDw9o8ULJF5A=; b=4M3eGuhxFw9eWzCHMFMa0X8xms
	Xfd/uRsChjH+nSLRW3UBJJlnlH1w8rrT/VDa2dSYcryP4AhTvmdQB7Q2HIaWJSvwwP5YA0LpV9RCq
	NkNPWYf0hKbpnEldDCVeornqfQSI5LzOlAQ9EnAxbLGV5DqLjs4gBfcny6ilxlmogTmk3BqkaPkDv
	jyjDZ2Sj1BXLHDDe5kYVx75KbXoP7nrf/YBV5X0A4aSPSzd+G7cM8qyxvKBaR4L7rXKVV6qmj302Q
	HDQOS/dJJGdOLCrplB+rSdYUWCm/C5w8m5Ao1Wwzrh8fprXMKXmxLXFOWu+BAQS/6idjJmry+sBU0
	zOjLIxZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2IT-00000006Y8w-2jEF;
	Wed, 30 Dec 2026 22:37:29 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2IP-00000006Y8M-2Xno
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 22:37:28 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so4740638c88.0
        for <linux-nvme@lists.infradead.org>; Wed, 30 Dec 2026 14:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798670244; x=1799275044; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=064Ax4dK6h3Wc+gPhGk0B3Yrc2kvW09rDw9o8ULJF5A=;
        b=YyycxRLHDAzpowxnAhy11xxuWIrvSZSbc4nbdPYcsFAAGem8XsmKfzbQofueOdnXbr
         TqhGImeNJutMIlcOB9XA1gMsErr0j5ZnJzo5D7TulgO0pkeOgOILW1coQjScaJ8qRDPL
         9kEiNh+UWJHMSt8+0MwDBSEyoPFi5DBNLmGPoMrPQJ3g26Pn5H4ByG1NWUYRNKo9K2N8
         IU5mVgfw1/qi6BVU2zXdyyWPdde0GrFnHhQkNQ1VdJt4NmwzTIhjY+npGq5eQ09x8RLr
         44i+BOF9BewuDehAO2ZluQRF8SGid72nBFg2G95XV6NR/eegKdodcYRFI/ae8L5ZF8CM
         Oa1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798670244; x=1799275044;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=064Ax4dK6h3Wc+gPhGk0B3Yrc2kvW09rDw9o8ULJF5A=;
        b=q1izeAFlQNK0g+37Tw7SY0mDNXBnhRllBZ1cF4uz0XZsy1aOs19cD7G7Z8yDptehcx
         l9VJ2hGITO5upbCek5cRlYDYDQ6S/6FHL6ddvBWHkKm2//t3YKeU2TZqEC0yCUZ9f2nH
         aRQhPbRvTRi0m+iqo8Gi9+ND0GiNM5hp1TCndcBKLg8dKSCq3lb4SZHEZ46VnWkcs7jT
         wLtMyfdnMfnCVRG7sIU7OyVVd912F4IRUIhUGss9hopdtrt7/bTSmaPn3SDriPQA1cou
         7qq5V4Ut54X9fibuc8nKyoC5DVEl+yJUA2CjRi5L5Kvo8s5akr0jkJeqbMBFqmDk0wGV
         5oZQ==
X-Gm-Message-State: AB4q+uF5aH41A1CnuxQCO02+wdOaQt/z8gVs5XWRXbwrw+gC3ciVoscr
	TeXRGQ5lnidF8MttuxmVXc/Teyi2X5vC598+br9NED1P52PeAnb/4dO9Fw4HD0tuvYkO8/AGjkl
	sQR1U
X-Gm-Gg: AZFdTZepNCcpf1SWvlAm8x77wx1WnKOIPCbrB1zhzmrJtlRwFJmM4fBJOakDGUVoBs5
	bpbHHTDF0FxR2C8DNEjY07C83tm2NYwh4f9rNtgQqZDO0EgtyRhAgSrz1iIZR70ZaAILNNwIXd+
	Q4dxeVgiqcRdlEhrXDbQYuZVA1LekUEroKlwxlFq4SBnwsMdriqHxe3rw46/UQx9oBTBdFPKQZl
	OAy1Q4UkjxQ2Ore0rnnWNI6AVWN8KOS0rGyNR8sImyvgdWBRKiOROzB+1WgeERXJiNCIP8vn8cy
	DC8YgrWQB2jD4sEldl6KYQl/o4Xrkr3flLg0Yy6zmBIzvjvG2mP66zSud4F7RrTDJEbQyTU4BRa
	Ju8uj3MHq6EPAeIkt8t7357zj0aOI2pkvz/faibYbfF6oNZ6HBPoLPpvNofz9w6YBRSKY5nHCp/
	lrj22zN9ZJG0EBds8weDJSXp+OeS7pipO17aGXqiUhqdHD1x3mFjPleRaic8rwE8KxehL8/wAlk
	MLIRBggpIBT7DWmtEWC1WpFgXPu9VH7dxWgp0261QlErklInC817vTIGcWvgw5az09afliVsMtF
	mNZVs7lcxAXqprd27ZmcyvQVpj0emZ7NucxA2FiQ4A45Q76AN+S5OhtdcUWJZoJfEaoovPg=
X-Received: by 2002:a05:7022:b19b:20b0:1c5:d0d1:4e41 with SMTP id a92af1059eb24-1c9b96d2a87mr25029057c88.20.1798670243809;
        Wed, 30 Dec 2026 14:37:23 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm101640173c88.7.2026.12.30.14.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:37:23 -0800 (PST)
Date: Wed, 30 Dec 2026 14:37:22 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 17/17] nvme: Add support for CQT to nvme host
Message-ID: <20261230223722.GN1108563-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-18-mkhalfella@purestorage.com>
 <sashiko-outbox-286869@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286869@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143725_818674_20BC1B2A 
X-CRM114-Status: GOOD (  37.71  )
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

On Thu 2026-12-24 04:39:41 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] nvme: flush_delayed_work() in stop_ctrl() bypasses CQT recovery
>   delay
> - [High] nvme-fc: missing fencing_work/fenced_work cancel on delete
>   causes UAF
> - [Medium] nvme: nvme_fence_timeout_ms() returns CQT timeout when kato
>   is zero
> - [Medium] nvme: 32-bit overflow in nvme_fence_timeout_ms() and
>   msecs_to_jiffies()
> --
> 
> commit 0549793f8a0aee2f2723001c7dd9ed10216a9d7a
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme: Add support for CQT to nvme host
> 
> This commit reads CQT (Command Quiesce Time) from the Identify Controller
> response, exposes it via sysfs, and includes it in nvme_fence_timeout_ms().
> It also adds a fenced_work delayed work item to the fc, rdma, and tcp
> transports to perform time-based recovery when CCR fails and CQT is
> supported.
> 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index e2174eb45607b..67ab33cbdb327 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> 
> [ ... ]
> 
> > @@ -1884,6 +1885,19 @@ __nvme_fc_fcpop_chk_teardowns(struct nvme_fc_ctrl *ctrl,
> >  	return ret;
> >  }
> >  
> > +static void nvme_fc_fenced_work(struct work_struct *work)
> > +{
> > +	struct nvme_fc_ctrl *fc_ctrl = container_of(to_delayed_work(work),
> > +					struct nvme_fc_ctrl, fenced_work);
> > +	struct nvme_ctrl *ctrl = &fc_ctrl->ctrl;
> > +
> > +	dev_info(ctrl->device, "Time-based recovery finished\n");
> > +	nvme_fc_flush_held_requests(fc_ctrl);
> > +	nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED);
> > +	if (nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
> > +		queue_work(nvme_reset_wq, &fc_ctrl->ioerr_work);
> > +}
> > +
> >  static void nvme_fc_fencing_work(struct work_struct *work)
> >  {
> >  	struct nvme_fc_ctrl *fc_ctrl =
> > @@ -1904,9 +1918,22 @@ static void nvme_fc_fencing_work(struct work_struct *work)
> >  		__nvme_fc_teardown_association(fc_ctrl);
> >  
> >  	rem = nvme_fence_ctrl(ctrl);
> > -	if (rem)
> > -		dev_info(ctrl->device, "CCR failed, starting error recovery\n");
> > +	if (!rem)
> > +		goto done;
> >  
> > +	if (!ctrl->cqt) {
> > +		dev_info(ctrl->device,
> > +			 "CCR failed, CQT not supported, skip time-based recovery\n");
> > +		goto done;
> > +	}
> > +
> > +	dev_info(ctrl->device,
> > +		 "CCR failed, switch to time-based recovery, timeout = %ums\n",
> > +		 jiffies_to_msecs(rem));
> > +	queue_delayed_work(nvme_wq, &fc_ctrl->fenced_work, rem);
> > +	return;
> > +
> > +done:
> >  	nvme_fc_flush_held_requests(fc_ctrl);
> >  	nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED);
> >  	if (nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
> 
> [Severity: High]
> Can nvme_fc_fencing_work() and the newly added fenced_work cause a
> use-after-free of fc_ctrl and its tagsets if controller deletion races with
> nvme_fc_start_ioerr_recovery()?
> 
> Unlike nvme_rdma_delete_ctrl() and nvme_tcp_delete_ctrl(),
> nvme_fc_delete_ctrl() does not cancel fencing_work or fenced_work before
> removing the tagsets and dropping the controller reference.
> nvme_fc_fencing_work() also does not check for NVME_CTRL_FENCING on entry:
> 
> CPU0                                CPU1
> nvme_fc_ls_disconnect_assoc()
>   nvme_fc_start_ioerr_recovery()
>     nvme_change_ctrl_state(FENCING)
>                                     nvme_delete_ctrl()
>                                       nvme_change_ctrl_state(DELETING)
>                                       nvme_do_delete_ctrl()
>                                         nvme_fc_stop_ctrl()
>                                           flush_work(&fencing_work)
>                                           flush_delayed_work(&fenced_work)
>     queue_work(&fencing_work)
>   nvme_fc_ctrl_put()
>                                         nvme_fc_delete_ctrl()
>                                           nvme_remove_io_tag_set()
>                                           nvme_remove_admin_tag_set()
>                                         nvme_uninit_ctrl()
>                                           ...
>                                             kfree(ctrl)
> nvme_fc_fencing_work()
>   queue_delayed_work(&fenced_work)  <-- use-after-free
> 
> Because neither work item holds a kref on fc_ctrl, arming fenced_work leaves
> an active timer in freed slab memory, and nvme_fc_flush_held_requests()
> dereferences freed ctrl->tagset, ctrl->admin_tagset, and ctrl->admin_q.
> Cancelling fencing_work and fenced_work in nvme_fc_delete_ctrl(), guarding
> nvme_fc_fencing_work() on NVME_CTRL_FENCING, and synchronizing callers that
> can outlive nvme_fc_delete_ctrl() would close this window.

Same as the comment on patch 14. nvme_fc_delete_ctrl() now calls
disable_work_sync() on fencing_work and then flush_delayed_work() on
fenced_work, before it tears down the association and removes the tagsets.
Only fencing_work queues fenced_work, so it can not be armed again after that.

> 
> [ ... ]
> 
> > @@ -2524,6 +2551,7 @@ static void
> >  nvme_fc_stop_ctrl(struct nvme_ctrl *nctrl)
> >  {
> >  	flush_work(&to_fc_ctrl(nctrl)->fencing_work);
> > +	flush_delayed_work(&to_fc_ctrl(nctrl)->fenced_work);
> >  	flush_work(&to_fc_ctrl(nctrl)->ioerr_work);
> >  	cancel_delayed_work_sync(&to_fc_ctrl(nctrl)->connect_work);
> >  }
> 
> [Severity: High]
> Does flush_delayed_work() here (and in nvme_rdma_stop_ctrl() and
> nvme_tcp_stop_ctrl()) bypass the remaining CQT delay during controller
> deletion?
> 
> flush_delayed_work() calls timer_delete_sync() and immediately queues
> fenced_work rather than waiting for rem to elapse.  If deletion runs while a
> controller with CQT support is in NVME_CTRL_FENCING (for example from
> nvme_fc_unregister_remoteport() when dev_loss_tmo == 0 or via
> delete_controller), fenced_work runs immediately and logs "Time-based
> recovery finished" prematurely.
> 
> In addition, if deletion begins while fencing_work is still inside
> nvme_fence_ctrl(), fencing_work does not recheck the controller state before
> queueing fenced_work, which flush_delayed_work() then fires with zero delay.
> Held inflight requests are cancelled before KATO + CQT has elapsed, allowing
> multipath to resubmit writes on another path while the old controller may
> still be executing them.

Right, deleting a controller while it is fencing cuts the time-based wait
short, and its inflight requests can be retried on another path before KATO +
CQT has elapsed. This is a known limitation, mentioned in the commit message
of patch 7. Waiting here would block the delete for the whole time. It will be
addressed separately.

> 
> [ ... ]
> 
> > diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
> > index b27a099ce1155..6ebd697a8618b 100644
> > --- a/drivers/nvme/host/nvme.h
> > +++ b/drivers/nvme/host/nvme.h
> 
> [ ... ]
> 
> > @@ -1423,8 +1424,8 @@ static inline bool nvme_multi_css(struct nvme_ctrl *ctrl)
> >  static inline unsigned long nvme_fence_timeout_ms(struct nvme_ctrl *ctrl)
> >  {
> >  	if (ctrl->ctratt & NVME_CTRL_ATTR_TBKAS)
> > -		return 3 * ctrl->kato * 1000;
> > -	return 2 * ctrl->kato * 1000;
> > +		return 3 * ctrl->kato * 1000 + ctrl->cqt;
> > +	return 2 * ctrl->kato * 1000 + ctrl->cqt;
> >  }
> >  
> >  #endif /* _NVME_H */
> 
> [Severity: Medium]
> Should nvme_fence_timeout_ms() return 0 when ctrl->kato is 0?
> 
> When Keep Alive is disabled (for example via NVME_FEAT_KATO Set Features
> passthrough with cdw11 == 0 in nvme_update_keep_alive()), adding ctrl->cqt
> unconditionally turns a 0 fence timeout into ctrl->cqt ms.
> nvme_issue_wait_ccr() then computes tmo as min_t(unsigned long,
> secs_to_jiffies(ictrl->kato), deadline - now) == 0, causing every CCR attempt
> to time out immediately with -ETIMEDOUT, after which the transports schedule
> fenced_work for up to 65.5 seconds even though Keep Alive is disabled and
> the target will not detect communication loss via KATO to trigger CQT.

Same as the comment on patch 8. A KATO of 0 disables keep alive and is meant
for debug. In this case recovery is delayed by CQT at most, which is harmless.
I will leave this as is.

> 
> [Severity: Medium]
> Can this arithmetic overflow 32-bit unsigned int when ctrl->kato is large?
> 
> Although nvme_fence_timeout_ms() returns unsigned long, ctrl->kato is
> unsigned int and ctrl->cqt is u16, so 3 * ctrl->kato * 1000 + ctrl->cqt is
> evaluated in 32-bit unsigned int arithmetic.  Since nvmf_parse_options() and
> nvme_update_keep_alive() accept large ctrl->kato values, a large KATO plus
> ctrl->cqt (for instance kato = 1431655 with TBKAS and cqt = 2296) wraps to
> 0 ms and bypasses CCR and time-based recovery.
> 
> Even if widened to unsigned long, nvme_fence_ctrl() passes timeout to
> msecs_to_jiffies(), which narrows to unsigned int and returns
> MAX_JIFFY_OFFSET whenever (int)m < 0 (timeout >= 2^31 ms).  When CCR fails
> to find a source controller, fenced_work is then queued with a
> MAX_JIFFY_OFFSET delay, stalling time-based recovery indefinitely.

This is the same issue reported on patch 8. It takes a KATO of more than
16 days for this to overflow. That is not a realistic value, so I will
leave this as is.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=17

