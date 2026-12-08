Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85328606A32D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 13:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yLpsxPPy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T4vnyOPR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DRFB5hqUaulYJhRHXfzZgexwfWNsc7BT+pBPvl5tcac=; b=yLpsxPPy0qVzhs
	aFZq2pzKxITdK9JrYBpmrszbYj2v/K9q1Zb/T3zBzj5mea2QCbncM145ujN0o+ge59OKBewKe/Wl7
	jYmgvIr7SG4DHeSXySe5T1AMedEs3DVq+QegKYubRELdjZ1hBnkLqbyYdwCBxqqdYkVFxALg+BNSh
	blPHW7P+dCvWtDBn+T4RtZ8eO5AxNzBCzpq8B4L0yH4MQiy+lvO2GzUiwICmu1weCA/l5Fc7wLQ7v
	l1wSUzkcuIy4dvUAv1/ui3IddUw7So/AYcI1SLwf0bh/MljpANbH4M6t0hnnGUdPpMnDb12FomPwx
	f/zFUuV9Fzej5P7zmz2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaupx-000000092KM-1zUK;
	Tue, 08 Dec 2026 13:02:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaupv-000000092K5-26Sg
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 13:02:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DAED860A4D;
	Tue,  8 Dec 2026 13:02:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 809F81F0092B;
	Tue,  8 Dec 2026 13:02:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734946;
	bh=DRFB5hqUaulYJhRHXfzZgexwfWNsc7BT+pBPvl5tcac=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T4vnyOPRnSFPB1kHW+qRRuUN954WjNxVtjlTe+mATfd9mVCjf09os2119eHNFXEMU
	 FSfgsqoXF+gIgv/Or/N1WzmrMytmoyQ3cnLw/zEFIjrILFbr6t+VDVKbiFNN1qHH0G
	 t0q7a1sMhI8p8DMW13182IOihvvrZmcBxvP/vnjYpxeuiLFRvRYfObjwwlNVGlr4aH
	 2VOHWFLtMWVFeo1c7GCbuIMc7WO9qAgOlU9gSAx3ke4nTshka/T5GOoZK0PfCFOvfj
	 xpkTzi0n7+fsKKFwaSBN2k4tpsqk6xJh4fkUNz3wirZl7uJyDC2owLgqe7D1tcrznd
	 /w4Z6pTIGxZJw==
Message-ID: <sashiko-outbox-256563@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] nvme: add a tracepoint for controller state changes
To: "Guixin Liu" <kanie@linux.alibaba.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261208125053.1211945-2-kanie@linux.alibaba.com>
References: <20261208125053.1211945-1-kanie@linux.alibaba.com>
 <20261208125053.1211945-2-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 13:02:26 +0000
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] nvme: missing TRACE_DEFINE_ENUM() for enum nvme_ctrl_state in
  tracepoint
- [Medium] nvme: trace_nvme_ctrl_state() outside ctrl->lock allows
  out-of-order traces
- [Low] nvme: duplicated ctrl_state_name() table in nvme_ctrl_state
  TP_printk()
--

commit dac1b2d090ea15abea1c865815e00f15cd907e22
Author: Guixin Liu <kanie@linux.alibaba.com>

nvme: add a tracepoint for controller state changes

This commit adds the nvme_ctrl_state tracepoint and emits it from
nvme_change_ctrl_state() on every successful controller state transition.

> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> index 436e87ba41d6c..b0b2b87b4e2c9 100644
> --- a/drivers/nvme/host/core.c
> +++ b/drivers/nvme/host/core.c
> @@ -660,6 +660,8 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
>  	if (!changed)
>  		return false;
> =20
> +	trace_nvme_ctrl_state(ctrl, old_state, new_state);

[Severity: Medium]
Can calling trace_nvme_ctrl_state() after releasing ctrl->lock record
controller state transitions out of order?

nvme_change_ctrl_state() updates ctrl->state and calls
wake_up_all(&ctrl->state_wq) before dropping ctrl->lock.  A woken waiter
such as nvme_wait_reset() on another CPU can acquire ctrl->lock, perform
the next transition, and trace it before the first CPU emits its event:

CPU0                               CPU1
nvme_change_ctrl_state(..., LIVE)
  WRITE_ONCE(ctrl->state, LIVE)
  wake_up_all(&ctrl->state_wq)
  spin_unlock_irqrestore(...)
                                   nvme_wait_reset()
                                     nvme_change_ctrl_state(..., RESETTING)
                                       trace_nvme_ctrl_state()
  trace_nvme_ctrl_state()  <-- recorded after LIVE -> RESETTING

Moving trace_nvme_ctrl_state() into the if (changed) block before
wake_up_all(&ctrl->state_wq) while ctrl->lock is held would keep the
trace records in transition order.

> diff --git a/drivers/nvme/host/trace.h b/drivers/nvme/host/trace.h
> index 4fb5922ffdac5..3679140392c07 100644
> --- a/drivers/nvme/host/trace.h
> +++ b/drivers/nvme/host/trace.h
> @@ -138,6 +138,45 @@ TRACE_EVENT(nvme_async_event,
> =20
>  #undef aer_name
> =20
> +#define ctrl_state_name(state) { state, #state }
> +
> +TRACE_EVENT(nvme_ctrl_state,
> +	TP_PROTO(struct nvme_ctrl *ctrl, enum nvme_ctrl_state old_state,
> +		 enum nvme_ctrl_state new_state),
> +	TP_ARGS(ctrl, old_state, new_state),
> +	TP_STRUCT__entry(
> +		__field(int, ctrl_id)
> +		__field(enum nvme_ctrl_state, old_state)
> +		__field(enum nvme_ctrl_state, new_state)
> +	),
> +	TP_fast_assign(
> +		__entry->ctrl_id =3D ctrl->instance;
> +		__entry->old_state =3D old_state;
> +		__entry->new_state =3D new_state;
> +	),
> +	TP_printk("nvme%d: %s -> %s",
> +		__entry->ctrl_id,
> +		__print_symbolic(__entry->old_state,
> +				 ctrl_state_name(NVME_CTRL_NEW),
> +				 ctrl_state_name(NVME_CTRL_LIVE),
> +				 ctrl_state_name(NVME_CTRL_RESETTING),
> +				 ctrl_state_name(NVME_CTRL_CONNECTING),
> +				 ctrl_state_name(NVME_CTRL_DELETING),
> +				 ctrl_state_name(NVME_CTRL_DELETING_NOIO),
> +				 ctrl_state_name(NVME_CTRL_DEAD)),

[Severity: Medium]
Does nvme_ctrl_state need TRACE_DEFINE_ENUM() declarations for the enum
nvme_ctrl_state values?

Because NVME_CTRL_NEW through NVME_CTRL_DEAD are C enum constants rather
than preprocessor macros, TP_printk() stringifies their names verbatim
into the tracefs format file.  Without TRACE_DEFINE_ENUM(), userspace
parsers such as trace-cmd and perf cannot resolve those names and fail to
decode old_state and new_state.

> +		__print_symbolic(__entry->new_state,
> +				 ctrl_state_name(NVME_CTRL_NEW),
> +				 ctrl_state_name(NVME_CTRL_LIVE),
> +				 ctrl_state_name(NVME_CTRL_RESETTING),
> +				 ctrl_state_name(NVME_CTRL_CONNECTING),
> +				 ctrl_state_name(NVME_CTRL_DELETING),
> +				 ctrl_state_name(NVME_CTRL_DELETING_NOIO),
> +				 ctrl_state_name(NVME_CTRL_DEAD))

[Severity: Low]
This repeats the same seven-entry ctrl_state_name() table for both
old_state and new_state.  Factoring the state list into a single macro
(which can also drive the TRACE_DEFINE_ENUM() declarations) would avoid
duplicating it and keep both tables in sync if new states are added.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208125053.1211=
945-1-kanie@linux.alibaba.com?part=3D1

