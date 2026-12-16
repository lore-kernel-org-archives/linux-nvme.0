Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A715E606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 15:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rDhigJtP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brKFBP04
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G/rqqL86I16CP6JbQJJzKZYBAbLt0XAya2sVQcQuzh4=; b=rDhigJtPO0Oelb
	6lhsuCbfHfve9XKBNwj+N8JQN3CPMN+NNvC5TD+X6+T4AbniQwjpT3niSshirl8GnBs9W5JU549Rc
	0in3c1fFvwJQSVJSwHbni0q6++r4ZVDJu7MjtBw4wd0kRl8nylLQEehHAoNByB4Ct2ZjPaNtAZvoF
	LsdBpPLs7Hca8jXH3IqpXjVMFTlalGDuEfus3Q5QdlxNebE4NaFku9TxpmC1Ccu1G5+oxoBquLOL6
	HOAODBIY7/GpDNVFIgNGHHYkEB6Hj/xIhCu966MAaQVfqEUk1abJP8YNagvMhppfbsCoLBQVvDWKu
	vyUSQXBwX70MZssq7hiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrOf-0000000EFew-2K8p;
	Wed, 16 Dec 2026 15:58:29 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrOe-0000000EFeo-2MGM
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 15:58:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 83B36629F7;
	Wed, 16 Dec 2026 15:58:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 268631F01562;
	Wed, 16 Dec 2026 15:58:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436707;
	bh=G/rqqL86I16CP6JbQJJzKZYBAbLt0XAya2sVQcQuzh4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=brKFBP04qW0tVusB51e+wxZoK7sbFzuJsxc6Vqlvk88KioHac2ForbYhZg2g6ZF3a
	 mzFYQaNTiTVIqcIa1ZTbS5u5Q0kPMnMCm1noqAIptwwpmveYyLKFzmecXauGUIXXNe
	 yncqP2+9n+tbANjtCQsErNguRlEC4OBJPfS1STtEvrcBzmxMU49UaOnC0RvPUVUnd1
	 aQXBt1XNLC8t2zJSeY8TXDuCRfecd2CGVttxPqw0S0nLHWYapCo0HFYr3yJi/k9HBo
	 VyWFXEGB8vIyYrd/z2bn6Ny4viiKJSn0aFTouHqv7Dec8PVDuWmXoZ0PDqz8vs1fsB
	 QTaAdovCEIZsA==
Message-ID: <sashiko-outbox-273383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet: reject nonzero controller log offsets
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261216154339.96508-1-bugs@stellman-greene.com>
References: <20261216154339.96508-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:58:26 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvmet: clearing LPA bit 2 conflicts with CMIC.ANA and 32-bit
  NUMD parsing
--

commit 9c94da7d0067970c17e4c542f7538f257728c6a1
Author: Andrew Stellman <astellman@stellman-greene.com>

nvmet: reject nonzero controller log offsets

This commit rejects nonzero log page offsets in nvmet_execute_get_log_page()
and clears bit 2 of id->lpa in nvmet_execute_identify_ctrl().

> diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-=
cmd.c
> index f12d830986446..febf1b7407e9f 100644
> --- a/drivers/nvme/target/admin-cmd.c
> +++ b/drivers/nvme/target/admin-cmd.c

[ ... ]

> @@ -725,7 +730,7 @@ static void nvmet_execute_identify_ctrl(struct nvmet_=
req *req)
> =20
>  	/* first slot is read-only, only one slot supported */
>  	id->frmw =3D (1 << 0) | (1 << 1);
> -	id->lpa =3D (1 << 0) | (1 << 1) | (1 << 2);
> +	id->lpa =3D (1 << 0) | (1 << 1);
>  	id->elpe =3D NVMET_ERROR_LOG_SLOTS - 1;
>  	id->npss =3D 0;

[Severity: Medium]
Does clearing bit 2 of id->lpa break NVMe specification compliance when
NVME_CTRL_CMIC_ANA is advertised?

nvmet_execute_identify_ctrl() unconditionally sets NVME_CTRL_CMIC_ANA on
NVMe 2.1 controllers, which requires Extended Data for Get Log Page
(id->lpa bit 2).  Dropping it also stops hosts from reading variable-sized
log pages like the ANA log in chunks under an 8 KiB transfer limit.

Bit 2 of id->lpa governs both 64-bit log page offsets and 32-bit extended
transfer lengths, not just offsets.  With that bit cleared, numdu and the
upper four bits of numdl become reserved, yet nvmet_get_log_page_len()
still decodes the full 32-bit numdu/numdl value.

Retaining id->lpa bit 2 and honoring nonzero offsets with bounds and
alignment checks, as nvmet_execute_disc_get_log_page() already does, would
keep the controller spec-compliant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216154339.9650=
8-1-bugs@stellman-greene.com?part=3D1

