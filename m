Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0AA606A31A
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 09:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k3LN3FF9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6lsAJ4J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KmSdPtKttyJNnzpCGbeXLh4J8hUYjbIkSXHIp7mlEXU=; b=k3LN3FF9DNMxIy
	ano6CowYVKbSSiXcc1IoTzsYBc/g7kMP/97Ipn2MJtOmWwXp8FDLVohVtD4r1vyI8lcabHw2wYiHD
	EurS5+FXXwC02AiY7ronj6Mo1Tqg9GkO/DjO4u2HCl14csNOvSWCmSItpHf9SF9qqdU3Y2+bMLpwP
	8VT4dyCO0R3qX8wnp5UThrtGKojQesy8WHAtS56xtn4lj3yFB6f9P9zi/5+yYuCUxHFkuepH5Zn4K
	Pu6z92wJVdpFkCKXS77WHd0kAZ1qUMxhIXTOidzaIzdGITb5gSoNmAGyN/KUEw25ZG5Yqb8SKvy4C
	+69zQkKaAmOlSqy+4nyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwPV-0000000AItt-0ueY;
	Tue, 22 Dec 2026 09:43:57 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwPS-0000000AIsk-445q
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 09:43:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 076E061EA5;
	Tue, 22 Dec 2026 09:43:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F70B1F000D9;
	Tue, 22 Dec 2026 09:43:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932633;
	bh=KmSdPtKttyJNnzpCGbeXLh4J8hUYjbIkSXHIp7mlEXU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S6lsAJ4Jl+6P3JliIOTcl2xYXs2i9LK44asu5B15s7nSgCO3cjbHKyWWf3z5J/md4
	 NRwpSmolkiITY+KCPmSDwGeFRk8TUVFW7ALRuapitvrR2zWKCvjfrW5HmNHHBlx8Pk
	 cm+b5MXT6S/el32+MVtNbw+3ZUKRuEO8YEuCdtDHSARue8YjmcZsh8Yo6B0z/ZlGc0
	 Biopgn1MqFv60hmMaj8JTSqDEaVLaaqn0o4Hc4r85PqEi/NYDUbB1lleMPVe4iTNRY
	 pspKPIbaU9kw+68+9d04hXYOLiDH05kSBKvnr1VRbLERdQw8IIXRE3Nk8wZjobC+vB
	 +B9nmnr+iXoHw==
Message-ID: <sashiko-outbox-284086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] nvme: multipath: serialize the ANA state update of a
 namespace path
To: "Guixin Liu" <kanie@linux.alibaba.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261222092755.3950316-1-kanie@linux.alibaba.com>
References: <20261222092755.3950316-1-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 09:43:53 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvme: nvme_mpath_add_disk() calls nvme_finish_ns_ana_state()
  while ANA pending
--

commit 06118284783713e481128fdf092ab67462f8c7eb
Author: Guixin Liu <kanie@linux.alibaba.com>

nvme: multipath: serialize the ANA state update of a namespace path

This commit splits nvme_update_ns_ana_state() so nvme_mpath_add_disk() can
store ns->ana_state under ctrl->ana_lock only when no state is set yet,
while leaving nvme_finish_ns_ana_state() and ana_work queueing outside the
lock.

> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
> index e2ded689323e4..b3e3aa3c17a40 100644
> --- a/drivers/nvme/host/multipath.c
> +++ b/drivers/nvme/host/multipath.c

[ ... ]

> @@ -1518,24 +1533,44 @@ void nvme_mpath_add_disk(struct nvme_ns *ns, __le=
32 anagrpid)
>  			.state =3D 0,
>  		};
>  		int ret;
> +		bool assigned, pending;
> =20
>  		mutex_lock(&ns->ctrl->ana_lock);
> -		ns->ana_grpid =3D le32_to_cpu(anagrpid);
>  		ret =3D nvme_parse_ana_log(ns->ctrl, &desc,
>  					 nvme_lookup_ana_group_desc);
> -		mutex_unlock(&ns->ctrl->ana_lock);
>  		if (ret =3D=3D -ENOENT) {
>  			/* ANA log buffer gone: fall back to non-ANA */
> -			clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
> +			ns->ana_grpid =3D le32_to_cpu(anagrpid);
>  			ns->ana_state =3D NVME_ANA_OPTIMIZED;
> -			nvme_mpath_set_live(ns);
> -		} else if (desc.state) {
> -			/* found the group desc: update */
> -			nvme_update_ns_ana_state(&desc, ns);
> -		} else {
> +			clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
> +		} else if (!ns->ana_state) {
> +			/*
> +			 * The path is linked into the controller before we get
> +			 * here, so an ANA log update may have assigned its state
> +			 * already, from a log newer than anagrpid.  Keep that
> +			 * state and the NVME_NS_ANA_PENDING flag; only the log
> +			 * update clears it.
> +			 */
> +			ns->ana_grpid =3D le32_to_cpu(anagrpid);
> +			if (desc.state)
> +				nvme_set_ns_ana_state(ns->ctrl, &desc, ns);
> +		}
> +		assigned =3D ns->ana_state !=3D 0;
> +		if (ret !=3D -ENOENT && !desc.state) {
>  			/* group desc not found: trigger a re-read */
>  			set_bit(NVME_NS_ANA_PENDING, &ns->flags);
> -			queue_work(nvme_wq, &ns->ctrl->ana_work);
> +		}
> +		pending =3D test_bit(NVME_NS_ANA_PENDING, &ns->flags);
> +		mutex_unlock(&ns->ctrl->ana_lock);
> +		if (ret =3D=3D -ENOENT) {
> +			nvme_mpath_set_live(ns);
> +		} else {
> +			if (assigned)
> +				/* state assigned: finish setting up the path */
> +				nvme_finish_ns_ana_state(ns);
> +			if (pending)
> +				/* the log update clears the pending flag */
> +				queue_work(nvme_wq, &ns->ctrl->ana_work);
>  		}

[Severity: Medium]
Should nvme_finish_ns_ana_state() be skipped when pending is true?

If an ANA log update assigns ns->ana_state before nvme_mpath_add_disk() tak=
es
ctrl->ana_lock and the group lookup finds no descriptor, both assigned and
pending are true.  nvme_finish_ns_ana_state() then calls nvme_mpath_set_liv=
e()
while NVME_NS_ANA_PENDING is set and before ana_work is queued.

On a zoned namespace where ns is the only live path,
nvme_mpath_revalidate_zones() -> disk_revalidate_zones() ->
nvme_ns_head_report_zones() calls nvme_find_path(), which skips the pending
path and returns -EWOULDBLOCK.

disk_revalidate_zones() immediately exhausts its two retries before ana_work
runs, failing zone revalidation with -ENODEV.

When pending is true, queueing ana_work alone should be enough, since
nvme_update_ana_state() will clear NVME_NS_ANA_PENDING and call
nvme_finish_ns_ana_state() once the new ANA log is read.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222092755.3950=
316-1-kanie@linux.alibaba.com?part=3D1

