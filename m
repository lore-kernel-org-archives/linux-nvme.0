Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7299606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 22:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DqTHqs0D;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=TEyw2liN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F5ATQzb/4yDrTKdHDSdQYe+nTqK7S50wS/L1jMfm+dE=; b=DqTHqs0DMOokml/ccO9DqEcDNc
	eQJkrka9zfyhCjEenp+CC6NSucRWPrpYAz6ZDeo2LVBU4P/Fu26KC3H0jPpJmBom6inw2rGc/+HmO
	+i+Nc4zwekhiJO0g4+hV53/KOCBKl21nuk1wHMWgEb4hUBjU8fqnNXXn2xHNBDJnjBuw3TnPwy3f4
	ztLToJ3mHpOSM8EjTKWMs60+zsQIIF+9qZBhl5RgAMuloNe9qu6DOtRmVYR1pWJ494qwafhVIBZCf
	nLpY776p5svC1k3KpoJ1epGcesMDQS6V4paXsoWYVH0X796ld9nlVi21M7WKETycWwbXZKz7JMhbD
	whpsbAfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJRp-000000035c5-1qz7;
	Mon, 28 Dec 2026 22:44:09 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJRn-000000035bG-11e9
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 22:44:08 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-387486ad5abso10788809eec.0
        for <linux-nvme@lists.infradead.org>; Mon, 28 Dec 2026 14:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798497846; x=1799102646; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F5ATQzb/4yDrTKdHDSdQYe+nTqK7S50wS/L1jMfm+dE=;
        b=TEyw2liNmpf8M+ygnOuvKxFLPXzULP+tDRSJ6TMrgD+pD0+Sv0fLVGvKsHOC0H+/jU
         rPLyvKDrH79dlTFgdNQEnLxngmuiKL7O3aVok6xrQQ8IT36Hy73lQld6MquWE6rFlbTN
         UF7sM+DeZ0UmD+0nKP7eidZvN/VQ5srzsjWHCLqlNbH22SY0MwbgEhqbPKgwDI5dXImc
         3iU2xIwff5taekfzI0saC082lKZS7ZF5Rn4GqrjyUOe2euQIn9iQEG1+jHuR+dtc299P
         0Eb8wDMoZLVwyNnmzbsjw4YRoURHEk4h1EYpOfQGGTBf9L2nVTVUlbOy52a//nfKpDI4
         PZnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798497846; x=1799102646;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F5ATQzb/4yDrTKdHDSdQYe+nTqK7S50wS/L1jMfm+dE=;
        b=fGDVyV9jcD05bYoxO/M+O1hOWhraWz0yehO3kPsMB2Ld05n3/N6EMLhYfuUKmII/hN
         HPIlYUtZEJJ4d/czfuO8G62SwdeYHhzeW1KTEomqrhnjE5DhTAMdjPF46RBIkzCOA4sl
         z+FAKYFWcQ6Ai9MME4CptNgGsFcyfPYSa8Rs4RXZd1m8bCozS9REUsAYku5OKOyiZ+LR
         0BB0lWkt38fjwjloST0GFJajsgpXeMZCdnvjJZyw3tgaG7Z3+r+7TTKay27azLrA0dTo
         MiqU0QBYJdNjVT5JVpoGeNdmTMup7RlDjpqRHRjCE26CosnQgatdb6TcDFSYEyEc/xF8
         5o9w==
X-Gm-Message-State: AB4q+uHSU//arNFQbp5dj0aJOGddKkhYyhPqyfwBbGS8rtIDdh8u8WqQ
	SWbY2RaBpTxTjCcKJY4BK5tfBxImwg+N0yBoJJnyck+s4FlBfcO1Wm1mBmPaL5aN9kw=
X-Gm-Gg: AZFdTZeB+Pqm3r1qJAokXtMdvdMTzeL0UDqA8wp2XvcFTauqTwx0zFkiBkGF+gaTHIb
	M0oG/tPwkJQiYU+vlcssmJvwen6qa+rykAsE3aoUBSN59xRMp0abIbyGbcn0hNNkRlsJA3bngts
	IuJdz3HbrdjPXamfMar5t9z9ZkzQDguX6kl7JCz/PN5qLswAHzwZCH65vslegasn/Aya+HcqPJY
	dxwZ7se1gm5mYhB9te0AaCT4YxqFUI66spGeZOrNFRbcKHQA8QDykcYzrdypnV+L6sKy6Lw73gA
	bfo4BDHTdoIgg40/DcKDW3hwCoysygQuWlmU0zU73LD/9vLqveCOk/H91nMnM3iu5hftZaSyGX4
	bNwZzo+0w80zzsD2nM5VLXyRQR6GHG8Gxv06C3hyF2mwCH30c//41ZGSdPg5LMocFbNz9LKu+BE
	qvaXlJWyJa/eBGreIkol5iqE9z51f/lUeyLkotvrsUgTPlIgO3OAvYstKStUhctxkogQu7dZ6BJ
	5vzrJAyQtCbcSMbVdimkvPQnZ2bqQ3nszEJ340cMsPjxobe3UM+xl2nsqumaHF9bexTIuDLWtJr
	diHRmfo0JnS84M9B4LZIcbsykY8c60AZu+anJ3yaGLw5UBrKAQOvUjfbhH5nnqwLoplUka8=
X-Received: by 2002:a05:7300:5415:b0:38a:c0ac:7432 with SMTP id 5a478bee46e88-38b278338b7mr30048988eec.19.1798497845914;
        Mon, 28 Dec 2026 14:44:05 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm38474083eec.9.2026.12.28.14.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:44:05 -0800 (PST)
Date: Mon, 28 Dec 2026 14:44:04 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 06/17] nvme: Rapid Path Failure Recovery read
 controller identify fields
Message-ID: <20261228224404.GF1047190-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-7-mkhalfella@purestorage.com>
 <sashiko-outbox-286853@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286853@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_144407_284524_92E1D0F9 
X-CRM114-Status: GOOD (  21.34  )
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

On Thu 2026-12-24 04:20:47 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] nvme: unlocked ctrl->cirn and ctrl->ciu updates race with sysfs
>   reads
> --
> 
> commit 000ea4cd947050bb2bc2a8b1d48d0cc91f56a58e
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvme: Rapid Path Failure Recovery read controller identify fields
> 
> This commit reads the CIU, CIRN, and CCRL fields from the Identify
> Controller response into struct nvme_ctrl and exposes CIU and CIRN via
> sysfs.
> 
> > diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> > index 5296f9a118ce6..01f11d2ff1426 100644
> > --- a/drivers/nvme/host/core.c
> > +++ b/drivers/nvme/host/core.c
> > @@ -3738,6 +3738,10 @@ static int nvme_init_identify(struct nvme_ctrl *ctrl)
> >  	ctrl->crdt[1] = le16_to_cpu(id->crdt2);
> >  	ctrl->crdt[2] = le16_to_cpu(id->crdt3);
> >  
> > +	ctrl->ciu = id->ciu;
> > +	ctrl->cirn = le64_to_cpu(id->cirn);
> > +	ctrl->ccrl = id->ccrl;
> > +
> >  	ctrl->oacs = le16_to_cpu(id->oacs);
> >  	ctrl->oncs = le16_to_cpu(id->oncs);
> >  	ctrl->mtfa = le16_to_cpu(id->mtfa);
> 
> [ ... ]
> 
> > diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> > index 65850d38337a3..bf2ed0b82baf2 100644
> > --- a/drivers/nvme/host/sysfs.c
> > +++ b/drivers/nvme/host/sysfs.c
> > @@ -491,6 +491,26 @@ nvme_show_int_function(queue_count);
> >  nvme_show_int_function(sqsize);
> >  nvme_show_int_function(kato);
> >  
> > +static ssize_t nvme_sysfs_ciu_show(struct device *dev,
> > +				   struct device_attribute *attr,
> > +				   char *buf)
> > +{
> > +	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
> > +
> > +	return sysfs_emit(buf, "%02x\n", ctrl->ciu);
> > +}
> > +static DEVICE_ATTR(ciu, S_IRUSR, nvme_sysfs_ciu_show, NULL);
> > +
> > +static ssize_t nvme_sysfs_cirn_show(struct device *dev,
> > +				    struct device_attribute *attr,
> > +				    char *buf)
> > +{
> > +	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
> > +
> > +	return sysfs_emit(buf, "%016llx\n", ctrl->cirn);
> > +}
> > +static DEVICE_ATTR(cirn, S_IRUSR, nvme_sysfs_cirn_show, NULL);
> > +
> >  static ssize_t nvme_sysfs_delete(struct device *dev,
> >  				struct device_attribute *attr, const char *buf,
> >  				size_t count)
> 
> [Severity: Low]
> Can nvme_sysfs_cirn_show() and nvme_sysfs_ciu_show() race with
> nvme_init_identify() updating ctrl->cirn and ctrl->ciu?
> 
> nvme_init_identify() runs via nvme_init_ctrl_finish() after sysfs
> attributes are exposed on probe and again on every controller reset or
> reconnect (for example from nvme_reset_work()), where the controller
> receives new values.
> 
> Neither the writes nor the sysfs reads hold ctrl->lock or use atomic
> accessors.  On 32-bit kernels nvme_sysfs_cirn_show() can observe a torn
> 64-bit value combining halves from the old and new controller instances,
> and both fields have a KCSAN data race.
> 
> Protecting ctrl->cirn with ctrl->lock or atomic64_t (since READ_ONCE()
> and WRITE_ONCE() do not prevent 64-bit tearing on 32-bit architectures)
> and ctrl->ciu with ctrl->lock or READ_ONCE()/WRITE_ONCE() would avoid
> the race.

The kernel only uses ctrl->ciu and ctrl->cirn when sending a CCR for
an impacted controller, and in nvme_ccr_work(). Both happen while the
impacted controller is FENCING or FENCED, where the state machine does
not allow a reset, so nvme_init_identify() cannot update them
concurrently.

The sysfs attributes follow the existing ones. cntlid, queue_count,
sqsize and kato are also read without locking and are updated on every
reset or reconnect.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=6

