Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09397606B563
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 07:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DxOOolgr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V59CG498
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z2L7YAe+wZxvsK0nZD+K1L0p0pJ/rZMwXsvXWZKVWa4=; b=DxOOolgrQ3sqda
	sbK4RkcU0rrBr4T5l80XjtiElSzjHlXZ4gk+h3xYG0L/YQFyrjydJCczpe6NWcsMMRFUJrVdoiuoH
	k9UIH8wFKy/ufQNm+KPviOSqMNX40DWRZO8jWrzm6phiiPZBTvo7ToKH01uf84t5onbPy9BD+igNF
	wpHza3r+7QYsGe9ZwxEDYvNBecbDx6sGt22q0wfZyDrEFZUYnLDf7UoVN7i27iQQ/FA07j1xLAh0M
	gwB+ZU7uF+QSMPDdQPVxjhf/KLPtgACNbcMxdXPskefK/a2Y8ZpUI72NhN0SaCEwDhoxVoPSXeZvq
	wSiK9gRj8FADr63d0erQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbYuL-0000000E4SJ-175s;
	Thu, 10 Dec 2026 07:49:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbYuJ-0000000E4SA-22MU
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 07:49:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C8C7D43959;
	Thu, 10 Dec 2026 07:49:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E5061F00A2D;
	Thu, 10 Dec 2026 07:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888978;
	bh=z2L7YAe+wZxvsK0nZD+K1L0p0pJ/rZMwXsvXWZKVWa4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V59CG498iXg2VvBaz4fotDJclc5NxPg2tvaCr1Jr/awhDwoChvvq8toh0yIj/fRi5
	 a5W4eo1OpYSqITuAlUgrxoZnqkpQFd+SN15pVb7UGwvucBW9BBdHDDubEz6lbkDnO1
	 vTd5Rt2fsbc2NUCdWpyqonAAJRT8+UVKpz5Kbkj4MY45qY9MWGtjPQsGmlWzJmocha
	 yFtdH5/8KuMsnL6pCV6USm/dvsdB/rd1qNPXDJklf/5NTFUWL5OFta53kFPCbeSQzs
	 1OgGdHUY8N67zHgFOMUV0bZBfM4NT+fz7K3jAmQJHMz7RX/4kbEzhMODhEgad1XXcZ
	 2B/ay/JQ4S2qQ==
Message-ID: <sashiko-outbox-260442@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] nvmet: fix passthru reference lifecycle and locking
 races
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261210073525.486-1-luob87709@gmail.com>
References: <20261210073525.486-1-luob87709@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 07:49:38 +0000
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvmet: missing Fixes trailer for commit 77d651a65569 on
  nvmet_init_cap() race
--

commit 6e8e99489485f41c7ad05e900ac436781bd32821
Author: Bin Luo <luob87709@gmail.com>

> nvmet: fix passthru reference lifecycle and locking races
>
> Commit 5e12d81874a1 ("nvmet: fix use-after-free in passthru I/O hotpath")
> introduced a percpu_ref and NVMET_PASSTHRU_ENABLED flag to drain in-flight
> passthru I/Os during disable, but left three lifecycle and locking races:
>
> 1. nvmet_get_passthru_ref() is deferred until req->execute runs in
>    nvmet_passthru_execute_cmd() or nvmet_passthru_set_host_behaviour(),
>    after nvmet_req_init() has already returned. If passthru is disabled
>    and re-enabled while a parsed request is still queued,
>    nvmet_passthru_ctrl_enable() calls percpu_ref_init(&passthru->ref)
>    before initializing passthru->ctrl, nvme_get_ctrl(), __module_get(),
>    or setting NVMET_PASSTHRU_ENABLED. A concurrent percpu_ref_tryget_live=
()
>    both violates the percpu_ref init/exit contract and can succeed while
>    passthru->ctrl is still NULL, leading to a NULL pointer dereference on
>    ctrl->admin_q.
>
> 2. nvmet_alloc_ctrl() calls nvmet_init_cap() before taking subsys->lock,
>    so nvmet_passthrough_override_cap() dereferences
>    ctrl->subsys->passthru->ctrl without holding subsys->lock or a passthru
>    reference, racing with __nvmet_passthru_ctrl_disable() clearing and
>    releasing passthru->ctrl.
>
> 3. __nvmet_passthru_ctrl_disable() clears NVMET_PASSTHRU_ENABLED and
>    unlocks subsys->lock while waiting for in-flight requests to drain,
>    leaving passthru->ctrl non-NULL. Callers holding subsys->lock
>    (nvmet_ns_enable() and nvmet_subsys_attr_version_store_locked()) still
>    checked nvmet_is_passthru_subsys(), allowing regular namespaces to be
>    enabled concurrently with a draining passthru controller and allowing
>    attr_version updates to be clobbered when disable finishes.
>
> Fix these by:
> - Publishing subsys->passthru with smp_store_release() and setting
>   NVMET_PASSTHRU_ENABLED with release ordering only after passthru->ref,
>   passthru->ctrl, and module/controller references are initialized.
> - Acquiring passthru->ref inside nvmet_req_init() (in
>   nvmet_setup_passthru_command() and nvmet_parse_passthru_admin_cmd())
>   under rcu_read_lock() after test_bit_acquire(NVMET_PASSTHRU_ENABLED),
>   mirroring nvmet_req_find_ns(), storing the pinned struct nvmet_passthru
>   pointer directly on struct nvmet_req (like req->ns and req->pc_ref),
>   and releasing it in nvmet_req_uninit() as well as __nvmet_req_complete(=
).
> - Adding nvmet_is_passthru_subsys_locked() to check passthru->ctrl under
>   subsys->lock in nvmet_ns_enable(), nvmet_init_cap(), and
>   nvmet_subsys_attr_version_store_locked(), and moving nvmet_init_cap()
>   under subsys->lock in nvmet_alloc_ctrl().
>
> Fixes: 5e12d81874a1 ("nvmet: fix use-after-free in passthru I/O hotpath")
> Signed-off-by: Bin Luo <luob87709@gmail.com>

[Severity: Low]
Race 2 (nvmet_alloc_ctrl() calling nvmet_init_cap() without holding
subsys->lock) predates commit 5e12d81874a1 ("nvmet: fix use-after-free
in passthru I/O hotpath"), so stable tooling may miss backporting it to
older branches.

Should this also include:

  Fixes: 77d651a65569 ("nvmet: looks at the passthrough controller when ini=
tializing CAP")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210073525.486-=
1-luob87709@gmail.com?part=3D1

