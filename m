Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501DD606A31A
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 19:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dT3uRGQH;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=UhP04RPg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gEgqpmrw5aVsexpvrEH6v9JG2FLkSOsolSeDkSLF4GQ=; b=dT3uRGQHxxx2pMep6mfHbZCRfW
	6htlR8xBEtWgYO5KJ1m9c5UvyHpnYcPrS7fXYziqD+UqvJd5/woolx38uwQot6shI5Nwi4AxfGQsV
	3KM7gCWnfvLmN/Ae0AUmpIf/5xy2Ut2slP/kkFd2dHX2Ncbiqg52mCW1tpUWCVVDmswT1dB2Js86d
	E8sUND5qblMrv4K/6/UpGqEVRzFjzdQbbJsfVS1zKcWA8IkDdf/eXmpvH5gcmT8YChk7RU3kTwfbN
	lITCXP+0QmWNfL0z/sFSlKk+uKmTl+/zZ4DEdqMC6/nUp7qNhrRmYbQVjFcGsIvLxTSE77B7p7dEx
	FT7QaE8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Iq-0000000BLRG-16ct;
	Tue, 22 Dec 2026 19:13:40 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5If-0000000BLQ4-1w1Z
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 19:13:32 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38abd922fc3so1794047eec.0
        for <linux-nvme@lists.infradead.org>; Tue, 22 Dec 2026 11:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797966808; x=1798571608; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gEgqpmrw5aVsexpvrEH6v9JG2FLkSOsolSeDkSLF4GQ=;
        b=UhP04RPgO+p+l3HQmMKr4MKZa0lTUawwM7pKcZAxnMvMvxrdPZGGXbv/Wws1TEHgKs
         q/4VgcV3Kxa9lBKrZCUsUkFxIlRupM/Kne/C87vVMxCdTUYv+pNjEWK+QrTBFcc278Q2
         8FPfkKtBEGYyNUBLODDvo97OzHpfAvj/PWZaB9RRp/iyecYEBG508Wx+UuCGN5fdQ7Ol
         hrXfv0kXHm+c4STHYePZQIPcpuuVUAX7ZSH5wvHmAatzBK94JVGhOCc4+m4cBZuKCfSc
         FrUTFOkSgpvy8pVnT4CV9iH7WGhgjDiukJh2nyLQtlNPHHmo34WNp9aFewdyorzKqrXi
         M2YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966808; x=1798571608;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gEgqpmrw5aVsexpvrEH6v9JG2FLkSOsolSeDkSLF4GQ=;
        b=wTxn9bHP+XK+/tnCnGUkRGm7pfPyHvnkLsS8o5fY8rZcnnWAkqCh1RXppZjHQWvhb3
         Nd26q23fyuTLCYS5OO8LQ5gCt/s/GKQ3mprhGdj+i2IVagT77yMTSKbWY6u8TQeT45Ye
         vLRoUI1UGLFHPSvmI+2WogQfBhn5O2QBZ1ymcFe7Rhcf1HCvK4zEnkqpXxIKQaJYZ9SM
         eV/6C4hnRDX82VkolCoD7TqV5el1egkWtdX4iLIhGsZh8Zv/XTEIMTBMHHFw5Cfm//wM
         Mm6Cy8UOrqbEJW/9XPw9/hNXHjxUYn3/fdNnDTk8VoIDDb3BPw/zXj4gPD9KpMOhXB3y
         ehTw==
X-Forwarded-Encrypted: i=1; AL+hErG0U3uevKX6s5f50GwlwWG5s17gsTtdRx2Cc8zqtZtRZ31rRnRgQNyb7i/hasxQWDmwQwuly7jJ+BMC@lists.infradead.org
X-Gm-Message-State: AB4q+uFytcXh6wePgFdLERZqsQnf1J522612RUE0472NBk7XWqgMeJQS
	SH4BndUHZZ/SAXAi3wsCyyiBZPZmhBK3IyY2O4szSGsIRUD3OKMYrXSHJ2dUwxNeHPU=
X-Gm-Gg: AZFdTZcGGWI7s25YeOD+PRM9LTJTmWWItz0AGz4ZQ3+mVWBYrOb6dwNSl8c9x3+t69P
	e8JAn5c3d1UCPd4rrL+iw4hx77J2EhS7MhmFn44MI+c67wMa1XFWInpieDG6y0S+HbaoHCn+jkU
	ZUn2vwpXGOobvteLjcFxfkVdbXApdSU8KlvDINRt++b3o8EVGC1qLVEwssKZtdLv5bYhzQdQTY1
	Tm26yo/8o4mXc+I5iRJJwtLxpO75rOlruv+Us4G3WGLBUuu1k1knGMxrcUKC5rxc9jMo0SerWnw
	GHQvpHo9lYKFcvEp+3Xijco63MMu2jPQqcUrSJx/Kqpyw8dWPfDcq9lv4KMdwA49IbATk6pmnG9
	j3JTqERIlPsOFf2wBVKlS/z4yPPbR90DaxjaiFaTL5jZja3fCLCXVmO80tCSrtUOvDss3mlmMLy
	SLJSl4AdBVDV4pMJFAyrOIAf8blqWHMlfy0Oggi+QjnDRlTMPG/GiTpCWK6NYflGvBrfKD7hxEd
	28bea077xencjVCt5rwBG7FYiVnMqcKnNlFeOcas5JlyFKyv5AV3xaiqE27+TydxoEHL4JnzXFZ
	zmbVlX0WcyKOBKX5R/ehfFc6GzwhvHtmxIri/1c++W5MI3v4teteC8KPpttKwfBc/aEbec4=
X-Received: by 2002:a05:7300:4349:b0:389:9662:df38 with SMTP id 5a478bee46e88-38b27839c6bmr4300180eec.5.1797966808007;
        Tue, 22 Dec 2026 11:13:28 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm44476281eec.24.2026.12.22.11.13.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:13:27 -0800 (PST)
Date: Tue, 22 Dec 2026 11:13:26 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Hannes Reinecke <hare@suse.de>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>, Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 13/17] nvme-fc: perform error recovery directly from
 ioerr_work
Message-ID: <20261222191326.GC724369-mkhalfella@purestorage.com>
References: <20261114030454.2836543-1-mkhalfella@purestorage.com>
 <20261114030454.2836543-14-mkhalfella@purestorage.com>
 <0cec2aa3-62c2-411f-a51b-9a3f3d25820b@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <0cec2aa3-62c2-411f-a51b-9a3f3d25820b@suse.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_111329_673780_65F68CB8 
X-CRM114-Status: GOOD (  36.28  )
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon 2026-11-16 08:37:27 +0100, Hannes Reinecke wrote:
> On 11/14/26 4:04 AM, Mohamed Khalfella wrote:
> > Now that nvme_fc_start_ioerr_recovery() moves the controller to
> > RESETTING before queueing ioerr_work, the nvme_reset_ctrl() call in
> > nvme_fc_error_recovery() fails with -EBUSY and no recovery runs.
> > 
> > Do the recovery in the work itself instead: stop the keep-alive and
> > the AEN submission, tear down the association so that any command a
> > core work item is waiting on is aborted at once, stop the controller,
> > move to CONNECTING and schedule a reconnect. If the CONNECTING
> > transition fails the controller is being deleted and the delete path
> > finishes the job. This is how rdma and tcp structure their error
> > recovery too.
> > 
> > The work is only ever queued right after a successful transition to
> > RESETTING, so when it runs it owns the controller: a reset or a
> > firmware activation holding RESETTING cannot be in progress at the
> > same time, and the work does not need to re-check the state.
> > 
> > Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
> > ---
> >   drivers/nvme/host/fc.c | 57 ++++++++++++++++--------------------------
> >   1 file changed, 21 insertions(+), 36 deletions(-)
> > 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index c4603be38144..0ba621649afe 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> > @@ -229,6 +229,8 @@ static struct device *fc_udev_device;
> >   static void nvme_fc_complete_rq(struct request *rq);
> >   static void nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl,
> >   					 char *errmsg);
> > +static void __nvme_fc_abort_outstanding_ios(struct nvme_fc_ctrl *ctrl,
> > +					    bool start_queues);
> >   
> >   /* *********************** FC-NVME Port Management ************************ */
> >   
> > @@ -987,7 +989,8 @@ fc_dma_unmap_sg(struct device *dev, struct scatterlist *sg, int nents,
> >   static void nvme_fc_ctrl_put(struct nvme_fc_ctrl *);
> >   static int nvme_fc_ctrl_get(struct nvme_fc_ctrl *);
> >   
> > -static void nvme_fc_error_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg);
> > +static void nvme_fc_delete_association(struct nvme_fc_ctrl *ctrl);
> > +static void nvme_fc_reconnect_or_delete(struct nvme_fc_ctrl *ctrl, int status);
> >   
> >   static void
> >   __nvme_fc_finish_ls_req(struct nvmefc_ls_req_op *lsop)
> > @@ -1880,7 +1883,23 @@ nvme_fc_ctrl_ioerr_work(struct work_struct *work)
> >   	struct nvme_fc_ctrl *ctrl =
> >   			container_of(work, struct nvme_fc_ctrl, ioerr_work);
> >   
> > -	nvme_fc_error_recovery(ctrl, "transport detected io error");
> 
> Hmm. _Some_ message would be nice here.

The reason is still logged when recovery starts in
nvme_fc_start_ioerr_recovery(). It logs "starting error recovery
<reason>" just before ctrl->ioerr_work is queued. The work function
nvme_fc_ctrl_ioerr_work() itself does not log things. This is to match
nvme-tcp and nvme-rdma.

> 
> > +	nvme_stop_keep_alive(&ctrl->ctrl);
> > +	flush_work(&ctrl->ctrl.async_event_work);
> > +
> > +	/* will block while waiting for io to terminate */
> > +	nvme_fc_delete_association(ctrl);
> > +	nvme_stop_ctrl(&ctrl->ctrl);
> > +
> > +	/* Do not reconnect if controller is being deleted */
> > +	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_CONNECTING))
> > +		return;
> Same here; it's the same condition than the original 
> nvme_fc_error_recovery() checked for, so we should keep the
> logging message.

Agreed, I will copy the dev_err() from nvme_fc_reset_ctrl_work().

> 
> > +
> > +	if (ctrl->rport->remoteport.port_state == FC_OBJSTATE_ONLINE) {
> > +		queue_delayed_work(nvme_wq, &ctrl->connect_work, 0);
> > +		return;
> > +	}
> > +
> > +	nvme_fc_reconnect_or_delete(ctrl, -ENOTCONN);
> 
> And you can move this under the 'else' condition from the above
> if-clause.

Done.

> 
> >   }
> >   
> >   /*
> > @@ -2528,39 +2547,6 @@ __nvme_fc_abort_outstanding_ios(struct nvme_fc_ctrl *ctrl, bool start_queues)
> >   		nvme_unquiesce_admin_queue(&ctrl->ctrl);
> >   }
> >   
> > -static void
> > -nvme_fc_error_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg)
> > -{
> > -	enum nvme_ctrl_state state = nvme_ctrl_state(&ctrl->ctrl);
> > -
> > -	/*
> > -	 * if an error (io timeout, etc) while (re)connecting, the remote
> > -	 * port requested terminating of the association (disconnect_ls)
> > -	 * or an error (timeout or abort) occurred on an io while creating
> > -	 * the controller.  Abort any ios on the association and let the
> > -	 * create_association error path resolve things.
> > -	 */
> > -	if (state == NVME_CTRL_CONNECTING) {
> > -		__nvme_fc_abort_outstanding_ios(ctrl, true);
> > -		dev_warn(ctrl->ctrl.device,
> > -			"NVME-FC{%d}: transport error during (re)connect\n",
> > -			ctrl->cnum);
> > -		return;
> > -	}
> > -
> > -	/* Otherwise, only proceed if in LIVE state - e.g. on first error */
> > -	if (state != NVME_CTRL_LIVE)
> > -		return;
> > -
> > -	dev_warn(ctrl->ctrl.device,
> > -		"NVME-FC{%d}: transport association event: %s\n",
> > -		ctrl->cnum, errmsg);
> > -	dev_warn(ctrl->ctrl.device,
> > -		"NVME-FC{%d}: resetting controller\n", ctrl->cnum);
> > -
> > -	nvme_reset_ctrl(&ctrl->ctrl);
> > -}
> > -
> >   static enum blk_eh_timer_return nvme_fc_timeout(struct request *rq)
> >   {
> >   	struct nvme_fc_fcp_op *op = blk_mq_rq_to_pdu(rq);
> > @@ -3399,7 +3385,6 @@ nvme_fc_reset_ctrl_work(struct work_struct *work)
> >   	}
> >   }
> >   
> > -
> >   static const struct nvme_ctrl_ops nvme_fc_ctrl_ops = {
> >   	.name			= "fc",
> >   	.module			= THIS_MODULE,
> 
> Cheers,
> 
> Hannes
> -- 
> Dr. Hannes Reinecke                  Kernel Storage Architect
> hare@suse.de                                +49 911 74053 688
> SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
> HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

