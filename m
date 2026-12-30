Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C97E4606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 22:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zWlma0Q1;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=YJ6r0W05
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+kOdPHOm8T7MxQpUzznrcGlsXT3pbihvGwZYb3dB44E=; b=zWlma0Q1gDiF1h5t/RSDEX8Csc
	DugpDw1iog6nsuEFC8QgJ9mPMdmms0gQns/o2FaAnWKVQ7kQIhxTCEJBQ4lSgGrjYx/N67AyChKBx
	x883wjbas9m5DoMaeBq9pnNQXmdZJ4onciG81zo80uVV71E9EjoSBIth7nqiq2ULLHMuGFxB3qreX
	YLboF6HwOBOP/+hHbuh8XncWwkcgK+0JzT4JdU+DnTUw61dyAV/ILHPvY8V/S81EiNDdYDckVuSZk
	PkYcRESf8NugjKpriMqCTzKCZfdMEyDR6P3fpiI1jV/C6n/xi5lwFTeqmbIodzTKtDOtOzr+l0j7U
	x4CiaX3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2AQ-00000006UBo-2CZW;
	Wed, 30 Dec 2026 22:29:10 +0000
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2AN-00000006UBJ-4Af1
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 22:29:09 +0000
Received: by mail-dl1-x1230.google.com with SMTP id a92af1059eb24-1b546061d58so2616553c88.1
        for <linux-nvme@lists.infradead.org>; Wed, 30 Dec 2026 14:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798669747; x=1799274547; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+kOdPHOm8T7MxQpUzznrcGlsXT3pbihvGwZYb3dB44E=;
        b=YJ6r0W05m48NBjekzF8H0B7DGOCHqmR0CIdIZVAU4SQOo7mmcQ5b98UyZMinbrP/1W
         vCdeTA0aa02e74LR18GbFuP+pODh93Ob8U8Z2/ySJo3xLXK5pNgfclb6u+6KSEH+V7lY
         EqSaCej2h+Okh6r5o7NCuMgBTikaJhx3PXZ3VWmCmwWqLJJBSeI+qBVnWfgo7+VZL8pU
         J3nffizbrG6yw38YzIBPP7hYF130xRgVulHhxYdRwcmgYVVtykbi9ggI9+NeO2B1Yelo
         RMGNk6d/9GqMFAnvFF7umjEcqtXlErGKMx67Xpht5olVdKEeE3o2tj3zKTJGZdRb+aJ1
         dgjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669747; x=1799274547;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+kOdPHOm8T7MxQpUzznrcGlsXT3pbihvGwZYb3dB44E=;
        b=PY1RthQvbrSDIp08daL+r30/KI6te2N2OV+Sqg8F6vo+PPheBFaaij91kqRJTbnx6f
         TTWr5eMU7gtbAe6iMMMJ9Er6EkJFFr8zjk/YBD9hppOii2XWA+JPV4b0lnUaOxk0wubh
         WmQT1h7pcgsZTsY3xdJSsg48AhjXKP0t9kD5ByG6PYjGcgkamkFl+lsPGyF05jOHHvrq
         L96lBVBl7D3i1dhmKdRdSjS3bYMrwXFr8wAno/bCc7wdcB5ZznUrRB/+uO1DNwCFxiHz
         Fnt9SCEuMEzu45KRoGGaqucD24PoU96lrDiqf9rDODqBVzLYOxHm7+v/sy+V4BkjJnW8
         1Vlw==
X-Gm-Message-State: AB4q+uEp7PrM1WxAqCQybjp52cz61HlpnMzmHgI+VbvVLd26ii6dlFlU
	bu0OctriazxtLCvFvYQekOGZ4cI+FVm15QIAAoZaDhzqpdMUp2P6j910C5YPyN6Qs28AHIBa36p
	gKzOA
X-Gm-Gg: AZFdTZffVSq+hqMx6MuG960ktu5Izy4L+RrsFuTcmgKhm6yZxaV3j1SxqtKvDFZGLpd
	cEUjGYUKD/4YptKz5nefqyVeJ8YJ4fkFXUpb6o9hKWP0Qm7nSfUZ2qbFTffMeR60s+SzDo+IEV+
	pgGrotXPfgIqQbJYekwg1DcC2z0Dk4Mj6TfcfiUHoJfTGfyC80dDJ/dc4DfiJ1K+F3/RslI4qiY
	wRtdAnVpxnsF972wcGlTJhAdwWGIVbZ2gLeAjLlUglNjDYBMaPq1AXmjWxC7Qf1/22xBZ7nRL5i
	FIt4ASxwWTmjTGP4KIhl1dXAnp6BOLJxroKgNvbrxXY6DaFGprllBEpKOSQl14IAmKn+bDS/zC5
	B52FJ489+2YM2ED1POn+aLYIWk56k5bkbdKz28DH/dknyn/aoTCnR239c7Iq8w2AjOqNm+cIYWF
	vbX0PQ4tWNrZSjPZY2Kh85OlZx4NNk58hGf8Csr/C6kx6O8xR4/4L5rJXesp//6B4bsJFMrbMCg
	WZmoEpfkhHq+Y0/FrSiB6bOxkwHqu3WxxMwGmbR8x4ne8aRUxVHwBk9tTwpfQgws5V9Z2NsXtFM
	BIilCUyBLFJNowDx8dZLVXa7Vrg7AJmIQcnb5jBE2uXUw4AxNg/YxO6kkMbkyJaAZ2o/h/I=
X-Received: by 2002:a05:693c:41dc:10b0:38c:6400:f717 with SMTP id 5a478bee46e88-38c6400f907mr26642068eec.6.1798669746771;
        Wed, 30 Dec 2026 14:29:06 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm50682353eec.6.2026.12.30.14.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:29:06 -0800 (PST)
Date: Wed, 30 Dec 2026 14:29:05 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 16/17] nvmet: Add support for CQT to nvme target
Message-ID: <20261230222905.GM1108563-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-17-mkhalfella@purestorage.com>
 <sashiko-outbox-286867@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286867@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_142908_040123_7A113C6C 
X-CRM114-Status: GOOD (  32.34  )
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

On Thu 2026-12-24 04:36:35 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [High] nvmet: NULL dereference of delete_ctrl() in
>   nvmet_subsys_attr_cqt_store()
> - [Medium] nvmet: sscanf() in nvmet_subsys_attr_cqt_store() wraps u16
>   and allows garbage
> - [Medium] nvmet: race between nvmet_alloc_ctrl() and
>   nvmet_install_queue() misses cqt
> - [Low] nvmet: data race on subsys->cqt in nvmet_subsys_attr_cqt_show()
> - [Low] nvmet: nvmet_subsys_attr_cqt_store() duplicates
>   nvmet_subsys_del_ctrls()
> - [Low] nvmet: missing configfs ABI documentation for attr_cqt
> - [Low] nvmet: sparse endianness mismatch in
>   nvmet_passthru_override_id_ctrl()
> --
> 
> commit f512deeea60247fbafed0ec025dcd2f10fd431e4
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvmet: Add support for CQT to nvme target
> 
> This commit adds Command Quiesce Time (CQT) support to the NVMe target by
> exposing a subsystem configfs attribute attr_cqt, copying it into new
> controllers for Identify Controller responses, and disconnecting existing
> controllers when attr_cqt changes.
> 
> > diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
> > index c60d6c8949d27..8a601858b3ab9 100644
> > --- a/drivers/nvme/target/configfs.c
> > +++ b/drivers/nvme/target/configfs.c
> > @@ -1817,6 +1817,41 @@ static ssize_t nvmet_subsys_attr_pi_enable_store(struct config_item *item,
> >  CONFIGFS_ATTR(nvmet_subsys_, attr_pi_enable);
> >  #endif
> >  
> > +static ssize_t nvmet_subsys_attr_cqt_show(struct config_item *item,
> > +					  char *page)
> > +{
> > +	return snprintf(page, PAGE_SIZE, "%u\n", to_subsys(item)->cqt);
> > +}
> 
> [Severity: Low]
> Can this plain read of subsys->cqt race with the plain store in
> nvmet_subsys_attr_cqt_store()?  Configfs allows concurrent reads and
> writes on separate open descriptors, so this triggers a KCSAN data race
> without READ_ONCE()/WRITE_ONCE() or locking.

This is not a real issue. cqt is a u16, so the read returns either the old or
the new value. Other attributes like attr_qid_max are read the same way. I
will leave this as is.

> 
> > +static ssize_t nvmet_subsys_attr_cqt_store(struct config_item *item,
> > +					   const char *page, size_t cnt)
> > +{
> > +	struct nvmet_subsys *subsys = to_subsys(item);
> > +	struct nvmet_ctrl *ctrl;
> > +	u16 cqt;
> > +
> > +	if (nvmet_is_disc_subsys(subsys))
> > +		return -EINVAL;
> > +
> > +	if (sscanf(page, "%hu\n", &cqt) != 1)
> > +		return -EINVAL;
> 
> [Severity: Medium]
> Can sscanf() with "%hu\n" silently wrap values above U16_MAX and ignore
> trailing characters?  Writing 65536 becomes 0 (disabling CQT), and inputs
> like "100ms" are accepted as 100.  Using kstrtou16(), as in
> nvmet_subsys_attr_vendor_id_store(), validates both range and syntax.
> 
> > +	down_write(&nvmet_config_sem);
> > +	mutex_lock(&subsys->lock);
> > +	if (subsys->cqt == cqt)
> > +		goto out;
> > +
> > +	subsys->cqt = cqt;
> > +	/* Force reconnect */
> > +	list_for_each_entry(ctrl, &subsys->ctrls, subsys_entry)
> > +		ctrl->ops->delete_ctrl(ctrl);
> > +out:
> > +	mutex_unlock(&subsys->lock);
> > +	up_write(&nvmet_config_sem);
> > +	return cnt;
> > +}

Right. nvmet_subsys_attr_cqt_store() now uses kstrtou16(), so values above
65535 and trailing characters are rejected.

> 
> [Severity: High]
> Can ctrl->ops->delete_ctrl(ctrl) trigger a NULL pointer dereference when a
> PCI EPF controller is attached to the subsystem?
> 
> nvmet_pci_epf_fabrics_ops in drivers/nvme/target/pci-epf.c does not set
> .delete_ctrl, yet nvmet_pci_epf_create_ctrl() adds the controller to
> subsys->ctrls via nvmet_alloc_ctrl().
> 
> Merely skipping a NULL delete_ctrl would also leave attached PCI EPF
> controllers reporting a stale ctrl->cqt, since ctrl->cqt is only copied in
> nvmet_alloc_ctrl().

Right, but this is not specific to attr_cqt. nvmet_pci_epf_fabrics_ops does
not set ->delete_ctrl, so writing attr_qid_max or attr_tbkas has the same
problem today. This should be fixed in pci-epf by adding ->delete_ctrl, in a
separate patch.

> 
> [Severity: Medium]
> Can a concurrent Admin Connect miss the delete_ctrl() disconnect and keep a
> stale ctrl->cqt?
> 
> CPU0                                CPU1
> nvmet_execute_admin_connect()
>   nvmet_alloc_ctrl()
>     ctrl->cqt = subsys->cqt
>     list_add_tail(&ctrl->subsys_entry, ...)
>     mutex_unlock(&subsys->lock)
>     up_read(&nvmet_config_sem)
>                                     nvmet_subsys_attr_cqt_store()
>                                       subsys->cqt = cqt
>                                       ctrl->ops->delete_ctrl(ctrl)
>                                         queue->nvme_sq.ctrl == ctrl (false)
>   nvmet_install_queue()
>     cmpxchg(&req->sq->ctrl, NULL, ctrl)  <-- survives with stale ctrl->cqt
> 
> Because nvmet_alloc_ctrl() drops subsys->lock and nvmet_config_sem before
> nvmet_install_queue() sets req->sq->ctrl, transport delete_ctrl() callbacks
> (such as nvmet_tcp_delete_ctrl()) do not find the in-flight controller.
> The controller then finishes connecting and reports the old CQT value.

Right, the window is there, but it is small and attr_qid_max and attr_tbkas
have the same one. The controller reports the old CQT until it reconnects. I
will leave this as is.

> 
> [Severity: Low]
> Could this reuse nvmet_subsys_del_ctrls(subsys) instead of open-coding the
> subsys->ctrls loop?  nvmet_config_sem is already held for write here, which
> excludes nvmet_alloc_ctrl(), so calling nvmet_subsys_del_ctrls() avoids
> duplicating the controller teardown loop.

Right. nvmet_subsys_attr_cqt_store() now uses nvmet_subsys_del_ctrls().

> 
> [ ... ]
> 
> > @@ -1859,6 +1894,7 @@ static struct configfs_attribute *nvmet_subsys_attrs[] = {
> >  	&nvmet_subsys_attr_attr_vendor_id,
> >  	&nvmet_subsys_attr_attr_subsys_vendor_id,
> >  	&nvmet_subsys_attr_attr_model,
> > +	&nvmet_subsys_attr_attr_cqt,
> >  	&nvmet_subsys_attr_attr_qid_max,
> >  	&nvmet_subsys_attr_attr_ieee_oui,
> >  	&nvmet_subsys_attr_attr_firmware,
> 
> [Severity: Low]
> Should /config/nvmet/subsystems/NAME/attr_cqt be documented in
> Documentation/ABI/stable/configfs-nvmet alongside the other subsystem
> attributes (including its millisecond units, default value, and controller
> disconnect behavior)?

Right. attr_cqt is now documented in Documentation/ABI/stable/configfs-nvmet.

> 
> [ ... ]
> 
> > diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
> > index 9f5d0e7284122..cfc5a4fc6ac60 100644
> > --- a/drivers/nvme/target/passthru.c
> > +++ b/drivers/nvme/target/passthru.c
> > @@ -106,7 +106,7 @@ static u16 nvmet_passthru_override_id_ctrl(struct nvmet_req *req)
> >  		goto out_free;
> >  
> >  	id->cntlid = cpu_to_le16(ctrl->cntlid);
> > -	id->cirn = id->ciu = id->ccrl = 0;
> > +	id->cirn = id->ciu = id->ccrl = id->cqt = 0;
> >  	id->ver = cpu_to_le32(ctrl->subsys->ver);
> 
> [Severity: Low]
> Does chaining this assignment across __le16 (cqt), __u8 (ccrl, ciu), and
> __le64 (cirn) trigger sparse type mismatch warnings under make C=1?
> Evaluating (id->cqt = 0) yields restricted __le16, which is then assigned
> to __u8 id->ccrl; zeroing each field separately avoids the sparse warnings.

Right. Each field is now set to 0 on its own line.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=16

