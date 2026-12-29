Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3890606A31F
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 22:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FCAQkjJH;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=T5z8MFM3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ekSLeWnGfkg1u4zZNcj2Rplhy3PIrox+l4a6wxpCoag=; b=FCAQkjJHBaypCGU+gWK7dH+sZD
	TBGJStNLy6ZOLT1Wuw7jqIfCybZbc5sSxzzzDyCT77PPaRKpijTZ02GNOU/PBmWDyOf+d8xRV7l+I
	93Y4qChCsI93Ro1mvl8/vChSXblb/fdJJFtr0T6vQbtOjFsu+ZBoJMwX/I3BPAcDE0a0hbhO2R1yD
	w79mKS5+9j0bF8nuCYOjEBPc+3ij8ahFd6k1WE8zPck4Yt4331ska3CnTwloWbMmQ4eIoQ8YP9amD
	FT7C08pT4rl5O4GLF122IHNQIWTymYFi+8p0tmTSNmOSZtOnsGW6YvcXK9/vZkyqsP7y1uOvnRXwP
	ip8EZsbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xifNa-00000004gOt-2iEw;
	Tue, 29 Dec 2026 22:09:14 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xifNY-00000004gOU-00C6
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 22:09:13 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-387486ad5abso12625878eec.0
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 14:09:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798582151; x=1799186951; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ekSLeWnGfkg1u4zZNcj2Rplhy3PIrox+l4a6wxpCoag=;
        b=T5z8MFM32CoxaLHfZS2SiT/ePmJdhXuaozd7AiA04cXxAlPFfIVj3IqX53KIBJ3HiZ
         ZPhdjsD+wB5nIg9x+fq7hPtEUdy5X2G/kcVtItODY4g6DKdEj5/9+ey7DNHvNSt7wARH
         6yScYyb1hEbTgMa5IvS1c3vYbk5Iu/ga7MCU6XIH4EBRq/GDKtgiq8r3Xtbn6/WWWnbZ
         JcqZzaPtNG6rmFAUKPrFy7kTsqw2Im3SIO84ifWGaLMKF1tqSYYyV8191kznNhtHxmWH
         3u7T9kqPwH/037N7aoj6W9xqPomGM+uRI1hExk5w5PiOXyKDay8oe/h472v8TRn73djv
         cyTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798582151; x=1799186951;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ekSLeWnGfkg1u4zZNcj2Rplhy3PIrox+l4a6wxpCoag=;
        b=DY3zNxMC8UD8pWDX9H5zbM6wjm5WoVVBsWdjq6Eu2FxIitJBLk1gmn/jfJA21vp0zV
         LdvjLhUqi0rD/5e2c7O+lZr/NoBpMAnsTtw14keBFl7MD5l/wO/31wOh8l128Jej0oMM
         qP+0qPyowAMSBUEbX+OgPpbvgKtkeAvoC6tvhKaTRuqv9/UTpU2DSmdK0akPhLZUcQDM
         f+S4yPsjFrds5oWvBWVe+ylvKq3JcGFZik1rgzkfpYY5tsDH0YLtKWEDQhmgnwTi1Hp1
         HfGULqRFNEL+AnKHyDs+s4hvfuce39ECKcH5Gy/aT/3vYlo0NofRlWC9dAa7mqmPEEXK
         i1FQ==
X-Gm-Message-State: AB4q+uE/2nJzW+5Q7dabUbxAoO/PVNBtMc5mO9grdnmoai2wvvIlXFPx
	IX/vEfYBfu9KHJLwxFxxoFMqirKe6PVdqPOeH4l/u7jSIJ43WI37z1vXvLK03ozOe/M=
X-Gm-Gg: AZFdTZeNFi1ikPTDTyxHdd/F+pjXrnO/Ss5jUnptvODUKNZxZE7GyVMKGcIMMjrN7Zb
	K2MPNy40WupuSGgPeM4aWlIU1sOUC3X3ihflUXdAJv13z01za+yNCe4Tt/CL2V8dWw3/DB5F0vW
	z7NO+NnXFyBoCCkc+XN/ZsFV4QpXs33IFJ5+j2YRRFCuDDCVDORzmMKMI5lEJtX81kFc1NAmES7
	dcM8FqGVVY33+80WE9aj2xxseR2URb1e7ghTmL8eE1Qyt3QPowsMA0tCfPc+0FmL7P4+GbiAmPi
	HeFmnTB1kgpJKXIVb8a7BbaBJBo5sbXgBRcpPlQnUYBnL4sVQ3Sd+rXHor81/zgAEgWM3n79ENl
	+Vl8LnOeEKlevxodqgfFU1Rtcu54o48dA96FZdI1Kx5IwpHBi6qgrFeKLFni1gCdb8BnaYdlOUf
	sB0Yji/48cBTwlWWK7Du/Rt8QAPFdcucFNzxZonHJAqspiuDuWXoeneZKlcq2X+WUrvh4lNzUG3
	qEI8ZdGXgxbGepBoFyoJ15uVs3lkzZw1lVJHNcDjz+jJ9wRTCS8JasnSWJguhalmA1Vwt8dX1LV
	3cXVtZrpeWHrWgpXikD6nYoYySOIb6l/0YMPTs0jzfuZrv+FEjeyh9a3aPR/n8z5XIo4LMSix1Z
	GUHBVEG86/fvLEOGu3w==
X-Received: by 2002:a05:693c:8844:b0:389:ad60:9c8e with SMTP id 5a478bee46e88-38b1834595emr25662313eec.9.1798582150441;
        Tue, 29 Dec 2026 14:09:10 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm83509623c88.4.2026.12.29.14.09.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:09:10 -0800 (PST)
Date: Tue, 29 Dec 2026 14:09:07 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 09/17] nvme: Implement cross-controller reset
 completion
Message-ID: <20261229220907.GF1108563-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-10-mkhalfella@purestorage.com>
 <sashiko-outbox-286860@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286860@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_140912_052308_E1542CE0 
X-CRM114-Status: GOOD (  35.26  )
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 2026-12-24 04:30:12 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] nvme: stopping or resetting source ctrl strands waiters on
>   ctrl->ccr_list
> - [Medium] nvme: nvme_ccr_work() error exits leave CCR completion AEN
>   masked
> - [Low] nvme: nvme_ccr_work() clears completed CCR entries beyond first
>   log page
> - [Low] nvme: nvme_ccr_work() allocates uninitialized log buffer via
>   kmalloc_obj()
> - [Low] nvme: missing break in nvme_ccr_work() inner ccr_list loop under
>   spinlock
> --
> 
> commit 0a610b12be4899cb4c7ce1591ec3097e05f81edb
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme: Implement cross-controller reset completion
> 
> This commit enables the CCR completion AEN and adds ctrl->ccr_work to read
> the NVME_LOG_CCR log page and complete matching entries on ctrl->ccr_list.
> 
> > diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> > index f6fa30c696f11..4cfb95922d8cb 100644
> > --- a/drivers/nvme/host/core.c
> > +++ b/drivers/nvme/host/core.c
> 
> [ ... ]
> 
> > @@ -5111,6 +5112,51 @@ static void nvme_get_fw_slot_info(struct nvme_ctrl *ctrl)
> >  	kfree(log);
> >  }
> >  
> > +static void nvme_ccr_work(struct work_struct *work)
> > +{
> > +	struct nvme_ctrl *ctrl = container_of(work, struct nvme_ctrl, ccr_work);
> > +	struct nvme_ccr_entry *ccr;
> > +	struct nvme_ccr_log_entry *entry;
> > +	struct nvme_ccr_log *log;
> > +	int num_entries, ret, i;
> > +	unsigned long flags;
> > +
> > +	if (nvme_ctrl_state(ctrl) != NVME_CTRL_LIVE)
> > +		return;
> > +
> > +	log = kmalloc_obj(*log);
> 
> [Severity: Low]
> Should this use kzalloc_obj(*log) instead of kmalloc_obj(*log)?
> 
> nvme_get_log() submits a REQ_OP_DRV_IN command, which nvme_tcp_data_in_short()
> and RDMA nvme_rdma_process_nvme_rsp() do not validate for short transfers.  If
> a target returns NVME_SC_SUCCESS with fewer than sizeof(*log) bytes, log->ne
> and log->entries[] are read from uninitialized heap memory.

Yes, I changed it to kzalloc_obj().

> 
> > +	if (!log)
> > +		return;
> > +
> > +	ret = nvme_get_log(ctrl, 0, NVME_LOG_CCR, 0x01,
> > +			   0x00, log, sizeof(*log), 0);
> > +	if (ret)
> > +		goto out;
> 
> [Severity: Medium]
> Does returning silently on allocation or nvme_get_log() failure leave the CCR
> completion AEN permanently masked on this controller?
> 
> Once the target sends NVME_AER_NOTICE_CCR_COMPLETED, nvmet_aen_bit_disabled()
> masks NVME_AEN_BIT_CCR_COMPLETE until a successful NVME_LOG_CCR read with
> RAE=0 clears it.
> 
> Because nvme_handle_aen_notice() is the only place that queues ctrl->ccr_work,
> a single transient kmalloc_obj() or nvme_get_log() failure stops all future
> CCR completion AENs until reset, stalling later CCRs for ictrl->kato and
> letting completed entries accumulate on the target.

Yes, but this is not specific to CCR. ANA change AEN works the same way,
if reading the log page fails the AEN stays masked until the controller
is reset. If this happens, a CCR that uses this controller times out and
we try another path. I will leave this as is.

> 
> > +
> > +	spin_lock_irqsave(&ctrl->lock, flags);
> > +	num_entries = min(le16_to_cpu(log->ne), NVMF_CCR_PER_PAGE);
> 
> [Severity: Low]
> Can passing lsp=0x01 in a single-page read clear completed CCR entries beyond
> NVMF_CCR_PER_PAGE before the host reads them?
> 
> If a target holds more than 511 entries in NVME_LOG_CCR, lsp=0x01 clears
> completed entries at index 511 and above while clamping num_entries to
> NVMF_CCR_PER_PAGE discards them unread, leaving matching waiters on
> ctrl->ccr_list to time out after ictrl->kato.

This can not happen in practice. CCRL is 8 bits, so a controller can not
have more than 255 CCRs in progress, and completed entries are cleared
every time the log page is read.

> 
> > +	for (i = 0; i < num_entries; i++) {
> > +		entry = &log->entries[i];
> > +		if (entry->ccrs == NVME_CCR_STATUS_IN_PROGRESS)
> > +			continue;
> > +
> > +		list_for_each_entry(ccr, &ctrl->ccr_list, list) {
> > +			struct nvme_ctrl *ictrl = ccr->ictrl;
> > +
> > +			if (ictrl->cntlid != le16_to_cpu(entry->icid) ||
> > +			    ictrl->ciu != entry->ciu)
> > +				continue;
> > +
> > +			/* Complete matching entry */
> > +			ccr->ccrs = entry->ccrs;
> > +			complete(&ccr->complete);
> > +		}
> > +	}
> 
> [Severity: Low]
> Can this loop break after calling complete(&ccr->complete)?
> 
> nvme_validate_cntlid() enforces unique cntlid values per subsystem and each
> ictrl runs one nvme_issue_wait_ccr() at a time, so at most one entry on
> ctrl->ccr_list matches (icid, ciu).  Breaking on match avoids scanning the
> rest of the list under the IRQ-disabled ctrl->lock.

Yes, I added the break.

> 
> [ ... ]
> 
> > @@ -5381,6 +5430,7 @@ void nvme_stop_ctrl(struct nvme_ctrl *ctrl)
> >  	nvme_stop_failfast_work(ctrl);
> >  	flush_work(&ctrl->async_event_work);
> >  	cancel_work_sync(&ctrl->fw_act_work);
> > +	cancel_work_sync(&ctrl->ccr_work);
> >  	if (ctrl->ops->stop_ctrl)
> >  		ctrl->ops->stop_ctrl(ctrl);
> >  }
> 
> [Severity: Medium]
> As reported by Daniel Wagner on v6 [1], does cancelling ctrl->ccr_work here
> without waking pending entries on ctrl->ccr_list strand waiters in
> nvme_issue_wait_ccr()?
> 
> When a source controller leaves NVME_CTRL_LIVE due to reset, deletion, or
> transport error recovery (which tears down the admin queue without calling
> nvme_stop_ctrl()), the target discards its pending CCRs so no completion AEN
> will ever arrive.
> 
> Because neither nvme_stop_ctrl(), nvme_uninit_ctrl(), nor nvme_ccr_work()
> fails and completes ctrl->ccr_list entries, waiters block for up to
> min(ictrl->kato, deadline - now) while pinning sctrl and sctrl->admin_q
> instead of immediately failing over to another source controller.
> 
> [1] https://lore.kernel.org/r/207f5a00-7fee-4ea5-b541-38424d4766bd@flourine.local
> 

This was discussed on v6 [1]. The wait is bounded, so this only delays
trying another path. Failing pending CCRs when the source controller
leaves LIVE is an optimization that can come in a later patchset.

[1] https://lore.kernel.org/all/20261021181656.GV2931-mkhalfella@purestorage.com/

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=9

