Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32DB606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 04:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lggxt5cg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eHw8106O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mqMXxt4j0c3NS+F9W/6EAxgIIna1O5OWTqlZ5szpIv8=; b=Lggxt5cg3TyI6b
	XTiMmtpX5U1eSt9kYKVh+ZPbRbbp4hyz2V0l6TDQxh2UvvR06vyVT+aJLXsFvgjYSbFxrt97GzvAd
	oMXJFEYLZ7F57OUhRvOOu4ACAxyK0I8lUbzWMDeBOSIgrT9SJI903W2SqAzPYx+25a1L2OkutnddW
	o9MlsB3u1xdnfMRVmixSybiHSQ0K8m+TF8akTksMOMOGJvGgTkSFj0uqADv8J6EvYtgje1Hb9V6pX
	n4iEpv38/xdNr8RjCRrbK8oxRF/V3iXNgkD9DKED+f6NKea+1WE0WfpbOwJr0DQm9tLSyVKITt1S4
	hndErOI2MoLZrraq2jSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgMr-0000000CMPF-1UhR;
	Wed, 16 Dec 2026 04:11:53 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgMo-0000000CMP0-46q5
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 04:11:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BA20A45095;
	Wed, 16 Dec 2026 04:11:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B45E1F00936;
	Wed, 16 Dec 2026 04:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797394310;
	bh=mqMXxt4j0c3NS+F9W/6EAxgIIna1O5OWTqlZ5szpIv8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eHw8106O2ATjvHvwnNYNkfTrt6yeHDfyPOaImxOU+krj4xIHCj8NJfIoiCZR3AKwj
	 37TEFtbGrge1zR7e3qvjS8Fqzr8s+YLMKCgNyTqZibkOoc1IhB6kUMAGjIoTfauOML
	 35G8/SjEJJEfLAdsWz9C6ZAezZXDP4lWVuzGN3H5+eP92taOuc2gVuNhaJLoEJ3RL4
	 cONiNUPtB3/g+b7effE1PpeC/x7RAQEcKQGVQgtlFt0TvoN0c4b9Ktbp9Q4kcDLNNy
	 5AK1uWzPLGPZXGWlx0JqAoKSFVTwg5bVzsugwAyybtSPvh8MyklYNVCdlpiRC7xt+X
	 8OJF5ZlBVfVwQ==
Message-ID: <sashiko-outbox-272053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/5] nvme: multipath: update the ANA state of a
 namespace path under ana_lock
To: "Guixin Liu" <kanie@linux.alibaba.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261216035925.3972285-5-kanie@linux.alibaba.com>
References: <20261216035925.3972285-1-kanie@linux.alibaba.com>
 <20261216035925.3972285-5-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 04:11:50 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] nvme: unlocked clear_bit(NVME_NS_ANA_PENDING) in
  nvme_finish_ns_ana_state()
- [Low] nvme: Fixes tag cites 0d0b660f214d instead of 489dd102a2c7
- [Low] nvme: Cc stable fix ordered after and dependent on tracepoint
  commit
--

commit 8b9b6289ba33bde74a55d1a3e61d5855ae90dca2
Author: Guixin Liu <kanie@linux.alibaba.com>

> nvme: multipath: update the ANA state of a namespace path under ana_lock
>
> The ANA state of a namespace path is written from two places: by the
> ANA log update, which runs with ctrl->ana_lock held, and by
> nvme_mpath_add_disk(), which looks the state up under the lock but
> applies it after releasing the lock.  When a namespace is added while
> an ANA log update is in flight, nvme_mpath_add_disk() can overwrite
> the newer state with the one from its earlier lookup, and the
> nvme_ana_state event then reports the state from before that update as
> the old state.
>
> Apply the state under ctrl->ana_lock in nvme_mpath_add_disk() too.
> Only the state itself is written there: nvme_mpath_set_live() can
> issue I/O to the namespace, so the path is activated for the new state
> after the lock is released.
>
> Fixes: 0d0b660f214d ("nvme: add ANA support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>

[Severity: Low]
In 0d0b660f214d ("nvme: add ANA support"), nvme_mpath_add_disk() still
updated the ANA state while holding ctrl->ana_lock.  The unlocked update
was introduced later when nvme_lookup_ana_group_desc() was split out.
Should this trailer instead be:

  Fixes: 489dd102a2c7 ("nvme-multipath: fix deadlock between ana_work and s=
can_work")

> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
> index 29b659177c251..a907036610b3c 100644
> --- a/drivers/nvme/host/multipath.c
> +++ b/drivers/nvme/host/multipath.c
> @@ -905,7 +905,11 @@ static int nvme_parse_ana_log(struct nvme_ctrl *ctrl=
, void *data,
>  	return 0;
>  }
> =20
> -static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
> +/*
> + * Must be called with ctrl->ana_lock held: the old state read here has =
to be
> + * the one this update replaces, even when another ANA log update is in =
flight.
> + */
> +static void nvme_set_ns_ana_state(struct nvme_ana_group_desc *desc,
>  		struct nvme_ns *ns)
>  {
>  	enum nvme_ana_state old_state =3D ns->ana_state;
> @@ -916,6 +920,10 @@ static void nvme_update_ns_ana_state(struct nvme_ana=
_group_desc *desc,
>  	ns->ana_state =3D new_state;
>  	if (old_state && old_state !=3D new_state)
>  		trace_nvme_ana_state(ns, grpid, old_state, new_state);
> +}

[Severity: Low]
This patch carries Cc: stable@vger.kernel.org, but this hunk depends on
the trace_nvme_ana_state() and old_state context added by commit
"nvme: add a tracepoint for ANA state changes" earlier in the series,
which is not marked for stable.  Ordering this fix before the tracepoint
patches would let it backport cleanly without conflicts on stable trees.

> +
> +static void nvme_finish_ns_ana_state(struct nvme_ns *ns)
> +{
>  	clear_bit(NVME_NS_ANA_PENDING, &ns->flags);

[ ... ]

> @@ -1490,10 +1500,12 @@ void nvme_mpath_add_disk(struct nvme_ns *ns, __le=
32 anagrpid)
>  		mutex_lock(&ns->ctrl->ana_lock);
>  		ns->ana_grpid =3D le32_to_cpu(anagrpid);
>  		nvme_parse_ana_log(ns->ctrl, &desc, nvme_lookup_ana_group_desc);
> +		if (desc.state)
> +			/* found the group desc: update */
> +			nvme_set_ns_ana_state(&desc, ns);
>  		mutex_unlock(&ns->ctrl->ana_lock);
>  		if (desc.state) {
> -			/* found the group desc: update */
> -			nvme_update_ns_ana_state(&desc, ns);
> +			nvme_finish_ns_ana_state(ns);
>  		} else {
>  			/* group desc not found: trigger a re-read */
>  			set_bit(NVME_NS_ANA_PENDING, &ns->flags);

[Severity: Medium]
Can nvme_finish_ns_ana_state() clear a NVME_NS_ANA_PENDING flag set by
nvme_failover_req() before ana_work has fetched a fresh ANA log?

By the time nvme_alloc_ns() calls nvme_mpath_add_disk(), ns is already on
head->list and has NVME_NS_READY set.  Publishing a live ns->ana_state
before dropping ctrl->ana_lock makes ns selectable for multipath I/O on an
already-live head->disk right away:

CPU0                                CPU1
nvme_mpath_add_disk()
  mutex_lock(&ctrl->ana_lock)
  nvme_set_ns_ana_state(&desc, ns)
    ns->ana_state =3D OPTIMIZED
  mutex_unlock(&ctrl->ana_lock)
                                    nvme_ns_head_submit_bio()
                                      selects ns, I/O gets ANA error
                                    nvme_failover_req()
                                      set_bit(NVME_NS_ANA_PENDING, ...)
                                      queue_work(nvme_wq, &ctrl->ana_work)
  nvme_finish_ns_ana_state(ns)
    clear_bit(NVME_NS_ANA_PENDING)  <-- clears pending refresh
    nvme_mpath_set_live(ns)         <-- re-enables failing path

Clearing NVME_NS_ANA_PENDING and calling nvme_mpath_set_live() with the
stale live state re-selects the failing path and dispatches requeued I/O
back onto it until ana_work completes.  Since nvme_mpath_add_disk() only
reads the cached ctrl->ana_log_buf, should clear_bit(NVME_NS_ANA_PENDING,
&ns->flags) stay in nvme_update_ana_state() under ctrl->ana_lock instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216035925.3972=
285-1-kanie@linux.alibaba.com?part=3D4

