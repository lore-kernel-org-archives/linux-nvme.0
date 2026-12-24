Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D36C606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0uITCvtu;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=LTk/Lzzd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nx0gEjLDtYo88mJE0V14g7RUHpiQOKJgqYha84Ko4Kc=; b=0uITCvtuAnwQLaKrzKoxqKnMin
	sxtFDzltOONilBbhI4Sbm5dVjsMb8+JD9lm0tzRXz+7ZmgD+BO21nDZcIV5J9H1mWm/u5VllckrM5
	za+JvoQKf4lOhbfBaM7lIkEQQ8xL49LzqhUM8XLtj+OStCXcRxV+4qnIkcOxhIQ9lCtB20G991zB4
	xmP8Nc7UiXhbOuPTkTTQ2IH/6qdPI2Z1SDZ4fOnpXEbzHbXcDZ6k+3v5pYFlIakQEqdXsr7jOYf+v
	8jOcxyjfX467bsnx5kelnheydVmI67BvMZIMTruakl8X5F9EBTvKSkVNeE8PmVpW2pe7qMrYtmI/4
	zaLfd1FA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaAP-0000000EPI6-44oh;
	Thu, 24 Dec 2026 04:11:01 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaAL-0000000EPHi-46Xg
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:10:59 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-38a2a394335so3436514eec.1
        for <linux-nvme@lists.infradead.org>; Wed, 23 Dec 2026 20:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085457; x=1798690257; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nx0gEjLDtYo88mJE0V14g7RUHpiQOKJgqYha84Ko4Kc=;
        b=LTk/Lzzdpjylq++g6yc7nGbpt8Psy9RrdyBFthv5frzHZjZ0R1liV3twES4cO7sR/8
         e/1Lx93pICMJrCcDhJiXPwnMyJ5XgT1jl303QlXAS/4jbTIkqOckozeIASXd6vlwPnwE
         AQtubejDPbU20qVotSxJcl1pnkQmZg6EltJygOeUIxt02owUCcpUWkitIGLq4pHV+PsX
         GZtINTPj34j4RpLn7BJI0uBVji1iJKt6kYDcN7R9/94mdILhfbYNFiy+SUSEjg7MLueE
         7oGOQib4e/y6oS1i329Fwc88skBzmptfOzRo5C/VQci8xiYmS5SUlmuDbUHxOnPOIE4P
         as9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085457; x=1798690257;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nx0gEjLDtYo88mJE0V14g7RUHpiQOKJgqYha84Ko4Kc=;
        b=B1HZyTKMblnQlqBmt46noFJ5nY13ONnWuZtpkDHdD3yskfvj3n4SeiPtWY3o6Yr6JJ
         4glYaPfxTtojzLdmNrCoSEMWrAIHECNG5vsSrC0BZGwxLXY3aqfHnfeHWrJ/1MXVD7fi
         yjriII+Z5uTDkFyeLEqETMe4unJDnbYCFV2iCmiqyqplWY+Ny1UUB0CSFaZHEMaD9Tcc
         P092x2hH5pNiURAeG6NEfuogQzqBQBgCDqtfZD2unlfZXgx0JqHE0DxnXXQw78nBM/E5
         9oqbbqxSQXFlObwC5E+eY/JgUtt4VqxceaP6tFUg0DXr/7pPM6RdwpmafAGuMp5Q+rJi
         780w==
X-Forwarded-Encrypted: i=1; AL+hErGGg8hnaoICSkkN5Nks8eU4PsGv+ALPgpEPErkax830lkOuO4GIgFNT7qJ8IMRlJhD8C0jJ3P65jgLb@lists.infradead.org
X-Gm-Message-State: AB4q+uHI8taP23UGThRjX+xofp1U5tnANze7F0r5SfzrxEL3npDlMpW9
	2xO3wRTFUvcNLk/nMInbnmnT+lpQG39MxbNuz8KZdWDcPaHOzSQiaRqOAW6RaK5GT1w=
X-Gm-Gg: AZFdTZfUJkMMKNBIoov+/9BYoo9u9KPj5FE1YUmywdYXWgnSTdaPU9P62VY+DSEGqwG
	lBDFzr39TFWmbQoyzntHHyrx9LD+8F+IHe9Rrd9eS45RIu5tn8t97b6zyMZ9z+mgeV9C/FrtIp6
	xKdNfpF/nEqJYgJa1db2LHEYyNgueaUjMpXahCntCTcSOwT/bhYI7mTk1rIB8SbdkqaAh03kOfw
	bAOhb+LsZCyP7/7LbmeINOgzssiKzZdTVtO+/kZhtONkUADkZ56qVeCpWCbvCaptO/NCf2qlRRn
	qNlwp9v+yWppiIJ4vETm/CGuYvYpVhiAHN0dBl5G52CvS0P5C4fnF9c7in8XJBeAj3oFY7n5KbG
	z3eER+nlYdE6zThqGXuV5Bx9lwZSiF/cR+JgFKSsakbizByLFlM+Isux/T7XOjFMIRwuH23wtVt
	49KinNvJymyTuubO01fhji95r0POkElMC2qZqdXapyfwvfgs5jSUdHw252Vyoz9Klz7ykQiJa+U
	uDekfkXN9iWkv06aAPOvFQqij2tKaQwbaVDPtINp9wd+9mqgI/U3b7Wg/b8+o+TebILY1uXD2/l
	f5XklhENTXcmNrd243U9dP8eZ+weG3HPFmftIiKnkl7VkuNjzac5YYaoZYp3JHZKsjLJDXUHR1+
	AxQ==
X-Received: by 2002:a05:7301:4195:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38b148089bdmr12262060eec.3.1798085456362;
        Wed, 23 Dec 2026 20:10:56 -0800 (PST)
Received: from medusa.lab.kspace.sh ([2607:fb92:581:19cd::b968])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm12525144eec.23.2026.12.23.20.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:10:55 -0800 (PST)
Date: Wed, 23 Dec 2026 20:10:54 -0800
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
Subject: Re: [PATCH v7 17/17] nvme: Add support for CQT to nvme host
Message-ID: <20261224041054.GA2956380-mkhalfella@purestorage.com>
References: <20261114030454.2836543-1-mkhalfella@purestorage.com>
 <20261114030454.2836543-18-mkhalfella@purestorage.com>
 <780c512e-52c0-48d5-9fa3-bd39edf440f1@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <780c512e-52c0-48d5-9fa3-bd39edf440f1@suse.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_201058_219621_D26809D6 
X-CRM114-Status: GOOD (  22.67  )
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

On Mon 2026-11-16 08:55:59 +0100, Hannes Reinecke wrote:
> On 11/14/26 4:04 AM, Mohamed Khalfella wrote:
> > TP4129 KATO Corrections and Clarifications defined CQT (Command Quiesce
> > Time) which is used along with KATO (Keep Alive Timeout) to set an upper
> > limit for attempting Cross-Controller Recovery. Add ctrl->cqt, read its
> > value from controller identify response, expose it via sysfs, and have
> > nvme_fence_timeout_ms() account for it.
> > 
> > Use CQT to drive time-based recovery in fc, rdma, and tcp transports.
> > Add a fenced_work delayed work to each transport controller. If CCR
> > fails, fencing_work switches to error recovery immediately if CQT is not
> > supported. Otherwise it schedules fenced_work after the remaining fence
> > timeout, which also switches to error recovery when scheduled.
> > 
> > Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
> > ---
> >   Documentation/ABI/stable/sysfs-nvme | 10 +++++++++
> >   drivers/nvme/host/core.c            |  1 +
> >   drivers/nvme/host/fc.c              | 33 +++++++++++++++++++++++++++--
> >   drivers/nvme/host/nvme.h            |  5 +++--
> >   drivers/nvme/host/rdma.c            | 32 ++++++++++++++++++++++++++--
> >   drivers/nvme/host/sysfs.c           |  2 ++
> >   drivers/nvme/host/tcp.c             | 32 ++++++++++++++++++++++++++--
> >   7 files changed, 107 insertions(+), 8 deletions(-)
> > 
> 
> Might be an idea to make the 'cqt' sysfs attribute R/W; this would
> allow to restore the original behaviour and/or tweak systems which
> do not expose the CQT value.

Thanks, that makes sense. Writing 0 would skip time-based recovery and
give back the old behavior, and a non-zero value would enable it for
targets that do not report CQT.

One detail to sort out is that ctrl->cqt is read from Identify
Controller on every (re)connect, so a value written to sysfs would be
overwritten after the next reset. The override needs to be kept
separately and applied on top of the reported value. I'd rather do that
as a follow-up on top of this series than add it to v8.

> Otherwise:
> 
> Reviewed-by: Hannes Reinecke <hare@kernel.org>

Thanks, added in v8.

> 
> Cheers,
> 
> Hannes
> -- 
> Dr. Hannes Reinecke                  Kernel Storage Architect
> hare@suse.de                                +49 911 74053 688
> SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
> HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

