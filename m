Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C52606A31F
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oFZJNnPb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1e7geI4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IVlZ3o+EaL+IKQnmXLiUF/qCY8sKb3YwVX6tQR0LPfk=; b=oFZJNnPb7jPQMN
	xHznMaB3XmU0ZsZEH41coLx40DYivJGCexRiyeF2sszJKyhL4KHLrGb6sTmPuqUgAeYWyu1N8Rz99
	a6OfrXt565sKIb5+m7LgNfbmm7O+qfGILQOuLvS6SP+RFuzAmz+scx0wgQrG+jSZkPQxOmf9FeS3D
	Fw6HniTYT8v/go91Tt52uKnNpFKgY+yq9ieeZa0FyY/kBK/GE8vjjNxuD0OaPolABix1xg3v3or3X
	5/Ef0ZnkF8y94Uj6CMu1osRB8NlIABAaWf2XldN6BKgLPP3SAvzY5L4Qy0KMQQ/LIntWfv5wZDKHV
	mlt+dul8DmIjtUgzGHEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaVk-0000000ESq7-458k;
	Thu, 24 Dec 2026 04:33:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaVj-0000000ESpl-1cU2
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:33:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0415441096;
	Thu, 24 Dec 2026 04:33:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAAC61F000D9;
	Thu, 24 Dec 2026 04:33:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798086782;
	bh=IVlZ3o+EaL+IKQnmXLiUF/qCY8sKb3YwVX6tQR0LPfk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n1e7geI4TVQNifd/mTTJ14cz0+4vCeX293fJ9VY7lJT3dD4AMwrkTXuOnKqVOkl4G
	 SZXFB+mdfChhhgpExO84UnzbSqFD+aC37OZzJ6vhcctd/vLq8xwugDEFDFQldB8/dW
	 lkRAkgGBqYRx5tTCS0RmlVgIbO+XjehD9DwDLylCG62QeE4SOVzfi3n2g8QyZe5mVD
	 lnNumXF8CYCCKZk4p7+0kI4G9vmAPCnaqgYxKhdPorUZHEsClQCSqrRBGDb+P/mKWO
	 WB/YTk8l0HRxlKRQjlVGZi5ekSvrk7Y7qbEsjHrlSwO1oxUAKQHx3AMplDsud2+J/A
	 OdgU0v/GFzl8Q==
Message-ID: <sashiko-outbox-286863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 07/17] nvme: Introduce FENCING and FENCED controller
 states
To: "Mohamed Khalfella" <mkhalfella@purestorage.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261224041350.4091690-8-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-8-mkhalfella@purestorage.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 04:33:02 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] nvme: failfast_work re-armed after fencing expiry and cleared
  on reset
- [Medium] nvme: FENCING to FENCED wakeup lets nvme_wait_reset() wedge
  controller
- [Medium] nvme: unlocked nvme_start_failfast_work() on FENCING races
  with delete
- [Medium] nvme: unlocked nvme_stop_failfast_work() cancels new fencing
  timer
- [Medium] nvme: deleting from FENCING re-enables live queues in
  nvme_check_ready()
--

commit 8eded73de814fd74a4c29a66bfa02c19c46356f4
Author: Mohamed Khalfella <mkhalfella@purestorage.com>

nvme: Introduce FENCING and FENCED controller states

This commit adds NVME_CTRL_FENCING and NVME_CTRL_FENCED to the NVMe
controller state machine, updates failfast timer handling and readiness
checks for these states, and exposes them through the sysfs state
attribute.

> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> index 01f11d2ff1426..b613a8e1689d3 100644
> --- a/drivers/nvme/host/core.c
> +++ b/drivers/nvme/host/core.c

[ ... ]

> @@ -596,10 +603,29 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
>  			break;
>  		}
>  		break;
> +	case NVME_CTRL_FENCING:
> +		switch (old_state) {
> +		case NVME_CTRL_LIVE:
> +			changed =3D true;
> +			fallthrough;
> +		default:
> +			break;
> +		}
> +		break;
> +	case NVME_CTRL_FENCED:
> +		switch (old_state) {
> +		case NVME_CTRL_FENCING:
> +			changed =3D true;
> +			fallthrough;
> +		default:
> +			break;
> +		}
> +		break;
>  	case NVME_CTRL_RESETTING:
>  		switch (old_state) {
>  		case NVME_CTRL_NEW:
>  		case NVME_CTRL_LIVE:
> +		case NVME_CTRL_FENCED:
>  			changed =3D true;
>  			atomic_long_inc(&ctrl->nr_reset);
>  			fallthrough;

[Severity: Medium]
Can nvme_wait_reset() steal the NVME_CTRL_FENCED to NVME_CTRL_RESETTING
transition from the fencing completion handler and wedge the controller?

Because nvme_change_ctrl_state() calls wake_up_all(&ctrl->state_wq) on
NVME_CTRL_FENCING to NVME_CTRL_FENCED, a waiter in nvmf_subsystem_reset()
wakes up immediately and races with the fencing handler:

CPU0                              CPU1
fencing completion work           nvmf_subsystem_reset()
  ...                               nvme_wait_reset()
                                      wait_event(&ctrl->state_wq, ...)
  nvme_change_ctrl_state(FENCED)
    wake_up_all(&ctrl->state_wq)
                                      nvme_change_ctrl_state(RESETTING)
                                        -> succeeds
  nvme_change_ctrl_state(RESETTING)
    -> fails, skips error recovery
                                    reg_write32(NVME_REG_NSSR)
                                      -> fails, returns without
                                         nvme_try_sched_reset()  <-- wedged

When reg_write32() fails on the broken or fenced controller,
nvmf_subsystem_reset() returns the error without scheduling
ctrl->reset_work, leaving the controller permanently stuck in
NVME_CTRL_RESETTING until manually deleted.  A concurrent nvme_reset_ctrl()
can also steal NVME_CTRL_FENCED to NVME_CTRL_RESETTING and queue
ctrl->reset_work instead of transport error recovery.

> @@ -622,6 +648,8 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
>  		case NVME_CTRL_LIVE:
>  		case NVME_CTRL_RESETTING:
>  		case NVME_CTRL_CONNECTING:
> +		case NVME_CTRL_FENCING:
> +		case NVME_CTRL_FENCED:
>  			changed =3D true;
>  			fallthrough;
>  		default:

[Severity: Medium]
Does allowing NVME_CTRL_FENCING and NVME_CTRL_FENCED to transition directly
to NVME_CTRL_DELETING re-enable I/O dispatch to a broken controller while
nvme_stop_ctrl() waits for fencing to finish?

While fencing, TCP and RDMA leave transport queues marked live and rely on
__nvme_check_ready() returning false and nvme_path_get_state() returning
NVME_PATH_DISABLED_CTRL_DOWN to keep new requests off the controller.  Once
nvme_delete_ctrl() transitions the controller to NVME_CTRL_DELETING,
nvme_do_delete_ctrl() blocks in nvme_stop_ctrl() flushing fencing work
before nvme_remove_namespaces() sets NVME_CTRL_DELETING_NOIO and
ops->delete_ctrl() stops the queues.

Throughout that multi-second wait, nvme_path_get_state() treats
NVME_CTRL_DELETING as NVME_PATH_ENABLED and nvme_check_ready() returns
queue_live (true) for fabrics controllers, routing multipath and
non-multipath I/O back onto the broken controller while it is still being
fenced.

> @@ -664,8 +692,9 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
>  		if (old_state =3D=3D NVME_CTRL_CONNECTING)
>  			nvme_stop_failfast_work(ctrl);
>  		nvme_kick_requeue_lists(ctrl);

[Severity: Medium]
Can nvme_stop_failfast_work() race with an immediate NVME_CTRL_LIVE to
NVME_CTRL_FENCING transition and cancel the new fencing timer?

During reconnect (for example in nvme_tcp_setup_ctrl()), transport queues
and error callbacks are already live before nvme_change_ctrl_state() is
called for NVME_CTRL_LIVE:

CPU0                              CPU1
nvme_tcp_setup_ctrl()
  nvme_change_ctrl_state(LIVE)
    WRITE_ONCE(state, LIVE)
    spin_unlock(&ctrl->lock)
                                  transport error callback
                                    nvme_change_ctrl_state(FENCING)
                                      WRITE_ONCE(state, FENCING)
                                      nvme_start_failfast_work()
  nvme_stop_failfast_work()  <-- cancels new fencing timer

Because ctrl->lock is dropped before nvme_stop_failfast_work(), CPU0 can
cancel ctrl->failfast_work and clear NVME_CTRL_FAILFAST_EXPIRED while the
controller is already in NVME_CTRL_FENCING, defeating fast_io_fail_tmo for
the entire fencing and reset window until NVME_CTRL_CONNECTING starts a
fresh timeout.

> -	} else if (new_state =3D=3D NVME_CTRL_CONNECTING &&
> -		old_state =3D=3D NVME_CTRL_RESETTING) {
> +	} else if (new_state =3D=3D NVME_CTRL_FENCING ||
> +		   (new_state =3D=3D NVME_CTRL_CONNECTING &&
> +		    old_state =3D=3D NVME_CTRL_RESETTING)) {
>  		nvme_start_failfast_work(ctrl);
>  	}

[Severity: Medium]
Will nvme_start_failfast_work() re-arm ctrl->failfast_work on
NVME_CTRL_RESETTING to NVME_CTRL_CONNECTING even after failfast already
expired during fencing?

Because nvme_failfast_work() now expires in NVME_CTRL_FENCING,
NVME_CTRL_FENCED, and NVME_CTRL_RESETTING, a fence longer than
fast_io_fail_tmo sets NVME_CTRL_FAILFAST_EXPIRED, logs "failfast expired",
and kicks requeue lists.  When transport error recovery later moves
NVME_CTRL_RESETTING to NVME_CTRL_CONNECTING, nvme_start_failfast_work()
schedules a second full timeout without checking NVME_CTRL_FAILFAST_EXPIRED,
causing a duplicate timer wakeup, log message, and nvme_kick_requeue_lists()
walk.

In addition, if ctrl->reset_work runs from NVME_CTRL_FENCED to
NVME_CTRL_RESETTING, nvme_stop_ctrl() calls nvme_stop_failfast_work() and
clears NVME_CTRL_FAILFAST_EXPIRED, reverting already-expired failfast state
back to queueing before NVME_CTRL_CONNECTING starts a fresh timeout.  Also,
the commit message says teardown counted towards fast_io_fail_tmo when going
straight to NVME_CTRL_RESETTING, whereas direct NVME_CTRL_LIVE to
NVME_CTRL_RESETTING transitions never started ctrl->failfast_work.

[Severity: Medium]
Can calling nvme_start_failfast_work() after releasing ctrl->lock on
NVME_CTRL_FENCING cause a use-after-free of struct nvme_ctrl if the
controller is deleted concurrently?

CPU0                              CPU1
nvme_change_ctrl_state(FENCING)
  WRITE_ONCE(state, FENCING)
  spin_unlock(&ctrl->lock)
                                  nvme_delete_ctrl()
                                    nvme_change_ctrl_state(DELETING)
                                    nvme_do_delete_ctrl()
                                      nvme_stop_ctrl()
                                        nvme_stop_failfast_work()
  nvme_start_failfast_work()
    schedule_delayed_work(...)
                                      ops->delete_ctrl()
                                      nvme_uninit_ctrl()
                                      ...
                                      ops->free_ctrl(ctrl)
nvme_failfast_work()  <-- use-after-free of ctrl

nvme_stop_ctrl() is the only teardown path that cancels ctrl->failfast_work,
and it runs before ops->stop_ctrl() and ops->delete_ctrl().  Neither
nvme_uninit_ctrl() nor nvme_free_ctrl() cancels the delayed work, so
scheduling it after dropping ctrl->lock can leave the timer armed on freed
memory.  Moving nvme_start_failfast_work() inside ctrl->lock and cancelling
ctrl->failfast_work again after ops->delete_ctrl() would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224041350.4091=
690-1-mkhalfella@purestorage.com?part=3D7

