Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9828C606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 10:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i03lZAv3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=capU5j37
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Wn+K6GmUf4mAoRkRCXPeW5r/ktqq2UpbPA5D8dgA/rs=; b=i03lZAv3WxfO+S
	euXL9U7Iq5ZKmRM07vycq3FMw6+E3lrphGc7afv2tgIaj+iv+qQgt5vUVISVBIzOvxP+D188nJKas
	z/KYZ9Uru29i0Oadb/jdts08A4NMxm4vUqvkauDzpj6M9gBWYj9Z5gN+7r4dKfDGUjjok+kByTEcj
	JjQUMqPW63nceWLkBEXHrQuFV8DdBPRLBzbkXsMXx1mTe3S13M+RlN3wfUw8tjGbVtNQL6kiLlJCM
	PRbo5mdxbgliyhMYR8G3lzMIew45119iXnevxjbKQvj+gbbS7s3HQRTdmQ1TbxGwRzDneELoEvKH+
	1JdX3HGr5gECIi38O4Bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Ju-0000000GLz3-13DU;
	Thu, 17 Dec 2026 10:02:42 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Jt-0000000GLyA-1wNo
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 10:02:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AD7066018A;
	Thu, 17 Dec 2026 10:02:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5360F1F01564;
	Thu, 17 Dec 2026 10:02:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501760;
	bh=Wn+K6GmUf4mAoRkRCXPeW5r/ktqq2UpbPA5D8dgA/rs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=capU5j371ay+Wg7Jgts8b7XEtW0qTqu60JX+u5QRHH5w+MCKxw3AecJUT5Zs9Ir6Y
	 2T9p6C9BWC3AEnDyRFZojfmQK5t9Omofwi+uUj3ggoLy1nMRION9oqFDt/9Z3RlkhR
	 ykKCgClBf6efAXuyMIwNtMU3oDVE2h8uN+tlyYljh/g9QuAoo9bh6HJn+dq/8nDNKy
	 5xSWqP47qosjpfb2Gmcf7d7/bfnh+Cu99Kdxpn4MrmY6AMTFthFy45knWaLPKmshId
	 4vQ735HkjnmG5U/m8iXaxzaRXjkvHYzOe6BLtwhSFNgsAhyv31M8K0YyxnHtn7P0O5
	 9sjH/r1mQe2Qw==
Message-ID: <sashiko-outbox-274950@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/5] nvme: multipath: serialize the ANA state update
 of a namespace path
To: "Guixin Liu" <kanie@linux.alibaba.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261217094709.2815517-4-kanie@linux.alibaba.com>
References: <20261217094709.2815517-1-kanie@linux.alibaba.com>
 <20261217094709.2815517-4-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:02:39 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvme: context analysis lock mismatch in
  nvme_update_ana_state()
- [Medium] nvme: nvme_mpath_add_disk() still clobbers ANA state and
  pending flag
--

commit badd1c479260b769824d405de5c228aeee1d3466
Author: Guixin Liu <kanie@linux.alibaba.com>

nvme: multipath: serialize the ANA state update of a namespace path

This patch splits nvme_update_ns_ana_state() into nvme_set_ns_ana_state()
and nvme_finish_ns_ana_state(), moving the ANA state write and
NVME_NS_ANA_PENDING clear under ctrl->ana_lock in nvme_mpath_add_disk()
while keeping path activation outside the lock.

> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
> index cab93fbb903d6..685363243d002 100644
> --- a/drivers/nvme/host/multipath.c
> +++ b/drivers/nvme/host/multipath.c
> @@ -905,12 +905,23 @@ static int nvme_parse_ana_log(struct nvme_ctrl *ctr=
l, void *data,
>  	return 0;
>  }
> =20
> -static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
> +/*
> + * Must be called with ctrl->ana_lock held, so that the state and the pe=
nding
> + * flag are changed together and not interleaved with the ANA log update.
> + */
> +static void nvme_set_ns_ana_state(struct nvme_ana_group_desc *desc,
>  		struct nvme_ns *ns)
> +		__must_hold(&ns->ctrl->ana_lock)
>  {
> +	lockdep_assert_held(&ns->ctrl->ana_lock);
> +
>  	ns->ana_grpid =3D le32_to_cpu(desc->grpid);
>  	ns->ana_state =3D desc->state;
>  	clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
> +}
> +
> +static void nvme_finish_ns_ana_state(struct nvme_ns *ns)
> +{
>  	/*
>  	 * nvme_mpath_set_live() will trigger I/O to the multipath path device
>  	 * and in turn to this path device.  However we cannot accept this I/O
> @@ -948,12 +959,15 @@ static void nvme_update_ns_ana_state(struct nvme_an=
a_group_desc *desc,
> =20
>  static int nvme_update_ana_state(struct nvme_ctrl *ctrl,
>  		struct nvme_ana_group_desc *desc, void *data)
> +		__must_hold(&ctrl->ana_lock)
>  {
>  	u32 nr_nsids =3D le32_to_cpu(desc->nnsids), n =3D 0;
>  	unsigned *nr_change_groups =3D data;
>  	struct nvme_ns *ns;
>  	int srcu_idx;
> =20
> +	lockdep_assert_held(&ctrl->ana_lock);
> +
>  	dev_dbg(ctrl->device, "ANA group %d: %s.\n",
>  			le32_to_cpu(desc->grpid),
>  			nvme_ana_state_names[desc->state]);
> @@ -972,8 +986,10 @@ static int nvme_update_ana_state(struct nvme_ctrl *c=
trl,
>  		nsid =3D le32_to_cpu(desc->nsids[n]);
>  		if (ns->head->ns_id < nsid)
>  			continue;
> -		if (ns->head->ns_id =3D=3D nsid)
> -			nvme_update_ns_ana_state(desc, ns);
> +		if (ns->head->ns_id =3D=3D nsid) {
> +			nvme_set_ns_ana_state(desc, ns);
> +			nvme_finish_ns_ana_state(ns);
> +		}
>  		if (++n =3D=3D nr_nsids)
>  			break;
>  		if (ns->head->ns_id > nsid)

[Severity: Medium]
Does calling nvme_set_ns_ana_state(desc, ns) here trigger a
-Wthread-safety-analysis warning with Clang context analysis?

drivers/nvme/host/Makefile sets CONTEXT_ANALYSIS :=3D y, which enables
-Wthread-safety on Clang >=3D 23 builds where CONFIG_WARN_CONTEXT_ANALYSIS
defaults to y, breaking the build under CONFIG_WERROR=3Dy.

nvme_update_ana_state() holds &ctrl->ana_lock while nvme_set_ns_ana_state()
requires &ns->ctrl->ana_lock, and Clang cannot statically prove that
ns->ctrl =3D=3D ctrl across list_for_each_entry_srcu().

Passing struct nvme_ctrl *ctrl explicitly to nvme_set_ns_ana_state() with
__must_hold(&ctrl->ana_lock) would align both callers.

> @@ -1484,10 +1500,12 @@ void nvme_mpath_add_disk(struct nvme_ns *ns, __le=
32 anagrpid)
>  		mutex_lock(&ns->ctrl->ana_lock);
>  		ns->ana_grpid =3D le32_to_cpu(anagrpid);
>  		nvme_parse_ana_log(ns->ctrl, &desc, nvme_lookup_ana_group_desc);
> +		/* found the group desc: update */
> +		if (desc.state)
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
Can nvme_mpath_add_disk() still clear NVME_NS_ANA_PENDING prematurely and
revert ns->ana_grpid and ns->ana_state to stale cached values?

nvme_alloc_ns() links ns onto ctrl->namespaces and sleeps in
synchronize_srcu() and device_add_disk() before calling
nvme_mpath_add_disk().  During that window, nvme_ana_work() can update ns
and bring it live, and nvme_failover_req() sets NVME_NS_ANA_PENDING without
holding ctrl->ana_lock:

CPU0                              CPU1
nvme_alloc_ns()
  nvme_ns_add_to_ctrl_list(ns)
  device_add_disk(...)
                                  nvme_ana_work() -> nvme_read_ana_log()
                                    nvme_update_ana_state()
                                      ns->ana_state =3D NVME_ANA_OPTIMIZED
                                      nvme_mpath_set_live(ns)
                                  nvme_failover_req()  /* no ana_lock */
                                    set_bit(NVME_NS_ANA_PENDING, ...)
                                    queue_work(..., &ctrl->ana_work)
  nvme_mpath_add_disk()
    mutex_lock(&ctrl->ana_lock)
    nvme_set_ns_ana_state()
      clear_bit(NVME_NS_ANA_PENDING, ...)  <-- clears before ana_work runs

Even inside nvme_set_ns_ana_state(), ns->ana_state is written before
clear_bit(NVME_NS_ANA_PENDING, &ns->flags), so on an already-live head disk
nvme_failover_req() can still set NVME_NS_ANA_PENDING right before it is
cleared.  This also contradicts the commit message's claim that holding
ctrl->ana_lock prevents clearing a pending flag set by nvme_failover_req().

Separately, if ns moved to a different ANA group before nvme_mpath_add_disk=
()
acquires ctrl->ana_lock, nvme_mpath_add_disk() overwrites ns->ana_grpid with
the stale Identify anagrpid and looks up that old group via
nvme_lookup_ana_group_desc(), reverting ns->ana_state until the next update.

Checking whether ns->ana_state is still 0 under ctrl->ana_lock in
nvme_mpath_add_disk() and clearing NVME_NS_ANA_PENDING only in
nvme_update_ana_state() avoids both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217094709.2815=
517-1-kanie@linux.alibaba.com?part=3D3

