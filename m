Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE50606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 19:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C+rSrsvq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGVfUhn/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jrzUdlewzkowQlGLzMvRU4YWdvIvUVGOzID68Rq7OlA=; b=C+rSrsvqwy0eVi
	p6Sn3LYMlT5Aa1Qo8Lmu5NuwZymrxcW1GLnmlmgpkTDRZq2jjbOij8O7RHdWDLeHfOkx4sKdBEpfx
	ndhwOUn/0w0RahEGHmVwpMHX/C9ARTWCFDt1kfKMkyBVK0Og0gkHfoh/1fnjfHpzPajo0SJ47+VmB
	Sm9PFWwxWtcfjYj10/asX4wlgBxkMJah2VbdidxJMROSGcmknHMy5eSNrcsaxiAt6ZAsndTE+JmLh
	r1HP3j9FABvtwRB9X7finj8tZcexKhVCFECEeCVssqVv2uJFEjy8wQBC7Khat23OFndritO2x4evk
	7mBXVacLG5haU5YlhcQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduXJ-0000000Eskp-0QTQ;
	Wed, 16 Dec 2026 19:19:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduXH-0000000EskL-3a5I
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 19:19:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 910824135D;
	Wed, 16 Dec 2026 19:19:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 604041F00936;
	Wed, 16 Dec 2026 19:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448775;
	bh=jrzUdlewzkowQlGLzMvRU4YWdvIvUVGOzID68Rq7OlA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eGVfUhn/7QBNCDdqlaNIMLeL+tmD/BrP/JyafXPG+O2KaosNYgn+i8G8m8hzLZGEe
	 c28IksUleEl+QxU8st3Jnd/sVeeGNOdVN/MCNAw1shERakf4ogPv3AjZDtHV+57ODX
	 DLP5dbiCyxUClo4Pc6CihpTIesgmw6xBgNfSU/fi1jcurNpOdfj1MWybUsSKqoZoJT
	 VdyjJkeabZlGiAfuMNkoysNhvU89ImCFWuYvRLUGVrRq5iDG2HkaoLo1t+fqtPvqYd
	 YTI1n2GmWdTRh8J7v43xwvnccY7e72G1yRVSXhxYa793GEQ77/JbDfFJotQFnXfVFf
	 1F6t8pVzWZ7hA==
Message-ID: <sashiko-outbox-273735@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvme-pci: Add NVMe IDs and TUXEDO IBP Gen9/10 Intel
To: "Werner Sembach" <wse@tuxedocomputers.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261216191400.39429-1-wse@tuxedocomputers.com>
References: <20261216191400.39429-1-wse@tuxedocomputers.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 19:19:35 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] nvme-pci: duplicate GXxMRXx DMI check in
  check_vendor_combination_bug()
- [Low] nvme-pci: duplicated quirk branches in
  check_vendor_combination_bug()
--

commit 04652112a3d07980e432cf8f090afedb9b57a52d
Author: Georg Gottleuber <ggo@tuxedocomputers.com>

nvme-pci: Add NVMe IDs and TUXEDO IBP Gen9/10 Intel

This commit adds NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND quirks in
check_vendor_combination_bug() for seven NVMe controllers on TUXEDO
InfinityBook Pro Gen9 and Gen10 Intel boards (GXxMRXx and XxAR4NAx).

> diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
> index 666d55b15c514..0f443fee8b4e7 100644
> --- a/drivers/nvme/host/pci.c
> +++ b/drivers/nvme/host/pci.c
> @@ -3860,8 +3860,7 @@ static unsigned long check_vendor_combination_bug(s=
truct pci_dev *pdev)
>  		    (dmi_match(DMI_BOARD_NAME, "PRIME B350M-A") ||
>  		     dmi_match(DMI_BOARD_NAME, "PRIME Z370-A")))
>  			return NVME_QUIRK_NO_APST;
> -	} else if ((pdev->vendor =3D=3D 0x144d && (pdev->device =3D=3D 0xa801 ||
> -		    pdev->device =3D=3D 0xa808 || pdev->device =3D=3D 0xa809)) ||
> +	} else if ((pdev->vendor =3D=3D 0x144d && pdev->device =3D=3D 0xa801) ||
>  		   (pdev->vendor =3D=3D 0x1e0f && pdev->device =3D=3D 0x0001)) {
>  		/*
>  		 * Forcing to use host managed nvme power settings for
> @@ -3872,6 +3871,27 @@ static unsigned long check_vendor_combination_bug(=
struct pci_dev *pdev)
>  		if ((dmi_match(DMI_BOARD_VENDOR, "LENOVO")) &&
>  		     dmi_match(DMI_BOARD_NAME, "LNVNB161216"))
>  			return NVME_QUIRK_SIMPLE_SUSPEND;
> +	} else if (pdev->vendor =3D=3D 0x144d && (pdev->device =3D=3D 0xa808 ||
> +		   pdev->device =3D=3D 0xa809)) {
> +		/*
> +		 * Forcing to use host managed nvme power settings for
> +		 * lowest idle power with quick resume latency on
> +		 * Samsung and Toshiba SSDs based on suspend behavior
> +		 * on Coffee Lake board for LENOVO C640
> +		 */
> +		if (dmi_match(DMI_BOARD_VENDOR, "LENOVO") &&
> +		    dmi_match(DMI_BOARD_NAME, "LNVNB161216"))
> +			return NVME_QUIRK_SIMPLE_SUSPEND;
> +		/*
> +		 * TUXEDO IBP 14/15 Gen9 and IBP 14/15 Gen10 Intel:
> +		 * Exclude some NVMes from NVME_QUIRK_SIMPLE_SUSPEND because
> +		 * of high power consumption in s0ix.
> +		 * - Samsung 970 EVO Plus [144d:a808]
> +		 * - Samsung 980 [144d:a809]
> +		 */
> +		if (dmi_match(DMI_BOARD_NAME, "GXxMRXx") ||
> +		    dmi_match(DMI_BOARD_NAME, "XxAR4NAx"))
> +			return NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND;

[Severity: Low]
Could the TUXEDO board checks be consolidated into a single standalone
DMI-first block instead of splitting the Lenovo C640 branch?

Splitting 0x144d:0xa808 and 0x144d:0xa809 out of the Lenovo branch
duplicates the LNVNB161216 check and copies a comment mentioning Toshiba
SSDs into a Samsung-only branch, while the GXxMRXx and XxAR4NAx check is
repeated across three separate branches.

Because non-Lenovo boards do not return from the Lenovo C640 branch,
keeping that branch unchanged and adding one DMI-first if block for
GXxMRXx and XxAR4NAx (matching the LXKT-ZXEG-N6 pattern below) would
avoid the duplication and the inaccurate comment.

[ ... ]

> @@ -3897,7 +3917,25 @@ static unsigned long check_vendor_combination_bug(=
struct pci_dev *pdev)
>  		    dmi_match(DMI_BOARD_NAME, "NS5X_NS7XAU") ||
>  		    dmi_match(DMI_BOARD_NAME, "PH4PG31") ||
>  		    dmi_match(DMI_BOARD_NAME, "PH4PRX1_PH6PRX1") ||
> -		    dmi_match(DMI_BOARD_NAME, "PH6PG01_PH6PG71"))
> +		    dmi_match(DMI_BOARD_NAME, "PH6PG01_PH6PG71") ||
> +		    dmi_match(DMI_BOARD_NAME, "GXxMRXx") ||
> +		    dmi_match(DMI_BOARD_NAME, "XxAR4NAx"))
> +			return NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND;

[Severity: Low]
Isn't GXxMRXx already matched earlier in this same 0x144d:0xa80d branch
right after GMxPXxx?

Because the terms are joined with logical OR, this second GXxMRXx check
can never match and breaks the alphabetical ordering of the board list;
only XxAR4NAx needs to be added here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216191400.3942=
9-1-wse@tuxedocomputers.com?part=3D1

