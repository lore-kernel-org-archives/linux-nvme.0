Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73590606A336
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 21:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tXLOCi26;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=L//Bf9xL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BCRNt+Di6uu8LRa3wagMkyiinliAHy3MwZWT9qqE3h8=; b=tXLOCi26cSZF94b/im8loaZLyD
	PIljXbTiQyclVf2xOouzyZCvn8TcWF9sAmODA+NW3pIHMPc0mSQCsEvV/iVp3s2G/VMFArBdccQws
	kDjOSsNPIY6DHJlpKVqJ9OYVNHUHDHfJD+PjvXw5m3gr9/KOT2o+EuO5Jgq09myyx1XsYaDLZ0tnZ
	nsa/pNq7XwhVVoYf7N07Z1UO69iZcyicbKC0cZnt6eCKP2coX9qO6SpQWuyX1j3ElFP5IDIKnTglF
	XYVjdJpBXSuRIsCgzl2MB8C2Ol5DOBNUKF3OR3cKjj3GAirNS2TAdoG9b+Qsd3FqiPsAHRy6F6Xpk
	lqxs2SGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkw4-00000009EvM-1dIu;
	Mon, 21 Dec 2026 21:28:48 +0000
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkvz-00000009EtN-0XVb
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 21:28:47 +0000
Received: by mail-dl1-x1232.google.com with SMTP id a92af1059eb24-1b546061d58so290351c88.1
        for <linux-nvme@lists.infradead.org>; Mon, 21 Dec 2026 13:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797888522; x=1798493322; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BCRNt+Di6uu8LRa3wagMkyiinliAHy3MwZWT9qqE3h8=;
        b=L//Bf9xLdcZ0ddJTK6dzEwzykR+V0xHkOzwrup5vznliN5X7S2THUNAaeibqbVVwUK
         gA5KybglZ7aeYUzyA5iPxMZlupt04cEbA4/hlPCdF9Krv9cbmjvHZmCjVzxEDDiTBeVP
         r1fksWSOA3vY56Xj68oVC3+puxbbYJEN3yOugtQOzXHBqiTIgeGzTea8onyfYAzMBre4
         a+1c7tJIiprnph/stj7j0CSS1JRPycDDa3SjxLB5AVo3eeB6bn0lVHLs4oMzYc0w07jJ
         g4TqeS1z06ggsOhx3rfNfY2MWhDgpCRfsCEYljZYsy/dVMInVMUcvUttPjFfpESP3BLN
         8OOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797888522; x=1798493322;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BCRNt+Di6uu8LRa3wagMkyiinliAHy3MwZWT9qqE3h8=;
        b=cTFpG1FHnEX3le2U519FSQaUyCgDVj3HBEHEzmuceNQA2Nks7MnTaDrgtMaXdmAQQn
         8RsCtLvMGNJOgkxGDvQzMfVyHgBmchnZW0sQAN09bAWOeZt529zyNUttzmVUzBHlGBpH
         BafysdAyyP76ppJrUvC0d4bg+DlFb3WKarkgZSYjJBWvegnkCssM350zEiIjNdaCyOW1
         JR3J7qq9O030bhm0oMp161rkowqsgPc55bPkL2xE7NbcYbrwGBEUR2PtoNkG5O3hhCab
         DNlapmgmUiJ+USMoqBmWFDRMsvXedhChYPDwebrUTM9ko/IvHzTlpE0g4H0sNpMuWwzE
         SnwQ==
X-Forwarded-Encrypted: i=1; AL+hErEb+Qy1ql/XSE3C5+0g3xe/D6XlwFvrWd4Zg3l4yP5ZPlIwczh0f6y7UJ051d3ijlKwKrZDS9Ea5nLu@lists.infradead.org
X-Gm-Message-State: AB4q+uHMcVf4WimQQhnyCagVUVmeViYWG99rfTPfIHS07KAeiaKuytUo
	sKPrD3VlZ8DmxYE87Z6PMvvjEWxvE5b+jSGlFcQ0wdruKTWiZvHYJ47NRQEkD9B3UqQ=
X-Gm-Gg: AZFdTZcjUnPe5iVvxk9lqB5Z8w+5TB7ZmN15/ukErvRILR22eSAjlj3WI3bZpJgi5VU
	yBAu81StuEzHAGCs8M2avMWP983i7nXT966oqv4/6/Phx8SFQnat7tryV5O9hSD12Tj2zURh/NO
	M0kAnp0uA3lfhXfR1DnIS1jpwxEHdkr5mRQlv5teVLnhct8NK/b3++4J5EWv8hRFcwZ2DCc7mZ8
	K4M9RaZEgyGQ2bx7Ir1+tTPj+HbqMPrGE511ilRbOcs2og7JCyaWdrEmhOiT07MfG3KBBwXZA+R
	lkRCy2kYbiTn2cH+djfpqpOPNNYL6ZpHGnYeMOGx7o+QvW61K0Ooi8k10G0H6p6hoHeiAJg7pga
	cOpBFal2ynWDnygfUOne1zioNLTA+xIhwwok5PaDWjvRupGbDH/QALArm2zPgTi7/0NJsLfEN4Y
	d4ctKXtIn06SWRXrltLG5+wVz6KoD6oyIpdo0WglfEEcXX/RlZS85EuvHYOmxGbfffw6bNw9pJs
	lqMYsGOcDyCqTnjUroB5DfnW9++LkgqDCM79GdBhr8kuxvXX+/badGdV/OMuMEDcPshC1aKa9xc
	xUwaAibn8vXdZDmzl4/8uC6uI7hRj2q1rvAc9sl/Br7UEiqAM4kPeKnpuN/7n9fSMtHLnRs=
X-Received: by 2002:a05:701a:cb90:20b0:1b0:4272:4282 with SMTP id a92af1059eb24-1c1c25a5719mr8616724c88.17.1797888521212;
        Mon, 21 Dec 2026 13:28:41 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm26208165c88.9.2026.12.21.13.28.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:28:40 -0800 (PST)
Date: Mon, 21 Dec 2026 13:28:39 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Hannes Reinecke <hare@suse.de>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>, Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 12/17] nvme-fc: start error recovery instead of
 aborting timed out IOs
Message-ID: <20261221212839.GA724369-mkhalfella@purestorage.com>
References: <20261114030454.2836543-1-mkhalfella@purestorage.com>
 <20261114030454.2836543-13-mkhalfella@purestorage.com>
 <fbaf5c21-51c4-4935-b001-989ba79091b3@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <fbaf5c21-51c4-4935-b001-989ba79091b3@suse.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_132843_330718_FC13A3A4 
X-CRM114-Status: GOOD (  48.05  )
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon 2026-11-16 08:31:20 +0100, Hannes Reinecke wrote:
> On 11/14/26 4:04 AM, Mohamed Khalfella wrote:
> > Aborts issued from the timeout handler run outside the FCCTRL_TERMIO
> > window, so they are not counted in ctrl->iocnt and
> > nvme_fc_delete_association() does not wait for them. The association
> > can be torn down while the LLDD is still working on the abort.
> > 
> > Instead of aborting the timed out command, reset the controller like
> > the other fabrics transports do. The association teardown aborts the
> > outstanding IOs, counts the aborts and waits for them to complete.
> > 
> > Count every abort in ctrl->iocnt, not only the ones issued while
> > FCCTRL_TERMIO is set, and do not reset the count when the teardown
> > starts. An abort issued before the teardown is then waited for as well.
> > 
> > Only a LIVE controller starts error recovery. In every other state the
> > association is being set up, being torn down or already gone, so abort
> > the timed out command from the timeout handler instead and return
> > BLK_EH_DONE. The command completes through nvme_fc_fcpio_done() once
> > the LLDD has finished the abort, and the abort is counted so a teardown
> > that follows waits for it. This matters for a controller being deleted.
> > The delete path drains the IOs itself and tears the association down in
> > nvme_fc_delete_ctrl() once the drain is done, and DELETING cannot move
> > to RESETTING, so without the abort a timed out IO would hang the drain
> > against a dead target.
> > 
> > The new nvme_fc_start_ioerr_recovery() is the common entry point for IO
> > timeouts, transport errors reported by nvme_fc_fcpio_done(), Disconnect
> > LS and connectivity loss. It moves the controller to RESETTING and
> > queues ioerr_work only if that succeeds, so nothing is ever queued on a
> > controller that is CONNECTING or being deleted. A Disconnect LS or a
> > transport error received while CONNECTING is resolved when the inflight
> > request fails, or times out and is aborted.
> > 
> > ioerr_work still calls nvme_fc_error_recovery(), which returns without
> > doing anything for a controller that is not LIVE. With the controller
> > already in RESETTING when the work runs, no recovery takes place yet
> > and the controller stays in RESETTING. The next patch moves the
> > recovery into ioerr_work itself and completes the change.
> > 
> > Link: https://lore.kernel.org/all/20250529214928.2112990-1-mkhalfella@purestorage.com/
> > Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
> > ---
> >   drivers/nvme/host/fc.c | 66 ++++++++++++++++++++++++++++++------------
> >   1 file changed, 47 insertions(+), 19 deletions(-)
> > 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index 0b9ff50d26ff..c4603be38144 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> > @@ -227,6 +227,8 @@ static DEFINE_IDA(nvme_fc_ctrl_cnt);
> >   static struct device *fc_udev_device;
> >   
> >   static void nvme_fc_complete_rq(struct request *rq);
> > +static void nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl,
> > +					 char *errmsg);
> >   
> >   /* *********************** FC-NVME Port Management ************************ */
> >   
> > @@ -788,7 +790,7 @@ nvme_fc_ctrl_connectivity_loss(struct nvme_fc_ctrl *ctrl)
> >   		"Reconnect", ctrl->cnum);
> >   
> >   	set_bit(ASSOC_FAILED, &ctrl->flags);
> > -	nvme_reset_ctrl(&ctrl->ctrl);
> > +	nvme_fc_start_ioerr_recovery(ctrl, "Connectivity Loss");
> >   }
> >   
> >   /**
> > @@ -1569,7 +1571,8 @@ nvme_fc_ls_disconnect_assoc(struct nvmefc_ls_rcv_op *lsop)
> >   	 */
> >   
> >   	/* fail the association */
> > -	nvme_fc_error_recovery(ctrl, "Disconnect Association LS received");
> > +	nvme_fc_start_ioerr_recovery(ctrl,
> > +				     "Disconnect Association LS received");
> >   
> >   	/* release the reference taken by nvme_fc_match_disconn_ls() */
> >   	nvme_fc_ctrl_put(ctrl);
> > @@ -1813,11 +1816,18 @@ __nvme_fc_abort_op(struct nvme_fc_ctrl *ctrl, struct nvme_fc_fcp_op *op)
> >   	unsigned long flags;
> >   	int opstate;
> >   
> > +	/*
> > +	 * Every abort is counted, not only those issued by the association
> > +	 * teardown: the teardown waits for iocnt to drop to zero before it
> > +	 * deletes the hw queues, and an abort issued earlier, by
> > +	 * nvme_fc_timeout() while deleting or by the CONNECTING recovery
> > +	 * path, must not still be in progress in the LLDD then.
> > +	 */
> >   	spin_lock_irqsave(&ctrl->lock, flags);
> >   	opstate = atomic_xchg(&op->state, FCPOP_STATE_ABORTED);
> > -	if (opstate != FCPOP_STATE_ACTIVE)
> > +	if (opstate != FCPOP_STATE_ACTIVE) {
> >   		atomic_set(&op->state, opstate);
> > -	else if (test_bit(FCCTRL_TERMIO, &ctrl->flags)) {
> > +	} else {
> >   		op->flags |= FCOP_FLAGS_TERMIO;
> >   		ctrl->iocnt++;
> >   	}
> > @@ -1856,8 +1866,7 @@ __nvme_fc_fcpop_chk_teardowns(struct nvme_fc_ctrl *ctrl,
> >   
> >   	if (opstate == FCPOP_STATE_ABORTED) {
> >   		spin_lock_irqsave(&ctrl->lock, flags);
> > -		if (test_bit(FCCTRL_TERMIO, &ctrl->flags) &&
> > -		    op->flags & FCOP_FLAGS_TERMIO) {
> > +		if (op->flags & FCOP_FLAGS_TERMIO) {
> >   			if (!--ctrl->iocnt)
> >   				wake_up(&ctrl->ioabort_wait);
> >   		}
> > @@ -1892,6 +1901,19 @@ char *nvme_fc_io_getuuid(struct nvmefc_fcp_req *req)
> >   }
> >   EXPORT_SYMBOL_GPL(nvme_fc_io_getuuid);
> >   
> > +/*
> > + * Start recovery only if this caller can claim it with a state change.
> > + */
> > +static void
> > +nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg)
> > +{
> > +	if (nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_RESETTING)) {
> > +		dev_warn(ctrl->ctrl.device, "NVME-FC{%d}: starting error recovery %s\n",
> > +			 ctrl->cnum, errmsg);
> > +		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
> > +	}
> > +}
> > +
> >   static void
> >   nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
> >   {
> > @@ -2049,9 +2071,8 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
> >   		nvme_fc_complete_rq(rq);
> >   
> >   check_error:
> > -	if (terminate_assoc &&
> > -	    nvme_ctrl_state(&ctrl->ctrl) != NVME_CTRL_RESETTING)
> > -		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
> > +	if (terminate_assoc)
> > +		nvme_fc_start_ioerr_recovery(ctrl, "io error");
> >   }
> >   
> >   static int
> > @@ -2548,24 +2569,32 @@ static enum blk_eh_timer_return nvme_fc_timeout(struct request *rq)
> >   	struct nvme_fc_cmd_iu *cmdiu = &op->cmd_iu;
> >   	struct nvme_command *sqe = &cmdiu->sqe;
> >   
> > -	/*
> > -	 * Attempt to abort the offending command. Command completion
> > -	 * will detect the aborted io and will fail the connection.
> > -	 */
> >   	dev_info(ctrl->ctrl.device,
> >   		"NVME-FC{%d.%d}: io timeout: opcode %d fctype %d (%s) w10/11: "
> >   		"x%08x/x%08x\n",
> >   		ctrl->cnum, qnum, sqe->common.opcode, sqe->fabrics.fctype,
> >   		nvme_fabrics_opcode_str(qnum, sqe),
> >   		sqe->common.cdw10, sqe->common.cdw11);
> > -	if (__nvme_fc_abort_op(ctrl, op))
> > -		nvme_fc_error_recovery(ctrl, "io timeout abort failed");
> > +
> > +	if (nvme_ctrl_state(&ctrl->ctrl) != NVME_CTRL_LIVE) {
> > +		/*
> > +		 * The association is being set up, being torn down or is
> > +		 * already gone, so recovery cannot be started from here.
> > +		 * Abort the command so the connect or teardown it would
> > +		 * block can make progress. It completes through
> > +		 * nvme_fc_fcpio_done() once the LLDD has finished the
> > +		 * abort, and the abort is counted so a teardown that
> > +		 * follows waits for it.
> > +		 */
> > +		__nvme_fc_abort_op(ctrl, op);
> > +		return BLK_EH_DONE;
> > +	}
> 
> Nit: With this change __nvme_fc_abort_op() can be made a void function
> as every caller is ignoring the return value.

Good point. I updated __nvme_fc_abort_op() to be void function.

> 
> >   
> >   	/*
> > -	 * the io abort has been initiated. Have the reset timer
> > -	 * restarted and the abort completion will complete the io
> > -	 * shortly. Avoids a synchronous wait while the abort finishes.
> > +	 * A LIVE controller starts error recovery, which tears the
> > +	 * association down and completes this request.
> >   	 */
> > +	nvme_fc_start_ioerr_recovery(ctrl, "io timeout");
> >   	return BLK_EH_RESET_TIMER;
> >   }
> >   
> > @@ -3217,7 +3246,6 @@ nvme_fc_delete_association(struct nvme_fc_ctrl *ctrl)
> >   
> >   	spin_lock_irqsave(&ctrl->lock, flags);
> >   	set_bit(FCCTRL_TERMIO, &ctrl->flags);
> > -	ctrl->iocnt = 0;
> >   	spin_unlock_irqrestore(&ctrl->lock, flags);
> >   
> >   	__nvme_fc_abort_outstanding_ios(ctrl, false);
> 
> Otherwise looks good.
> 
> Reviewed-by: Hannes Reinecke <hare@kernel.org>
> 
> Cheers,
> 
> Hannes
> -- 
> Dr. Hannes Reinecke                  Kernel Storage Architect
> hare@suse.de                                +49 911 74053 688
> SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
> HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

