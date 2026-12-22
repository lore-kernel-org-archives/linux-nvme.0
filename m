Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670C4606A31A
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 20:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qEYaRfP4;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=XgbU0wvh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9etZeqr8NxdeNoLzbnwupPGVYmd/P0+owDy3FsTb2eE=; b=qEYaRfP4n08hzlAJnKNJSTZhAh
	XQCdD0w9LwDXo0r0931ikZKK02D8OMWttoXJDgmApezJTJLy9yhCt6GuWWQHGBbLNN3sqls14WmEx
	yRo5AhjV10ihvpXVn4+ufCvADD8m60HLDMbBmbda8Sz4xOY6HRlyWeU68TDMb+nfmVRyJsYCIsyRR
	nqoRyp0G9jts6MpV7eFfYAa6bLcXvsPGV6BcahPrm8FBLlGixz1/BEfS2wr0iSY7T3Zq7qu7rQ2Bb
	5dKhqzNVGqPQqqH7isgg/y5HJmUItRUme7SUDupjtiJOxHZ0u8A7S2a1hLqe8OVSNUGuLOIUvhssB
	1+1hXtrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6RF-0000000BT4H-1bZ6;
	Tue, 22 Dec 2026 20:26:25 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6RC-0000000BT3l-0Gav
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 20:26:24 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1b5d60183f9so1165098c88.1
        for <linux-nvme@lists.infradead.org>; Tue, 22 Dec 2026 12:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797971181; x=1798575981; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9etZeqr8NxdeNoLzbnwupPGVYmd/P0+owDy3FsTb2eE=;
        b=XgbU0wvhvNi0kwATctqEGLByEpa0LJ+8RHtfjFdAVyAk2QSz3tFKPndqltHZKcXz35
         1zrOERfqc3JaLyTrZ/MxmWrZ/QC2LU/DnmqzviMroyWXr3IpWO8S63o2vPm/jJsquJmv
         QMscVDCFyMCTdxFnmU3s6/yjidYhfmqUdl1Vmu/RbdIETGoBfHA4kZ8Q71xtDKYITNry
         YpiTvnAFU+Xv0huiXr4KZxXHqZcRaNgjvy7SMZmCZ5BN1AhGu4+vgCLsxtU5uy1+DBoF
         G7D+/y2CvOidY/iSsFm+KiKCXR8VkPFGVf7f7urnlM6k1ByM1WmTrO20Rb4KT2JIdv5V
         XbSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971181; x=1798575981;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9etZeqr8NxdeNoLzbnwupPGVYmd/P0+owDy3FsTb2eE=;
        b=sp85ZSgQI1orkuTiUtx3qS2yUvOM4u0r62rEiPy2bwdILI61FZS3ZWBmrkLGrUOz5Z
         WI2Y4QDhYoeue8V2Tjm6/tPz624GRbSrWak99NfmfSiuKZcX3CCSeDxDzqcsGgwnhaZe
         hXKEDQBZmH0iYIPib7d3rA2YIHbVMf4JwGY1cZ48pJ9nk2bvpAw46uolg2tuxO8K2ysx
         MdQfjIuKPdJRy4fDzDnvQU3rwJkpOzDIQy6UDmYL8haplROCZ7y8gjO013kw+QSUT4gN
         HUiIBldnKJPqZYn+NNdDzrAxpbMiaScDlqNRaFCfxFkmD4XwbZAzCb8aQY+V2vJ0b+49
         7NHA==
X-Gm-Message-State: AB4q+uF9BW7oMmJpb0e0kgbD6UjV3Vpc2MsgnO1ZLP6kQwZjHYXrOLBh
	z/tEumtrEk4Oz0j1QQT9lC6vmU+kwU/On3r/zirhfCNIeEwURoDk6sKxuL3JdCb5ZRtDvvv2oEm
	yGTiF
X-Gm-Gg: AZFdTZfXPDthyVs/z8TCoZi0ipcLLD9pBAf/B61ft6KgvQq1hSE5gq2ngXSg0L7MkC3
	oh7nYXq+sbhcyzjIkbekZ57dciNFQ4jE3HtWbQhINmaUP2ex/qyDrnN9nQDd69wPBSJqQvSi8cW
	/7XhOoJAKRNMvkkS3IdsBx9pEEHd91Xq8efGCuranymVtCOMgEH0MnMVPdQRsZnogoMMx1MuT7f
	EX2bGoLRAjfkYUCg9RL5E1TGlnVRrGGYxjwYQMsPjdS6jCBfj8fCG7OENuPTswPu97iuxlc15bE
	n5YaxzJpFBac05g/w/VsJ+b1gtpp1M2neeZT+7y072m5xlbjncgi5mqn74XIbYbXq68+Zv//mIn
	UIBgEuzgNs6TVJpcEKgnaXwaMRGpZmoMg//Aq+aoVcZaQ+7IwJzakq7ef8PtMAKzYVuoS+FIm0P
	aKcYZu4nzv/dZ9sFUcY5vvrkxTh4E2Jc0isiRQwMyuW63SjSwhM7c5TsiAqpbrqqxQRfSHZgDMa
	LrIX+8aNYtcx5VBn/0HblF4rhf8FttFRJA102Y1Q2XCKOusLiQw7tSil4SI8Njxc6wPhyuW3S2v
	B491TQdhxg7ezTekMV1XbYk4NhRmCtHu4HmP61gM/9UMiB2O7DjDw2Yt8m7ktzVLupkshN4Ow87
	WRlZvs+eXIkqMOW7W
X-Received: by 2002:a05:7022:b1a2:20b0:1b7:5df6:a606 with SMTP id a92af1059eb24-1c9b80913b4mr2871590c88.13.1797971180737;
        Tue, 22 Dec 2026 12:26:20 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c16074af22sm35026949c88.14.2026.12.22.12.26.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:26:19 -0800 (PST)
Date: Tue, 22 Dec 2026 12:26:18 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v7 13/17] nvme-fc: perform error recovery directly from
 ioerr_work
Message-ID: <20261222202618.GD724369-mkhalfella@purestorage.com>
References: <20261114030454.2836543-1-mkhalfella@purestorage.com>
 <20261114030454.2836543-14-mkhalfella@purestorage.com>
 <sashiko-outbox-214114@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-214114@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_122622_284881_B25EAF06 
X-CRM114-Status: GOOD (  25.26  )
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

On Sat 2026-11-14 03:31:04 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] nvme-fc: race between nvme_fc_ctrl_ioerr_work() and controller
>   deletion
> - [Low] nvme-fc: unused forward declaration of
>   __nvme_fc_abort_outstanding_ios()
> --
> 
> commit f47f39335cf25a25520dc165768b29ed4e1e01c4
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme-fc: perform error recovery directly from ioerr_work
> 
> This commit replaces nvme_fc_error_recovery() with direct association
> teardown, controller stop, and reconnect scheduling inside
> nvme_fc_ctrl_ioerr_work().
> 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index c4603be381445..0ba621649afed 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> > @@ -229,6 +229,8 @@ static struct device *fc_udev_device;
> >  static void nvme_fc_complete_rq(struct request *rq);
> >  static void nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl,
> >  					 char *errmsg);
> > +static void __nvme_fc_abort_outstanding_ios(struct nvme_fc_ctrl *ctrl,
> > +					    bool start_queues);
> 
> [Severity: Low]
> This isn't a bug, but nothing calls __nvme_fc_abort_outstanding_ios()
> before its definition now that nvme_fc_error_recovery() is removed, so this
> forward declaration is unused.

Deleted the forward declaration.

> 
> [ ... ]
> 
> > @@ -1880,7 +1883,23 @@ nvme_fc_ctrl_ioerr_work(struct work_struct *work)
> >  	struct nvme_fc_ctrl *ctrl =
> >  			container_of(work, struct nvme_fc_ctrl, ioerr_work);
> >  
> > -	nvme_fc_error_recovery(ctrl, "transport detected io error");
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
> > +
> > +	if (ctrl->rport->remoteport.port_state == FC_OBJSTATE_ONLINE) {
> > +		queue_delayed_work(nvme_wq, &ctrl->connect_work, 0);
> > +		return;
> > +	}
> > +
> > +	nvme_fc_reconnect_or_delete(ctrl, -ENOTCONN);
> >  }
> 
> [Severity: High]
> Can nvme_fc_ctrl_ioerr_work() race with controller deletion and re-arm
> ctrl->connect_work after nvme_fc_delete_ctrl() has already canceled it?
> 
> Previously, error recovery called nvme_reset_ctrl(), and
> nvme_do_delete_ctrl() flushed ctrl->reset_work before calling
> nvme_stop_ctrl(), nvme_remove_namespaces(), and ctrl->ops->delete_ctrl().
> Unlike rdma and tcp, nvme_fc_ctrl_ops does not implement .stop_ctrl to
> flush ioerr_work, and nvme_fc_delete_ctrl() cancels connect_work before
> canceling ioerr_work:
> 
> drivers/nvme/host/fc.c:nvme_fc_delete_ctrl() {
> 	...
> 	cancel_delayed_work_sync(&ctrl->connect_work);
> 	...
> 	nvme_fc_delete_association(ctrl);
> 	cancel_work_sync(&ctrl->ioerr_work);
> 	...
> }
> 
> If controller deletion starts right after nvme_fc_ctrl_ioerr_work() moves
> the controller to NVME_CTRL_CONNECTING, connect_work can be queued after
> cancel_delayed_work_sync(&ctrl->connect_work) has already completed:
> 
> CPU0                                    CPU1
> nvme_fc_ctrl_ioerr_work()
>   ...
>   nvme_change_ctrl_state(...,
>     NVME_CTRL_CONNECTING)
>                                         nvme_delete_ctrl()
>                                           nvme_change_ctrl_state(...,
>                                             NVME_CTRL_DELETING)
>                                           ...
>                                           nvme_do_delete_ctrl()
>                                             ...
>                                             nvme_fc_delete_ctrl()
>                                               cancel_delayed_work_sync(
>                                                 &ctrl->connect_work)
>                                               ...
>                                               cancel_work_sync(
>                                                 &ctrl->ioerr_work)
>   queue_delayed_work(nvme_wq,
>     &ctrl->connect_work, 0)
>                                               nvme_remove_io_tag_set()
>                                               nvme_remove_admin_tag_set()
>                                             nvme_uninit_ctrl()
>                                         nvme_fc_connect_ctrl_work()
>                                           nvme_fc_create_association()
>                                             <-- use-after-free
> 
> This leaves connect_work running nvme_fc_create_association() while the
> tag sets are torn down and struct nvme_fc_ctrl is freed.
> 
> In addition, because nvme_do_delete_ctrl() does not wait for ioerr_work
> before calling nvme_remove_namespaces(), nvme_fc_delete_association() in
> ioerr_work can run concurrently with nvme_remove_namespaces(), racing on
> quiescing and unquiescing the I/O queues while scan_work is flushed and
> hardware queues are deleted.

Agreed. This is a real race. Other transports like nvme-tcp address this
issue by flushing error work and cancelling connect work in .stop_ctrl()
callback. The next patch in this series implementes .stop_ctrl to flush
fencing work. Pull .stop_ctrl() to this patch, have it flush ioerr_work
and cancel connect_work. This should address this issue.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261114030454.2836543-1-mkhalfella@purestorage.com?part=13

