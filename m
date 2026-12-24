Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6AD6606A31F
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RwOZvmdJ;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sp29iCTV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BPAsKabqrqxOnGr16FYp+tAro2p7cSx0XZGlnwq+9mY=; b=RwOZvmdJXuombP
	ChZgneRWHOSujFwMtO8lLmIGfijM6ZWqJA9naLM4hAvHj08/CclyjyFs7su6SydZ/lrtSD2E2ya/n
	lZQBrUIH8nbkOMwcEBr5ODCATb6wirktkS+Gh8ZSxQmLp0rJl3EUrguBYepd1OFmC+Tvm+lC0lIsC
	zFPFFQ+mpMuCZ3pMLGdvi9FcGdUC9zROiuVgm86AzbsBrdL6tju0ATYC4jBmSkkuGTFjN35CNsDYm
	NaPWJl2hXBppWs8RpGi4G6yz3IyzrjRsS6OzOsSbZRpDn9XFDU2HpNz1ATeM9EISYB2810HwvXcQF
	VQ8mGv5hCUlVqNO9RsMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaWC-0000000ESyx-1ked;
	Thu, 24 Dec 2026 04:33:32 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaWB-0000000ESxJ-145L
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:33:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5726C60DF5;
	Thu, 24 Dec 2026 04:33:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF9161F000DA;
	Thu, 24 Dec 2026 04:33:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798086810;
	bh=BPAsKabqrqxOnGr16FYp+tAro2p7cSx0XZGlnwq+9mY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sp29iCTVl+ug0WvWIOXxuNw4HlIDebA1sekpmWiaPEcqsc+11A6Q1bjz82nnssUXr
	 Sq9mGm+rl0qhuVDEAYo4L/8SzniE4CVXDRl/QgUF3QLCmHlXcSeN7asVrTT5kQPrCb
	 bWGlGMEwVoNk54d0urTPxTmIdJN1lGeacMPZquoXtJoWPAMfL4td2p2cc1QpMZCaWT
	 QVm8t33czM0Akv6JI+cjTu1NT+vaTcGyrddTiQ9wn3/QQJG+YZq7RbCaI5RbmTexkI
	 jRyNfzjHQ5Vzv+i9AG4iUPa0L5wHUXJP5aNm/+GkLvOUE+s+UwNDdBr1D/Hs+7hcUP
	 OEpywdUMd78Ew==
Message-ID: <sashiko-outbox-286865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 03/17] nvmet: Implement CCR nvme command
To: "Mohamed Khalfella" <mkhalfella@purestorage.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261224041350.4091690-4-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-4-mkhalfella@purestorage.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 04:33:29 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] nvmet: CCR rejects live controllers via mutable
  cntlid_min/cntlid_max
- [Medium] nvmet: CCR on PCI EPF target crashes on NULL
  ops->delete_ctrl()
- [Medium] nvmet: CCR hangs when NVME_CSTS_CFS was set by failed
  nvmet_start_ctrl()
- [Medium] nvmet: unlocked reads of ctrl->ciu and ctrl->cirn race with
  nvmet_start_ctrl()
- [Medium] nvmet: CCR entries remain stuck in-progress when teardown is
  skipped or missed
- [Medium] nvmet: O(N^2) controller scan under subsys->lock in
  nvmet_ctrl_free()
- [Medium] nvmet: TOCTOU race between nvmet_ctrl_find_get_ccr() and
  nvmet_start_ctrl()
- [Low] nvmet: unlocked read of cntlid_min/cntlid_max in CCR command
  handler
--

commit 55fc345bb08173ab92bddc7fcd6a58c56f2a8dbd
Author: Mohamed Khalfella <mkhalfella@purestorage.com>

nvmet: Implement CCR nvme command

This commit implements the TP8028 Cross-Controller Reset (CCR) admin
command for the NVMe target, tracking active resets on the source
controller and triggering a fatal error on the matched impacted
controller.

> diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-=
cmd.c
> index 5710ae53eb83a..e383fc63ece64 100644
> --- a/drivers/nvme/target/admin-cmd.c
> +++ b/drivers/nvme/target/admin-cmd.c

[ ... ]

> @@ -1629,6 +1630,80 @@ void nvmet_execute_keep_alive(struct nvmet_req *re=
q)
>  	nvmet_req_complete(req, status);
>  }
> =20
> +void nvmet_execute_cross_ctrl_reset(struct nvmet_req *req)
> +{

[ ... ]

> +	cntlid =3D le16_to_cpu(cmd->ccr.icid);
> +	if (sctrl->cntlid =3D=3D cntlid ||
> +	    cntlid < sctrl->subsys->cntlid_min ||
> +	    cntlid > sctrl->subsys->cntlid_max) {
> +		req->error_loc =3D
> +			offsetof(struct nvme_cross_ctrl_reset_cmd, icid);
> +		status =3D NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
> +		goto out;
> +	}

[Severity: Medium]
Can checking sctrl->subsys->cntlid_min and cntlid_max here reject valid
live controllers?

nvmet_subsys_attr_cntlid_min_store() and
nvmet_subsys_attr_cntlid_max_store() allow narrowing the allocation range
via configfs while controllers from the previous range remain connected.
Those controllers would then fail CCR with NVME_SC_INVALID_FIELD instead
of being reset (or returning immediate reset successful).  Conversely,
since cntlid_max is not capped at NVME_CNTLID_MAX, raising it above 0xffef
lets reserved IDs such as NVME_CNTLID_DYNAMIC bypass this check.

[Severity: Low]
Is reading sctrl->subsys->cntlid_min and cntlid_max without
nvmet_config_sem a data race?

The configfs store handlers update both fields under
down_write(&nvmet_config_sem), and nvmet_alloc_ctrl() takes
down_read(&nvmet_config_sem) when reading them.  Without locking (or
dropping the range check), concurrent configfs updates can race with this
check and expose an inconsistent min/max pair.

[ ... ]

> +	new_ccr->ciu =3D cmd->ccr.ciu;
> +	new_ccr->icid =3D cntlid;
> +	new_ccr->ctrl =3D ictrl;
> +	list_add_tail(&new_ccr->entry, &sctrl->ccr_list);
> +
> +out_unlock:
> +	mutex_unlock(&sctrl->lock);
> +	if (status =3D=3D NVME_SC_SUCCESS)
> +		nvmet_ctrl_fatal_error(ictrl);
> +	nvmet_ctrl_put(ictrl);
> +out:
> +	nvmet_req_complete(req, status);
> +}

[Severity: Medium]
Can nvmet_ctrl_fatal_error(ictrl) trigger a NULL pointer dereference when
ictrl is a PCI EPF target controller?

nvmet_pci_epf_fabrics_ops leaves .delete_ctrl unset, and
nvmet_ctrl_find_get_ccr() does not exclude PCI EPF controllers on
subsys->ctrls.  When nvmet_fatal_error_handler() runs, it unconditionally
calls ctrl->ops->delete_ctrl(ctrl) and crashes.

In addition, nvmet_get_cmd_effects_admin() advertises CCR on PCI EPF
controllers even though PCI EPF reflects its own shadow ctrl->csts in the
BAR and keeps ctrl->tctrl alive across CC.EN resets, so pending CCRs would
never complete.  Should PCI EPF controllers be excluded from CCR?

[Severity: Medium]
Can CCR hang indefinitely if ictrl already has NVME_CSTS_CFS set from a
failed nvmet_start_ctrl()?

When a host disables ictrl (preserving ciu/cirn) and re-enables it with
invalid CC fields, nvmet_start_ctrl() sets ctrl->csts =3D NVME_CSTS_CFS and
returns without queuing fatal_err_work.  A subsequent CCR matches ictrl,
adds new_ccr to sctrl->ccr_list, and calls nvmet_ctrl_fatal_error(ictrl),
which skips queuing fatal_err_work because NVME_CSTS_CFS is already set.

As a result, CCR succeeds without tearing down ictrl (and keep-alive
expiry is likewise a no-op), leaving new_ccr permanently in-progress on
sctrl->ccr_list, consuming one of the NVMF_CCR_LIMIT slots, and causing
retries to fail with NVME_SC_CCR_IN_PROGRESS.

> diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
> index 3365735508d96..dff94e625597e 100644
> --- a/drivers/nvme/target/core.c
> +++ b/drivers/nvme/target/core.c

[ ... ]

> @@ -1623,6 +1637,7 @@ static void nvmet_start_ctrl(struct nvmet_ctrl *ctr=
l)
>  	if (!nvmet_is_disc_subsys(ctrl->subsys)) {
>  		ctrl->ciu =3D ((u8)(ctrl->ciu + 1)) ? : 1;
>  		ctrl->cirn =3D get_random_u64() ? : 1;
> +		nvmet_ctrl_cleanup_ccrs(ctrl, false);
>  	}
>  	ctrl->csts =3D NVME_CSTS_RDY;

[Severity: Medium]
Do the readers of ctrl->ciu and ctrl->cirn race with nvmet_start_ctrl()
regenerating them under ctrl->lock?

nvmet_execute_identify_ctrl() reads both fields without ctrl->lock, so a
concurrent CC.EN 0->1 transition can expose a torn 64-bit cirn on 32-bit
architectures or a mismatched (ciu, cirn) pair.  A later CCR using that
pair will fail to match ictrl and falsely report immediate reset
successful.  nvmet_ctrl_instance_ciu_show() and
nvmet_ctrl_instance_cirn_show() in debugfs.c likewise read these fields
without ctrl->lock.

[ ... ]

> @@ -1728,6 +1743,42 @@ struct nvmet_ctrl *nvmet_ctrl_find_get(const char =
*subsysnqn,
>  	return ctrl;
>  }
> =20
> +struct nvmet_ctrl *nvmet_ctrl_find_get_ccr(struct nvmet_subsys *subsys,
> +					   const char *hostnqn, u8 ciu,
> +					   u16 cntlid, u64 cirn)
> +{

[ ... ]

> +		mutex_lock(&ctrl->lock);
> +		if (ctrl->ciu =3D=3D ciu && ctrl->cirn =3D=3D cirn)
> +			found =3D true;
> +		mutex_unlock(&ctrl->lock);

[Severity: Medium]
Is there a TOCTOU race between matching (ciu, cirn) here and calling
nvmet_ctrl_fatal_error(ictrl) in nvmet_execute_cross_ctrl_reset()?

CPU0 (CCR)                        CPU1 (CC.EN 0->1)
nvmet_ctrl_find_get_ccr()
  mutex_lock(&ictrl->lock)
  match old (ciu, cirn)
  mutex_unlock(&ictrl->lock)
                                  nvmet_update_cc()
                                    mutex_lock(&ictrl->lock)
                                    nvmet_start_ctrl()
                                      increment ciu, new cirn
                                      ictrl->csts =3D NVME_CSTS_RDY
                                    mutex_unlock(&ictrl->lock)
nvmet_execute_cross_ctrl_reset()
  add new_ccr (old ciu)
  nvmet_ctrl_fatal_error(ictrl)   <-- kills new controller instance

Because ictrl->lock is released before fatal error handling, a CCR aimed
at an old instance can tear down a concurrently re-enabled instance
instead of returning immediate reset successful.  In the reverse order,
nvmet_start_ctrl() does not check NVME_CSTS_CFS and overwrites it with
NVME_CSTS_RDY, allowing a controller with fatal_err_work already queued to
report ready and accept commands until teardown runs.

[ ... ]

> @@ -1982,12 +2034,43 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_=
alloc_ctrl_args *args)
>  }
>  EXPORT_SYMBOL_GPL(nvmet_alloc_ctrl);
> =20
> +static void nvmet_ctrl_complete_pending_ccr(struct nvmet_ctrl *ctrl)
> +{

[ ... ]

> +	list_for_each_entry(sctrl, &subsys->ctrls, subsys_entry) {
> +		mutex_lock(&sctrl->lock);
> +		list_for_each_entry(ccr, &sctrl->ccr_list, entry) {
> +			if (ccr->ctrl =3D=3D ctrl) {
> +				ccr->ctrl =3D NULL;
> +				break;
> +			}
> +		}
> +		mutex_unlock(&sctrl->lock);
> +	}
> +}

[Severity: Medium]
Does this unconditional scan turn N-controller teardown into O(N^2) lock
acquisitions under subsys->lock?

Every nvmet_ctrl_free() walks all controllers on subsys->ctrls and
acquires each sctrl->lock while holding subsys->lock, even when no CCRs
are active or on discovery subsystems (and locks ctrl->lock a second time
because list_del(&ctrl->subsys_entry) happens afterward).  During bulk
teardown such as nvmet_subsys_del_ctrls(), this scales quadratically with
the controller count.

In addition, nvmet_execute_cross_ctrl_reset() calls kmalloc_obj() with
GFP_KERNEL while holding sctrl->lock, so direct reclaim on one controller
can stall subsys->lock for an unrelated controller's teardown.

>  static void nvmet_ctrl_free(struct kref *ref)
>  {
>  	struct nvmet_ctrl *ctrl =3D container_of(ref, struct nvmet_ctrl, ref);
>  	struct nvmet_subsys *subsys =3D ctrl->subsys;
> =20
>  	mutex_lock(&subsys->lock);
> +	nvmet_ctrl_complete_pending_ccr(ctrl);
>  	nvmet_ctrl_destroy_pr(ctrl);
>  	nvmet_release_p2p_ns_map(ctrl);
>  	list_del(&ctrl->subsys_entry);

[Severity: Medium]
Can pending CCR entries stay permanently stuck in-progress because
nvmet_ctrl_complete_pending_ccr() only runs in nvmet_ctrl_free()?

nvmet_alloc_ctrl() publishes ctrl on subsys->ctrls before
nvmet_execute_admin_connect() calls nvmet_install_queue() to attach
req->sq->ctrl:

CPU0 (admin connect)              CPU1 (CCR)
nvmet_alloc_ctrl()
  list_add_tail(&ctrl->subsys_entry, ...)
                                  nvmet_ctrl_find_get_ccr()
                                  add new_ccr (ctrl =3D ictrl)
                                  nvmet_ctrl_fatal_error(ictrl)
                                    ... -> delete_ctrl(ictrl) (no queues)
nvmet_install_queue()
  req->sq->ctrl =3D ctrl            <-- queue attached after delete_ctrl()
nvmet_start_ctrl()
  ctrl->csts =3D NVME_CSTS_RDY      <-- clears CFS; new_ccr stays stuck

Because nvmet_install_queue() does not check NVME_CSTS_CFS and
nvmet_start_ctrl() overwrites it with NVME_CSTS_RDY, ctrl stays alive and
new_ccr remains active on sctrl->ccr_list until ctrl is eventually freed,
leaking an NVMF_CCR_LIMIT slot and blocking future CCRs for ictrl.  The
same permanent leak happens if ictrl recovers via a valid CC.EN 0->1 after
a failed nvmet_start_ctrl() caused nvmet_ctrl_fatal_error() to skip
teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224041350.4091=
690-1-mkhalfella@purestorage.com?part=3D3

