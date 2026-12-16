Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44638606A321
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 19:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ekOIfRQ+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDlOQSfX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BqK9c9doEFJezjin/aWL3VAiziSZuZ5U0nWuElJ9ZUY=; b=ekOIfRQ+HSdDWI
	v+oUKwPmf533jOzWR+D4rtgVZRjSsctcToe3Tk6JVuzPbGznKsVbKNesATSjwTZN2g03j8F7mymQF
	4gJZY+8O2WsGHHp5uhjsB5wI4HXOmWW/CCM9UatvEv0hFS89tSLHlC0sVD+j6IG/qQianCTGbNLt9
	vso8C2i3leHcMTYvQIAS483dsqbianfESC7G9wMPAzguQronK7phJPgcDPJMmX+IaTywowTSjPmb0
	GLv59ZJpM3PMv/H+gDvN67KgzKHtKoQIP9135sWo4I6Mt+X8JtZHJxR7CDPZ8UG2ev8NUYR4YEJA4
	AipPyRsDTmBL+V12IY9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdum3-0000000Ev3H-0IpN;
	Wed, 16 Dec 2026 19:34:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdulv-0000000Euzp-3Hsm
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 19:34:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 292D640B92;
	Wed, 16 Dec 2026 19:34:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE1F61F01567;
	Wed, 16 Dec 2026 19:34:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797449683;
	bh=BqK9c9doEFJezjin/aWL3VAiziSZuZ5U0nWuElJ9ZUY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KDlOQSfXrSVuYkcp1kIawraKwFoE9sr7oSfNPFHCZqZF66EeX74C64zyZP5/Dgl2N
	 yUkBBUgoDHDABzBsxF8N8vGS9I5sc5I58KLp8HIMnhCfZ5iZ6ynmD3t4dLZTRPi3l9
	 mYKSLmNKLAFqM1pbALf+5MGMliW9k2c0wyVxJpLbX1r/6N6H8QUt5z2T0+E4Z35cIe
	 Xnv3v2654YGyGkBB26uVAS+15QpIaWei3irLSGe2gx+v6HJehj5qUT6JFFjKgjXh/z
	 1DjgnUJhoN5eI7En6SL8jK7PleyZy+pyNBle9yz1kH4E90cRRxy0otYYYeTjlq2/jq
	 Dyw1agVHAn4Lw==
Message-ID: <sashiko-outbox-273747@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] nvme-pci: Add NVMe IDs and TUXEDO IBP Gen9/10 Intel
To: "Werner Sembach" <wse@tuxedocomputers.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261216192655.41253-1-wse@tuxedocomputers.com>
References: <20261216192655.41253-1-wse@tuxedocomputers.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 19:34:42 +0000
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
- [Low] nvme-pci: duplicate quirks and comment in
  check_vendor_combination_bug()
--

commit 5ac790bd8815fcb1a0c7e6cad2ab3ea9c8a12f3c
Author: Georg Gottleuber <ggo@tuxedocomputers.com>

nvme-pci: Add NVMe IDs and TUXEDO IBP Gen9/10 Intel

This commit adds NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND quirks in
check_vendor_combination_bug() for several Samsung, WD, and Crucial NVMe
drives on TUXEDO InfinityBook Pro Gen9 and Gen10 Intel boards to reduce
s0ix power consumption.

> diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
> index 666d55b15c514..70664169b8d5b 100644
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
>  	} else if (pdev->vendor =3D=3D 0x2646 && (pdev->device =3D=3D 0x2263 ||
>  		   pdev->device =3D=3D 0x500f)) {
>  		/*
> @@ -3897,7 +3917,24 @@ static unsigned long check_vendor_combination_bug(=
struct pci_dev *pdev)
>  		    dmi_match(DMI_BOARD_NAME, "NS5X_NS7XAU") ||
>  		    dmi_match(DMI_BOARD_NAME, "PH4PG31") ||
>  		    dmi_match(DMI_BOARD_NAME, "PH4PRX1_PH6PRX1") ||
> -		    dmi_match(DMI_BOARD_NAME, "PH6PG01_PH6PG71"))
> +		    dmi_match(DMI_BOARD_NAME, "PH6PG01_PH6PG71") ||
> +		    dmi_match(DMI_BOARD_NAME, "XxAR4NAx"))
> +			return NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND;
> +	} else if ((pdev->vendor =3D=3D 0x144d && pdev->device =3D=3D 0xa80c) ||
> +		   (pdev->vendor =3D=3D 0x15b7 && (pdev->device =3D=3D 0x5063 ||
> +		    pdev->device =3D=3D 0x5045)) ||
> +		   (pdev->vendor =3D=3D 0xc0a9 && pdev->device =3D=3D 0x5427)) {
> +		/*
> +		 * TUXEDO IBP 14/15 Gen9 and IBP 14/15 Gen10 Intel:
> +		 * Exclude some NVMes from NVME_QUIRK_SIMPLE_SUSPEND because
> +		 * of high power consumption in s0ix.
> +		 * - Samsung 990 Pro [144d:a80c]
> +		 * - WD_Black SN7100 [15b7:5045]
> +		 * - WD_Blue SN5100 [15b7:5063]
> +		 * - Crucial P310 [c0a9:5427]
> +		 */
> +		if (dmi_match(DMI_BOARD_NAME, "GXxMRXx") ||
> +		    dmi_match(DMI_BOARD_NAME, "XxAR4NAx"))
>  			return NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND;
>  	}

[Severity: Low]
Can the TUXEDO GXxMRXx and XxAR4NAx checks be consolidated into a single
if block after the existing if/else-if chain, like the LXKT-ZXEG-N6 check?

Splitting 0x144d:0xa808 and 0x144d:0xa809 out of the Lenovo C640 branch
duplicates the LNVNB161216 check and copies its comment mentioning Toshiba
SSDs into a Samsung-only branch, while also repeating the TUXEDO DMI check
and comment block across two separate else-if branches.

Since the Lenovo C640 branch falls through on non-Lenovo boards, leaving it
untouched and matching these NVMe IDs once under a standalone GXxMRXx /
XxAR4NAx check gives the same behavior without the duplication or stale
comment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216192655.4125=
3-1-wse@tuxedocomputers.com?part=3D1

