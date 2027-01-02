Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC284606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 14:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f0Jl6o52;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epCBjTKq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UR9VHSF21mC9scZl04m4iiKcs0Sjpbvk9DSifEpw3d0=; b=f0Jl6o52sFfeYA
	3aQYhm2TnPNSqI2/CXnLdyyJ63LWf75qMxI0HIBPKqddhsHba4kY5AKX9E86XLDyTZO0ZZYrXYYI6
	70AIoSEhPh0hBpAT9Tv0zWTozCIsypPa1xCiL3kfdSJy3PhDCpaTIxbgUFvin0Ckz3LNiWtmuFbRL
	25YyFOmx+rWT+ErRzeV234CpPfZKxr2+YzyhAozU1hUVJplEniwQNomEq/p52Rvzmei/8q4z0E2DU
	UAxVpccy6Pi//fiJ/kG8QuTzbIUcJzmoVV59y/RiGl0DkNqsH9ivsKV/hrEVOp3SjYfIgHNfYK/Mg
	hiEBIt2EPLza1OxNrpZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk05k-00000002dPR-1UFa;
	Sat, 02 Jan 2027 14:28:20 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk05j-00000002dPL-3pul
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 14:28:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6434F43B5E;
	Sat,  2 Jan 2027 14:28:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35EFB1F000CA;
	Sat,  2 Jan 2027 14:28:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798900099;
	bh=UR9VHSF21mC9scZl04m4iiKcs0Sjpbvk9DSifEpw3d0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=epCBjTKqEtaNndnDhHaWsBqE8YVOSzPuvlXhYhoKpPVYbhPB4b8q+G1xC3DvH/zeN
	 K32BqUmoGpR7KPPPwpB6x8TlNVLtWMB1KCut6+ennlYWN5KvvbHRGpYMB7jVlSIFBc
	 k03pkfUN8z0JpQ96q69qfYfK9fOoO0ENpGu+DGHOpmODRrO0nBiUDOdT58PRIe78Dq
	 +q9tqMoWEsCFJr9QVe3BGQmDyXZb2BevV4uXgt6m4ReHEeSySZRI40rQSc9pwNZcaO
	 PucmZ61grzv7TABjEJJo8Gs57uyZYca781zdOpijS4sLk8gQJkIKbXg9bxJIinh48B
	 I+4ng0r6sFctQ==
Message-ID: <sashiko-outbox-295530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet-tcp: advertise the command transfer limit as MDTS
To: l1za0.sec@gmail.com
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20270102141739.4180675-1-l1za0.sec@gmail.com>
References: <20270102141739.4180675-1-l1za0.sec@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 14:28:18 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvmet-tcp: advertising MDTS with wzsl=3D0 clamps Write Zeroes
  to 4 MiB
--

commit 0fd5a99bab838a48d217a09cdd320f51bafdad77
Author: Haocheng Yu <l1za0.sec@gmail.com>

nvmet-tcp: advertise the command transfer limit as MDTS

This commit adds nvmet_tcp_get_mdts() so the NVMe/TCP target advertises the
4 MiB NVMET_TCP_MAXH2CDATA transfer limit as MDTS, and updates the comment =
on
NVMET_TCP_MAXH2CDATA.

> diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
> index cfc0e462d81fa..d91535614973e 100644
> --- a/drivers/nvme/target/tcp.c
> +++ b/drivers/nvme/target/tcp.c

[ ... ]

> @@ -2306,10 +2306,17 @@ static ssize_t nvmet_tcp_host_port_addr(struct nv=
met_ctrl *ctrl,
>  			(struct sockaddr *)&queue->sockaddr_peer);
>  }
> =20
> +static u8 nvmet_tcp_get_mdts(const struct nvmet_ctrl *ctrl)
> +{
> +	/* MDTS is expressed in units of the minimum 4 KiB page size. */
> +	return ilog2(NVMET_TCP_MAXH2CDATA) - 12;
> +}
> +
>  static const struct nvmet_fabrics_ops nvmet_tcp_ops =3D {
>  	.owner			=3D THIS_MODULE,
>  	.type			=3D NVMF_TRTYPE_TCP,
>  	.msdbd			=3D 1,
> +	.get_mdts		=3D nvmet_tcp_get_mdts,

[Severity: Medium]
Does advertising MDTS here cause a regression by clamping Write Zeroes
requests to 4 MiB on Linux hosts?

Because nvmet_execute_identify_ctrl_nvm() returns zeroes (including wzsl=3D=
0),
nvme_init_non_mdts_limits() sets ctrl->max_zeroes_sectors from
ctrl->max_hw_sectors.  Previously, with MDTS unset, hosts could issue Write
Zeroes up to 32 MiB (512-byte LBAs) or 256 MiB (4 KiB LBAs) per command.

Write Zeroes carries no SGL data, so nvmet_tcp_map_data() returns early when
len is 0 and never hits NVMET_TCP_MAXH2CDATA.  Clamping max_zeroes_sectors
to 4 MiB splits large zeroout operations into 8x to 64x more commands.

Advertising a non-zero wzsl in nvmet_execute_identify_ctrl_nvm() would keep
Write Zeroes independent of MDTS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102141739.4180=
675-1-l1za0.sec@gmail.com?part=3D1

