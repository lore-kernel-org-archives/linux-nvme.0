Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F68D606A31F
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 18:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3lniYZwq;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=KaDPPn9O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/7HrA4uVqfDu10ef9Fggd4YCFUMa75yt8RjDWEPL8X8=; b=3lniYZwqTFSP9EtUUMzmDcvAAP
	P2j6GQvl5DUgL75QjW2bydMA+D4MBxQ6yN2olW7MjuCpjZELijMmmY1TGYGb0L95ncan0Fkkyp6Fx
	DOtUF0AelmbN+jlkfwA68ZA72PWaGU6sumdE1DwIRQcYCI0LxFh1xlpLBHDjVAS5tUk4qidGGmcdG
	wVLZBnU7DafVlWOTsuDsfP+eLtYkpx+IaXY7uLl3UXRODRmICfKJpXmawKQZ7nekw/vKJME+NqTUo
	cMZb+5Tc3SVSCLTv/41eGIVTOnjm8LkVU4P3boHywx5nds8Kop7pR+ZQQBTBym9JJ8H2kLJIBaOz7
	cIwkJGIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xicFy-00000004RYb-0u7o;
	Tue, 29 Dec 2026 18:49:10 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xicFu-00000004RXx-39Lc
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 18:49:08 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so9663550c88.1
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 10:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798570146; x=1799174946; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/7HrA4uVqfDu10ef9Fggd4YCFUMa75yt8RjDWEPL8X8=;
        b=KaDPPn9OLIyQVnsqO0zpxuiRsWKvMHp1J31iBk4lQkLI5PtF8/yN0FuNfyvcyQrFTx
         utJECe+QAMAaNFInYG400ZgGXhn6D6Y6BtAW9ts8diGV1e6uYRmwbQZArXQ4YwsqzsOs
         BaZfuqwO4AhVIe38zEZTw+W35KFIodPO4NbAfUYCmauZeWKbZlX797fNB7u0kKYIxS3m
         B02Wc4So4dFOkcmjcjIPVA9ethrSo0HYARNJYdivfmGR2pVm3VsdZgssYdH0exYHKb5/
         ZHs3Qhw7dhI1oAr/iy35sCfvx4tmp2RaMk1nsGEfGZfBU2w+272L2mtAX+Xo7Y/s7//n
         P7jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570146; x=1799174946;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7HrA4uVqfDu10ef9Fggd4YCFUMa75yt8RjDWEPL8X8=;
        b=Cn4m6sLRBfONzPoSFr/n4j5bUAnVAGCb0SR72Go1BQKRoZ4CIr0OGVmFXHp0amif6h
         Nh+9aZcjDiLYhr4iqcAeIxZzrvS4Lg1yBBsae6P+91YucYFRb5TvgnscCR9UyPkEPhSn
         4eJq8z33dS4q0qHl7QdxppQUf53gNoRYlCTxdwjBN403kMEE0PZjjDRqsMRAbn+4+pz6
         a7aHlLGBpcvtKwwNsd9H+K6F6Uh9nykSMbOhQW2+bfBqbuIv1dMvNMDjS19X+ZGMN8Ni
         JlxTPEzJlqeMpYNtE2angPvIJmFq+OG0F9u/DvPyTJPuyffkV3mx/BafbmGh3oDEi1jM
         eHoA==
X-Gm-Message-State: AB4q+uERdLUL7nCm0rks9lIgygIyOIEJV/bdb7Gu3C+px4vrvQLXkdEU
	kpqJtZgWTkFUWO9lnpZBoN5jsRhgARuDGHN3YZ2JQbVSvg9PTY0ppYxnrOubZMKzvXY=
X-Gm-Gg: AZFdTZcBK4/Gj2e+h5vkzfIUbaO6sxuQMY0oKfNwaKOOeDf7yPXijW1hECPZ9xraLXP
	i+xV1+3yFq6gtNnNhSa309vJnu3cqm2na2D+BLqCEe1YaA7vFiT3mefewAYFxgtMwKXJuw1n07+
	k1Hahgt2X48ynrPJHCcuzc9D0KMGMC9fX4Qh4GrV5zWtGUPlHeDCub+MttZtl1o1HNWIf25Mln+
	dRMYcOfOHjaKsgOI+dQ95H6phH1upQhXVYFpC6+YZRVtSoueQC0OUEkKparz0Dnnmq6AhoYIZtE
	qR+gx7p8o+pqw/7oQm6GH6oZHc330+Tw+V80uv53VvKv6iqRG3PXpSReuEHOU2CBWFWv6KGhamC
	HjO0Wa9IFee4ECnj5uLmyYKCbfP3k+ysbT7Tw6/B4mgaFzmDX3f/hQ0Qn11E6r0tzZ3YGcYHYLd
	BqmPFZGR3uHbBzQ9OBfXO1NfeWnJyFoy97pqMATyfcm6JeOgCzzvRlThBFIbOxrCLoNWg4++fxx
	gAyNRAQyAMAJ+yAj2LEtWBNRBH1GqhI68Cf2u3WOFX0RaxrgnwGZ4MnQQOHDus4ATb6KqOHQxf2
	bKKxeZc/2a0uRovq/efRMGEdcL7IbuZq9f/F9QzF/wlNTM87kyfEGymHrs+kLGf77ybOjec=
X-Received: by 2002:a05:7300:fe0b:b0:38a:5399:166e with SMTP id 5a478bee46e88-38b1830dd23mr31980791eec.24.1798570145145;
        Tue, 29 Dec 2026 10:49:05 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm59278277eec.8.2026.12.29.10.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:49:04 -0800 (PST)
Date: Tue, 29 Dec 2026 10:49:03 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Cc: linux-nvme@lists.infradead.org, kbusch@kernel.org, axboe@kernel.dk,
	hch@lst.de, sagi@grimberg.me, nareshgottumukkala83@gmail.com,
	paul.ely@broadcom.com, hare@kernel.org, shuangpeng.kernel@gmail.com
Subject: Re: [PATCH v2] nvme-fc: fix use-after-free of the controller in
 nvme_fc_fcpio_done()
Message-ID: <20261229184903.GA1108563-mkhalfella@purestorage.com>
References: <20261226191451.45645-1-soumyadipsaha1990@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261226191451.45645-1-soumyadipsaha1990@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_104906_996181_5C92F119 
X-CRM114-Status: GOOD (  36.53  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat 2026-12-26 19:14:51 +0000, Soumyadip Saha wrote:
> nvme_fc_fcpio_done() drops the controller reference of the op when it
> completes the op, and only then reads the controller state to decide
> whether to queue ioerr_work. If the controller is being deleted, it can
> be freed in between:
> 
>   BUG: KASAN: slab-use-after-free in nvme_fc_fcpio_done+0xac7/0xd40
>   Read of size 4 at addr ffff888009df46ec by task kworker/u17:0/37
>   Workqueue: nvmet-wq fcloop_fcp_abort_recv_work
>   Call Trace:
>    nvme_fc_fcpio_done+0xac7/0xd40
>    fcloop_fcp_abort_recv_work+0x1d9/0x270
>    process_one_work+0x8e6/0x1640
> 
>   Freed by task 219:
>    kfree+0x1c5/0x580
>    nvme_free_ctrl+0x2d5/0x660
>    device_release+0xcf/0x250
>    kobject_put+0x152/0x2f0
>    nvme_sysfs_delete+0x9a/0xc0
> 
> Decide while the op still holds its reference. Queue ioerr_work under
> the controller lock and only for a LIVE or CONNECTING controller, as it
> does nothing in the other states. The controller cannot move to DELETING
> in between, so the delete path always cancels a queued ioerr_work.
> 
> An op that was aborted by the association teardown needs no recovery at
> all, as the association is already going away. Let
> __nvme_fc_fcpop_chk_teardowns() report such an op.
> 
> Fixes: f874d5d079ec ("nvme-fc: on lldd/transport io error, terminate association")
> Reported-by: Shuangpeng Bai <shuangpeng.kernel@gmail.com>
> Closes: https://lore.kernel.org/linux-nvme/C0EE55F1-9ACD-494A-9EEC-D94EDC220AF9@gmail.com/
> Signed-off-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
> ---
> Changes in v2:
> - v1 only covered ops aborted by the teardown. Also cover ops that
>   complete with a transport error or were aborted earlier: decide before
>   the op drops its controller reference. (Sashiko AI review)
> - Queue ioerr_work under ctrl->ctrl.lock and only in LIVE or CONNECTING.
> 
> v1: https://lore.kernel.org/linux-nvme/20261226183644.36697-1-soumyadipsaha1990@gmail.com/
> 
> Tested on nvme-7.5 plus three nvme-fcloop fixes, in a VM with KASAN and
> lockdep. I have no FC hardware. With an msleep() added in
> nvme_fc_fcpio_done() to widen the window (test only):
> 
>   op aborted by delete:        unpatched: report in the first round
>                                v2: no reports in 20 rounds
>   transport error in delete:   v1: report in the first round
>                                v2: no reports in 10 rounds
> 
> Both tests also pass without the msleep(), and resetting a controller
> under direct reads still recovers.
> 
> Mohamed's v8 series reworks the same code. This is meant as a small fix
> for the reported bug that can also go to stable, but I am fine with
> dropping it if you prefer to wait for that series:
> https://lore.kernel.org/all/20261224041350.4091690-13-mkhalfella@purestorage.com/

Thank you for fixing this issue. CCR patches v8 touches this area as
part of larger refactor of nvme-fc error recovery. Similar to your
approach, error recovery is attempted while op holds reference count of
the controller. Your fix is addressing an exising issue and it should be
merged and not wait for CCR patches if it is ready.

> 
> An AI assistant (Claude) helped me find the cause and prepare the patch
> and the test scripts. I ran all the tests myself.
> 
>  drivers/nvme/host/fc.c | 45 +++++++++++++++++++++++++++++++++---------
>  1 file changed, 36 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> index 0b9ff50d26f..d625ae6985c 100644
> --- a/drivers/nvme/host/fc.c
> +++ b/drivers/nvme/host/fc.c
> @@ -1848,21 +1848,28 @@ nvme_fc_abort_aen_ops(struct nvme_fc_ctrl *ctrl)
>  		__nvme_fc_abort_op(ctrl, aen_op);
>  }
>  
> -static inline void
> +/*
> + * Returns true if the op was aborted by the association teardown.
> + */
> +static bool
>  __nvme_fc_fcpop_chk_teardowns(struct nvme_fc_ctrl *ctrl,
>  		struct nvme_fc_fcp_op *op, int opstate)
>  {
>  	unsigned long flags;
> +	bool teardown = false;
>  
>  	if (opstate == FCPOP_STATE_ABORTED) {
>  		spin_lock_irqsave(&ctrl->lock, flags);
>  		if (test_bit(FCCTRL_TERMIO, &ctrl->flags) &&
>  		    op->flags & FCOP_FLAGS_TERMIO) {
> +			teardown = true;
>  			if (!--ctrl->iocnt)
>  				wake_up(&ctrl->ioabort_wait);
>  		}
>  		spin_unlock_irqrestore(&ctrl->lock, flags);
>  	}
> +
> +	return teardown;
>  }
>  
>  static void
> @@ -1874,6 +1881,24 @@ nvme_fc_ctrl_ioerr_work(struct work_struct *work)
>  	nvme_fc_error_recovery(ctrl, "transport detected io error");
>  }
>  
> +/*
> + * Start error recovery after an op failed. The op must still hold its
> + * controller reference. ctrl->ctrl.lock keeps the controller from moving to
> + * DELETING before the work is queued, so the delete path can cancel it.
> + */
> +static void
> +nvme_fc_queue_ioerr_work(struct nvme_fc_ctrl *ctrl)
> +{
> +	enum nvme_ctrl_state state;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&ctrl->ctrl.lock, flags);
> +	state = nvme_ctrl_state(&ctrl->ctrl);
> +	if (state == NVME_CTRL_LIVE || state == NVME_CTRL_CONNECTING)
> +		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
> +	spin_unlock_irqrestore(&ctrl->ctrl.lock, flags);
> +}
> +
>  /*
>   * nvme_fc_io_getuuid - Routine called to get the appid field
>   * associated with request by the lldd
> @@ -2037,21 +2062,23 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
>  done:
>  	if (op->flags & FCOP_FLAGS_AEN) {
>  		nvme_complete_async_event(&queue->ctrl->ctrl, status, &result);
> -		__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
> +		if (__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate))
> +			terminate_assoc = false;
>  		atomic_set(&op->state, FCPOP_STATE_IDLE);
>  		op->flags = FCOP_FLAGS_AEN;	/* clear other flags */
> +		if (terminate_assoc)
> +			nvme_fc_queue_ioerr_work(ctrl);
>  		nvme_fc_ctrl_put(ctrl);
> -		goto check_error;
> +		return;
>  	}
>  
> -	__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
> +	if (__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate))
> +		terminate_assoc = false;
> +	/* ctrl may be freed once the request has completed */
> +	if (terminate_assoc)
> +		nvme_fc_queue_ioerr_work(ctrl);
>  	if (!nvme_try_complete_req(rq, status, result))
>  		nvme_fc_complete_rq(rq);
> -
> -check_error:
> -	if (terminate_assoc &&
> -	    nvme_ctrl_state(&ctrl->ctrl) != NVME_CTRL_RESETTING)
> -		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
>  }
>  
>  static int
> -- 
> 2.53.0
> 

