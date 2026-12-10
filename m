Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D01606A69C
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 18:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HF9+ibrv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPWBvYiE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nLviKpzI3YBwIYX5Mwvx/OUYwXrYsYHu3eHoujZs3+g=; b=HF9+ibrvIufd0p
	GuLwJXNnpB8jxMum1evHhkQFuICUYvLaYbl+LY8didJqoanJzlyV2Z0Z53pbC2MrgFviTTuERhfFI
	2kysY6VT3gk08sOkcZjYrlObZ/o1ewmPgiDK++RQJveorp1t6CLrPO9aTKZOvY3P3BFWKSG/WX3Y2
	4VwkQXHwIvHhsrmii5TlC0uhRT61FzRzJ8WbDpXUYhBxv69HxEji4nFnNznvrxhaHm2PLe7o26xEf
	NJnbGDmdo94X4Oun9wxvE2w62fF4mqQL3k5mMD5OVGdTL5Z0ljx3rbyj1r8P5hOTAHaWWP6h8haYx
	UhlhUV4K0zYZMqZ2rLew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbihg-0000000GHMq-1C2H;
	Thu, 10 Dec 2026 18:17:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbihe-0000000GHLx-333y
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 18:17:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 555CA442FB;
	Thu, 10 Dec 2026 18:17:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 278E41F00A06;
	Thu, 10 Dec 2026 18:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926634;
	bh=nLviKpzI3YBwIYX5Mwvx/OUYwXrYsYHu3eHoujZs3+g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PPWBvYiEuSb3ECkDxxm8GMf5GBfYPo5N+mCya3rZ00TUMzctHmoJx8rGc/n69j/YB
	 n2JLQK6XcjBFpTwOzxG9Dgfbl2V+6Qabw6h9inrLyYJsF+wJEjqlu3UAfmQVtlTJjS
	 NpcFogmybg5JdxWkGnDV2eHB8fqqFAxqla3YL/+GH/Zjve3ZhwaQuaAwUc9YhKl+7K
	 5WtfaUIrKub/WXUvXVrTeinjZCE1q1e7mClkuZrUl/m346QdQkWQ9sOyfoZ/SjqYgZ
	 i32f34A+GrP7tKWOYRdW86AdoyD8SnXg0g8ZaIJF1UmZ8bQb+inPHnIO0yqSU9B/Ae
	 trRtxRbZkpHWg==
Message-ID: <sashiko-outbox-261820@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.1] nvme: fix command effects log lifetime for
 multipath heads (CVE-2026-98814)
To: "Dmitry Kandybka" <d.kandybka@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261210180830.55685-1-d.kandybka@gmail.com>
References: <20261210180830.55685-1-d.kandybka@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:17:13 +0000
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
- [Critical] nvme: NULL dereference of ctrl->subsys in
  nvme_get_effects_log()
- [Medium] nvme: race on subsys->cels in nvme_get_effects_log() leaks
  memory
--

commit 922a5cba771a1d7bf567dd4004a68dfc1d8ebb89
Author: Yao Sang <sangyao@kylinos.cn>

nvme: fix command effects log lifetime for multipath heads (CVE-2026-98814)

This commit moves the command effects log xarray from struct nvme_ctrl to
struct nvme_subsystem so cached log pointers remain valid until the
subsystem is released.

> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> index f35165aa0bb7b..dbcfd3c136250 100644
> --- a/drivers/nvme/host/core.c
> +++ b/drivers/nvme/host/core.c

[ ... ]

> @@ -3120,7 +3128,7 @@ int nvme_get_log(struct nvme_ctrl *ctrl, u32 nsid, =
u8 log_page, u8 lsp, u8 csi,
>  static int nvme_get_effects_log(struct nvme_ctrl *ctrl, u8 csi,
>  				struct nvme_effects_log **log)
>  {
> -	struct nvme_effects_log *old, *cel =3D xa_load(&ctrl->cels, csi);
> +	struct nvme_effects_log *old, *cel =3D xa_load(&ctrl->subsys->cels, csi=
);
>  	int ret;
> =20
>  	if (cel)

[Severity: Critical]
Can ctrl->subsys be NULL here during initial controller probe?

In nvme_init_identify(), nvme_get_effects_log() is called before
nvme_init_subsystem() initializes ctrl->subsys:

drivers/nvme/host/core.c:nvme_init_identify() {
    ...
	if (id->lpa & NVME_CTRL_LPA_CMD_EFFECTS_LOG) {
		ret =3D nvme_get_effects_log(ctrl, NVME_CSI_NVM, &ctrl->effects);
		if (ret < 0)
			goto out_free;
	}
    ...
	if (!ctrl->identified) {
    ...
		ret =3D nvme_init_subsystem(ctrl, id);
		if (ret)
			goto out_free;
	}
    ...
}

On any controller advertising NVME_CTRL_LPA_CMD_EFFECTS_LOG,
xa_load(&ctrl->subsys->cels, csi) will hit a NULL pointer dereference at
probe time.  Moving the NVME_CTRL_LPA_CMD_EFFECTS_LOG block after
nvme_init_subsystem() should avoid this.

> @@ -3137,7 +3145,7 @@ static int nvme_get_effects_log(struct nvme_ctrl *c=
trl, u8 csi,
>  		return ret;
>  	}
> =20
> -	old =3D xa_store(&ctrl->cels, csi, cel, GFP_KERNEL);
> +	old =3D xa_store(&ctrl->subsys->cels, csi, cel, GFP_KERNEL);
>  	if (xa_is_err(old)) {
>  		kfree(cel);
>  		return xa_err(old);

[Severity: Medium]
Does this xa_store() leak an nvme_effects_log when two controllers in the
same subsystem race in nvme_get_effects_log()?

Now that cels is shared on ctrl->subsys, nvme_init_identify() calls
nvme_get_effects_log() without ctrl->subsys->lock.  Two multipath
controllers probing or resetting concurrently while the CSI slot is empty
both see NULL from xa_load(), allocate a log, and call xa_store().

The second xa_store() overwrites the first entry and returns it in old,
which is ignored since only xa_is_err(old) is checked.  Because
nvme_release_subsystem() only frees entries still in subsys->cels, the
evicted 4 KiB buffer is permanently leaked.

Since nvme_alloc_ns_head() already calls nvme_get_effects_log() under
ctrl->subsys->lock, using xa_cmpxchg() here and freeing the duplicate cel
when an existing entry is returned would avoid both the leak and a
self-deadlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210180830.5568=
5-1-d.kandybka@gmail.com?part=3D1

