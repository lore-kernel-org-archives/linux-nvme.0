Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA2C606A31A
	for <linux-nvme@archiver.kernel.org>; Wed, 23 Dec 2026 18:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RKNzQ1yw;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=SZ/sC7fU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HeD5+1DgfbxaTyoZxFCcDndyk3VqFu2eI2l9mR2ZXKs=; b=RKNzQ1ywaExQGS4fR6VKlhz89c
	BFRDx4LKBOrDfSX4PGFxzIF+p0RO9UMpORP/l4cf/TZ/wPrqcdiU74ncQ/l357GTBB5ehrlUNNJR0
	P5/2KS8eAhaj4JVxuTHkNBz5OEy4I7idtix0PrRAp8aENqeMHWV8oPQRuXrLG4/YOBPsPhthZfaP/
	dX8ioy2tE6WhhPLCrcC5b0zI5uE1DH/girOOKBXV+fVQGohDDAthj+89XPwyCm/0iS9wVH9poFd4i
	sicB/EYZcVK2HHD55xM56b5Ckx8M49L11A0oo7/XLHL+1dNMvxHvXLSXc4pT7R0e8QrvVinYVt04s
	8vasdI5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQg3-0000000DyJf-3llY;
	Wed, 23 Dec 2026 18:03:03 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgQfs-0000000DyIV-1oI8
	for linux-nvme@lists.infradead.org;
	Wed, 23 Dec 2026 18:02:54 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-15ea896ddc8so2601829c88.0
        for <linux-nvme@lists.infradead.org>; Wed, 23 Dec 2026 10:02:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798048971; x=1798653771; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HeD5+1DgfbxaTyoZxFCcDndyk3VqFu2eI2l9mR2ZXKs=;
        b=SZ/sC7fUFDIFAChqf4Y1of86nCnB5zR5m8Ij/EXVbrlhz3+wfbqSTg9sTjqQU3rWFD
         4rB6DoweTGvSTi2VOJwmkpd1fmMJZ1xLchTsuQTk37v2iKYqVFlHlY7Mu2ftg0Fbg2ka
         J8loZPdcIo4RUyoJ1gnfNsq3HxweeU4UEpuglAvc1Z0vd1INQlEbxTHTnFu6Skt5V0be
         N8v/ExT+6b+lrjs5dZq1q4G5q7vJtvHh2ufM6NOXbO8TR7fKBaiNJI3twhibA6/bl34f
         aU++3XzqiEpokDBFH47iL/tDaM8TfG9yOXzrx27mA2z3VuUsO9dx9Cc08iUhl0HJMYXy
         OpJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048971; x=1798653771;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HeD5+1DgfbxaTyoZxFCcDndyk3VqFu2eI2l9mR2ZXKs=;
        b=Owy5eJayBXgWoc7mMrYxHqodXLU64Gi/BKTbVbNYjn++sgwv/Emf/lqbXQHlYDq//p
         foXLsVp9YD543NOzgcY9x7JjOTpUTTqZsVNrhrmBwjz6jBTEmNN0tUrgyjgE+vJlIzOn
         DCbSaQ2YOPuSCXBA0fTZlG/2vhq76ayjOBmOgyPsGqBQ5QUKquSiXACGja/H01dFgw2c
         EMS3U7n9oAbt/+fvF6gHQ8xRLH4+3VvIGDdx+mT45BZEybHpdILPeLJAfejtQNCMIX5k
         wQ062MBRPupuSNhdfRJKQo18sKr4ppkxj8EcXo2rBJwSdmsHZv3suRajCilv59Tg5kGs
         k4pg==
X-Forwarded-Encrypted: i=1; AL+hErFUxbbpYAtHPBdpOoe155Z+VuiH1B5Wr5YMBcSqrcKr/fMGPzANDUvdXUsIoPzfW6TxYWcjR3nJFCGN@lists.infradead.org
X-Gm-Message-State: AB4q+uHAekWd9R/q1UDSl1gwquk/cRk9d4E11yLx3EnuLrkflKK42ZFm
	hHSVdqVx+iZe5DQTjknt1EleF9MGOLx2fhemPTISPkA+vdC41Z2uUCzh7ry71F2Ua1E=
X-Gm-Gg: AZFdTZc8ICxK6F5jSsgD7w6FfC0Sq7/JNJtBgMoh9wzaHkAtsH9PLpRanOdXbplIocy
	i5quetnaymzl/HvtWRHCmQs5/VgnvqmndV5PzWOqm4WHHFHzEX15fyhOno2lCofvk7Wa+scZ5u0
	WqeaocBx+jLrk2Awg8WRENSyW+9WB6cdpRHBB37OPFvVU6+qjlNpRJzBgMYKInH/OuSWB3gZyW2
	GXiXJg9nhNy6aPt2Q0WkRX6B8UrjV3MusiGe0OV02oG4mktZ4lowYnrHhV4lKoAzGYPrkxrMBEt
	Vnb57C9UxXRpJU5XfNPOsprSKxsWPJw0TIRcYD7KWCqysUOO/Zpq6E81lMaTVFargHIi6+eNgkp
	IGTZE2DHMa0YL/xsjtvYL9CLYR8sS+GPwH9S811lUfLYPMrJ8Z1rhwIpRcAbXDKyFRr5xkuAzQk
	/14uqMdbZulRfNWcs3+6KzLPHrZZ7c/OYWz9Jkw0uBVU1LBauJiv7M7eIbcITZv3upF5TiIAEiV
	3IWBxXAxQS6ura80P6iqNkEjZdakuzhj9vWrtDzUQFbhsstkeq41VFPiGmpnw57BBx6Dj/hoI0E
	vRhQrFpTEhH6Z9yd4vV/J42EnqsfyP5qaPUOoYkm0Ifv6VfEBSt1N7REhOQV709ebWcEqZEGj9E
	GY1rpnZNUsFtvZoCC
X-Received: by 2002:a05:7300:6d95:b0:38a:45de:f6e0 with SMTP id 5a478bee46e88-38b18231d6bmr8019945eec.6.1798048971107;
        Wed, 23 Dec 2026 10:02:51 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm13399689eec.0.2026.12.23.10.02.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:02:50 -0800 (PST)
Date: Wed, 23 Dec 2026 10:02:49 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Dmitry Bogdanov <d.bogdanov@yadro.com>
Cc: Mohamed Khalfella <linux-nvme-bounces@lists.infradead.org>,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>, Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, Hannes Reinecke <hare@suse.de>
Subject: Re: [PATCH v7 03/17] nvmet: Implement CCR nvme command
Message-ID: <20261223180249.GH724369-mkhalfella@purestorage.com>
References: <20261114030454.2836543-1-mkhalfella@purestorage.com>
 <20261114030454.2836543-4-mkhalfella@purestorage.com>
 <20261116084540.GA3655@yadro.com>
 <20261117000348.GD1670230-mkhalfella@purestorage.com>
 <20261117093819.GA15533@yadro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117093819.GA15533@yadro.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_100253_453388_B479A228 
X-CRM114-Status: GOOD (  34.67  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue 2026-11-17 12:38:19 +0300, Dmitry Bogdanov wrote:
> On Mon, Nov 16, 2026 at 04:03:48PM -0800, Mohamed Khalfella wrote:
> > On Mon 2026-11-16 11:45:40 +0300, Dmitry Bogdanov wrote:
> > > On Fri, Nov 13, 2026 at 07:04:17PM -0800, Mohamed Khalfella wrote:
> > > >
> > > > Defined by TP8028 Rapid Path Failure Recovery, CCR (Cross-Controller
> > > > Reset) command is an nvme command issued to source controller by
> > > > initiator to reset impacted controller. Implement CCR command for linux
> > > > nvme target.
> > > >
> > > > Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
> > > > Reviewed-by: Hannes Reinecke <hare@suse.de>
> > > > Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
> > > > ---
> > > >  drivers/nvme/target/admin-cmd.c | 76 ++++++++++++++++++++++++++++++
> > > >  drivers/nvme/target/core.c      | 83 +++++++++++++++++++++++++++++++++
> > > >  drivers/nvme/target/nvmet.h     | 13 ++++++
> > > >  include/linux/nvme.h            | 23 +++++++++
> > > >  4 files changed, 195 insertions(+)
> > > >
> > > > diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
> > > > index 5710ae53eb83..3df9db454db9 100644
> > > > --- a/drivers/nvme/target/admin-cmd.c
> > > > +++ b/drivers/nvme/target/admin-cmd.c
> > > > @@ -378,6 +378,7 @@ static void nvmet_get_cmd_effects_admin(struct nvmet_ctrl *ctrl,
> > > >         log->acs[nvme_admin_get_features] =
> > > >         log->acs[nvme_admin_async_event] =
> > > >         log->acs[nvme_admin_keep_alive] =
> > > > +       log->acs[nvme_admin_cross_ctrl_reset] =
> > > >                 cpu_to_le32(NVME_CMD_EFFECTS_CSUPP);
> > > >  }
> > > >
> > > > @@ -1629,6 +1630,78 @@ void nvmet_execute_keep_alive(struct nvmet_req *req)
> > > >         nvmet_req_complete(req, status);
> > > >  }
> > > >
> > > > +void nvmet_execute_cross_ctrl_reset(struct nvmet_req *req)
> > > > +{
> > > > +       struct nvmet_ctrl *ictrl, *sctrl = req->sq->ctrl;
> > > > +       struct nvme_command *cmd = req->cmd;
> > > > +       struct nvmet_ccr *ccr, *new_ccr;
> > > > +       int ccr_active, ccr_total;
> > > > +       u16 cntlid, status = NVME_SC_SUCCESS;
> > > > +
> > > > +       if (!nvmet_check_transfer_len(req, 0))
> > > > +               return;
> > > > +
> > > > +       cntlid = le16_to_cpu(cmd->ccr.icid);
> > > > +       if (sctrl->cntlid == cntlid) {
> > > > +               req->error_loc =
> > > > +                       offsetof(struct nvme_cross_ctrl_reset_cmd, icid);
> > > > +               status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
> > > > +               goto out;
> > > > +       }
> > >
> > > cntlid has to be validated against the configured range of the controller
> > > ids (subsys->cntlid_min <= cntlid <= subsys->cntlid_max).
> > > That will allow CCR to work correctly on a distributed target.
> > >
> > 
> > Thanks for the review. nvmet_ctrl_find_get_ccr() below will verify
> > ictrl->dntlid == cntlid before proceeding with the reset. Is this not
> > enough?
> 
> No, I am talking about something completely different.
> On a distributed subsystem the controller id is allocated within each
> own range on its node. The controller on one node does not know about
> controllers's state on other nodes, the host also does not know where which
> controller, it just send CCR  on every live controller to get a positive
> response. So the controller should fail CCR for the out of ranged impacted
> controller id to make the host send other CCR to other controller which
> probably know(knew) the impacted controller. Otherwise the host will
> complete the outstanding IO too early.

Got it, thanks. I updated the check as suggested.

> 
> 
> > Adding this check here means if either cntlid_min or cntlid_max change
> > after ictrl has been created, CCR will fail saying the controller was not
> > found. Why do we want to CCR to fail in this case when ictrl might
> > actually be there?
> 
> Makes sense to forbid changing cntlid_min and cntlid_max for already discovered
> subsystem. It is a static configruation. Or is there a scenario when
> they may be changed?

Agreed, there is no reason to change cntlid range of a live subsystem.
That is said, I will not add code to forbid changing cntlid range part
of this series. Such change could come later on or even before this
series land.

