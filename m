Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DF0606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 19:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=giBy5mew;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coi7C9no
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=exO8RLBId3KN0/Fbm8K5Al2v4KL3kTgM7ThHs3r56Kw=; b=giBy5mewamhIX2
	xWHM2Pf+H7hDQi0Gp61WgGSHU/kFNWLErW+8ncRbCJau+MSDNqRw2qZsdMnuRy+s2ar7Dl8SEqaVD
	rzZs/nCf+U43yueuNqcA1wdLb3CXaKLp3sx4o3XivFXIFghUT0phQRhP3eCdd0drBsTD0TWE0HcuX
	m0bSf+dQ2zAeXVU+xnckCcljKQJHU6uOm2K/8GnSPu3635VA6g3Hm6KnWc6DFlv8gbFfFdU/LbbKs
	DVDwSKtyXHbCHBYctLNt4at1l33DtubLsmWasYicXbawGORULqTJ4ldVHkvhB4X+xDbIZ/ZDrSfQj
	BOQV2HA9L9Wml0jyJY3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhXRS-000000007tt-1IVY;
	Sat, 26 Dec 2026 19:28:34 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhXRQ-000000007tc-1Q6H
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 19:28:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7373460098;
	Sat, 26 Dec 2026 19:28:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17D361F000D9;
	Sat, 26 Dec 2026 19:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798313311;
	bh=exO8RLBId3KN0/Fbm8K5Al2v4KL3kTgM7ThHs3r56Kw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=coi7C9no4riX+KnNxev5kLLZp3WrCZan5nP7WE6WLgx3NTffWRi1LX1FKCwRLFFMu
	 S8/nqWlJfw3tGdFxB+nirDstkCY7yGm3+ObzWZGi7epbzzCZOjM1OHab8wOuBNc6Rf
	 ymjucKkZevkX/hdPpl6TzYm2yQQoLFE5DXSoNIOYPLl7MEEwnil0abuMyo01zrVGVo
	 rZPZk/OvL8vmcZcPwi65zvrxHH/mwSgooii8V30VMV30WhBhqftjGwn3fjQJGbnQ2p
	 YCqN8UscMH7ylKRaKv+XdIcVmBjQmqdGRs4UsGcOwV5uB3VDeEfgjXxmXSQk1fXwiL
	 7pjp2GOw95XuQ==
Message-ID: <sashiko-outbox-289205@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] nvme-fc: fix use-after-free of the controller in
 nvme_fc_fcpio_done()
To: "Soumyadip Saha" <soumyadipsaha1990@gmail.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261226191451.45645-1-soumyadipsaha1990@gmail.com>
References: <20261226191451.45645-1-soumyadipsaha1990@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 19:28:30 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvme-fc: direct acquisition of nvme-core ctrl->ctrl.lock across
  queue_work()
--

commit f048dcb7632f0728abeed7358b7448a4177544cb
Author: Soumyadip Saha <soumyadipsaha1990@gmail.com>

nvme-fc: fix use-after-free of the controller in nvme_fc_fcpio_done()

This commit moves the ioerr_work queueing in nvme_fc_fcpio_done() before
the op releases its controller reference, skips recovery for ops aborted
by association teardown, and queues ioerr_work under ctrl->ctrl.lock only
while the controller is live or connecting.

> diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> index f9e25261d408e..c55f657f1b83c 100644
> --- a/drivers/nvme/host/fc.c
> +++ b/drivers/nvme/host/fc.c

[ ... ]

> @@ -1875,6 +1882,24 @@ nvme_fc_ctrl_ioerr_work(struct work_struct *work)
>  	nvme_fc_error_recovery(ctrl, "transport detected io error");
>  }
> =20
> +/*
> + * Start error recovery after an op failed. The op must still hold its
> + * controller reference. ctrl->ctrl.lock keeps the controller from movin=
g to
> + * DELETING before the work is queued, so the delete path can cancel it.
> + */
> +static void
> +nvme_fc_queue_ioerr_work(struct nvme_fc_ctrl *ctrl)
> +{
> +	enum nvme_ctrl_state state;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&ctrl->ctrl.lock, flags);
> +	state =3D nvme_ctrl_state(&ctrl->ctrl);
> +	if (state =3D=3D NVME_CTRL_LIVE || state =3D=3D NVME_CTRL_CONNECTING)
> +		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
> +	spin_unlock_irqrestore(&ctrl->ctrl.lock, flags);
> +}

[Severity: Low]
Should nvme-fc acquire nvme-core's internal ctrl->ctrl.lock directly and
hold it across queue_work()?

Everywhere else in drivers/nvme/host/, struct nvme_ctrl::lock is private
to nvme_change_ctrl_state() and no other transport locks it.  Reaching
into it here couples nvme-fc to nvme-core's state-machine locking and
nests workqueue pool locks inside ctrl->ctrl.lock.

Could synchronization against cancel_work_sync(&ctrl->ioerr_work) instead
use a transport-local flag protected by nvme_fc_ctrl's own ctrl->lock, or
an explicit nvme-core helper?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226191451.4564=
5-1-soumyadipsaha1990@gmail.com?part=3D1

