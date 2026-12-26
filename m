Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 244A1606A329
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 18:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l3zp1ddf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJMQUpnj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TbQL7H6OgWC+KhKXLIgtQTJlKbg9I0L0KuGC53RStTI=; b=l3zp1ddfD1yESc
	/y1XsXEm+C2wTDx5juVo7DaO4XYiSdgO8aDFa57vFz3TABej42HaNJfbI6qWUzgKOJCbYsQIPLDbH
	z0DXAX+jcOkMOQKf9r6dGOLe7BFFPdlYVQxE5Z2cAwl1mnMK3SYJdYPnol307CkjWFUXytiuOAdcB
	zQYOJd62IUPRdks28vUgMjmSabjckAjg2CkVChJnlSVTP+JgmVM5Z/vlGbTwIciFHgtfRywe4+o0K
	zRxgNMPSCfym4wwHyTHMUE7qfYqKCYxKUxoHzWdf7my+9nszK4JLkSFufwJ49KUT57/k5GVbszWJa
	Pu3yXa53QD0jIsVpcSrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhWQ4-000000004Zx-2gS5;
	Sat, 26 Dec 2026 18:23:04 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhWQ2-000000004Zq-23Ao
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 18:23:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9B30C60132;
	Sat, 26 Dec 2026 18:23:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C8BA1F000D9;
	Sat, 26 Dec 2026 18:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798309381;
	bh=TbQL7H6OgWC+KhKXLIgtQTJlKbg9I0L0KuGC53RStTI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=QJMQUpnj80n2cOXnbzEVUvo2vyQgqfAAd3nTNiGrgI3VKVlULynrsZDVwaRAWEpnN
	 xiLDroxfcO8086pa5GQiQ7FGjFx3IiQTLErZ64nPsC1yaCGKAtsNTaI+S4hbXS3sZD
	 LqknvTqca/y5j9U8SXmoPY79mq4o2XA/jkBzC2T4b12o7aSRvmwmHEl2hG+ZaB8C5h
	 v0Lyoz95yZmxp2OhK8Xnxb6/06t/sYFlBmXQwf/uSyEGfhTLYp2G2drHnK4vTcJjJe
	 YMslH1wKAhxtTe1FWC8QRzz+goKOQYU9n6oAitadTK9jMDryPDckwSUd57wjd8hpH8
	 1rT5z35a4n2LQ==
Message-ID: <sashiko-outbox-289160@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet-fcloop: fix use-after-free when an abort races
 with a data copy
To: "Soumyadip Saha" <soumyadipsaha1990@gmail.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261226181229.28775-1-soumyadipsaha1990@gmail.com>
References: <20261226181229.28775-1-soumyadipsaha1990@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 18:23:00 +0000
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
- [Low] nvmet-fcloop: unconditional wake_up() under reqlock in
  fcloop_fcp_op()
--

commit e91032fb243df022a3fbd76c3110f015b71d5ac8
Author: Soumyadip Saha <soumyadipsaha1990@gmail.com>

nvmet-fcloop: fix use-after-free when an abort races with a data copy

This commit adds a waitqueue to struct fcloop_fcpreq so that
fcloop_fcp_abort_recv_work() waits for tfcp_req->active to clear before
completing an aborted request to the host.

> diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
> index e0ce7c5d5ed5a..e59064a3290be 100644
> --- a/drivers/nvme/target/fcloop.c
> +++ b/drivers/nvme/target/fcloop.c

[ ... ]

> @@ -877,6 +888,7 @@ fcloop_fcp_op(struct nvmet_fc_target_port *tgtport,
>  		/* target transport has aborted i/o prior */
>  		spin_lock_irqsave(&tfcp_req->reqlock, flags);
>  		tfcp_req->active =3D false;
> +		wake_up(&tfcp_req->active_wait);
>  		spin_unlock_irqrestore(&tfcp_req->reqlock, flags);
>  		tgt_fcpreq->transferred_length =3D 0;
>  		tgt_fcpreq->fcp_error =3D -ECANCELED;
> @@ -936,6 +948,7 @@ fcloop_fcp_op(struct nvmet_fc_target_port *tgtport,
> =20
>  	spin_lock_irqsave(&tfcp_req->reqlock, flags);
>  	tfcp_req->active =3D false;
> +	wake_up(&tfcp_req->active_wait);
>  	spin_unlock_irqrestore(&tfcp_req->reqlock, flags);
> =20
>  	tgt_fcpreq->transferred_length =3D xfrlen;

[Severity: Low]
Can both wake_up(&tfcp_req->active_wait) calls be skipped on normal I/Os?

fcloop_fcp_op() runs on every FCP data and response op, and wake_up()
still takes and drops active_wait.lock via __wake_up_common_lock() even
when no waiter is queued.

Since fcloop_fcp_abort_recv_work() waits under tfcp_req->reqlock,
guarding the wakeup with
if (unlikely(waitqueue_active(&tfcp_req->active_wait))) avoids the
nested lock on non-aborted I/Os.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226181229.2877=
5-1-soumyadipsaha1990@gmail.com?part=3D1

