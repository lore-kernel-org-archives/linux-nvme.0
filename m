Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FF4606A684
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 19:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TedX3PS+;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=cppJQ5BC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gKVNOTHICaueO88hXQ+VPyL+6C+I+ZzoDjqDKnM97dc=; b=TedX3PS+vl1vVPn+wH1cKfsIe9
	FOFT0NFlrtXstddJ4eTftOOJWR8tY6wLAQwRQXpl+4qRAMIy9sZGI9W99gEE6kLNSXO1XXvA8tPtw
	pfdy4l2Y0GVC0/mGZJHbHzlD0bGthe/sBCKA2GF3S0Axhh/i9T+54/eqdXeKVlyXLqizGM56AodTM
	jxT3EHoNV8E6kpxQbCGj8h8D3y7yJTVHoGUbBJm84IH15u15GJQ9mIq0eGIqB6S4qR2mYAJZPjx3z
	pcpIHEr//Fvo/xVsmTCoWHVv2qd40sDL8tTnNvlXssfG9hpmUu6HIoeD8NqXffwHv31ezQY0TWX2y
	SM1xDzUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGRD-00000002m8y-1JFi;
	Mon, 28 Dec 2026 19:31:19 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGRA-00000002m8T-20Xo
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 19:31:18 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38d03109f4cso3120541eec.0
        for <linux-nvme@lists.infradead.org>; Mon, 28 Dec 2026 11:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798486275; x=1799091075; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gKVNOTHICaueO88hXQ+VPyL+6C+I+ZzoDjqDKnM97dc=;
        b=cppJQ5BC0yFJ2O0estACldO0AfEVvGMxk4b3DUZKCWjFqVmFOSnn2pgHNXzHHe78ZX
         Rt4XWVtIpe43VGvG4C+prvV5v1nlqBhg+UpnwMShNHZhae1yAx8ANN+9rSxG7ISQPxVB
         a7gDGPW7pPyucxXUT3Zw8sq4vq7j6aT04bSXMqR9eHUhT3AqwnvArmoVosVglJy4NqM9
         znRCjsqqDgHZa2FQ4hhc5ghH1LinX5FA7hLqmN4fSNx8OKs2brQfSj87PjlQqI74inu5
         SvfhQsHy456Af6f98EQPXpiuwgSQVdR2PkJSJho+QupflQJT4GnBZw0A/tTjUTXHTsz8
         zP8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486275; x=1799091075;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gKVNOTHICaueO88hXQ+VPyL+6C+I+ZzoDjqDKnM97dc=;
        b=ZzBZH3bQUwn/eE3qNKBQbgnHnZKM2YlALQGinXqBXc0mVwEyyh+M34g9eopupMMZx/
         u9f+CnM2ssKQj6Gi4eQyyy3ZFxcrDB1xFHoq8CFdsg/rzjibkU+EDnaFVUZOYam33iOx
         JaISy9Q3+rodFR4kBmAfaBazJuXashHaPH0aHCfQwn0s2isJy6QqAu6jKgrWi3TGRS3V
         Fsa5GqJKodwro6g2STyepXOx3OIvifvV30TuBJ8cFSKYAZ+UA/Wtt/l/B89m0vRWR+PK
         zQYRCG6EsLIFCNIqz8JqJmlVkSP7zk4rE7c4r/3Y0DHD/jKyUfMIh78MwUF2HDkHxdIg
         MNnA==
X-Gm-Message-State: AB4q+uFjEZNHoveGFw+SwqrupphR2KAO6FQI4w9lueDcPXcfg2PFs24J
	jz9BfT1knnvJa3OFB7cRvAU3mvlecyrA4D3BEbLkTZjsiW+T+bGLvmGkEPmj589v2xo=
X-Gm-Gg: AZFdTZewL7Yr9BWgBApEGS9yeejGUNvh0biA5GY5M+dgK2GbQZYu1iP8Sf1dIJ2qjDB
	HwtzJLzwtlGbBeytWWoLM7SrisHEjLdIsCtaPc/ZDNzruQi7z8eus7kapanF5GRNChIRXriinV+
	a5ryDQlnzVzGYp4F40paMAvD9Y8UIxoZIVnO4wKsNIKnOkNNhLHOpVqxgqYinHWD8f/EZjGmkaM
	rj233euc1bs56VqSbh646e8yFB+6IcLw/NFueTWfZ850nbG5WMWhkLnXfEE3DbscHooTVUHhIj+
	CRblqEbfpm6UYfbToX9rSM+uLo7eFVlhCpq9C3a5sFS0I0rcyg9BOwqm+0QAWYdI+Xtah7F8bA5
	4bvmRTX70YBwwM27CzsoRoD20VxWmMWdm2Le2pUEPLf1uzeve2QjqkRnp5HDdWedmixTI70VmZw
	X1vI9Lmcz7rmxiVE1brMUyX0F/YciJ8ONjQBrM/SMs5j5mRaegZGTdYMsOcsCZ2kQogC2Yg8uGu
	Eb+5oEs5m31IB+oxLmMF4xgLSwwGlpgisGsAqlOVt8TVR8rAa/wSUWu+DGz42dDDdbUn//cd+c/
	b63aMSf9G0Wz41U41t5gvNBGFuSEQ8iBuXBkumEYycrpTJjY6QfqcjLLjm6k+NqVSSnphKk=
X-Received: by 2002:a05:7300:2d06:b0:35d:4185:5395 with SMTP id 5a478bee46e88-38b182a1962mr34889980eec.16.1798486275156;
        Mon, 28 Dec 2026 11:31:15 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm109111335eec.24.2026.12.28.11.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:31:14 -0800 (PST)
Date: Mon, 28 Dec 2026 11:31:13 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 02/17] nvmet/debugfs: Export controller CIU and CIRN
 via debugfs
Message-ID: <20261228193113.GB1047190-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-3-mkhalfella@purestorage.com>
 <sashiko-outbox-286854@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286854@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_113116_585195_1905B968 
X-CRM114-Status: GOOD (  26.81  )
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

On Thu 2026-12-24 04:23:15 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] nvmet: passthru controllers expose non-zero CIU and CIRN in
>   debugfs
> - [Low] nvmet: unlocked debugfs reads of ctrl->ciu and ctrl->cirn race
>   with start
> - [Low] nvmet: unlocked reads of ctrl->ciu and ctrl->cirn in identify
>   ctrl
> --
> 
> commit ad463a8a8df52fd52bb67a9ed99de567017ef247
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvmet/debugfs: Export controller CIU and CIRN via debugfs
> 
> This commit adds read-only ciu and cirn files under each controller's
> debugfs directory to expose ctrl->ciu and ctrl->cirn.
> 
> > diff --git a/drivers/nvme/target/debugfs.c b/drivers/nvme/target/debugfs.c
> > index e85fe1d4c9f8d..221fa81e124fe 100644
> > --- a/drivers/nvme/target/debugfs.c
> > +++ b/drivers/nvme/target/debugfs.c
> > @@ -153,6 +153,24 @@ static int nvmet_ctrl_tls_concat_show(struct seq_file *m, void *p)
> >  NVMET_DEBUGFS_ATTR(nvmet_ctrl_tls_concat);
> >  #endif
> >  
> > +static int nvmet_ctrl_instance_ciu_show(struct seq_file *m, void *p)
> > +{
> > +	struct nvmet_ctrl *ctrl = m->private;
> > +
> > +	seq_printf(m, "%02x\n", ctrl->ciu);
> > +	return 0;
> > +}
> > +NVMET_DEBUGFS_ATTR(nvmet_ctrl_instance_ciu);
> > +
> > +static int nvmet_ctrl_instance_cirn_show(struct seq_file *m, void *p)
> > +{
> > +	struct nvmet_ctrl *ctrl = m->private;
> > +
> > +	seq_printf(m, "%016llx\n", ctrl->cirn);
> > +	return 0;
> > +}
> > +NVMET_DEBUGFS_ATTR(nvmet_ctrl_instance_cirn);
> 
> [Severity: Low]
> Can nvmet_ctrl_instance_ciu_show() and nvmet_ctrl_instance_cirn_show()
> race with nvmet_start_ctrl() updating ctrl->ciu and ctrl->cirn?
> 
> nvmet_alloc_ctrl() publishes the debugfs files before the host enables
> the controller.  When a CC.EN 0->1 transition runs nvmet_update_cc(),
> nvmet_start_ctrl() overwrites ctrl->ciu and 64-bit ctrl->cirn under
> ctrl->lock while the show callbacks read them unlocked:
> 
> CPU0                                CPU1
> nvmet_ctrl_instance_cirn_show()     nvmet_update_cc()
>                                       mutex_lock(&ctrl->lock)
>                                       nvmet_start_ctrl()
>                                         ctrl->ciu = ...
>   seq_printf(..., ctrl->cirn)           ctrl->cirn = get_random_u64() ? : 1
>     <-- data race / 64-bit tear       mutex_unlock(&ctrl->lock)
> 
> On 32-bit architectures, the unlocked 64-bit read of ctrl->cirn can tear
> and return a value matching neither instance, breaking CCR correlation
> and triggering KCSAN.  Holding ctrl->lock while reading ctrl->ciu and
> ctrl->cirn in both show handlers would avoid this race.

Right, but this is a debugging interface. Even if I update the code to
take ctrl->lock it is possible to get inconsistent values of ciu and
cirn.

> 
> [Severity: Low]
> Does nvmet_execute_identify_ctrl() from commit "nvmet: Rapid Path Failure
> Recovery set controller identify fields" have a similar unlocked read of
> ctrl->ciu and ctrl->cirn?
> 
> drivers/nvme/target/admin-cmd.c:nvmet_execute_identify_ctrl() {
>     ...
> 	if (!nvmet_is_disc_subsys(ctrl->subsys)) {
> 		id->ciu = ctrl->ciu;
> 		id->cirn = cpu_to_le64(ctrl->cirn);
> 		id->ccrl = NVMF_CCR_LIMIT;
> 	}
>     ...
> }
> 
> On transports that dispatch admin requests asynchronously (such as
> nvme-loop queuing each request onto unbound nvmet_wq), an in-flight
> Identify Controller command can run concurrently with a CC.EN 1->0->1
> transition in nvmet_update_cc() -> nvmet_start_ctrl():
> 
> CPU0                                CPU1
> nvmet_execute_identify_ctrl()       nvmet_update_cc()
>   id->ciu = ctrl->ciu                 mutex_lock(&ctrl->lock)
>                                       nvmet_start_ctrl()
>                                         ctrl->ciu = ...
>                                         ctrl->cirn = get_random_u64() ? : 1
>   id->cirn = cpu_to_le64(ctrl->cirn)  mutex_unlock(&ctrl->lock)
>     <-- mismatched (ciu, cirn)
> 
> This can return a (ciu, cirn) tuple mixing old and new instances (or a
> torn 64-bit cirn on 32-bit architectures), causing later CCR commands
> using that tuple to fail to match the target controller.  Acquiring
> ctrl->lock while reading ctrl->ciu and ctrl->cirn would prevent this.

Responed to this one in patch 1.

> 
> [ ... ]
> 
> > @@ -287,6 +305,10 @@ int nvmet_debugfs_ctrl_setup(struct nvmet_ctrl *ctrl)
> >  	debugfs_create_file("tls_key", S_IRUSR, ctrl->debugfs_dir, ctrl,
> >  			    &nvmet_ctrl_tls_key_fops);
> >  #endif
> > +	debugfs_create_file("ciu", S_IRUSR, ctrl->debugfs_dir, ctrl,
> > +			    &nvmet_ctrl_instance_ciu_fops);
> > +	debugfs_create_file("cirn", S_IRUSR, ctrl->debugfs_dir, ctrl,
> > +			    &nvmet_ctrl_instance_cirn_fops);
> >  	return 0;
> >  }
> 
> [Severity: Low]
> Should ciu and cirn be exposed with non-zero values for passthru
> controllers?
> 
> nvmet_alloc_ctrl() and nvmet_start_ctrl() populate non-zero ctrl->ciu
> and ctrl->cirn for any non-discovery subsystem, including passthru,
> while nvmet_passthru_override_id_ctrl() zeroes id->ciu, id->cirn, and
> id->ccrl in Identify Controller responses.
> 
> Reading ciu and cirn in debugfs for a passthru controller therefore
> returns non-zero values that contradict what the host receives, breaking
> host-to-target correlation.  Checking nvmet_is_passthru_subsys() before
> creating these files (or when showing them) would keep them consistent.
> 

Right, added nvmet_is_passthru_subsys() check to return 0 and make it
consistent with Identify Controller response.

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=2

