Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B67606A32C
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 08:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ROfoJxrw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsUN9YMH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c60wAZw6C1e1odNnSJaQEWakTp3xtaEa9a/KMI6W/2M=; b=ROfoJxrwqgLp6L
	71WInjggSCkwCbTpNpRcWcRg492eVNdHcL7Hjxl+OHoMbHk7c/1kWJgajL+ZHNt0CQvbzslJ6buvk
	wc7MZV/TlVIOEZydxU3dvZBOvNzNP/qHhVX6lH+9BnChvSeBdYdJqQywQkN89jxAhkwmaqqNWvNYc
	4k46EipD3s2AgnhR/BHFgN7FG7H02SHarpCtT/JjYn5NKBkSs0o372xDeTDUZLOQ7OW7fBtihN2jv
	Fz5GWmeFD3rOitad51pfC6MYvLYq0lvHbQLDnkqCg+NYokE/XLVZnfLDCeQLge+svOSHqvQJ27k1A
	rR/S+3WAqspkwndajqRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7H0-0000000G8iJ-43Ee;
	Thu, 17 Dec 2026 08:55:38 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7H0-0000000G8i0-0385
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 08:55:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 311C962193;
	Thu, 17 Dec 2026 08:55:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA4151F00936;
	Thu, 17 Dec 2026 08:55:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497736;
	bh=c60wAZw6C1e1odNnSJaQEWakTp3xtaEa9a/KMI6W/2M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GsUN9YMHHWB5nzg8Hh0Tz0DPNCdlcPyihSn0QjhSuRbPYQ4oo18YmtDyX+NCSMv2X
	 6VNL5F8S4ZoDAYgwSBLTjLMwtA4aFGmyQkSTuIXolnXpCKikZsArHAINvHb1DDy+WR
	 TM9jsOo7KCt4M49ljlB/94UX3h+CjUI2TkwEAZZKfxM+E++1Q+XCDizVkQ6XCAr6rx
	 zrDpTgEcAwI72fHHZCP7wPs2BJifX63IROle6LTcMDE5Yd8zCJGuXGHfT0cGFj5W6c
	 6JAWjdb+J6FYO2L7KrPrYLTx7dTBck8POY70kxBV7tednDy51SI3ziEs6xDbvs1l+4
	 JQF93UBhkzQow==
Message-ID: <sashiko-outbox-274833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6.1] nvme: fix command effects log lifetime for
 multipath heads
To: "Dmitry Kandybka" <d.kandybka@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261217083801.23066-1-d.kandybka@gmail.com>
References: <20261210180830.55685-1-d.kandybka@gmail.com>
 <20261217083801.23066-1-d.kandybka@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:55:36 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] nvme: deadlock between subsys->lock in nvme_init_identify() and
  passthrough
- [High] nvme: deadlock locking subsys->lock in nvme_init_identify() on
  reset
--

commit 9a317d73447240ef6e4e562aeabe8f07859044a7
Author: Yao Sang <sangyao@kylinos.cn>

nvme: fix command effects log lifetime for multipath heads

This backport moves the command effects log xarray from struct nvme_ctrl
to struct nvme_subsystem so namespace heads keep valid log pointers after
a controller is removed, and moves nvme_get_effects_log() in
nvme_init_identify() after nvme_init_subsystem() under ctrl->subsys->lock.

> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> index 8243c82955796..6fee21ff870fe 100644
> --- a/drivers/nvme/host/core.c
> +++ b/drivers/nvme/host/core.c

[ ... ]

> @@ -3251,6 +3253,15 @@ static int nvme_init_identify(struct nvme_ctrl *ct=
rl)
>  		if (ret)
>  			goto out_free;
>  	}
> +=09
> +	if (id->lpa & NVME_CTRL_LPA_CMD_EFFECTS_LOG) {
> +		mutex_lock(&ctrl->subsys->lock);
> +		ret =3D nvme_get_effects_log(ctrl, NVME_CSI_NVM, &ctrl->effects);
> +		mutex_unlock(&ctrl->subsys->lock);
> +		if (ret < 0)
> +			goto out_free;
> +	}
> +
>  	memcpy(ctrl->subsys->firmware_rev, id->fr,
>  	       sizeof(ctrl->subsys->firmware_rev));

[Severity: High]
Can acquiring ctrl->subsys->lock here deadlock with admin passthrough
during a controller reset?

Because this block sits outside if (!ctrl->identified), it runs on every
controller reset and reconnect while namespace I/O queues are quiesced.
Concurrently, an admin passthrough command with NVME_CMD_EFFECTS_CSE_MASK
(such as Format NVM) holds ctrl->subsys->lock across nvme_wait_freeze().

CPU0 (nvme_reset_work)            CPU1 (admin passthrough)
nvme_dev_disable(dev, false)
  nvme_stop_queues(&dev->ctrl)
  nvme_cancel_tagset(&dev->ctrl)
    (requeued I/O keeps queue
     q_usage_counter > 0)
                                  nvme_passthru_start()
                                    mutex_lock(&ctrl->subsys->lock)
                                    nvme_wait_freeze(ctrl)
                                      <-- waits for quiesced queue
nvme_init_ctrl_finish()
  nvme_init_identify()
    mutex_lock(&ctrl->subsys->lock)
      <-- deadlocks before nvme_start_queues()

Neither side can make progress: reset_work cannot reach
nvme_start_queues() to unquiesce the queues, and nvme_wait_freeze() waits
uninterruptibly for q_usage_counter to reach zero.  This wedges recovery,
namespace I/O, and controller deletion waiting on reset_work.

Moving this block inside if (!ctrl->identified) right after
nvme_init_subsystem(), matching upstream commit 72ece656abd4 ("nvme: fix
command effects log lifetime for multipath heads"), avoids taking
ctrl->subsys->lock during reset and reconnect.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217083801.2306=
6-1-d.kandybka@gmail.com?part=3D1

