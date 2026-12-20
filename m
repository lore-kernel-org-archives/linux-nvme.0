Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D30606A325
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 14:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZITHIhlF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onHeX+IQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ttZV1Q6V/Mrygs9EyYkw5yU2r4Z0GAfVRsC88i/Rzfc=; b=ZITHIhlFAD4XM5
	MH7MH5F3QCijXhTcAW1STKv5bQ6BymT0SqxmLl+WCi/2UXP48/2vvhSdI7jxcoJG8HMpvMtbHzhuq
	IzESkG2DYRzrnvCe8bSHN+aDKO/uqPhN46co9f+T285uApiPUan3OLMMVp6PL4kgsGn8GixVMCO3+
	cA4TPPRZ1rbov2ba6JCygAVhfCGb/gQsSyQpE00YJugY2Zwsin/SrUtm358QNdSBCyQa23EKI51CB
	YMEKYb4ej9GrRGIE36jMMrmX0F+UtAHvjtYMGV4IWW5spAvV+Nhorx5tO3RAwXYnhrkFBzIdDam0u
	44x9XE5V5Ecw05hVntgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHvc-00000006KTO-0e75;
	Sun, 20 Dec 2026 14:30:24 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHvb-00000006KTC-0Pja
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 14:30:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 64200434D2;
	Sun, 20 Dec 2026 14:30:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336901F000D9;
	Sun, 20 Dec 2026 14:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797777022;
	bh=ttZV1Q6V/Mrygs9EyYkw5yU2r4Z0GAfVRsC88i/Rzfc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=onHeX+IQeLAErTk1QNYM624ib+NHWMoHbc59ryh74LS8eROtnnFfCWmGxC/WUDYfV
	 D88Sm+mwSeSamLQA3/rAz5pIBeXeSLj/eLYHbsaxTtQ3sM1trf61vQy4nJt71C/LgE
	 aSkl2JwfqX/6hdlhUeG4wfCzs2FhAPqprz35hPrXCtMHeyZ6toUmrrRXkEQx42YJCu
	 qfXJpFiota4r8U8wbTuThAsNo471pXMp2SelFSvgsSC4N0QSC+yY1FFJ/OwMewf+p3
	 kAlugbdfzdKHHJCHb3Fmk+yISvxXDkkFU/ziVDuSDanS/dUuFH6bbcMbvlzacbTXIh
	 VlLGB8LcEqtcA==
Message-ID: <sashiko-outbox-280428@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvme-fabrics: don't let nqn= clear the discovery option
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261220142219.17800-1-bugs@stellman-greene.com>
References: <20261220142219.17800-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 14:30:21 +0000
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvme-fabrics: repeated nqn=3D in nvmf_parse_options() latches
  discovery_nqn
--

commit 17e968021f2d6fd5117bd38975265e644f78e38e
Author: Andrew Stellman <astellman@stellman-greene.com>

nvme-fabrics: don't let nqn=3D clear the discovery option

This commit changes nvmf_parse_options() so that parsing a non-discovery
nqn=3D option no longer clears opts->discovery_nqn.

> diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
> index ee5b13003743c..10619010aa3fb 100644
> --- a/drivers/nvme/host/fabrics.c
> +++ b/drivers/nvme/host/fabrics.c
> @@ -785,9 +785,8 @@ static int nvmf_parse_options(struct nvmf_ctrl_option=
s *opts,
>  				ret =3D -EINVAL;
>  				goto out;
>  			}
> -			opts->discovery_nqn =3D
> -				!(strcmp(opts->subsysnqn,
> -					 NVME_DISC_SUBSYS_NAME));
> +			if (!strcmp(opts->subsysnqn, NVME_DISC_SUBSYS_NAME))
> +				opts->discovery_nqn =3D true;

[Severity: Medium]
Does this leave opts->discovery_nqn latched to true when nqn=3D is passed
more than once?

nvmf_parse_options() frees and replaces opts->subsysnqn on repeated nqn=3D
options.  If NVME_DISC_SUBSYS_NAME is overridden by a later I/O subsystem
NQN without the discovery option, opts->discovery_nqn stays true and
nvme_init_subsystem() rejects the connection with -EINVAL.

Setting opts->discovery_nqn from (opts->mask & NVMF_OPT_DISCOVERY) ||
!strcmp(opts->subsysnqn, NVME_DISC_SUBSYS_NAME) here or after the option
loop would preserve option-order independence without breaking repeated
nqn=3D overrides.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220142219.1780=
0-1-bugs@stellman-greene.com?part=3D1

