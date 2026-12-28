Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB70606A335
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 20:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YX/3Uwpv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHODqPBU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rmBGYXDgUFealFieQu5GoOSx9NuWtMPVN7AqrXpDT2w=; b=YX/3UwpvbQ7dGn
	wxaa60YW/qoLrJ6w6LK7JwhfWXQA3zEXoQkeCOHl0PMgx07UFvVYhHBpDJuTvT0NuWL3lkhzMsAlJ
	3JDvGHdwjPvXg3xwazqwqWq9+dXJKnb0PBvduq1YDJj0XuQmEkBqpS/X/1g8MTtMpwAcP8FdGq6k6
	BrF5YX179fEEAfK7k0flDrdL3IMCQ83UpS3qLqFBx4NRCt96efRQ2dQ1XROhPPjwFqW/rl1XNbGeT
	H8A9AoBSGCcX+vYMnUNaF+YPu/WzvY82vDRQnNthywRapLnx0FRktPRkiDwWflSFpfeBq2z3dp4V7
	1qCCzi2mzFSRu2rbv5JQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHkO-00000002rfp-0eto;
	Mon, 28 Dec 2026 20:55:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHkM-00000002rff-2TaQ
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 20:55:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2A07E41A8B;
	Mon, 28 Dec 2026 20:55:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E31301F000D9;
	Mon, 28 Dec 2026 20:55:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798491309;
	bh=rmBGYXDgUFealFieQu5GoOSx9NuWtMPVN7AqrXpDT2w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fHODqPBU6ksKBdGYVD3NC05kJlJWesSYZQlK9UzjiBpyh/wsAj1dPPX33cXGXszVX
	 GR6iwKevJw/FqfK71vgy7fQ2wgmPm2QClJnlcddP8oG0t3cz59cOAcmjcvL1n95ezO
	 Mk09Tr+IDHDL1l1z0AGvU2tEB7zvT1TSP757iYFtgnZqSCg44XD45D2VExKftIPjg/
	 +wKynIEUqmgS9bxTp3H3CQdjpyKUTlHkOYYRrZZ+9t5tq+8gDWLtbAj+7bogTCwI2o
	 TTfrJFBi6xb35Xf3jcdGmLa0xOqqQoc1pTNqpdMLPIipKd5OE9tTqlHrswutn5oxDd
	 /lj9v0dNRLI6w==
Message-ID: <sashiko-outbox-290860@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ACPI: PM: Honour StorageD3Enable of the DMA device
 for devices below VMD
To: "Szymon Durawa" <szymon.durawa@linux.intel.com>
Cc: linux-pci@vger.kernel.org, linux-nvme@lists.infradead.org
In-Reply-To: <20261228231133.337933-3-szymon.durawa@linux.intel.com>
References: <20261228231133.337933-1-szymon.durawa@linux.intel.com>
 <20261228231133.337933-3-szymon.durawa@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 20:55:08 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ACPI: PM: acpi_storage_d3() ignores VMD child device ACPI
  companion
--

commit 34d1f8ce80353477ff84fd0c8157681ae680ceb7
Author: Szymon Durawa <szymon.durawa@linux.intel.com>

ACPI: PM: Honour StorageD3Enable of the DMA device for devices below VMD

This commit changes acpi_storage_d3() so that for PCI devices it looks up
the StorageD3Enable property on the ACPI companion of pci_real_dma_dev()
instead of the device itself, allowing storage devices behind Intel VMD to
use the VMD controller's property.

> diff --git a/drivers/acpi/device_pm.c b/drivers/acpi/device_pm.c
> index d975700936e87..43164b6b9133c 100644
> --- a/drivers/acpi/device_pm.c
> +++ b/drivers/acpi/device_pm.c

[ ... ]

> @@ -1526,15 +1527,23 @@ EXPORT_SYMBOL_GPL(acpi_dev_pm_attach);
>   * Although the property has storage in the name it actually is
>   * applied to the PCIe slot and plugging in a non-storage device the
>   * same platform restrictions will likely apply.
> + *
> + * For a PCI device, the property is read from the ACPI companion of
> + * pci_real_dma_dev(), which is the device itself unless its DMA is hand=
led
> + * by another PCI device (e.g. an Intel VMD controller, on which firmware
> + * describes the policy for all devices below it).
>   */
>  bool acpi_storage_d3(struct device *dev)
>  {
> -	struct acpi_device *adev =3D ACPI_COMPANION(dev);
> +	struct acpi_device *adev;
>  	u8 val;
> =20
>  	if (force_storage_d3())
>  		return true;
> =20
> +	if (dev_is_pci(dev))
> +		dev =3D &pci_real_dma_dev(to_pci_dev(dev))->dev;
> +	adev =3D ACPI_COMPANION(dev);
>  	if (!adev)
>  		return false;
>  	if (fwnode_property_read_u8(acpi_fwnode_handle(adev), "StorageD3Enable",

[Severity: Medium]
Can this ignore a StorageD3Enable property defined on a VMD child device's
own ACPI companion?

Child storage devices below VMD can still have their own ACPI companions:
vmd_acpi_find_companion() matches any device on vmd_ops buses with relative
busnr <=3D 31 (not only root ports), and acpi_pci_find_companion() falls ba=
ck
to matching downstream endpoints under a VMD root port's companion.

Because dev is replaced with pci_real_dma_dev() unconditionally, a child
device (such as an NVMe drive or PCH AHCI controller behind VMD) whose own
companion sets StorageD3Enable =3D 1 will regress and stop entering D3 or
DevSlp in s2idle if the VMD controller omits the property.

A per-device StorageD3Enable =3D 0 opt-out on a child companion is also
ignored when the VMD controller sets StorageD3Enable =3D 1.

Should acpi_storage_d3() check StorageD3Enable on ACPI_COMPANION(dev) first,
and fall back to pci_real_dma_dev() only when the device has no companion or
does not define the property?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228231133.3379=
33-1-szymon.durawa@linux.intel.com?part=3D2

