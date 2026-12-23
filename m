Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D8F606A31A
	for <linux-nvme@archiver.kernel.org>; Wed, 23 Dec 2026 09:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jl7NNYYs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaWrtQ4L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c9TQFgribHr33SEVb/aTa8uGlCJiRieZrG6M4LLF/c8=; b=jl7NNYYsaIGvCR
	B1gCEf8jUp03w1MTY3/8PH0E+xgzEbPaqeEc5x3a7cKrxMlMB7m4BzX/oGjqVE02NTYnqHCRraTbi
	mf1EybRR8oZ+OekKBc/DQdZo5EHNswWJa5eRjmOCc13SYy92EG1YP3CdbzXEGKd0vJOYiQiqKX4SV
	mZx0pzed1gPMYtN8tuGDF2Vl151jnEzEJkh9VMHBMC7FjNyGFRdp7GJu06DUTsWKXm67DlmWmQcSw
	Tl2W8t1XuKX41kBj3EawCDYCP+jH8laV1nLcc2g1ry5vf85SDqTfxZsalg3npQ5apfJ8C7GVFdjWD
	Z5+tEREuJsgQvP1NzuIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIPn-0000000CsUy-1uI6;
	Wed, 23 Dec 2026 09:13:43 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIPl-0000000CsUl-0gQV
	for linux-nvme@lists.infradead.org;
	Wed, 23 Dec 2026 09:13:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 511E161942;
	Wed, 23 Dec 2026 09:13:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E54B01F000DB;
	Wed, 23 Dec 2026 09:13:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798017220;
	bh=c9TQFgribHr33SEVb/aTa8uGlCJiRieZrG6M4LLF/c8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=aaWrtQ4L5SZV1XRLlfBtyz6NHu7v+2wDTsefq4MT8EX/o1AOjZG1wxkxPXksalwkI
	 PFcAwyhD2TTMfau9WFKy0RnIwQyCrZ6pcvvc6vJhh7Oc6El9XVkwSYLidqkn9MIleJ
	 YKElSg0y7V4VUmHRMOSLSmOuVN2MgPHfOGJlT6ai+PL4ju+J48kdXjOmc3FcF3z5cD
	 R4vNGcmhGdnuUy/kbiYJ+4FRJV8MdIE6aLnh0W3IS7dbLR1I1DQqZL7w0mwf6bIjb/
	 hGd90OMjG9FhBdseldzYcAZNfaf/3F/OFTNujh77D8LZTBC+bOr8rp1W6P0s0Nqxyv
	 6oskcLczAo+FA==
Message-ID: <sashiko-outbox-285855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvme: reject an invalid NSID in the active namespace
 list
To: shao.mingyin@zte.com.cn, linux-nvme@lists.infradead.org
In-Reply-To: <20261223170409914RGKb6BdVwpLfnSn8Ld5P4@zte.com.cn>
References: <20261223170409914RGKb6BdVwpLfnSn8Ld5P4@zte.com.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 09:13:39 +0000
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvme: goto out on invalid NSID in nvme_scan_ns_list() removes
  live namespaces
- [Low] nvme: inaccurate Fixes tag and prev + 1 wraparound claim in
  commit message
--

commit 58fbc70a9f988f572a5f0777008b00b8647ee3b0
Author: Shao Mingyin <shao.mingyin@zte.com.cn>

> nvme: reject an invalid NSID in the active namespace list
>
> nvme_scan_ns_list() trusts the NSID list returned by the target.  The
> list is only required to be ascending, and the driver assumes it while
> using each entry as the cursor for the next Identify:
>
>         if (prev + 1 < nsid)
>                 nvme_remove_nsid_range(ctrl, prev, nsid);
>         prev =3D max(prev + 1, nsid);
>
> A target that reports 0xffffffff pins prev at 0xffffffff: prev + 1
> wraps to 0, the range removal is skipped and the next Identify is
> issued with the same NSID, so the loop never ends.  The first entry
> also removes every namespace, and the scan holds ctrl->scan_lock for as
> long as the loop runs, which blocks commands that need the lock and
> makes controller teardown hang in flush_work(&ctrl->scan_work).
>
> Reject the list as soon as an entry is not strictly greater than the
> previous one, and never accept the broadcast NSID.  A conforming target
> returns an ascending list of real NSIDs, so nothing changes for it.
> Rejecting the list still runs the trailing stale-namespace removal, so
> namespaces above the last valid NSID are not left behind.
>
> Fixes: 4ed7f3d7d435 ("nvme: remove stale namespaces by NSID range during =
scan")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>

[Severity: Low]
Should the Fixes: tag point to 4005f28d25cb ("nvme: avoid an Identify
Controller command for each namespace scan") instead of 4ed7f3d7d435
("nvme: remove stale namespaces by NSID range during scan")?

4ed7f3d7d435 only replaced the per-NSID removal loop with
nvme_remove_nsid_range().  The unbounded for (;;) loop that reuses prev
without validating NSIDs came from 4005f28d25cb, and citing 4ed7f3d7d435
can prevent older stable trees from picking up the fix.

Also, when prev and nsid are both 0xffffffff, u32 prev + 1 wraps to 0, so
prev + 1 < nsid is true and nvme_remove_nsid_range() is called rather
than skipped.

> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> index cb27737733981..549be0d880d33 100644
> --- a/drivers/nvme/host/core.c
> +++ b/drivers/nvme/host/core.c
> @@ -4684,6 +4684,12 @@ static int nvme_scan_ns_list(struct nvme_ctrl *ctr=
l)
> =20
>  			if (!nsid)	/* end of the list? */
>  				goto out;
> +			if (nsid =3D=3D NVME_NSID_ALL || nsid <=3D prev) {
> +				dev_err(ctrl->device,
> +					"invalid NSID %#x in NS list\n", nsid);
> +				ret =3D -EINVAL;
> +				goto out;
> +			}
>  			async_schedule_domain(nvme_scan_ns_async, &scan_info,
>  						&domain);
>  			if (prev + 1 < nsid)

[Severity: Medium]
Should this jump to free instead of out so an invalid list does not remove
live namespaces?

Label out calls nvme_remove_nsid_range(ctrl, prev, UINT_MAX) before
falling through to free.  When ns_list[0] is 0xffffffff, prev is still 0,
so goto out still deletes every active namespace on the controller.

On a corrupted rescan with a duplicate or out-of-order NSID mid-list, this
deletes live namespaces above prev that previously survived.  Because
nvme_scan_ns_list() returns -EINVAL, nvme_scan_work() does not fall back
to nvme_scan_ns_sequential(), leaving those namespaces removed.

Jumping to free matches the Identify failure path earlier in
nvme_scan_ns_list(): it still drains scheduled async scans and frees
ns_list while preserving existing namespaces.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223170409914RG=
Kb6BdVwpLfnSn8Ld5P4@zte.com.cn?part=3D1

