Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B29606A329
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 15:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ufoN0HS/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=agcFIBtj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MrY2vtA4h+MoQ8Lq0Ix3Vhq4PiIQd7QaHvmx7Th1sao=; b=ufoN0HS/zG3Jea
	fJGstGz2YESHFEiM+6LqfDbBftaB7Ck8H4IErdnScy1sh6GXvxlvn9bpkNAlFMgWLF39wfYYeCe2A
	JZOKfJWTweD8EGfxDrnbrGOqWxntkYxonsh5AcKUB7oHH5aTqs2kSlgIaCLTaYcovp7N+ZNn9CsTl
	O7vKqe+Hu6F3a31Jc1Rpazviz4jrBCJcjCjX862f6NnZ5RkUrlwdC5iPsLrPj9S3yEbw617/XfbWW
	wc473GeNZvoT/rGQB9yPjU6/Mxhfmr7yERezi/9wYfUneyAhzYNPMLw9wIs9cPsNxerSMmUWjkI3q
	0XOoP8I2Ttwa+4JzcSBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7bW-00000007xpA-3ROD;
	Mon, 14 Dec 2026 15:04:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7bW-00000007xot-15wQ
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 15:04:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9F811423CA;
	Mon, 14 Dec 2026 15:04:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E04F1F01563;
	Mon, 14 Dec 2026 15:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260681;
	bh=MrY2vtA4h+MoQ8Lq0Ix3Vhq4PiIQd7QaHvmx7Th1sao=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=agcFIBtjRBFbdGBQZWxcq9VeAzTknVtAEWpkjSP6R+mjGPQxX+76zWf/xb8Ki0/3P
	 Uuvuw7eBeDs3Tax3nme9rh9y23tcERl1CTmKeBsXZ34T8npvi0txry9CJLUbTI8hE1
	 gvVwG15mtfGg9m8ITsiL1dZWwvV+C6pQTIm4OmLx1S6aetUrZzUmTz0+c3X/Jb8k4u
	 3+6jnM9zW56fqh4byrK7gR+mbDrapfkE9cSAHiYuIJk0a2yebP+Wo4AvZuX1U/qgz2
	 swfFL+OXGiSeKOGO/rk4TjqNi22pycOpUTlT9eRVxls5G8wuR+PZZrUSSo3lzF8lPm
	 4wiR/SLDbnCYA==
Message-ID: <sashiko-outbox-268806@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvme-loop: overlap the grace periods of the I/O queue
 teardown
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261214-feat-nvme-loop-sq-kill-v1-1-c114b0a63f8e@linux.dev>
References: <20261214-feat-nvme-loop-sq-kill-v1-1-c114b0a63f8e@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 15:04:41 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvmet: data race on sq->ref.percpu_count_ptr in
  nvmet_sq_destroy()
--

commit 3b6346a029edac2db8c2bc91a05a66e3f23171b8
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

nvme-loop: overlap the grace periods of the I/O queue teardown

This commit splits nvmet_sq_kill() out of nvmet_sq_destroy() and updates
nvme_loop_destroy_io_queues() to kill all I/O queues before destroying
them so their RCU grace periods overlap.

> diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
> index e31d65228c119..5685e91b965d1 100644
> --- a/drivers/nvme/target/core.c
> +++ b/drivers/nvme/target/core.c

[ ... ]

> @@ -998,6 +1006,15 @@ void nvmet_sq_destroy(struct nvmet_sq *sq)
>  	if (ctrl && ctrl->sqs && ctrl->sqs[0] =3D=3D sq)
>  		nvmet_async_events_failall(ctrl);
>  	percpu_ref_kill_and_confirm(&sq->ref, nvmet_confirm_sq);
> +}
> +EXPORT_SYMBOL_GPL(nvmet_sq_kill);
> +
> +void nvmet_sq_destroy(struct nvmet_sq *sq)
> +{
> +	struct nvmet_ctrl *ctrl;
> +
> +	if (!percpu_ref_is_dying(&sq->ref))
> +		nvmet_sq_kill(sq);
>  	wait_for_completion(&sq->confirm_done);
>  	wait_for_completion(&sq->free_done);
>  	percpu_ref_exit(&sq->ref);

[Severity: Low]
Can percpu_ref_is_dying(&sq->ref) race with __percpu_ref_exit() on
sq->ref.percpu_count_ptr?

nvmet_sq_init() initializes sq->ref with flags =3D 0 (allow_reinit =3D
false).  When the RCU grace period finishes after nvmet_sq_kill(),
percpu_ref_call_confirm_rcu() calls __percpu_ref_exit() unlocked and
overwrites ref->percpu_count_ptr to clear the upper pointer bits.

In nvme_loop_destroy_io_queues(), waiting on queue 1 lets that grace
period elapse while the second loop calls nvmet_sq_destroy() on the
remaining queues, where percpu_ref_is_dying() reads ref->percpu_count_ptr
without synchronization:

CPU0                              CPU1 (<softirq>)
nvme_loop_destroy_io_queues()
  nvmet_sq_kill(sq1..sqN)
    percpu_ref_kill_and_confirm()
  nvmet_sq_destroy(sq1)
    wait_for_completion()
                                  percpu_ref_switch_to_atomic_rcu(sq2)
                                    percpu_ref_call_confirm_rcu()
                                      __percpu_ref_exit(&sq2->ref)
                                        ref->percpu_count_ptr =3D
                                          __PERCPU_REF_ATOMIC_DEAD
  nvmet_sq_destroy(sq2)
    percpu_ref_is_dying(&sq2->ref)  <-- data race

Because __PERCPU_REF_DEAD stays set across the write this does not cause
a double kill, but the unmarked value-changing store and load violate
percpu_ref_is_dying()'s contract and trigger a KCSAN data-race report
under CONFIG_KCSAN=3Dy.

Tracking the killed state in struct nvmet_sq, or using a separate helper
for already-killed queues, avoids reading sq->ref.percpu_count_ptr
concurrently with __percpu_ref_exit().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-feat-nvme-=
loop-sq-kill-v1-1-c114b0a63f8e@linux.dev?part=3D1

