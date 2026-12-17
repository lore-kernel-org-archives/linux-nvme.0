Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE50606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 11:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mB6mYpL/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgR2U4pD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aXrMJOjj+AGCGxxgXromNBaaK+2sLX2YvsehnxA+Ouo=; b=mB6mYpL/7rmDBK
	8iEiFtYTE4zU9/+/FBYTnas1GRsi9JtInHHGl76ZG0f4XxYgKZ3z4pBdsBri/VBZE4q9TBXDJtKev
	SkEi09Q/tgb9m2XxEJwlTapbSlHb3RYN1k6AL02tvkNqNwT8STe4YrGR3dvhbjWz1N4onlJoiGUSN
	hp8SMYP8r48NwytuGj+pM82bglOmpKRYFvhOvjXGc7hsrUGqtkgpn9YH7v3ROvgkSWSU0ZgruijPw
	Q2ALry4vwL25zNXLYSvTQu7c9FfKjwsv9cmlkeJM+p8J2apelwDhqYzzpzS2LKZdTZanxkCPfYCyB
	5F1g+YCo/2p/ti6mZYrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeA0X-0000000GeS3-0VJf;
	Thu, 17 Dec 2026 11:50:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeA0W-0000000GeRv-2D9A
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 11:50:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0178F44868;
	Thu, 17 Dec 2026 11:50:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5A771F00936;
	Thu, 17 Dec 2026 11:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797508247;
	bh=aXrMJOjj+AGCGxxgXromNBaaK+2sLX2YvsehnxA+Ouo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FgR2U4pDc/u2beZE5JUDieq+d0sVHkys7zxGYL4NlMVO/G2eDk/jECean1YSCBj9o
	 4o3uEobaxsBTUaylt8mEGQCnl5kNnQIGCVLsbqmJ2GB2iDJH13Bf4M9lLz2jAr8BFR
	 /I79WCtRj9p9PCQHlcoRJHEo6mUinvHc6fgGhp4SBy93pwiT9XmrW+HuE36GHvaDn3
	 7ETYGWz52ZpcQ8i1n7SMz7Jim8+LthvGIhJZcYLbmCmYa0d5kwvQxInd/3743dAB9E
	 J9caLC+oQupQTMXBQqE4o7kJHP26onI5Ro6c6pYCUm/bKED39ht8o47Gzhde3vBpOt
	 UbvHP7FMEGpHw==
Message-ID: <sashiko-outbox-275160@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6.1] nvme: fix command effects log lifetime for
 multipath heads
To: "Dmitry Kandybka" <d.kandybka@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261217113825.48362-1-d.kandybka@gmail.com>
References: <20261210180830.55685-1-d.kandybka@gmail.com>
 <20261217113825.48362-1-d.kandybka@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 11:50:47 +0000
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
- [Medium] nvme: gating nvme_get_effects_log() on !ctrl->identified
  breaks recovery
--

commit 0d0a42391af806c2ae5ae56ac072f024e552c026
Author: Yao Sang <sangyao@kylinos.cn>

nvme: fix command effects log lifetime for multipath heads

This commit moves the command effects log xarray from nvme_ctrl to
nvme_subsystem so log pointers held by multipath namespace heads stay
valid after a controller is removed.  In nvme_init_identify(), it moves
nvme_get_effects_log() inside the !ctrl->identified block under
subsys->lock.

> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> index 8243c82955796..d71c13b060b9a 100644
> --- a/drivers/nvme/host/core.c
> +++ b/drivers/nvme/host/core.c

[ ... ]

> @@ -3222,12 +3230,6 @@ static int nvme_init_identify(struct nvme_ctrl *ct=
rl)
>  		return -EIO;
>  	}
> =20
> -	if (id->lpa & NVME_CTRL_LPA_CMD_EFFECTS_LOG) {
> -		ret =3D nvme_get_effects_log(ctrl, NVME_CSI_NVM, &ctrl->effects);
> -		if (ret < 0)
> -			goto out_free;
> -	}
> -
>  	if (!(ctrl->ops->flags & NVME_F_FABRICS))
>  		ctrl->cntlid =3D le16_to_cpu(id->cntlid);
> =20
> @@ -3250,7 +3252,16 @@ static int nvme_init_identify(struct nvme_ctrl *ct=
rl)
>  		ret =3D nvme_init_subsystem(ctrl, id);
>  		if (ret)
>  			goto out_free;
> +	=09
> +		if (id->lpa & NVME_CTRL_LPA_CMD_EFFECTS_LOG) {
> +			mutex_lock(&ctrl->subsys->lock);
> +			ret =3D nvme_get_effects_log(ctrl, NVME_CSI_NVM, &ctrl->effects);
> +			mutex_unlock(&ctrl->subsys->lock);
> +			if (ret < 0)
> +				goto out_free;
> +		}
>  	}
> +
>  	memcpy(ctrl->subsys->firmware_rev, id->fr,
>  	       sizeof(ctrl->subsys->firmware_rev));

[Severity: Medium]
Can gating nvme_get_effects_log() under !ctrl->identified leave
ctrl->effects permanently NULL?

nvme_get_effects_log() returns positive NVMe status codes from
nvme_get_log() without setting *log.  Since nvme_init_identify() only
aborts on ret < 0, a transient controller error allows
nvme_init_ctrl_finish() to set ctrl->identified with ctrl->effects NULL.

Later resets or reconnects then skip fetching the log and never attach
ctrl->effects, even if a sibling path already cached it in
ctrl->subsys->cels.  This drops controller-reported command effects and
propagates NULL to new NVM namespace heads in nvme_alloc_ns_head().

Moving this block immediately after the if (!ctrl->identified) block
still guarantees ctrl->subsys is set, hits the subsys->cels cache once
populated, and preserves retries on re-identify.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217113825.4836=
2-1-d.kandybka@gmail.com?part=3D1

