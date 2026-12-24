Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E65606A31F
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 10:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iaKlV5R9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnyWFOzC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0a7uYyMbRx0wOjG6dO4h9LPEtqoNLHXfQ/84lK6NHr0=; b=iaKlV5R9ZS139V
	5xc1UKl1GUPwXVEJ4DkxovFCSUceujpJi1tM/W7xlIhDT7ebymybQfLwoeqD1HlG/Mbv0O1nTiBmZ
	ouQEpOJ6VJFY1rInJnQLbyhP2aunt+BRKSzOjsHt2815nMtKZoVJoQdeHhqR0KmMQIklW99IC0fCQ
	MVH79ZM36DzVkHddEAdD/w1lWiOZMAbBZQ9S6EFloL51YZek1BDKNsRH1MnuKUZmjhfKY36QYjtwD
	r6V4lWCHK2uyL8AucYjgmbCZYfmXCp4VMg5eJ77v1KwynJ4dglQ2U+dtMBZ9nbqYt00VlDfqM+gn5
	OWE7+lV/vnuEKYtGkxRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfj0-0000000Eqsg-2Ebv;
	Thu, 24 Dec 2026 10:07:06 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfiy-0000000EqsN-20VO
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 10:07:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E739E4020E;
	Thu, 24 Dec 2026 10:07:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B67D41F000D9;
	Thu, 24 Dec 2026 10:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798106823;
	bh=0a7uYyMbRx0wOjG6dO4h9LPEtqoNLHXfQ/84lK6NHr0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DnyWFOzCmd4Aun3WQyTPqEz7D6WEAbtVeP0aYrzC0fO1nDkGlhxEk/DJ/dOf08q9c
	 MW6gK0yho47e+osGQNjzybH4Ieh08r4l+2Dmb7t/JANC5gzUTamBvAZz3JCIqjEEjB
	 V4GdebqEZMwZR7GBfR6ejRWLBuQ1R9hdRW4EwGrV+2njTzr3spv55XPBvXvQwOHy+v
	 SuSGUiR7bt0yhrPGcuhLaaeYiQnPVjsyzO00TadA9V64PMFI+lHsYFY9AtI+5F5Axw
	 YLnntIc7U9K8C7vyV+W31BfDBfKMN9BYcmXpI4YyfSDk6CJRrilIaJ9LMzWmAGQdlW
	 hpiM+uA5CbXVA==
Message-ID: <sashiko-outbox-287174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] nvme: handle sanitize asynchronous events
To: "Guixin Liu" <kanie@linux.alibaba.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261224094732.2312887-3-kanie@linux.alibaba.com>
References: <20261224094732.2312887-1-kanie@linux.alibaba.com>
 <20261224094732.2312887-3-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 10:07:03 +0000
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
- [Medium] nvme: missing AER submission in nvme_enable_aen() for
  sanitize AENs
- [Medium] nvme: back-to-back sanitize AENs overwrite
  ctrl->sanitize_nsid
- [Medium] nvme: deadlock cancelling sanitize_work on quiesced admin_q
- [Medium] nvme: missing sanitize_work cancellation in reset and error
  recovery
- [Medium] nvme: cancel_work_sync() on sanitize_work deadlocks with
  quiesced admin_q
- [Low] nvme: unratelimited logging and AER loop in
  nvme_get_sanitize_log()
--

commit 17354a5f7d9ca77f5a59479df41946a6b53bab36
Author: Guixin Liu <kanie@linux.alibaba.com>

nvme: handle sanitize asynchronous events

This commit queues a work item from nvme_complete_async_event() to read
the Sanitize Status log page with RAE cleared and log the sanitize state,
and cancels that work item in nvme_stop_ctrl().

> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> index cb27737733981..e675790f38d81 100644
> --- a/drivers/nvme/host/core.c
> +++ b/drivers/nvme/host/core.c
> @@ -4908,6 +4908,84 @@ static void nvme_aen_uevent(struct nvme_ctrl *ctrl)
>  	kfree(envp[0]);
>  }
> =20
> +static void nvme_get_sanitize_log(struct nvme_ctrl *ctrl, u32 nsid)
> +{
> +	struct nvme_sanitize_log_page *log;
> +	u16 sstat;
> +	u8 ssi;
> +
> +	log =3D kzalloc_obj(*log);
> +	if (!log)
> +		return;
> +
> +	/* Read with RAE cleared to clear the sanitize asynchronous event. */
> +	if (nvme_get_log(ctrl, nsid, NVME_LOG_SANITIZE, 0, NVME_CSI_NVM,
> +			 log, sizeof(*log), 0)) {
> +		dev_warn(ctrl->device, "Get SANITIZE STATUS log error\n");
> +		goto out_free_log;
> +	}

[Severity: Low]
Can nvme_get_sanitize_log() flood the kernel log if Get Log Page keeps
failing or a faulty controller repeatedly completes sanitize AERs?

nvme_complete_async_event() leaves requeue set to true, so
nvme_async_event_work() immediately re-arms the AER even when
nvme_get_log() fails and leaves the sanitize AEN latched on the
controller.  Every completion then issues another synchronous admin
command and emits an unratelimited dev_warn() or dev_info().  Using
dev_warn_ratelimited() and dev_info_ratelimited() would avoid flooding
dmesg.

[ ... ]

> +static void nvme_sanitize_work(struct work_struct *work)
> +{
> +	struct nvme_ctrl *ctrl =3D
> +		container_of(work, struct nvme_ctrl, sanitize_work);
> +	unsigned long flags;
> +	u32 nsid;
> +	bool live;
> +
> +	spin_lock_irqsave(&ctrl->lock, flags);
> +	if (!test_and_clear_bit(NVME_EVENT_SANITIZE, &ctrl->events)) {
> +		spin_unlock_irqrestore(&ctrl->lock, flags);
> +		return;
> +	}
> +	nsid =3D READ_ONCE(ctrl->sanitize_nsid);
> +	live =3D nvme_ctrl_state(ctrl) =3D=3D NVME_CTRL_LIVE;
> +	spin_unlock_irqrestore(&ctrl->lock, flags);
> +
> +	if (live)
> +		nvme_get_sanitize_log(ctrl, nsid);
> +}

[Severity: Medium]
Can nvme_sanitize_work() deadlock on a quiesced admin_q during PCIe
controller removal?

nvme_sanitize_work() releases ctrl->lock after checking NVME_CTRL_LIVE
and then calls nvme_get_sanitize_log() -> blk_execute_rq() on
ctrl->admin_q.  If admin_q is quiesced in between, blk_mq_run_hw_queue()
skips dispatch so no timeout timer is armed and blk_wait_io() blocks
until admin_q is unquiesced:

CPU0                              CPU1
nvme_sanitize_work()
  spin_lock_irqsave(&ctrl->lock)
  live =3D (state =3D=3D NVME_CTRL_LIVE)
  spin_unlock_irqrestore(...)
                                  nvme_timeout()
                                    nvme_dev_disable(dev, false)
                                      nvme_quiesce_admin_queue()
                                  nvme_remove()
                                    nvme_change_ctrl_state(...DELETING)
                                    nvme_stop_ctrl()
                                      cancel_work_sync(...)  <-- hangs
  nvme_get_sanitize_log()
    blk_execute_rq(admin_q)
      blk_wait_io()  <-- hangs on quiesced admin_q

Because nvme_remove() moves the controller to NVME_CTRL_DELETING,
nvme_try_sched_reset() in nvme_timeout() fails and only unquiesces I/O
queues.  nvme_stop_ctrl() then hangs permanently in cancel_work_sync()
before nvme_dev_disable(dev, true) can unquiesce admin_q.

[ ... ]

> @@ -5091,6 +5170,20 @@ void nvme_complete_async_event(struct nvme_ctrl *c=
trl, __le16 status,
>  			nvme_hwmon_smart_event(ctrl, aer_subtype);
>  		break;
>  	case NVME_AER_CSS:
> +		ctrl->aen_result =3D result;
> +		if (aer_subtype =3D=3D NVME_AER_CSS_NVM_SANITIZE_COMPLETED ||
> +		    aer_subtype =3D=3D NVME_AER_CSS_NVM_UNEXPECTED_SANITIZE_DEALLOC ||
> +		    aer_subtype =3D=3D NVME_AER_CSS_NVM_SANITIZE_MEDIA_VERIFICATION) {
> +			spin_lock_irqsave(&ctrl->lock, flags);
> +			if (nvme_ctrl_state(ctrl) =3D=3D NVME_CTRL_LIVE) {
> +				WRITE_ONCE(ctrl->sanitize_nsid,
> +					   le64_to_cpu(res->u64) >> 32);
> +				set_bit(NVME_EVENT_SANITIZE, &ctrl->events);
> +				queue_work(nvme_wq, &ctrl->sanitize_work);
> +			}
> +			spin_unlock_irqrestore(&ctrl->lock, flags);
> +		}
> +		break;
>  	case NVME_AER_VS:
>  		ctrl->aen_result =3D result;
>  		break;

[Severity: Medium]
Will sanitize AENs ever be delivered on sanitize-capable controllers that
have no supported OAES notice bits and no active hwmon temperature AEN?

ctrl->ops->submit_async_event() is only called from
nvme_async_event_work(), which at startup is only queued by
nvme_enable_aen().  Because sanitize AENs have no OAES bit,
nvme_enable_aen() returns early without queueing async_event_work when
supported_aens is zero:

drivers/nvme/host/core.c:nvme_enable_aen() {
	...
	if (!supported_aens)
		return;
	...
	queue_work(nvme_wq, &ctrl->async_event_work);
}

On those controllers, no initial AER is ever submitted and this sanitize
AEN handler is unreachable.

[Severity: Medium]
Can back-to-back sanitize AENs for different namespaces overwrite
ctrl->sanitize_nsid before nvme_sanitize_work() consumes it?

nvme_complete_async_event() records only a single ctrl->sanitize_nsid
while leaving requeue set to true, so async_event_work runs concurrently
on the multi-worker nvme_wq and submits the next AER immediately.  If a
second sanitize AEN completes for another NSID before
nvme_sanitize_work() reads the first one, the earlier NSID is lost, its
Sanitize Status log is never read with RAE cleared, and its sanitize AEN
remains latched on the controller.

[ ... ]

> @@ -5237,6 +5330,7 @@ void nvme_stop_ctrl(struct nvme_ctrl *ctrl)
>  	nvme_auth_stop(ctrl);
>  	nvme_stop_failfast_work(ctrl);
>  	flush_work(&ctrl->async_event_work);
> +	cancel_work_sync(&ctrl->sanitize_work);
>  	cancel_work_sync(&ctrl->fw_act_work);
>  	if (ctrl->ops->stop_ctrl)
>  		ctrl->ops->stop_ctrl(ctrl);

[Severity: Medium]
Can cancel_work_sync(&ctrl->sanitize_work) in nvme_stop_ctrl() deadlock
during RDMA or TCP controller deletion after a failed reconnect?

When a reconnect attempt fails, nvme_rdma_teardown_admin_queue(ctrl,
false) and nvme_tcp_teardown_admin_queue(ctrl, false) leave
ctrl->admin_q quiesced.  If nvme_sanitize_work() passed its
NVME_CTRL_LIVE check before error recovery and then submits
nvme_get_log() onto the quiesced admin_q, it blocks indefinitely in
blk_wait_io(), while nvme_do_delete_ctrl() calls nvme_stop_ctrl() and
hangs in cancel_work_sync() before ctrl->ops->delete_ctrl() can unquiesce
admin_q.

[Severity: Medium]
Should ctrl->sanitize_work also be cancelled in transport reset and error
recovery paths that bypass nvme_stop_ctrl()?

nvme_rdma_error_recovery_work(), nvme_tcp_error_recovery_work(), and PCIe
nvme_reset_work() tear down and reconnect the admin queue without calling
nvme_stop_ctrl().  Because __nvme_check_ready() permits kernel admin
commands as soon as admin_q is live in NVME_CTRL_CONNECTING, an in-flight
nvme_sanitize_work() can issue NVME_LOG_SANITIZE concurrently with
nvme_init_ctrl_finish(), or a queued work item can fire after reset with
a stale pre-reset ctrl->sanitize_nsid.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224094732.2312=
887-1-kanie@linux.alibaba.com?part=3D2

