Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F8D606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 22:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DG1cpxmp;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=AyhRYNmu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K2sGoSgPiQ4QVIblzRQwvinNO1rKXgTPf85XdrfkGSA=; b=DG1cpxmpdOf5i9bbF7IMsyEiXT
	1bG965E1xupL3FM2CeE3MfbRmh1r0hKpcdPpzeV2NQVCJSMDNR5MObmPtzY7gx4y+4SSOTF5Fd0hx
	wq3XQSMEBWS8RzcSqsCinjozrgz8IdSmWdRk7Rz/j2t3Vq25IpS6VjCxwFYKVx4dMyTPmUViUPgen
	joRUx2pdEG7PvYSrVulEx1Tq51iBEkL2Vayyzv5JgXPlT1IfuoXaFiw9kHfVbKNNT+CbkhUTn6SvT
	ClQ3blO35nGcK/HkawSzxImwkOHA5ntPk4SZeV3jwwc/2gjz7kL9No92L/HKzc1DI01dcVKhKZx/I
	q+9FofCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJPS-000000035K4-0lDv;
	Mon, 28 Dec 2026 22:41:42 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJPO-000000035Jh-0e18
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 22:41:39 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-38aa699ce1cso9558715eec.1
        for <linux-nvme@lists.infradead.org>; Mon, 28 Dec 2026 14:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798497697; x=1799102497; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K2sGoSgPiQ4QVIblzRQwvinNO1rKXgTPf85XdrfkGSA=;
        b=AyhRYNmuqNeJqrfGQkI3xGPl4LAyn9IIaK8zImLiUxznudC6hy2IT+VIfb6RxXbZT3
         Xgq6mktZcawTDUjcrs9Yzfzdi9UWNknianLmCnDZehi3MiC+o02Q/XYoq5O/pRSt48Lt
         owDmmfKxTze6QgSmNdi4oVrD0TLxXm7iVc5NnHXGe+RcNb1gdmQMvbmpeuJoaQPxt53Y
         XZ+ywpyBoNYyAfQJ16v52CKpxLmKDOfBzn/pIImvIJ5CbljYvNse0etzCLbmErYJEDNl
         GwdY3JkPsb6+xOKw8OJwDcLzRqlvkwh4JCjJD6QgQ7w3o1RPjZuB6P+bVK1+2dlW/aZy
         S6Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798497697; x=1799102497;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=K2sGoSgPiQ4QVIblzRQwvinNO1rKXgTPf85XdrfkGSA=;
        b=xwJKJlR5+1QVQwNMkq/TgoDtUP1BzW+t7ZAcBOQTvRrhcjDAyK8K0BMOO1tfBFohrE
         FdukBNCtYkrAEIxMC5ulIrfbiKmSz4wFmESVSUFBx9FDEHl3LYtCG6wUt+Zq2518Xfel
         /q2SZzdiRWgLJCbRWnGYVrS9oGbvOntxTs841evHyrnHpvrwrLLRKlR/W6kkzrDOemxQ
         2tblzovIIk9vRfEsFse7WJsDIW6U1HQjLRQzwRFNERlsCied1gUkCx9qQt+NRurIqW0d
         bzGAdjmXGd5/+7P2/TDpJbhBLtVa7MwpIKXXL7MqkRVxK956C3wB82o4o/yJ/Dyx5rK4
         b1CQ==
X-Gm-Message-State: AB4q+uGumkR0qoQYVJxQOihwKK/5UIUoIY7v2vaP7Wtw6ZKj3XdVOuXt
	ES1OGvpE5mD5N4aHlsrIIm6x2axdxlS3bmwrPfnHN9ZPifagoHRfOfMxrxPEA5c7+54O+GuJnNi
	/eC89
X-Gm-Gg: AZFdTZejX85Kp41oy2tXl3XeCDUSzBbX9r2vmbEtLp51Nkm4y+/2PUuS9WQ28gvHPnR
	LZS+L5e9fg8ptwrWsaMKx0ml8VuvtPJMEwB97Y1T3m6tE8ntBe3Ws9LaymtUdpEnA6lbs7qWyIp
	TfwcMnQlZJSo489U0hQIa7LL+sqS2elyG0WkodNom/7JIxDcEcyPBrlRz5tvL7978IhC3recGM3
	3/GBGu7KYTS8Mk4UOww+0q3+jTYCgC1vqhglZNtVQUKkTTGv2Pv8lo/Gc1uouOyee5dLcpDDdNa
	0eTinRu1zDDK99EG24gBZTXiybu5BrqZ3D5DSzi6ZM0srXGgozCGiStoPhSZvztrPO41J9sszDT
	vDMT8OaQN8HWDc4tf3cvkiJHLlqxDnwFOq+VglL0BJjzKNR0R1qf5BtWVXiKIUXQ5D5C6d7zEeq
	oJZz4dBNBn7bkpM3tKjr1PpB9GiY9IwQAvuL1u7M3IhvbU59onnYI9CltyKeTCz9NrKrc+E8bUM
	DPoDblmo+sknB7VG/fyk2jstAy7KJ4XBtZHWI1kOVZlHVBZ6ni0ZV3a0fTXa+8dStil6y+ApDcp
	Cye/rcAJdI09F1txDyla6uTMq3dFZjWIAq7KcWMRLinA22HIWtUntkyWl1oRTfv9PNj/c08YBxs
	a+s1sGv6odmRDEQQI
X-Received: by 2002:a05:7300:72c3:b0:38a:b324:3aa8 with SMTP id 5a478bee46e88-38b27839c19mr29930966eec.11.1798497696254;
        Mon, 28 Dec 2026 14:41:36 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm66850911eec.0.2026.12.28.14.41.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:41:35 -0800 (PST)
Date: Mon, 28 Dec 2026 14:41:34 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 05/17] nvmet: Send an AEN on CCR completion
Message-ID: <20261228224134.GE1047190-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-6-mkhalfella@purestorage.com>
 <sashiko-outbox-286858@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286858@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_144138_219967_ACB52E94 
X-CRM114-Status: GOOD (  31.98  )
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

On Thu 2026-12-24 04:28:08 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] nvmet: unbounded ctrl->async_events growth via repeated CCR
>   completions
> - [Medium] nvmet: stuck CCR AEN mask bit on
>   nvmet_add_async_event_locked() OOM
> - [Low] nvmet: missing NVME_AER_NOTICE_CCR_COMPLETED in
>   nvmet_async_event tracepoint
> - [Low] nvmet: passthru controllers do not mask CCR AEN in oaes or AEN
>   features
> --
> 
> commit ce66398147e7dcc4cef135f7fff8d100573b6363
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvmet: Send an AEN on CCR completion
> 
> This commit splits nvmet_add_async_event() into a locked helper and queues a
> CCR completion AEN to source controllers when a targeted controller is torn
> down.  It also enables NVME_AEN_CFG_CCR_COMPLETE in NVMET_AEN_CFG_OPTIONAL
> and clears the CCR AEN mask bit when the CCR log page is read.
> 
> > diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
> > index b18a49a962b45..1917e93d1726a 100644
> > --- a/drivers/nvme/target/admin-cmd.c
> > +++ b/drivers/nvme/target/admin-cmd.c
> > @@ -654,6 +654,7 @@ static void nvmet_execute_get_log_page_ccr(struct nvmet_req *req)
> >  	/* Cleanup completed CCRs if requested */
> >  	if (req->cmd->get_log_page.lsp & 0x1)
> >  		nvmet_ctrl_cleanup_ccrs(ctrl, false);
> > +	nvmet_clear_aen_bit(req, NVME_AEN_BIT_CCR_COMPLETE);
> >  	mutex_unlock(&ctrl->lock);
> 
> [Severity: High]
> Can repeated CCR completions cause unbounded growth of ctrl->async_events?
> 
> If a remote host connects a source controller without submitting any
> Asynchronous Event Request commands, each CCR completion allocates a
> struct nvmet_async_event in nvmet_add_async_event_locked() and leaves it
> queued on ctrl->async_events.  Issuing Get Log Page for NVME_LOG_CCR with
> lsp bit 0 set and RAE=0 cleans up completed CCRs and clears
> NVME_AEN_BIT_CCR_COMPLETE in ctrl->aen_masked without removing or
> deduplicating the already-queued CCR AEN.
> 
> Repeating controller connect, CCR, and Get Log Page cycles lets a remote
> NVMe-oF peer accumulate an unbounded number of struct nvmet_async_event
> allocations on ctrl->async_events for the lifetime of the source controller,
> eventually exhausting target memory.

A CCR completion AEN is only queued when an impacted controller is
freed, and NVME_AEN_BIT_CCR_COMPLETE suppresses further ones until the
host reads the CCR log page with RAE=0. Each additional queued AEN
therefore costs the host a connect of a new controller, a CCR that
tears it down, and a Get Log Page. That is far more work for the host
than the small event it leaves behind on the target, and the events
are freed when the source controller goes away.

> 
> > diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
> > index dff94e625597e..b313009182bb1 100644
> > --- a/drivers/nvme/target/core.c
> > +++ b/drivers/nvme/target/core.c
> 
> [ ... ]
> 
> > @@ -2034,6 +2042,18 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
> >  }
> >  EXPORT_SYMBOL_GPL(nvmet_alloc_ctrl);
> >  
> > +static void nvmet_ctrl_notify_ccr(struct nvmet_ctrl *ctrl)
> > +{
> > +	lockdep_assert_held(&ctrl->lock);
> > +
> > +	if (nvmet_aen_bit_disabled(ctrl, NVME_AEN_BIT_CCR_COMPLETE))
> > +		return;
> > +
> > +	nvmet_add_async_event_locked(ctrl, NVME_AER_NOTICE,
> > +				     NVME_AER_NOTICE_CCR_COMPLETED,
> > +				     NVME_LOG_CCR);
> > +}
> 
> [Severity: Medium]
> Does this leave NVME_AEN_BIT_CCR_COMPLETE stuck in ctrl->aen_masked if
> nvmet_add_async_event_locked() fails to allocate?
> 
> nvmet_aen_bit_disabled() sets NVME_AEN_BIT_CCR_COMPLETE in ctrl->aen_masked
> via test_and_set_bit() before nvmet_add_async_event_locked() runs.  If
> kmalloc_obj(*aen) fails, nvmet_add_async_event_locked() silently returns
> void, so no AEN is delivered and all future CCR completion AENs on that
> controller are suppressed until the host independently reads NVME_LOG_CCR
> with RAE=0.

This is the same as the namespace attribute and ANA change AENs.
nvmet_ns_changed() and nvmet_send_ana_event() also set the mask bit
with nvmet_aen_bit_disabled() before nvmet_add_async_event(), which
does not report an allocation failure. If nvmet should unmask the event
on allocation failure, that should be done for all AEN types.

> 
> [ ... ]
> 
> > diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
> > index 46e88811e0d57..108bf65860c81 100644
> > --- a/drivers/nvme/target/nvmet.h
> > +++ b/drivers/nvme/target/nvmet.h
> > @@ -45,7 +45,8 @@
> >   * Supported optional AENs:
> >   */
> >  #define NVMET_AEN_CFG_OPTIONAL \
> > -	(NVME_AEN_CFG_NS_ATTR | NVME_AEN_CFG_ANA_CHANGE)
> > +	(NVME_AEN_CFG_NS_ATTR | NVME_AEN_CFG_ANA_CHANGE | \
> > +	 NVME_AEN_CFG_CCR_COMPLETE)
> 
> [Severity: Low]
> Should passthru controllers mask NVME_AEN_CFG_CCR_COMPLETE in AEN features
> and id->oaes?
> 
> Passthru controllers do not support CCR: nvmet_passthru_override_id_ctrl()
> zeroes id->cirn, id->ciu, and id->ccrl, and nvmet_parse_passthru_admin_cmd()
> rejects nvme_admin_cross_ctrl_reset.  Because nvmet_alloc_ctrl() initializes
> ctrl->aen_enabled from NVMET_AEN_CFG_OPTIONAL and passthru handles
> NVME_FEAT_ASYNC_EVENT Get/Set Features locally via NVMET_AEN_CFG_ALL,
> passthru controllers now report NVME_AEN_CFG_CCR_COMPLETE enabled by default
> and accept setting it.
> 
> nvmet_passthru_override_id_ctrl() also does not clear
> NVME_AEN_CFG_CCR_COMPLETE from id->oaes when the underlying controller
> supports CCR, exposing contradictory capability reporting to hosts.

Agreed, I will clear NVME_AEN_CFG_CCR_COMPLETE in
nvmet_passthru_override_id_ctrl(), like CIU, CIRN, and CCRL.

> 
> > diff --git a/include/linux/nvme.h b/include/linux/nvme.h
> > index 898d7464e8538..d1736668c5f4f 100644
> > --- a/include/linux/nvme.h
> > +++ b/include/linux/nvme.h
> > @@ -873,12 +873,14 @@ enum {
> >  	NVME_AER_NOTICE_FW_ACT_STARTING = 0x01,
> >  	NVME_AER_NOTICE_ANA		= 0x03,
> >  	NVME_AER_NOTICE_DISC_CHANGED	= 0xf0,
> > +	NVME_AER_NOTICE_CCR_COMPLETED	= 0xf4,
> >  };
> 
> [Severity: Low]
> Should aer_name(NVME_AER_NOTICE_CCR_COMPLETED) also be added to
> TRACE_EVENT(nvmet_async_event) in drivers/nvme/target/trace.h?
> 
> nvmet_async_events_process() logs delivered AENs through
> trace_nvmet_async_event(), where __print_symbolic() maps every other
> NVME_AER_NOTICE_* value; without this entry it prints the raw 0xf4 hex value
> instead.

Good point. I will add NVME_AER_NOTICE_CCR_COMPLETED to the tracepoint.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=5

