Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDD3606A32D
	for <linux-nvme@archiver.kernel.org>; Sat, 19 Dec 2026 05:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vk8vXFXX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGfkDgLc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4AdODIvjPrQzlSLZIkbA6c/nWTSjDbclt1dNPmS5IbY=; b=Vk8vXFXXQC2JLJ
	2Z6vySsZF+ZiN2EgyxtmHHSFzp7T0OeLvdt5abEAS1AGzx0OmdBhqnKGUfJtTPXucu7ErMrB/PqLN
	6STH7oXjvSJsJ9Mhu2FxM4K2kLBH3Zs+wfjQGfUMBtVa8CRS7zu1p3oSEWxI4YMyo7u/keOsw2VXA
	/RVb2BIh9llWpHPSnbRHfFVQPvFv5Bi70ZZAfysqFD3It320SEpHNDKRIPvtt8Jb0GHk8nZnbPnyx
	AyXyruxH+AwM1puOa9dA1cbhrYiAM7/vwOeeLt390aPdYM4Zd3ARG/OzWb3hUiubEI9mvC+SpwQll
	Lz6sLeez7hgos9hu++iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xemcV-000000044Ni-2IDW;
	Sat, 19 Dec 2026 05:04:35 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUFc-00000001oAo-2iOk
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 09:27:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E57886241F;
	Fri, 18 Dec 2026 09:27:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A7251F000D9;
	Fri, 18 Dec 2026 09:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586063;
	bh=4AdODIvjPrQzlSLZIkbA6c/nWTSjDbclt1dNPmS5IbY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QGfkDgLcxGgGQ0xcl4gI5yNA6Y5xtDLJ8BD/ZcoGfiqa1jLEtpxQDvmh2b7u8oAzp
	 N3Zs3EE+3+pDxQz/EF3DJjB1dJS2hxd+roHUf0Px/JFLFQIk8bjV0wFmWG9SluNHxN
	 IdQYqtdCoc5RKcS/LIVDae3lgRu0ERqwcL2H6Y/aQgmmTgZLSWZBay1DAJyFO+AYd1
	 Mrh37ELmlXo5PD8iZpJ+n200YIk8JzLsAtFbroiW3t/AABbon8DUr17O5ULEY9JmCG
	 z5FOWj/coaDGmidneF1/lKepHh1TubgJBztcnvD/z5lRgc4k9PA22nxPH+EoyVvwDj
	 ZwLJLLqQZ/7Cg==
Message-ID: <sashiko-outbox-277174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/7] accel/qaic: Skip MHI restart on PCI state
 restoration failure
To: "Richard Cheng" <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com, vishal.l.verma@intel.com, djbw@kernel.org, karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com, ogabbay@kernel.org, yangxingui@huawei.com, James.Bottomley@HansenPartnership.com, mkp@kernel.org, jeff.hugo@oss.qualcomm.com
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org, linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-crypto@vger.kernel.org, qat-linux@intel.com, dmaengine@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org, kvm@vger.kernel.org, virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org, newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com, vkoul@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261217091617.24097-8-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-8-icheng@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:27:41 +0000
X-Mailman-Approved-At: Fri, 18 Dec 2026 21:04:33 -0800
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] accel/qaic: early return in qaic_pm_resume() unbalances
  pcim_enable_device()
--

commit a91b31748a238c50b63a8b76b0701c6c8ba9693d
Author: Richard Cheng <icheng@nvidia.com>

accel/qaic: Skip MHI restart on PCI state restoration failure

This commit skips restarting MHI in qaic_pci_reset_done() when PCI state
restoration fails, and returns early from qaic_pm_resume() if
pci_restore_state() fails.

> diff --git a/drivers/accel/qaic/qaic_drv.c b/drivers/accel/qaic/qaic_drv.c
> index 52ac1b906171c..383f2b1d2eb31 100644
> --- a/drivers/accel/qaic/qaic_drv.c
> +++ b/drivers/accel/qaic/qaic_drv.c

[ ... ]

> @@ -754,18 +755,20 @@ static int qaic_pm_suspend(struct device *dev)
>  static int qaic_pm_resume(struct device *dev)
>  {
>  	struct qaic_device *qdev =3D pci_get_drvdata(to_pci_dev(dev));
> -	int ret, restore_status;
> +	int ret;
> =20
>  	dev_dbg(dev, "Resuming..\n");
>  	pci_set_power_state(qdev->pdev, PCI_D0);
> -	restore_status =3D pci_restore_state(qdev->pdev);
> +	ret =3D pci_restore_state(qdev->pdev);
> +	if (ret)
> +		return ret;
>  	ret =3D pci_enable_device(qdev->pdev);

[Severity: Medium]
Does this early return leave pdev->enable_cnt unbalanced?

init_pci() enables the device with pcim_enable_device() without pinning it,
and qaic_pm_suspend() calls pci_disable_device(), dropping pdev->enable_cnt
to 0.  Returning early here skips pci_enable_device() while the driver stays
bound.

When the device is later unbound or removed, devres runs
pcim_disable_device(), which calls pci_disable_device() unconditionally,
triggering the "disabling already-disabled device" warning and underflowing
enable_cnt to -1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217091617.2409=
7-1-icheng@nvidia.com?part=3D7

