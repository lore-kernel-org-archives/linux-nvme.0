Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB5A606A33E
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 02:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t0JS94ut;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMlqz9Ao
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NfO96I+40ACvg+veagquJS+1wo1QMQnWIPRrKXMx1rI=; b=t0JS94utCJEYD7
	uRQ2rirjVaL2qyR7JBZHsM1dwss+9WN6FRkqvDLR7J1glYGLQXl+TqGuPyiPCCxtrLWhHOvKuQT2p
	1sTwfw1lS3r/qS+ht8O7uO6eS4FEA3hha3LsVVokLo8UNz3ZrHvxrEcaCCZsE7RoDoWuoOAQIOnKH
	cX+LLSXOk84J6bLD19RZAFiIIP1QrsBXDpuaY0uoKA3GDg/dYgeZcTCGC6AfqusHBJ0kOlLVfqwjT
	7SbXxaqY8GZrVDjx53fAqQj6z+SyIPKabj4qZ8XkQ8t6Z1s5uk+FvBnZULfvIjeFATksgCSKYfHTi
	0dxPO/khhHRAbijVdbVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIPv-00000009SGD-2ejP;
	Tue, 15 Dec 2026 02:37:27 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIPu-00000009SG7-1MS0
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 02:37:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 695EB61CD3;
	Tue, 15 Dec 2026 02:37:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DB861F00936;
	Tue, 15 Dec 2026 02:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797302245;
	bh=NfO96I+40ACvg+veagquJS+1wo1QMQnWIPRrKXMx1rI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jMlqz9AoDw0ZyPhGcu5zrGMyMZ9YB3ybgouHLtGAH9+IjNjPckJ+dJXuzzVOMraXk
	 RaGsNHzb5qmoTBALoerERfqvy5MBFEWGq8pge986NfXYkrVVI1AIb2wLcMWqdGCPPp
	 AWcEYHRtk4D3YxuZqTG/sFhNAdt1qUqHd3zHtJ0wj5tl9FeiJuZwdB+qHIlZEVmTy5
	 4VLjaIcVdm/kx6HGFfKh6nHYDknJyain7bbHkV/dyHfcU6q9KPnJcLOoRYfZ9kcj8W
	 B5bhwbepP2+vPsNzHbtbrDKdT6ivhCbevMfQdocaG9ZQHMwbjudKu3yXCvtL8Kp012
	 Ht1nwlV4uEBNA==
Message-ID: <sashiko-outbox-269836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] nvme: add a tracepoint for ANA state changes
To: "Guixin Liu" <kanie@linux.alibaba.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261215022517.1518639-4-kanie@linux.alibaba.com>
References: <20261215022517.1518639-1-kanie@linux.alibaba.com>
 <20261215022517.1518639-4-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 02:37:24 +0000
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvme: unsynchronized ns->ana_state update in
  nvme_update_ns_ana_state()
- [Low] nvme: commit message claims TRACE_DEFINE_ENUM() added in prior
  commit
--

commit 6ab321be0716b777cdfc04c0506381e71b5d3451
Author: Guixin Liu <kanie@linux.alibaba.com>

nvme: add a tracepoint for ANA state changes

This commit adds the nvme_ana_state tracepoint and emits it from
nvme_update_ns_ana_state() whenever a namespace path changes ANA state.

> The states are exported with TRACE_DEFINE_ENUM() so that user space
> tools such as trace-cmd can decode them.

[Severity: Low]
Should the five TRACE_DEFINE_ENUM(NVME_ANA_*) declarations be moved into
this commit from commit "nvme: add a tracepoint for path failover"?

This diff does not add any TRACE_DEFINE_ENUM() lines; they were added in
the previous patch even though it does not reference NVME_ANA_* values.
Cherry-picking or backporting this commit on its own would break symbolic
ANA state decoding in trace-cmd.

[ ... ]

> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
> index cab93fbb903d6..29b659177c251 100644
> --- a/drivers/nvme/host/multipath.c
> +++ b/drivers/nvme/host/multipath.c
> @@ -908,8 +908,14 @@ static int nvme_parse_ana_log(struct nvme_ctrl *ctrl=
, void *data,
>  static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
>  		struct nvme_ns *ns)
>  {
> -	ns->ana_grpid =3D le32_to_cpu(desc->grpid);
> -	ns->ana_state =3D desc->state;
> +	enum nvme_ana_state old_state =3D ns->ana_state;
> +	enum nvme_ana_state new_state =3D desc->state;
> +	u32 grpid =3D le32_to_cpu(desc->grpid);
> +
> +	ns->ana_grpid =3D grpid;
> +	ns->ana_state =3D new_state;
> +	if (old_state && old_state !=3D new_state)
> +		trace_nvme_ana_state(ns, grpid, old_state, new_state);

[Severity: Medium]
Can this read-modify-write of ns->ana_state race with a concurrent ANA
update and emit a bogus trace event or overwrite a newer state?

nvme_alloc_ns() publishes ns on ctrl->namespaces before calling
nvme_mpath_add_disk().  nvme_mpath_add_disk() snapshots desc under
ctrl->ana_lock, then drops ctrl->ana_lock before calling
nvme_update_ns_ana_state().  Meanwhile, nvme_ana_work() can walk
ctrl->namespaces under ctrl->ana_lock and update ns->ana_state first:

CPU0                               CPU1
nvme_alloc_ns()
  nvme_ns_add_to_ctrl_list(ns)
  nvme_mpath_add_disk(ns, ...)
    mutex_lock(&ctrl->ana_lock)
    /* desc.state =3D NVME_ANA_OPTIMIZED */
    nvme_parse_ana_log(...)
    mutex_unlock(&ctrl->ana_lock)
                                   nvme_ana_work()
                                     ...
                                     mutex_lock(&ctrl->ana_lock)
                                     nvme_update_ns_ana_state()
                                       ns->ana_state =3D NVME_ANA_INACCESSI=
BLE
                                     mutex_unlock(&ctrl->ana_lock)
    nvme_update_ns_ana_state(&desc, ns)
      old_state =3D NVME_ANA_INACCESSIBLE
      ns->ana_state =3D NVME_ANA_OPTIMIZED  <-- stale overwrite
      trace_nvme_ana_state(...)           <-- inverted event

This leaves the path in a stale state and emits an inverted
NVME_ANA_INACCESSIBLE -> NVME_ANA_OPTIMIZED trace event; if both paths
read old_state =3D=3D 0 concurrently, the real state transition is dropped.

Updating ns->ana_grpid, ns->ana_state, and emitting the tracepoint while
still holding ctrl->ana_lock, and running the live-activation and sysfs
link steps after dropping the lock, would serialize the updates without
risking a deadlock in nvme_mpath_set_live().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215022517.1518=
639-1-kanie@linux.alibaba.com?part=3D3

