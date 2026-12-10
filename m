Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4899606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 07:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kgnfQ9wJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2cmUB9t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JDmcx7xmTmYBiVJP6A0uNLZYOphok9v3gck0SBr3tXw=; b=kgnfQ9wJSILUV4
	1Bv36WIUnyJBxMzv5tQqbl6ZjDMa4Jln2LSn+L4ey1oBV1MAkfmAGGzL7549lWDwngsVgVnyNqgZM
	X0otlwwhu+oPzSetAD4sj1AsFhGAGJo/6QpdFXAK5ANQH3b3cLRbzVTRwSwoVagtLpJeS9KaChq65
	W0twpqq5KBmF9BBimOEAgD804SkzPK9QJzPIdN948bH5Gdz98iK6sPHRbbXsh2u/srTpnJ7vucbyV
	Q+VacDFHt2IZH4zdN13sFUCOoqS2qwFtVwE4Ygh1wkAWr3kbENhlqshAiEU1ERknRzPgY0URkg+7o
	7M2v1TrxYvBrTfIlN4KQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbYVT-0000000E2DA-1NVy;
	Thu, 10 Dec 2026 07:23:59 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbYVR-0000000E2Cv-3zSg
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 07:23:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6D804437AF;
	Thu, 10 Dec 2026 07:23:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F6771F0092B;
	Thu, 10 Dec 2026 07:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887437;
	bh=JDmcx7xmTmYBiVJP6A0uNLZYOphok9v3gck0SBr3tXw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b2cmUB9tJi33QHQalGQn2dS4BQNu7abTQVoN6GWymm0O+fkSkcjGo7sxJJlfwSYYq
	 ASWiOxFcdNIRrhvcffSK3gMNrtfnY3Lg1PAXxTAxRSy9s5My3qCn6QHfqDEVZtVYjZ
	 adUa1eYTftPPKpj9dD9Nhk1MdV791lvvAy/dGl4fKt/O6jv+E36OoxnwT6RWlSKaCd
	 r+KiZ+lGnF9Iv8ufoSXeZMWIkqF4PhU0AW36HY3GWsT2iIiduZHkQ81re78cT3pG8d
	 bVMnw1jhS0aMxQF4SiAf07ZvTm2EvTYdVoAQTrzUQ/A9XvhQR6yy5KbMYRyKb4h9xC
	 b3VeWZM6dQfYw==
Message-ID: <sashiko-outbox-260398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet: fix passthru reference lifecycle and locking
 races
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261210070441.514-1-luob87709@gmail.com>
References: <20261210070441.514-1-luob87709@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 07:23:56 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] nvmet: NULL deref or UAF in nvmet_passthru_ref_held() on
  req init failure
- [Low] nvmet: nvmet_passthru_ctrl_enable() clobbers subsys->ver on
  error
--

commit 673ba8c16ddca782e5dd3b8c5bdfab50a761d308
Author: Bin Luo <luob87709@gmail.com>

nvmet: fix passthru reference lifecycle and locking races

This commit moves passthru reference acquisition into command parsing inside
nvmet_req_init(), reorders passthru enable initialization before setting
NVMET_PASSTHRU_ENABLED, and adds nvmet_is_passthru_subsys_locked() checks
under subsys->lock.

[ ... ]

> diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
> index 2c2460ef5e2b7..f561558114f95 100644
> --- a/drivers/nvme/target/nvmet.h
> +++ b/drivers/nvme/target/nvmet.h

[ ... ]

>  static inline struct nvmet_passthru *nvmet_passthru_ref_held(
>  		struct nvmet_req *req)
>  {
> -	if (req->p.ref_held)
> +	if (req->p.ref_held) {
> +		req->p.ref_held =3D false;
>  		return nvmet_req_subsys(req)->passthru;
> +	}
> =20
>  	return NULL;
>  }

[Severity: Critical]
Can nvmet_passthru_ref_held() dereference a NULL or freed req->sq->ctrl when
nvmet_req_init() fails to acquire sq->ref?

Previously, nvmet_get_passthru_ref() ran inside req->execute() after
nvmet_req_init() had already pinned sq->ctrl via sq->ref.  Now parsing
acquires passthru->ref before percpu_ref_tryget_live(&sq->ref), and
nvmet_rdma_free_queue() destroys the sq and cq before ib_drain_qp() drains
incoming receives:

CPU0                              CPU1
nvmet_rdma_recv_done()            nvmet_rdma_free_queue()
  nvmet_req_init()                  nvmet_sq_destroy()
    nvmet_parse_io_cmd()              percpu_ref_kill_and_confirm()
      nvmet_get_passthru_ref()
        req->p.ref_held =3D true
    percpu_ref_tryget_live(&sq->ref)
      -> false, goto fail
                                      wait_for_completion(&sq->free_done)
                                      nvmet_ctrl_put(ctrl)
                                      sq->ctrl =3D NULL
                                    nvmet_cq_put(&queue->nvme_cq)
                                      nvmet_ctrl_put() -> kfree(ctrl)
    __nvmet_req_complete()
      nvmet_passthru_ref_held()
        req->sq->ctrl->subsys  <-- NULL deref or use-after-free

When percpu_ref_tryget_live(&sq->ref) fails, CPU0 jumps to
__nvmet_req_complete() without holding sq->ref, so
nvmet_req_subsys(req)->passthru dereferences a NULL or freed req->sq->ctrl
and leaks passthru->ref if it faults.  Storing a direct
struct nvmet_passthru * pointer in req->p (like req->ns and req->pc_ref)
would avoid chasing req->sq->ctrl during completion.

[ ... ]

> diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthr=
u.c
> index 0384a5254693f..55bd47be7b9d9 100644
> --- a/drivers/nvme/target/passthru.c
> +++ b/drivers/nvme/target/passthru.c

[ ... ]

> @@ -660,12 +646,6 @@ int nvmet_passthru_ctrl_enable(struct nvmet_subsys *=
subsys)
>  	if (old)
>  		goto out_put_file;
> =20
> -	ret =3D percpu_ref_init(&passthru->ref, nvmet_release_passthru_ctrl,
> -			0, GFP_KERNEL);
> -	if (ret) {
> -		xa_erase(&passthru_subsystems, ctrl->instance);
> -		goto out_put_file;
> -	}
>  	init_completion(&passthru->disable_done);
>  	passthru->ctrl =3D ctrl;
>  	subsys->ver =3D ctrl->vs;
> @@ -678,6 +658,23 @@ int nvmet_passthru_ctrl_enable(struct nvmet_subsys *=
subsys)
>  	}
>  	nvme_get_ctrl(ctrl);
>  	__module_get(passthru->ctrl->ops->module);
> +
> +	ret =3D percpu_ref_init(&passthru->ref, nvmet_release_passthru_ctrl,
> +			      0, GFP_KERNEL);
> +	if (ret) {
> +		module_put(passthru->ctrl->ops->module);
> +		nvme_put_ctrl(passthru->ctrl);
> +		passthru->ctrl =3D NULL;
> +		subsys->ver =3D NVMET_DEFAULT_VS;
> +		xa_erase(&passthru_subsystems, ctrl->instance);
> +		goto out_put_file;
> +	}

[Severity: Low]
If percpu_ref_init() fails, does resetting subsys->ver to NVMET_DEFAULT_VS
clobber a previously configured attr_version?

Before this patch, percpu_ref_init() ran before subsys->ver was overwritten,
so an allocation failure left any custom version intact.  If
subsys->subsys_discovered is already set, userspace cannot restore
attr_version via configfs afterwards.  Saving and restoring the prior
subsys->ver, or calling percpu_ref_init() before updating subsys->ver, would
avoid losing it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210070441.514-=
1-luob87709@gmail.com?part=3D1

