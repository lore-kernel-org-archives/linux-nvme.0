Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39EAB606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 25 Dec 2026 08:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GeP9oxUB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyYc0Gbh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/pCnOrWnQG7hkv2AH/WWGZEpsn5ZCdntnLTScBadJf8=; b=GeP9oxUBXXBaKr
	l9KC/YI660ZysbthJh8vjJ9WGd0RXJ/Rj2BhXDJ30fMOnfA0o2AUF6kjL+0+hjaKoq/NO8ZeXGf5r
	7gU/EcGFrKBtygr8MuzhxGGMfnrU4eQ1kfROV5S1vYcufzaaN0IrLnUTycvkYTuzxLPil7naisoN7
	6Xy88VUAQ3/5iQOLCcsTf00UtW9ubvUrw857yBFkdnLL1Md+qHitQbY68BE6SoiMK6wx7NqJIvJoI
	NepW4yrGa1x3P12EC0DvVgopF66FTkhoiik2Vh8uKrlrEABH+GjknAf9/du3AF+SA5WpoeKTjNpV+
	N17+cKsSuggGCpsEdlOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh0ur-0000000G9FR-33ni;
	Fri, 25 Dec 2026 08:44:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh0uq-0000000G9FL-3jS4
	for linux-nvme@lists.infradead.org;
	Fri, 25 Dec 2026 08:44:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 627CD60CDE;
	Fri, 25 Dec 2026 08:44:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 091C11F000D9;
	Fri, 25 Dec 2026 08:44:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798188283;
	bh=/pCnOrWnQG7hkv2AH/WWGZEpsn5ZCdntnLTScBadJf8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oyYc0GbhCrJmJPFIYtIPxNlxL5W4gMzmZSOtOpIZW8SLolSBOxPDLBcJIjOCB9/ni
	 rB/LrLg8hBxibQaxaEhYzym9HZxYOVVYCOSYbabilzLMymL9OT/VWoYTtFQov07VWH
	 rzIdZI2DywB+sKQHPjriQiabngE/Vbb7gLv/KZddhPbdA0nq05SXVyg2f1o1awnBTm
	 rRoMSgBGX9YoFb6BOd/ZzMceYqHInNZhZETlLNmitz8d66WFrNWuyPPneWKWfazIoK
	 RqOqg9nYqb3AiL6evdk/MoO4+RGIHRC5ntuODzRLbwFFirkD4WAM/G+w5JOZUoLQkg
	 CdyI615gAA8aA==
Message-ID: <sashiko-outbox-288080@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] nvme: multipath: serialize the ANA state update of a
 namespace path
To: "Guixin Liu" <kanie@linux.alibaba.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261225082807.1413615-1-kanie@linux.alibaba.com>
References: <20261225082807.1413615-1-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 08:44:42 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvme: nvme_mpath_add_disk() sets ANA_PENDING without clearing
  current_path
--

commit d66bd17b9ee896c3a4f11e931a1a36c535d52e99
Author: Guixin Liu <kanie@linux.alibaba.com>

nvme: multipath: serialize the ANA state update of a namespace path

This patch updates nvme_mpath_add_disk() to store the namespace ANA state
under ctrl->ana_lock when it has not been set yet, preserving any state
and NVME_NS_ANA_PENDING flag set by a concurrent ANA log update while
keeping nvme_finish_ns_ana_state() outside the lock.

> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
> index e2ded689323e4..2f7ba0b04f5d9 100644
> --- a/drivers/nvme/host/multipath.c
> +++ b/drivers/nvme/host/multipath.c

[ ... ]

> @@ -1512,34 +1528,60 @@ void nvme_mpath_remove_sysfs_link(struct nvme_ns =
*ns)
> =20
>  void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
>  {

[ ... ]

> +	} else {
> +		if (!ns->ana_state) {
> +			/*
> +			 * The path is linked into the controller before we get
> +			 * here, so an ANA log update may have assigned its state
> +			 * already.  Keep that state and the NVME_NS_ANA_PENDING
> +			 * flag; only the log update clears it.
> +			 */
> +			ns->ana_grpid =3D le32_to_cpu(anagrpid);
> +			if (desc.state)
> +				nvme_set_ns_ana_state(ns->ctrl, &desc, ns);
> +		}
> +		/*
> +		 * The group of the namespace is not in the ANA log, or the log
> +		 * and Identify name different groups: the namespace has moved
> +		 * and the state is not known to be current, so re-read the log.
> +		 */
> +		if (!desc.state || ns->ana_grpid !=3D le32_to_cpu(anagrpid))
> +			set_bit(NVME_NS_ANA_PENDING, &ns->flags);
> +	}
> +	ana_state =3D ns->ana_state;
> +	pending =3D test_bit(NVME_NS_ANA_PENDING, &ns->flags);
> +	mutex_unlock(&ns->ctrl->ana_lock);
> +
> +	/* anything that can issue I/O must run without ana_lock */
> +	if (ret =3D=3D -ENOENT) {
>  		nvme_mpath_set_live(ns);
> +	} else if (pending) {
> +		/* the log update clears the flag and sets up the path */
> +		queue_work(nvme_wq, &ns->ctrl->ana_work);
> +	} else if (ana_state) {
> +		nvme_finish_ns_ana_state(ns, ana_state);
>  	}
>  }

[Severity: Medium]
Should this also call nvme_mpath_clear_current_path(ns) when setting
NVME_NS_ANA_PENDING?

Because nvme_alloc_ns() links ns into ctrl->namespaces before calling
nvme_mpath_add_disk(), a concurrent ANA log update can set ns->ana_state
to NVME_ANA_OPTIMIZED and cache ns in head->current_path[node] via
nvme_mpath_set_live() before nvme_mpath_add_disk() acquires ana_lock:

CPU0                                CPU1
nvme_alloc_ns()
  nvme_ns_add_to_ctrl_list(ns)
                                    nvme_update_ana_state()
                                      nvme_set_ns_ana_state(..., ns)
                                      nvme_mpath_set_live(ns)
                                        __nvme_find_path()
                                        /* caches ns in current_path */
  nvme_mpath_add_disk(ns, anagrpid)
    set_bit(NVME_NS_ANA_PENDING, ...)
                                    nvme_numa_path()
                                      nvme_path_is_optimized(ns) -> true
                                      /* still routes I/O to ns */

When nvme_mpath_add_disk() then sees a missing descriptor or group
mismatch, it keeps NVME_ANA_OPTIMIZED and sets NVME_NS_ANA_PENDING.
Under the default NUMA iopolicy, nvme_numa_path() returns the cached
current_path whenever nvme_path_is_optimized(ns) holds, ignoring the flag.

I/O then keeps going to the stale path, causing avoidable ANA command
failures and failovers until an I/O fails or ana_work re-reads the log.
Calling nvme_mpath_clear_current_path(ns) evicts the cached path so
nvme_numa_path() falls back to __nvme_find_path().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225082807.1413=
615-1-kanie@linux.alibaba.com?part=3D1

