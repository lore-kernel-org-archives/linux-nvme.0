Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F95B606A682
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 19:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o9XibDqk;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=bFc3/zjq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OmS+supGx8BgON31InfRxlSFw+DCMcoOhcI8TgM/IFM=; b=o9XibDqkzAcoPDqLpNVLcX5n5k
	SbxpgLIaOCc47ERKVWf1Hn2ErqiaUX1I1o9/uEZuBJvTsgA0u443CuXZVnUjTwbBPrc28aIh33Pba
	uJR8zL7xF0KpgUtSIxsiSRlbdm1dxUI/B7gpO78k+Nje0MzuBLBgnBqYpXvJM/zhpqaTCfz2IL957
	ON6mA5k6H5rbDsokFugDRmPOb2yVVA1+IiGW8xzrKW/2CBp3doCL2UlndaDGUnBYU9oaQ/K5rMj8V
	HnxGHGS+ypkhVDj3JOyc5c8GWVxn/RRp+3bxYVNx8THtdzinKQqNWvlN2CzrrprQWnoOF8xXS6jkE
	l58+gZpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiG50-00000002kq1-27Iy;
	Mon, 28 Dec 2026 19:08:22 +0000
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiG4w-00000002kph-1cfn
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 19:08:20 +0000
Received: by mail-dl1-x122b.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so8076598c88.1
        for <linux-nvme@lists.infradead.org>; Mon, 28 Dec 2026 11:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798484897; x=1799089697; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OmS+supGx8BgON31InfRxlSFw+DCMcoOhcI8TgM/IFM=;
        b=bFc3/zjqvhaKS8cb+AJbGKnv0BN92DgjF1KOSQxjvFNPYpKZOqZh/mQBDivGpD0lFH
         tJDHxYCecB8kMrSsuNx38xm4KJ8fOsfL6a812R+Ca3h4NdmVbeppJ+5OoJoCMWay7g5A
         OV3SzG3iL7HEX0eQbC8cLxMgaS0x0h/P6dkxA2pAOQhe/l0P6tIb+HaPoNy98JTyPF87
         twMNGu7+qMKXXHboNgi+H3+o/AMxe4qSTr6FisRMs8qrYKTf8yEtW24VHfKQrvjTJN5k
         Rqtb+i06mjlIXR10b1X2G7o1FCq0HkBzPVI13O0RTLHw6Zu0XoYcoILl45vUAX2/jm1a
         QtfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798484897; x=1799089697;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OmS+supGx8BgON31InfRxlSFw+DCMcoOhcI8TgM/IFM=;
        b=R70oBPz97gzUmlFDTw6S3StYdSBJINeQwQhV7/7C15RklzWFzw5/L7IvCIN1cy5GvW
         0neCtBdchCJ2UIPKkiHAUqj7okuh6gUhcQAo1dFOpnHTTJH30IbBHosGVvN/12oZQK3v
         c+R3m87+0DOFmcTJise888yiOBigf2ZeN2w+RLaAcwYPnQ0eDNEbpYtRUwowJpc9OTuA
         8i/A1XOPIQHTou1t261mVeVcu86HwfWLdbyETarP9KBMOP1hiP6ZMJuq4U8wTr9ZsUhl
         f8HQDVpDp0GHtqdn2G4m8XfNe9ndsX1z02ozlDNNRvaGo2v097bNvRxAB92SnGGiDvL9
         zq9g==
X-Gm-Message-State: AB4q+uGhOX2TMxhsz4RaePuJLIvikv2l4IkxUXRBu0M+7+70hGJC9HH0
	bCZ5UGqs7vUFFgRlwPJ1Lv/WmeYVgIAdHynMud+l487m2ax9SUYAhdNscP8HKhg67GHtC5J7FBT
	Kfwfo
X-Gm-Gg: AZFdTZdRXKNGK3y0qbY2Dhr9cetdc35FqLESujrnPeeLgPXzfyM7X1r9SbDomglnp+Z
	WRBZjAF1302LRCli2Z/JyNRXfGp3AMML1VuqZx90yqzVfB9biCzwnnpXodzH+2Bf9Hin2SJyZdp
	UWKJGG4eIsVAfTJ9bM9YpuhQdJ33dVUW1DPRB9RRwwe5fmM9gbkH/J1Y+tfcquATUBciARIfpWL
	Po3AwAR7wB6mH9bsfIsxWiNR1eynDFyMKiPBjHMBXS+CrCrbXTBS/iqomWIU0/8LlXolNK4c91A
	Om8hiMER6XgwxqO7gcakeSvQDOklBYAf5XPXPzaWI+th4njmOH9PpyaSZCwjJEoLqZM6GNo9X/h
	rmcBQIwJUYo41Nj6tTzTx1B/FeUTcOm8uuSyItQMFM4axJoeHgEI7zYvESKopnkSYJgal+ddkbX
	TZreDJKlJLwZFGyQ9TrK4FPPT3+rC4+cgELGj1EmqdYiwWqi6ThEkAPAUEcCGX3ouSx0oVBup3w
	YboIVHJ1quX9tz1K8O6X5GGat1On6xv6j3CsGqJDNXlJHSy79zsMInusBesfDOjF9itumo2/yko
	VI+wrqBA7/rO7mZ0mymrzdhj0TQWMala/ql7jKEiHw1GBcacZOcdpGb3J6lr/U/2hlOK/mE=
X-Received: by 2002:a05:7300:434b:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-38b277f529amr30165478eec.32.1798484896471;
        Mon, 28 Dec 2026 11:08:16 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm54887780eec.12.2026.12.28.11.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:08:15 -0800 (PST)
Date: Mon, 28 Dec 2026 11:08:14 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 01/17] nvmet: Rapid Path Failure Recovery set
 controller identify fields
Message-ID: <20261228190814.GA1047190-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-2-mkhalfella@purestorage.com>
 <sashiko-outbox-286856@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286856@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_110818_647250_CA581535 
X-CRM114-Status: GOOD (  24.42  )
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

On Thu 2026-12-24 04:24:06 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] nvmet: unlocked reads of ctrl->ciu and ctrl->cirn race with
>   nvmet_start_ctrl()
> - [Low] nvmet: sparse bitwise type mismatch in chained assignment to
>   id->cirn
> --
> 
> commit 2833076d25a5fa2d767cd99e38ea1dcbc5ec642a
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvmet: Rapid Path Failure Recovery set controller identify fields
> 
> This commit adds the CIU, CIRN, and CCRL fields defined by TP8028 to
> struct nvme_id_ctrl, initializes and updates ciu and cirn on
> non-discovery controllers, and reports them in Identify Controller
> responses while zeroing them for passthru controllers.
> 
> > diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
> > index f12d830986446..5710ae53eb83a 100644
> > --- a/drivers/nvme/target/admin-cmd.c
> > +++ b/drivers/nvme/target/admin-cmd.c
> > @@ -702,6 +702,11 @@ static void nvmet_execute_identify_ctrl(struct nvmet_req *req)
> >  	id->mdts = nvmet_ctrl_mdts(req);
> >  	id->cntlid = cpu_to_le16(ctrl->cntlid);
> >  	id->ver = cpu_to_le32(ctrl->subsys->ver);
> > +	if (!nvmet_is_disc_subsys(ctrl->subsys)) {
> > +		id->ciu = ctrl->ciu;
> > +		id->cirn = cpu_to_le64(ctrl->cirn);
> > +		id->ccrl = NVMF_CCR_LIMIT;
> > +	}
> 
> [Severity: Medium]
> Can these unlocked reads of ctrl->ciu and ctrl->cirn race with
> nvmet_start_ctrl()?
> 
> nvmet_start_ctrl() updates both fields under ctrl->lock, while
> nvmet_execute_identify_ctrl() reads them unlocked.  On transports that
> run admin commands on parallel workers (such as nvme-loop on nvmet_wq),
> an in-flight Identify Controller can overlap with a controller restart:
> 
> CPU0                              CPU1
> nvmet_execute_identify_ctrl()
>   id->ciu = ctrl->ciu;
>                                   nvmet_update_cc()
>                                     mutex_lock(&ctrl->lock)
>                                     nvmet_clear_ctrl()
>                                     ...
>                                     nvmet_start_ctrl()
>                                       ctrl->ciu = ...;
>                                       ctrl->cirn = get_random_u64() ? : 1;
>                                     mutex_unlock(&ctrl->lock)
>   id->cirn = cpu_to_le64(ctrl->cirn);  <-- data race / mismatched pair
> 
> Besides being a data race (with possible 64-bit tearing of ctrl->cirn
> on 32-bit architectures), this can return a mismatched (ciu, cirn) pair
> and cause a later Cross-Controller Reset to fail controller matching.
> Taking ctrl->lock around the reads avoids this.

This is race condition needs an Identify Controller command to be
executing while the host toggles CC.EN. That is a controller reset and
commands outstanding across it are aborted. The host must not rely on
that identify data. The linux host reads Identify Controller after
enabling the controller and waiting for CSTS.RDY, and does not issue
admin commands concurrently. nvmet not tearing down the queues on CC.EN
clear (the XXX in nvmet_clear_ctrl()) is a pre-existing limitation, not
something this series changes.

Fixing this by taking ctrl->lock is the easy thing to do. However, I do
not think this is the right thing to do.

> 
> [ ... ]
> 
> > diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
> > index f1a95e2955830..9f5d0e7284122 100644
> > --- a/drivers/nvme/target/passthru.c
> > +++ b/drivers/nvme/target/passthru.c
> > @@ -106,6 +106,7 @@ static u16 nvmet_passthru_override_id_ctrl(struct nvmet_req *req)
> >  		goto out_free;
> >  
> >  	id->cntlid = cpu_to_le16(ctrl->cntlid);
> > +	id->cirn = id->ciu = id->ccrl = 0;
> >  	id->ver = cpu_to_le32(ctrl->subsys->ver);
> 
> [Severity: Low]
> Does this chained assignment trigger a sparse bitwise type mismatch on
> id->cirn?
> 
> id->ciu and id->ccrl are __u8 while id->cirn is __le64, so this
> right-associative chain assigns a non-constant __u8 expression to __le64
> instead of literal 0 and triggers a sparse warning under C=1 builds.
> Assigning each field separately keeps it sparse-clean.

drivers/nvme/target/passthru.c:109:39: warning: incorrect type in assignment (different base types)
drivers/nvme/target/passthru.c:109:39:    expected unsigned char [usertype] ccrl
drivers/nvme/target/passthru.c:109:39:    got restricted __le16 [usertype] cqt

--- a/drivers/nvme/target/passthru.c
+++ b/drivers/nvme/target/passthru.c
@@ -106,7 +106,9 @@ static u16 nvmet_passthru_override_id_ctrl(struct nvmet_req *req)
                goto out_free;

        id->cntlid = cpu_to_le16(ctrl->cntlid);
-       id->cirn = id->ciu = id->ccrl = 0;
+       id->cirn = 0;
+       id->ciu = 0;
+       id->ccrl = 0;
        id->ver = cpu_to_le32(ctrl->subsys->ver);

        /*

Yep. The tool complains about it. I changed it to individual
assignments.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=1

