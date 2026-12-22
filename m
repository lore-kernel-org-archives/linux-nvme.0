Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6E8606A31A
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 20:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OPMqyY00;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=AV+kPmDX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zg02yo+O/PsSHqKtw7wIkX3//9Ce0PDdw4av2Vz+iH0=; b=OPMqyY00dYCObYWFkYtQy8mjfN
	suYPqsq9xXJ4MHU4AWUV2m+mBGVvfv4L0rZmGjoXSTR1ai7VD+vjqdmI+XttiNxfRDO0hLOBeYujA
	EczdyIm36GoMaEic8CfJBdeqKyMg8Cl3RhELRbUOzyQCfwDLcz4uEl3g0uhj+1EHiVxhXTnf4ecSU
	SzBklVnrxgLJ1QrmjJ/3+p8dPPag3wlojV3w9T/kK65h0xzshX+rbot493g0Ji08Syad3sCTGV7GA
	Bef51B9DQVsV9VKPTIhaJK9Z9e57NM6dU4CH6ZSR9EWG/n9w+lsNnVURhWgHmMWEJkYOQScoxaw78
	QSNkY71A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6jc-0000000BWwM-1Z4X;
	Tue, 22 Dec 2026 20:45:24 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6jZ-0000000BWvi-2knZ
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 20:45:23 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-387486ad5abso2167741eec.0
        for <linux-nvme@lists.infradead.org>; Tue, 22 Dec 2026 12:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797972321; x=1798577121; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zg02yo+O/PsSHqKtw7wIkX3//9Ce0PDdw4av2Vz+iH0=;
        b=AV+kPmDXQrjxCU699N8XhV99qSSIoLlohG7KriqFcVvjWlmHXg4iYklfV4o9LNfZTr
         ZR/KZeObjE3Zodt0asXYYkpmQ9+hdoarQK6vvNO9Og9UqBg2+YtGkVgWzfBiOhfvtiil
         xvbCmfmJ2PceenrYxq8HvrClCjbOaBHmoaLhy5l7S4oOxoa6G6MpTOiQrv1MMFTXTLyL
         3Ki4C4XxxvJpI6VDbro/EMTyGbJKm9iXC0p5aYHfwZeemZVj/hZHLGKKVekVXMksoiOy
         BvmqnLw9ygaMfquyk8s2KN403RmdI0B/MY0pc/SJGb8ClFIFVySdRG+t248MiJuXnONY
         m9Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972321; x=1798577121;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zg02yo+O/PsSHqKtw7wIkX3//9Ce0PDdw4av2Vz+iH0=;
        b=L2ZwXXkVi7CinpB9Blbx9E+KOWFl1zL0JLEXWrbrvWOp7YXGf49C+CrjBFnMkwQ6kz
         rI7H4HR42tgHUtRAcRUeXa3RocNWjr2qx5nWcEbZX/LDF6gtQvnZhAAIXMR0aPl+BgvN
         D38MDalkmd+WXT3ndFsi7WllU1o4CcYUSWyWMoyP9UH+zkDgQcHEfD6Qi8JsXVh8YVzQ
         rm8WXaOVq5VvQlF9g+I7u+oMoPLinoLOlroiX7chMr3ZUvBBfXRgsE572mjoDNd46R6s
         KlYpwUw89mCSnI5Y7GeoN/Sb3VieWCyFPT6lnawjWMtvBPjy5JYqaZ3LHmpwz1iNXO3L
         lnkA==
X-Gm-Message-State: AB4q+uFPy6LdQrgme/FLcpqDKhQZ2eoCN7YDV7S1sOuEeUsBkIoJoZxC
	Jo7+6BkYnlT9y2YyxHCnawvSc+7CabPzZahHcax/Dl9UAt6DP0hjJjxob8mFc5uMtthk6zb/l6D
	vcgY2
X-Gm-Gg: AZFdTZdr9QC7J5hDTOabFklvhfMlwXp7dEBI50qJ3yZ46ncvw1dvakM7GH4qwtEo6UB
	RljPH5/GmmHeChqWC1D/5lVm2Zd1Jx3iMQLjxk122BKUnT+w4QvJzUMg4IcVbeQ0als/iLE0RMS
	8OdGJdMCA80WOaIFF1fbQcnHUn27pSgDmsIR6t5kEVMflLj0vbvfZLpr+RAT4X35t6IoF1Ec1Qn
	zPRd3kLuHM3Z7bJJbh1loVHqdRm0MAVtEbQySzYfIjqmdnyh2lB7YChfg7lEZu6QJNOwDf7Jssx
	cBeYYn3f7LEWKXw2RxYvwdwzfTT9k9MbkonzAcMg0Nk7HlJdnUWeRowZZBpQIrO2+36m4aKoOfQ
	jHoOz4id30kA1p+X8BXq8PtWUrV6/tB/6wXWTNXT8uzD7QCDFeGMoFuvZm/dJQJp+mJwqfw2BSH
	WWCeqfUWmLkjcL1nXYjEZV9tzJlCPSFmEWXYjidx1HJmp6XWtT8ZqfZobYhMoqtbSVc7Ol8LEVk
	4oC65DkZHZm2lLBjB6ciESaUOq5UgGP+kj22di+kvzy6GU+HrXK6JQ0BHkG8wXEGaBwlKIUWMrG
	QT4acKCIYYl6wZxePAVzYQVkgU3WI71YHVHwYhjXujduIzgF7xJ3MKiMO19ZcdEyZGloqdw=
X-Received: by 2002:a05:7300:6c84:b0:38d:5c0:9b0c with SMTP id 5a478bee46e88-38d05c09ba3mr1702095eec.16.1797972320275;
        Tue, 22 Dec 2026 12:45:20 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm4056673eec.29.2026.12.22.12.45.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:45:19 -0800 (PST)
Date: Tue, 22 Dec 2026 12:45:19 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v7 14/17] nvme-fc: Use CCR to recover controller that
 hits an error
Message-ID: <20261222204519.GE724369-mkhalfella@purestorage.com>
References: <20261114030454.2836543-1-mkhalfella@purestorage.com>
 <20261114030454.2836543-15-mkhalfella@purestorage.com>
 <sashiko-outbox-214121@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-214121@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_124521_702290_EFA48EDF 
X-CRM114-Status: GOOD (  22.43  )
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat 2026-11-14 03:38:34 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] nvme-fc: race between nvme_fc_start_ioerr_recovery() and
>   controller delete
> --
> 
> commit f16da5f8edc4e397a5fc84e9cd9ede4c82bfa5d8
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme-fc: Use CCR to recover controller that hits an error
> 
> This commit transitions LIVE NVMe/FC controllers to FENCING on I/O errors
> and runs Cross-Controller Reset (CCR) via fencing_work before proceeding to
> RESETTING.
> 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index 0ba621649afed..095adc9011ccd 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> [ ... ]
> > @@ -1921,11 +1949,20 @@ char *nvme_fc_io_getuuid(struct nvmefc_fcp_req *req)
> >  EXPORT_SYMBOL_GPL(nvme_fc_io_getuuid);
> >  
> >  /*
> > - * Start recovery only if this caller can claim it with a state change.
> > + * Start recovery only if this caller can claim it with a state change:
> > + * FENCING from LIVE, or RESETTING otherwise.
> >   */
> >  static void
> >  nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg)
> >  {
> > +	if (nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_FENCING)) {
> > +		dev_warn(ctrl->ctrl.device,
> > +			 "NVME-FC{%d}: starting controller fencing %s\n",
> > +			 ctrl->cnum, errmsg);
> > +		queue_work(nvme_wq, &ctrl->fencing_work);
> > +		return;
> > +	}
> > +
> >  	if (nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_RESETTING)) {
> >  		dev_warn(ctrl->ctrl.device, "NVME-FC{%d}: starting error recovery %s\n",
> >  			 ctrl->cnum, errmsg);
> > @@ -2439,6 +2476,12 @@ nvme_fc_ctrl_get(struct nvme_fc_ctrl *ctrl)
> >  	return kref_get_unless_zero(&ctrl->ref);
> >  }
> >  
> > +static void
> > +nvme_fc_stop_ctrl(struct nvme_ctrl *nctrl)
> > +{
> > +	flush_work(&to_fc_ctrl(nctrl)->fencing_work);
> > +}
> 
> [Severity: Medium]
> Can ctrl->fencing_work be queued after nvme_fc_stop_ctrl() has already
> flushed it if controller deletion races with nvme_fc_start_ioerr_recovery()?
> 
> nvme_change_ctrl_state() allows transitioning from NVME_CTRL_FENCING to
> NVME_CTRL_DELETING, and nvme_fc_start_ioerr_recovery() drops ctrl->ctrl.lock
> before calling dev_warn() and queue_work():
> 
> CPU0                                  CPU1
> nvme_fc_start_ioerr_recovery()
>   nvme_change_ctrl_state(...,
>     NVME_CTRL_FENCING)
>                                       nvme_delete_ctrl()
>                                         nvme_change_ctrl_state(...,
>                                           NVME_CTRL_DELETING)
>                                       nvme_do_delete_ctrl()
>                                         nvme_stop_ctrl()
>                                           nvme_fc_stop_ctrl()
>                                             flush_work(&ctrl->fencing_work)
>   dev_warn(...)
>   queue_work(nvme_wq,
>     &ctrl->fencing_work)
>                                         ...
>                                         nvme_uninit_ctrl()
>                                           nvme_put_ctrl() -> frees ctrl
>                                       nvme_fc_fencing_work() <-- use-after-free
> 
> Because flush_work() returns immediately when fencing_work has not been
> queued yet, nothing in the remainder of nvme_do_delete_ctrl() stops
> nvme_fc_fencing_work() from running concurrently with nvme_fc_delete_ctrl()
> or after struct nvme_fc_ctrl is freed.

I hate to push back against this one because it is a real issue. It is
prevalent in the codebase though. The is the same pattern as in
nvme_reset_ctrl(), which changes the state to RESETTING, queues
reset_work outside ctrl->lock while nvme_do_delete_ctrl() relies on
flush_work(&ctrl->reset_work). Another example is the existing nvme-tcp
and nvme-rdma error recovery which queues ctrl->err_work and the same
way flushes the work on .stop_ctrl(). The window is the gap between the
state change and queue_work() as shown above. Closing this properly
needs a core change that covers all these works. I prefer to keep such
work outside the scope of this change.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261114030454.2836543-1-mkhalfella@purestorage.com?part=14

