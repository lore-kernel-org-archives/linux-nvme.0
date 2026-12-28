Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1198606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 21:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=at7lkYmz;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=V7VSKOd7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/DJaPtUn05tNsrKkRXog0H4Xco5D90VG6pp4BYq6BGk=; b=at7lkYmzoApSH31HKJhS9j0Vqb
	emAT4rujvYF1CC8zI80BAD9N5zAJAlR8copf09P75dValGgp3VWrkPipyiAtjw0rCyJO8Y38iWWJP
	GE9i6VpFuiJTf1CnLHIPNW32Vtm8mhSUIu+liEypau48PIe4TJ7+FdI0nBrlWJilT3bxz6pkdbSSi
	ox/woYKqyZt5z5nheDYKSGVfDDnpDi1V6l0pQkvBpJA8eosC69SVZ8ZcvZPZw/W60iYqkdhghUS7x
	j/nYbODxxvbK754aYYJHDNOvouf380NcUQphv7NA20rq8XfzSsFBseAuTtbEyPJ6orhUxG5TwCOo7
	+Fk3KeSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiIfA-00000002w2V-3vOA;
	Mon, 28 Dec 2026 21:53:52 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiIf5-00000002w23-2YfT
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 21:53:51 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1b589050416so3864559c88.0
        for <linux-nvme@lists.infradead.org>; Mon, 28 Dec 2026 13:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798494827; x=1799099627; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/DJaPtUn05tNsrKkRXog0H4Xco5D90VG6pp4BYq6BGk=;
        b=V7VSKOd7Ft3JzrzpRl4LV5wUYq9cVLxY73QwD5d9bPYWqTKYxQWGCNikkTeDj1nNwD
         6do4AZ3aqWAONmoIToEBMqpAhsZuoyrv7qVsng4y/+1uappnFQUEneiQJKiOyEH07wHh
         gqbbyAOOiO5gfVwK6YN0srfF7ZKO24iuWkQCbizV0KjXxtAnyc43cdlluFqwbM/SIhSS
         +04PRLgOc03mEKFfw3cFGq08u00GV0ba7MCX9rO6OuKWKBgvNqjUOG1YTmyw1Ssfgall
         t2DNtgKG9lnyx1OcKkdy0niF2WhJF66aK95XQMXsxp/3Snl/RFGOWRyAyVtoPzIpqnsn
         4HsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798494827; x=1799099627;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/DJaPtUn05tNsrKkRXog0H4Xco5D90VG6pp4BYq6BGk=;
        b=ue0JmTxf1iHDbxSyVhAR/JSW4u5okFWYa7hd65asjefMzIyli6MO/9xE+QmO4ylYQx
         hbKfKPGiDBjuOvU2kH+7isunAYFnAWCrQPejnSTeDB1aMhfP75AVgkFMaBo/6v/Vn/z9
         QitWsF4bEPbfRQ8p9N7hkfD5tyFc0mR0Q0y+LG6S4ghdIE6S4jreeCIqblB6jzMrx7Gk
         pS2aqW3rpW3GuhdNFb/OKhIYCeHRDW5BFhVuSUvU/1bH+SHAHjxIWS3MOYqAq32TLcPX
         96JXIjcSVk0y4CUFV24vlWa0q/2iZOhsgRdkghKzVzAz7FW6oX0enow5w6p0F4w2Wd/r
         SR3Q==
X-Gm-Message-State: AB4q+uGdENnIsTzEK0Si2sgXlUsnV6Ob6jyqxMsBIqwNPBwBpgJ2ScZF
	GqGk4DhPtkLOo1xYq4Fvn16dYjRsZFqW/zsxyS88HrGuDdZK0Fk0DHQmqW1vdu88dxaV4KvBem5
	n8uB9
X-Gm-Gg: AZFdTZdYeU0IJm0JDPrlzeKr+VSJRTLlHmmPGMDoFKIRz3sQoz3ulohlqRjTGmzao6D
	yUKRUoN/R3vua2pB82/sSJg+zUvok/NTog779Y2TVAKwl3ZXdoJt0lQFbSiYZxPssfDxspAARoQ
	gv1cRc3DrUHHdPJ+hMD2frc7v4zTMOk1i9JPjO7XW2bAmsxd+4Onrth+lLswol4aBs+IBK3f3CQ
	xA54e7P4ooUH5fFAEnbR2mqL810y1naWstV2Xe2CRuQlpKIqlAO6jgJWYQQxA+WO8jg2ptud0Mc
	c5xkPbUg2H0FWafzcuDa/TRQ7IoQUhcR9tmmCzp9G5n8eIYsUCD3c7EfaqfLWbWMU29qlwv9exQ
	mN5Dfb2rW899Cc0zEn5WdmplNJv50khjvNprERhuEUpd9fwozwE571gXrNROhKHCX17pZO8LErX
	YgRFQeEBtLGitPtLHitxiWxhflVhN0iLQYYonflm5JEfASFAOiwqJt5f98OQZjWrXZfg8Ct9Zgf
	6K1yG0VnUBGoa3sDP0D0RGKDxRRC1okXVm7ijeQo064p2H5Kv0D8f7iD3BuY4l0ZZRd1H73TcEq
	VhbvKo9S7aocLgcFnesqkCiovUGrMXIttGt6zkLp7LADjztbYvy05EtbvR6f1aDsGwj4N6E=
X-Received: by 2002:a05:7023:a8e:b0:185:b157:f271 with SMTP id a92af1059eb24-1c9b78e3c24mr32334136c88.23.1798494826167;
        Mon, 28 Dec 2026 13:53:46 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c160189a4csm83961011c88.13.2026.12.28.13.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:53:45 -0800 (PST)
Date: Mon, 28 Dec 2026 13:53:44 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 03/17] nvmet: Implement CCR nvme command
Message-ID: <20261228215344.GC1047190-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-4-mkhalfella@purestorage.com>
 <sashiko-outbox-286865@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286865@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_135347_871217_CB675160 
X-CRM114-Status: GOOD (  44.91  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 2026-12-24 04:33:29 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [Medium] nvmet: CCR rejects live controllers via mutable
>   cntlid_min/cntlid_max
> - [Medium] nvmet: CCR on PCI EPF target crashes on NULL
>   ops->delete_ctrl()
> - [Medium] nvmet: CCR hangs when NVME_CSTS_CFS was set by failed
>   nvmet_start_ctrl()
> - [Medium] nvmet: unlocked reads of ctrl->ciu and ctrl->cirn race with
>   nvmet_start_ctrl()
> - [Medium] nvmet: CCR entries remain stuck in-progress when teardown is
>   skipped or missed
> - [Medium] nvmet: O(N^2) controller scan under subsys->lock in
>   nvmet_ctrl_free()
> - [Medium] nvmet: TOCTOU race between nvmet_ctrl_find_get_ccr() and
>   nvmet_start_ctrl()
> - [Low] nvmet: unlocked read of cntlid_min/cntlid_max in CCR command
>   handler
> --
> 
> commit 55fc345bb08173ab92bddc7fcd6a58c56f2a8dbd
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvmet: Implement CCR nvme command
> 
> This commit implements the TP8028 Cross-Controller Reset (CCR) admin
> command for the NVMe target, tracking active resets on the source
> controller and triggering a fatal error on the matched impacted
> controller.
> 
> > diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
> > index 5710ae53eb83a..e383fc63ece64 100644
> > --- a/drivers/nvme/target/admin-cmd.c
> > +++ b/drivers/nvme/target/admin-cmd.c
> 
> [ ... ]
> 
> > @@ -1629,6 +1630,80 @@ void nvmet_execute_keep_alive(struct nvmet_req *req)
> >  	nvmet_req_complete(req, status);
> >  }
> >  
> > +void nvmet_execute_cross_ctrl_reset(struct nvmet_req *req)
> > +{
> 
> [ ... ]
> 
> > +	cntlid = le16_to_cpu(cmd->ccr.icid);
> > +	if (sctrl->cntlid == cntlid ||
> > +	    cntlid < sctrl->subsys->cntlid_min ||
> > +	    cntlid > sctrl->subsys->cntlid_max) {
> > +		req->error_loc =
> > +			offsetof(struct nvme_cross_ctrl_reset_cmd, icid);
> > +		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
> > +		goto out;
> > +	}
> 
> [Severity: Medium]
> Can checking sctrl->subsys->cntlid_min and cntlid_max here reject valid
> live controllers?
> 
> nvmet_subsys_attr_cntlid_min_store() and
> nvmet_subsys_attr_cntlid_max_store() allow narrowing the allocation range
> via configfs while controllers from the previous range remain connected.
> Those controllers would then fail CCR with NVME_SC_INVALID_FIELD instead
> of being reset (or returning immediate reset successful).  Conversely,
> since cntlid_max is not capped at NVME_CNTLID_MAX, raising it above 0xffef
> lets reserved IDs such as NVME_CNTLID_DYNAMIC bypass this check.

Changing the range on a live subsystem isn't supported, and the result
is conservative. The CCR fails and the host tries another controller or
falls back to time-based recovery.

> 
> [Severity: Low]
> Is reading sctrl->subsys->cntlid_min and cntlid_max without
> nvmet_config_sem a data race?
> 
> The configfs store handlers update both fields under
> down_write(&nvmet_config_sem), and nvmet_alloc_ctrl() takes
> down_read(&nvmet_config_sem) when reading them.  Without locking (or
> dropping the range check), concurrent configfs updates can race with this
> check and expose an inconsistent min/max pair.

A racing configfs write can only produce the same failure above.

> 
> [ ... ]
> 
> > +	new_ccr->ciu = cmd->ccr.ciu;
> > +	new_ccr->icid = cntlid;
> > +	new_ccr->ctrl = ictrl;
> > +	list_add_tail(&new_ccr->entry, &sctrl->ccr_list);
> > +
> > +out_unlock:
> > +	mutex_unlock(&sctrl->lock);
> > +	if (status == NVME_SC_SUCCESS)
> > +		nvmet_ctrl_fatal_error(ictrl);
> > +	nvmet_ctrl_put(ictrl);
> > +out:
> > +	nvmet_req_complete(req, status);
> > +}
> 
> [Severity: Medium]
> Can nvmet_ctrl_fatal_error(ictrl) trigger a NULL pointer dereference when
> ictrl is a PCI EPF target controller?
> 
> nvmet_pci_epf_fabrics_ops leaves .delete_ctrl unset, and
> nvmet_ctrl_find_get_ccr() does not exclude PCI EPF controllers on
> subsys->ctrls.  When nvmet_fatal_error_handler() runs, it unconditionally
> calls ctrl->ops->delete_ctrl(ctrl) and crashes.
> 
> In addition, nvmet_get_cmd_effects_admin() advertises CCR on PCI EPF
> controllers even though PCI EPF reflects its own shadow ctrl->csts in the
> BAR and keeps ctrl->tctrl alive across CC.EN resets, so pending CCRs would
> never complete.  Should PCI EPF controllers be excluded from CCR?

A PCIe EPF controller cannot be matched as the impacted controller.
nvmet_pci_epf_create_ctrl() gives each controller a freshly generated
host NQN (a random UUID), and nvmet_ctrl_find_get_ccr() only matches
controllers with the source controller's host NQN. No other controller,
fabrics or EPF, shares it, so the fatal error path never sees an EPF
controller.

> 
> [Severity: Medium]
> Can CCR hang indefinitely if ictrl already has NVME_CSTS_CFS set from a
> failed nvmet_start_ctrl()?
> 
> When a host disables ictrl (preserving ciu/cirn) and re-enables it with
> invalid CC fields, nvmet_start_ctrl() sets ctrl->csts = NVME_CSTS_CFS and
> returns without queuing fatal_err_work.  A subsequent CCR matches ictrl,
> adds new_ccr to sctrl->ccr_list, and calls nvmet_ctrl_fatal_error(ictrl),
> which skips queuing fatal_err_work because NVME_CSTS_CFS is already set.
> 
> As a result, CCR succeeds without tearing down ictrl (and keep-alive
> expiry is likewise a no-op), leaving new_ccr permanently in-progress on
> sctrl->ccr_list, consuming one of the NVMF_CCR_LIMIT slots, and causing
> retries to fail with NVME_SC_CCR_IN_PROGRESS.

A host only fences a controller that was LIVE and hit an error. A
controller whose re-enable failed with CFS is not LIVE from the host's
point of view, so recovery never sends a CCR for it. The entry is not
stuck indefinitely. It stays until ictrl is freed, when the host
disconnects or the connection goes away, and nvmet_ctrl_free() completes
it. Until then the host falls back to time-based recovery.


> 
> > diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
> > index 3365735508d96..dff94e625597e 100644
> > --- a/drivers/nvme/target/core.c
> > +++ b/drivers/nvme/target/core.c
> 
> [ ... ]
> 
> > @@ -1623,6 +1637,7 @@ static void nvmet_start_ctrl(struct nvmet_ctrl *ctrl)
> >  	if (!nvmet_is_disc_subsys(ctrl->subsys)) {
> >  		ctrl->ciu = ((u8)(ctrl->ciu + 1)) ? : 1;
> >  		ctrl->cirn = get_random_u64() ? : 1;
> > +		nvmet_ctrl_cleanup_ccrs(ctrl, false);
> >  	}
> >  	ctrl->csts = NVME_CSTS_RDY;
> 
> [Severity: Medium]
> Do the readers of ctrl->ciu and ctrl->cirn race with nvmet_start_ctrl()
> regenerating them under ctrl->lock?
> 
> nvmet_execute_identify_ctrl() reads both fields without ctrl->lock, so a
> concurrent CC.EN 0->1 transition can expose a torn 64-bit cirn on 32-bit
> architectures or a mismatched (ciu, cirn) pair.  A later CCR using that
> pair will fail to match ictrl and falsely report immediate reset
> successful.  nvmet_ctrl_instance_ciu_show() and
> nvmet_ctrl_instance_cirn_show() in debugfs.c likewise read these fields
> without ctrl->lock.

Same race as on patch 1, see my reply there. A host only ends up with
a stale (ciu, cirn) pair if it relies on Identify Controller data that
was read while it was resetting the controller, which a host must not
do and the Linux host does not do.

> 
> [ ... ]
> 
> > @@ -1728,6 +1743,42 @@ struct nvmet_ctrl *nvmet_ctrl_find_get(const char *subsysnqn,
> >  	return ctrl;
> >  }
> >  
> > +struct nvmet_ctrl *nvmet_ctrl_find_get_ccr(struct nvmet_subsys *subsys,
> > +					   const char *hostnqn, u8 ciu,
> > +					   u16 cntlid, u64 cirn)
> > +{
> 
> [ ... ]
> 
> > +		mutex_lock(&ctrl->lock);
> > +		if (ctrl->ciu == ciu && ctrl->cirn == cirn)
> > +			found = true;
> > +		mutex_unlock(&ctrl->lock);
> 
> [Severity: Medium]
> Is there a TOCTOU race between matching (ciu, cirn) here and calling
> nvmet_ctrl_fatal_error(ictrl) in nvmet_execute_cross_ctrl_reset()?
> 
> CPU0 (CCR)                        CPU1 (CC.EN 0->1)
> nvmet_ctrl_find_get_ccr()
>   mutex_lock(&ictrl->lock)
>   match old (ciu, cirn)
>   mutex_unlock(&ictrl->lock)
>                                   nvmet_update_cc()
>                                     mutex_lock(&ictrl->lock)
>                                     nvmet_start_ctrl()
>                                       increment ciu, new cirn
>                                       ictrl->csts = NVME_CSTS_RDY
>                                     mutex_unlock(&ictrl->lock)
> nvmet_execute_cross_ctrl_reset()
>   add new_ccr (old ciu)
>   nvmet_ctrl_fatal_error(ictrl)   <-- kills new controller instance
> 
> Because ictrl->lock is released before fatal error handling, a CCR aimed
> at an old instance can tear down a concurrently re-enabled instance
> instead of returning immediate reset successful.  In the reverse order,
> nvmet_start_ctrl() does not check NVME_CSTS_CFS and overwrites it with
> NVME_CSTS_RDY, allowing a controller with fatal_err_work already queued to
> report ready and accept commands until teardown runs.

The CCR can only match the instance that is current at lookup time, so
for this to happen the host has to set CC.EN 0->1 on the impacted
controller in the window between the match and the fatal error. If the
host does that then they deserve what they get.

> 
> [ ... ]
> 
> > @@ -1982,12 +2034,43 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
> >  }
> >  EXPORT_SYMBOL_GPL(nvmet_alloc_ctrl);
> >  
> > +static void nvmet_ctrl_complete_pending_ccr(struct nvmet_ctrl *ctrl)
> > +{
> 
> [ ... ]
> 
> > +	list_for_each_entry(sctrl, &subsys->ctrls, subsys_entry) {
> > +		mutex_lock(&sctrl->lock);
> > +		list_for_each_entry(ccr, &sctrl->ccr_list, entry) {
> > +			if (ccr->ctrl == ctrl) {
> > +				ccr->ctrl = NULL;
> > +				break;
> > +			}
> > +		}
> > +		mutex_unlock(&sctrl->lock);
> > +	}
> > +}
> 
> [Severity: Medium]
> Does this unconditional scan turn N-controller teardown into O(N^2) lock
> acquisitions under subsys->lock?
> 
> Every nvmet_ctrl_free() walks all controllers on subsys->ctrls and
> acquires each sctrl->lock while holding subsys->lock, even when no CCRs
> are active or on discovery subsystems (and locks ctrl->lock a second time
> because list_del(&ctrl->subsys_entry) happens afterward).  During bulk
> teardown such as nvmet_subsys_del_ctrls(), this scales quadratically with
> the controller count.

I do not think this needs to change.

Each iteration takes sctrl->lock and walks sctrl->ccr_list, which is empty
unless a CCR is in flight and holds at most NVMF_CCR_PER_PAGE entries.
Even tearing down every controller of a subsystem at once, this is a small
amount of work compared to everything else nvmet_ctrl_free() does under
subsys->lock today. Avoiding the scan would need extra state, either a
count of active CCRs per subsystem or a back reference from the
impacted controller to the CCR entries that point at it. That state
would have to be kept consistent across two lists protected by
different locks. I do not think the added complexity is justified for
the controller counts nvmet supports.

> 
> In addition, nvmet_execute_cross_ctrl_reset() calls kmalloc_obj() with
> GFP_KERNEL while holding sctrl->lock, so direct reclaim on one controller
> can stall subsys->lock for an unrelated controller's teardown.

Yeah, allocation under ctrl->lock does not sound like good idea. I will
move kmalloc_obj() before taking sctrl->lock.

> 
> >  static void nvmet_ctrl_free(struct kref *ref)
> >  {
> >  	struct nvmet_ctrl *ctrl = container_of(ref, struct nvmet_ctrl, ref);
> >  	struct nvmet_subsys *subsys = ctrl->subsys;
> >  
> >  	mutex_lock(&subsys->lock);
> > +	nvmet_ctrl_complete_pending_ccr(ctrl);
> >  	nvmet_ctrl_destroy_pr(ctrl);
> >  	nvmet_release_p2p_ns_map(ctrl);
> >  	list_del(&ctrl->subsys_entry);
> 
> [Severity: Medium]
> Can pending CCR entries stay permanently stuck in-progress because
> nvmet_ctrl_complete_pending_ccr() only runs in nvmet_ctrl_free()?
> 
> nvmet_alloc_ctrl() publishes ctrl on subsys->ctrls before
> nvmet_execute_admin_connect() calls nvmet_install_queue() to attach
> req->sq->ctrl:
> 
> CPU0 (admin connect)              CPU1 (CCR)
> nvmet_alloc_ctrl()
>   list_add_tail(&ctrl->subsys_entry, ...)
>                                   nvmet_ctrl_find_get_ccr()
>                                   add new_ccr (ctrl = ictrl)
>                                   nvmet_ctrl_fatal_error(ictrl)
>                                     ... -> delete_ctrl(ictrl) (no queues)
> nvmet_install_queue()
>   req->sq->ctrl = ctrl            <-- queue attached after delete_ctrl()
> nvmet_start_ctrl()
>   ctrl->csts = NVME_CSTS_RDY      <-- clears CFS; new_ccr stays stuck

For this to happen the host sending CCR needs to know CIU and CIRN of a
controller before its adminq is installed. How is this possible?

> 
> Because nvmet_install_queue() does not check NVME_CSTS_CFS and
> nvmet_start_ctrl() overwrites it with NVME_CSTS_RDY, ctrl stays alive and
> new_ccr remains active on sctrl->ccr_list until ctrl is eventually freed,
> leaking an NVMF_CCR_LIMIT slot and blocking future CCRs for ictrl.  The
> same permanent leak happens if ictrl recovers via a valid CC.EN 0->1 after
> a failed nvmet_start_ctrl() caused nvmet_ctrl_fatal_error() to skip
> teardown.

For the CFS case, the host would need to:

- Disable the impacted controller (CC.EN 1 -> 0)
- Enable it with invalid CC fields
- Send a CCR for it to another controller
- Disable it and enable it again with valid CC fields

A host only sends a CCR for a controller it considers unreachable, so it
does not also write CC on that controller. Even if this happens, the CCR
stays in progress only until the impacted controller is freed, it is not
stuck forever.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=3

