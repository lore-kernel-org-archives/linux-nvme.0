Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C031D606A31A
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 06:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XW6YL++9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WlEfqV4V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EfMI5/HJT5eEd2JljsPGnLesZBwU1ZgSxBI1qpnajsk=; b=XW6YL++93NJlIx
	JG37RpOW1sRkyn19l+cbGziaEqKcGycjTjOwJEZYgSeKDidD7E9kNP47vgeSipK4M/Nmru7aEzjzJ
	l8qz8FcCvQG8HWog6tdo5noHbESmyXU//60Eid+YT9u0gHiRwraHJwCZfYjwX4OfGx++Kuk4YE742
	FcaJDCSFYRrEtenwiGkWMf6UD+2fYwpz57AziFfoE/TK9nMbDSL36xs7kenRFugcrFloV/jl69URW
	by4S2GOobrA5EWtmdfWwmGsENN+ZKAKtiC4y5Pn+FSBVLChOe8hL3KC8YKYrRko8pkscFg8RrQrln
	fMKMUlsvaceMoVBZjHug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xft0W-00000009o6D-0Mvo;
	Tue, 22 Dec 2026 06:05:56 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xft0U-00000009o56-2nKd
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 06:05:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 99F7A60CDF;
	Tue, 22 Dec 2026 06:05:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E2E21F000D9;
	Tue, 22 Dec 2026 06:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797919552;
	bh=EfMI5/HJT5eEd2JljsPGnLesZBwU1ZgSxBI1qpnajsk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WlEfqV4VbLpOuauU4tGl8vV2Jqu5Hmw6oiepHtXwVb+IRQKkwl4umraFfU6umzomS
	 3qveHla6c5ejQ+9xhzgJwY7YJrqRY4bh7lX5OASgQ6gsElPTmOx+oAu2OKep9k70ZZ
	 9mE8ENnQ0RG5g+ER/0J9sME+sIv/zvaB9TDA9hMA7+mNSzAlXCzrAXnbKCBCDMnBWS
	 svqJY2ew0A/4gvJBBsmUrt7tDFElpcAmuR3frJFAzrhKwYKifWTfcYlYzGSCCq2W1c
	 ABO+MYJF2ROOJjpnl796xpjQLtc3rHbMXmnL6RjjggFreT3MtWWruk5qO86JDH4Bpe
	 0GcRrR387bRaQ==
Message-ID: <sashiko-outbox-283824@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] nvme: multipath: serialize the ANA state update of a
 namespace path
To: "Guixin Liu" <kanie@linux.alibaba.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261222055026.2888214-1-kanie@linux.alibaba.com>
References: <20261222055026.2888214-1-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 06:05:51 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvme: nvme_mpath_add_disk() skips non-ANA fallback when
  ana_state is set
- [Medium] nvme: nvme_mpath_add_disk() skips nvme_mpath_set_live() on
  -ENOENT fallback
--

commit ed2e279c876c11fb02b6177f56f3fd2366be7dbb
Author: Guixin Liu <kanie@linux.alibaba.com>

nvme: multipath: serialize the ANA state update of a namespace path

This commit splits nvme_update_ns_ana_state() so that nvme_mpath_add_disk()
stores the path's ANA state under ctrl->ana_lock only when no state has been
assigned yet, while keeping nvme_mpath_set_live() outside the lock.

> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
> index e2ded689323e4..db57ba35b586a 100644
> --- a/drivers/nvme/host/multipath.c
> +++ b/drivers/nvme/host/multipath.c
[ ... ]
> @@ -1517,24 +1532,38 @@ void nvme_mpath_add_disk(struct nvme_ns *ns, __le=
32 anagrpid)
>  			.grpid =3D anagrpid,
>  			.state =3D 0,
>  		};
> -		int ret;
> +		int ret =3D 0;
> +		bool assigned;
> =20
>  		mutex_lock(&ns->ctrl->ana_lock);
> -		ns->ana_grpid =3D le32_to_cpu(anagrpid);
> -		ret =3D nvme_parse_ana_log(ns->ctrl, &desc,
> -					 nvme_lookup_ana_group_desc);
> -		mutex_unlock(&ns->ctrl->ana_lock);
> +		/*
> +		 * The path is linked into the controller before we get here,
> +		 * so an ANA log update may have assigned its state already,
> +		 * from a log newer than anagrpid.  Keep that state and the
> +		 * NVME_NS_ANA_PENDING flag; only the log update clears it.
> +		 */
> +		if (!ns->ana_state) {
> +			ns->ana_grpid =3D le32_to_cpu(anagrpid);
> +			ret =3D nvme_parse_ana_log(ns->ctrl, &desc,
> +						 nvme_lookup_ana_group_desc);
> +			if (desc.state)
> +				nvme_set_ns_ana_state(ns->ctrl, &desc, ns);
> +		}
>  		if (ret =3D=3D -ENOENT) {
>  			/* ANA log buffer gone: fall back to non-ANA */
>  			clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
>  			ns->ana_state =3D NVME_ANA_OPTIMIZED;
> -			nvme_mpath_set_live(ns);
> -		} else if (desc.state) {
> -			/* found the group desc: update */
> -			nvme_update_ns_ana_state(&desc, ns);
> -		} else {
> +		}

[Severity: Medium]
Can this skip the non-ANA fallback when ctrl->ana_log_buf is cleared while
ns->ana_state is already non-zero?

Because nvme_parse_ana_log() is only called when !ns->ana_state, ret stays 0
if an earlier ANA log update already assigned a non-live state before a
concurrent reset disables ANA in nvme_mpath_init_identify() (when
ana_log_size exceeds max_transfer_size):

CPU0 (scan_work)                  CPU1 (reset)
nvme_mpath_add_disk()
  nvme_ctrl_use_ana() -> true
  [earlier ANA update set
   ns->ana_state =3D NVME_ANA_INACCESSIBLE]
                                  nvme_mpath_init_identify()
                                    nvme_mpath_uninit()
                                      ctrl->ana_log_buf =3D NULL
  mutex_lock(&ctrl->ana_lock)
  if (!ns->ana_state)  <-- skipped, ret stays 0
  if (ret =3D=3D -ENOENT)  <-- fallback bypassed

Once ctrl->ana_log_buf is NULL, nvme_mpath_update() and nvme_read_ana_log()
return immediately, leaving the path permanently unusable.  Checking
!ns->ctrl->ana_log_buf under ctrl->ana_lock before checking !ns->ana_state
avoids bypassing the fallback.

> +		assigned =3D ns->ana_state !=3D 0;
> +		if (!assigned) {
>  			/* group desc not found: trigger a re-read */
>  			set_bit(NVME_NS_ANA_PENDING, &ns->flags);
> +		}
> +		mutex_unlock(&ns->ctrl->ana_lock);
> +		if (assigned) {
> +			/* state assigned: finish setting up the path */
> +			nvme_finish_ns_ana_state(ns);

[Severity: Medium]
Does routing the -ENOENT fallback through nvme_finish_ns_ana_state() skip
nvme_mpath_set_live() during controller reconnect?

The -ENOENT fallback is hit when nvme_mpath_init_identify() disables ANA
during reset/reconnect while ctrl->state is NVME_CTRL_CONNECTING.  Unlike
the non-ANA else branch, nvme_finish_ns_ana_state() skips
nvme_mpath_set_live() unless ctrl->state is NVME_CTRL_LIVE.

When the controller later reaches NVME_CTRL_LIVE in nvme_start_ctrl(),
nvme_mpath_update() returns immediately because ctrl->ana_log_buf is NULL,
and nvme_queue_scan() only validates the already-linked ns.  A new namespace
head is never registered and stays invisible.

Calling nvme_mpath_set_live() directly after releasing ctrl->ana_lock on the
-ENOENT fallback avoids this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222055026.2888=
214-1-kanie@linux.alibaba.com?part=3D1

