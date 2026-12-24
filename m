Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 364F6606A334
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vMBhieE/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8oENlxL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mrxfl5KANq3C8WEH4/xqm31n8LwUwG0NE2ZcaIWUl3Y=; b=vMBhieE/3r7Yjw
	Gu32Wlan09X/nVkBt/7yyoR2V9eqrrKX734S0hX3A0uGSZ7ig2YWMIJbQAE8ry5UB56g58Boq4ms4
	ClD01wTKWEBPE5qp5Or20Mgaw6UomPCHYu8gGi0d9fDSK0yFKm+QHcFSaiT1LrJB4ywpcWJNUrMzp
	V3CPZafJDb4/TzN1+58THclzJqOSoIecu+lV2xQxUOFsagGfbq5c7UAQU3DCikcXYjHXQp06OB9TI
	LdohMx9/K4HM7kq9mC1Nnr1dhH5eos+RibJFsGVFBMf/wK/Z00FxEeOoFOFwDIuI0DxxiaG9Kf7Xf
	qnoHuDw1aPuCnPtHiaYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaT1-0000000ESdY-2CpO;
	Thu, 24 Dec 2026 04:30:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaSz-0000000ESd8-1qGK
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:30:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 00D034332C;
	Thu, 24 Dec 2026 04:30:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C78701F000D9;
	Thu, 24 Dec 2026 04:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798086612;
	bh=mrxfl5KANq3C8WEH4/xqm31n8LwUwG0NE2ZcaIWUl3Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q8oENlxLrSuKbwji2fWiUdkZ/U1/XbOfhxzMWQ81Y0Qe/KT+vSmkEPR5oYFw7AoWe
	 2EJYxBte6BShhzLvlHGDg1z8yXGcP2jLLTwEmNsfRMPOEgDX0p0niB1YEOTXPW690A
	 /1qa6vruNa2eEs8XZq5RtGN1CFDE18NflCLgeg6FAuY/gpnW6mn/JQ6nsSU1owxKoH
	 Jbl/qQp6VZhNrbUFbW/dQlnijiTsFFxiPkI0AgN55dEZxQDoTgs0Adgu3GSFE4a4Kb
	 ty2c59hzI5g3yJwm09XPu4HHPgTvbQlJMroSkGmvkKPW65reb/ibaZwfGg3HRw0gM9
	 Ouy9fBb1csVsg==
Message-ID: <sashiko-outbox-286860@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 09/17] nvme: Implement cross-controller reset
 completion
To: "Mohamed Khalfella" <mkhalfella@purestorage.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261224041350.4091690-10-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-10-mkhalfella@purestorage.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 04:30:12 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] nvme: stopping or resetting source ctrl strands waiters on
  ctrl->ccr_list
- [Medium] nvme: nvme_ccr_work() error exits leave CCR completion AEN
  masked
- [Low] nvme: nvme_ccr_work() clears completed CCR entries beyond first
  log page
- [Low] nvme: nvme_ccr_work() allocates uninitialized log buffer via
  kmalloc_obj()
- [Low] nvme: missing break in nvme_ccr_work() inner ccr_list loop under
  spinlock
--

commit 0a610b12be4899cb4c7ce1591ec3097e05f81edb
Author: Mohamed Khalfella <mkhalfella@purestorage.com>

nvme: Implement cross-controller reset completion

This commit enables the CCR completion AEN and adds ctrl->ccr_work to read
the NVME_LOG_CCR log page and complete matching entries on ctrl->ccr_list.

> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> index f6fa30c696f11..4cfb95922d8cb 100644
> --- a/drivers/nvme/host/core.c
> +++ b/drivers/nvme/host/core.c

[ ... ]

> @@ -5111,6 +5112,51 @@ static void nvme_get_fw_slot_info(struct nvme_ctrl=
 *ctrl)
>  	kfree(log);
>  }
> =20
> +static void nvme_ccr_work(struct work_struct *work)
> +{
> +	struct nvme_ctrl *ctrl =3D container_of(work, struct nvme_ctrl, ccr_wor=
k);
> +	struct nvme_ccr_entry *ccr;
> +	struct nvme_ccr_log_entry *entry;
> +	struct nvme_ccr_log *log;
> +	int num_entries, ret, i;
> +	unsigned long flags;
> +
> +	if (nvme_ctrl_state(ctrl) !=3D NVME_CTRL_LIVE)
> +		return;
> +
> +	log =3D kmalloc_obj(*log);

[Severity: Low]
Should this use kzalloc_obj(*log) instead of kmalloc_obj(*log)?

nvme_get_log() submits a REQ_OP_DRV_IN command, which nvme_tcp_data_in_shor=
t()
and RDMA nvme_rdma_process_nvme_rsp() do not validate for short transfers. =
 If
a target returns NVME_SC_SUCCESS with fewer than sizeof(*log) bytes, log->ne
and log->entries[] are read from uninitialized heap memory.

> +	if (!log)
> +		return;
> +
> +	ret =3D nvme_get_log(ctrl, 0, NVME_LOG_CCR, 0x01,
> +			   0x00, log, sizeof(*log), 0);
> +	if (ret)
> +		goto out;

[Severity: Medium]
Does returning silently on allocation or nvme_get_log() failure leave the C=
CR
completion AEN permanently masked on this controller?

Once the target sends NVME_AER_NOTICE_CCR_COMPLETED, nvmet_aen_bit_disabled=
()
masks NVME_AEN_BIT_CCR_COMPLETE until a successful NVME_LOG_CCR read with
RAE=3D0 clears it.

Because nvme_handle_aen_notice() is the only place that queues ctrl->ccr_wo=
rk,
a single transient kmalloc_obj() or nvme_get_log() failure stops all future
CCR completion AENs until reset, stalling later CCRs for ictrl->kato and
letting completed entries accumulate on the target.

> +
> +	spin_lock_irqsave(&ctrl->lock, flags);
> +	num_entries =3D min(le16_to_cpu(log->ne), NVMF_CCR_PER_PAGE);

[Severity: Low]
Can passing lsp=3D0x01 in a single-page read clear completed CCR entries be=
yond
NVMF_CCR_PER_PAGE before the host reads them?

If a target holds more than 511 entries in NVME_LOG_CCR, lsp=3D0x01 clears
completed entries at index 511 and above while clamping num_entries to
NVMF_CCR_PER_PAGE discards them unread, leaving matching waiters on
ctrl->ccr_list to time out after ictrl->kato.

> +	for (i =3D 0; i < num_entries; i++) {
> +		entry =3D &log->entries[i];
> +		if (entry->ccrs =3D=3D NVME_CCR_STATUS_IN_PROGRESS)
> +			continue;
> +
> +		list_for_each_entry(ccr, &ctrl->ccr_list, list) {
> +			struct nvme_ctrl *ictrl =3D ccr->ictrl;
> +
> +			if (ictrl->cntlid !=3D le16_to_cpu(entry->icid) ||
> +			    ictrl->ciu !=3D entry->ciu)
> +				continue;
> +
> +			/* Complete matching entry */
> +			ccr->ccrs =3D entry->ccrs;
> +			complete(&ccr->complete);
> +		}
> +	}

[Severity: Low]
Can this loop break after calling complete(&ccr->complete)?

nvme_validate_cntlid() enforces unique cntlid values per subsystem and each
ictrl runs one nvme_issue_wait_ccr() at a time, so at most one entry on
ctrl->ccr_list matches (icid, ciu).  Breaking on match avoids scanning the
rest of the list under the IRQ-disabled ctrl->lock.

[ ... ]

> @@ -5381,6 +5430,7 @@ void nvme_stop_ctrl(struct nvme_ctrl *ctrl)
>  	nvme_stop_failfast_work(ctrl);
>  	flush_work(&ctrl->async_event_work);
>  	cancel_work_sync(&ctrl->fw_act_work);
> +	cancel_work_sync(&ctrl->ccr_work);
>  	if (ctrl->ops->stop_ctrl)
>  		ctrl->ops->stop_ctrl(ctrl);
>  }

[Severity: Medium]
As reported by Daniel Wagner on v6 [1], does cancelling ctrl->ccr_work here
without waking pending entries on ctrl->ccr_list strand waiters in
nvme_issue_wait_ccr()?

When a source controller leaves NVME_CTRL_LIVE due to reset, deletion, or
transport error recovery (which tears down the admin queue without calling
nvme_stop_ctrl()), the target discards its pending CCRs so no completion AEN
will ever arrive.

Because neither nvme_stop_ctrl(), nvme_uninit_ctrl(), nor nvme_ccr_work()
fails and completes ctrl->ccr_list entries, waiters block for up to
min(ictrl->kato, deadline - now) while pinning sctrl and sctrl->admin_q
instead of immediately failing over to another source controller.

[1] https://lore.kernel.org/r/207f5a00-7fee-4ea5-b541-38424d4766bd@flourine=
.local

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224041350.4091=
690-1-mkhalfella@purestorage.com?part=3D9

