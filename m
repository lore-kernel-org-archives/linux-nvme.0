Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F7E8606A31C
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 04:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BbI5XWfd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6dAxW8w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cdo7G4eucszFcB0i3Ll6KlvpBVsLrnpvZ3sv0wBd2hU=; b=BbI5XWfd4EG5l6GnSvPG+IePFF
	Ah6NaN1QEnWDmh0zbWm0Ego0xsWAWgpeQCH8uj6Qg9vusZuXnEsI9yvnPaObGOySE3u9c/mxprptH
	TsWX+sJoCtoqTbEEhjTaA2iNSHLuvuAlRw49bnQcRFpBNS/0B8lE+9exkj5BdtFlTALEZI7eMYQEL
	cgdj9lVx5jeKaFSE7P76lJFsGwV6cdYYhUhAGctd59Q+n9RvTVEyJ4W9V5mQ27kL2DXqbiGPtQwqD
	WpVH5/zLXotvvTXaQROtUSrQ2HBJ0A4/Py6XGyUPPbefMuD6wONY8/wZa1NuG/cTwtBIjQRZQl/Sw
	493PT4yA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtH6-00000003DkU-2UJa;
	Mon, 30 Nov 2026 04:46:00 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtH5-00000003DkM-3sOc
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 04:46:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0823260E90;
	Mon, 30 Nov 2026 04:45:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796013958;
	b=Wh/2KR9TnX0rb/B6Mz9JSuyXQF8uO5FrRApGCf2a1wioiqBGugBGf9fQTlgaGX7GPNVO
	 kYfxFna065+7p/xL6ylHfclLg9vyKEo3fn+Rt5FiPp2p7b0AVn1CEIGKxkdncfzXfTgCF
	 FE5CvdorYgjEwpXq4+CCNS3ULrgJJpKgUMHcAAhnTQ7yxXwP2NRfSxjTfhw3651dijrGQ
	 XCxoLss+LD8WZiCYGzNOlvnywIRq/0ELl/IbMkxkAEU0M7YkoI6nogynRKPNgyvKo9ktk
	 CsccbCrybs1Y6y7mq3DiRqHMP/HwMtsf1lUM8nLyk8nJP0ygehvp9DY3U6wDI+eFUig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796013958;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cdo7G4eucszFcB0i3Ll6KlvpBVsLrnpvZ3sv0wBd2hU=;
	b=C8RdGEb4eCqdC1RA4QrbDD85Qin5hjoEA48lnVdNzdqZIZfhZzhb4w4w9Ffr0V/+iNy6
	 dRH6zsjGXSRStdp/aBvRiaUMG79yySu8xcgvYjXVLObwFWNYzC7hwt2tJyQiVeuNjl2Ah
	 ESdNMarDOrlgwn83U2aEkQVHFe99PDIFLU6YJ0ke6/GgECKFv9zgqEygxrViUGrWeqLNi
	 4f8gUnKNyZx1UjWH7BLIWFZYuMPBHXPlHCafXsX7KXMYRqWE7uUvTF4KybI3KNoM3Wyvb
	 +R4m9QeLdLWZ6oE3ls7IM2MeKKgq90d9DqNmYmRHJG12gARPAh6MSoVhag45CfrINqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 06ED61F000C1;
	Mon, 30 Nov 2026 04:45:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796013958;
	bh=cdo7G4eucszFcB0i3Ll6KlvpBVsLrnpvZ3sv0wBd2hU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=a6dAxW8wdTFxsiI7CmYLuzr1fBkVGvlK8Ve0HQ5CNtpiMxAXfZq+tUo5dF5KlPIVd
	 NfKkfpAgFGW/j0mQYqho+Fock3buSItjn0xpPGqNW2j6osfoxLCjQoHxQhjbjnaKur
	 DN3lltFDJrn0GTxWfCIHTWZKRxaveZME9qDQVRFDqves/7jnsscaQxxNFK/LRTGv2s
	 j5G4Op9y/6/9oBFIGLlUNtvr5oHKjTmnGFUGGp8nuvY2S4Yl2J25P/pGGu1h60VNCK
	 F3bMDpnm9gCzVAbwOixKYkpVqVNiOVa7Qe8cfW9ocYQhJQ9IPeovDcQQVJ2p3RhkR7
	 WGD2HP2nPW19A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7C7484E69B;
	Mon, 30 Nov 2026 04:45:55 +0000 (UTC)
From: Moncef Mechri via B4 Relay <devnull+moncef.mechri.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 01:45:50 -0300
Subject: [PATCH] nvme-pci: Exclude Intel 760p on Dell XPS 13 7390 from
 simple suspend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-nvme-xps13-7390-quirk-v1-1-b065e0a1033d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQ6CMBAF0KtM/ppJOkXQ9irEheJUJ8YKbSAkh
 Lub+A7wdlQtphWRdhRdrdo3I5I0hPF1y09leyASvPO9iA+c14/yNlVp+dwGx/Ni5c2dS0Evp3Q
 fk6AhTEWTbf93uB7HD3fW591nAAAA
X-Change-ID: 20261129-nvme-xps13-7390-quirk-50f9e84fbcf1
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Moncef Mechri <moncef.mechri@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796013954; l=3344;
 i=moncef.mechri@gmail.com; s=20261130; h=from:subject:message-id;
 bh=sdKtVNZkWEu4rGm4ke+P5wWTYnEZfzhWu7elone5xcE=;
 b=OcBRJHpxdGwCU9qVQIGsijb+4PgGWpYkWJBpXZpKY8XyFiCoKaRt+CBPzaaVJ5Kw5NPUCME9X
 hA9cnM55ZVOCaADanLAXFuMqSrLDyrlpUgUqrr5cjWRjWEzyCEhYKHq
X-Developer-Key: i=moncef.mechri@gmail.com; a=ed25519;
 pk=JBiV0QQIDgdWrPavu3mnOMkgdVrKnei/lJ8j9BxANVM=
X-Endpoint-Received: by B4 Relay for moncef.mechri@gmail.com/20261130 with
 auth_id=1692
X-Original-From: Moncef Mechri <moncef.mechri@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: moncef.mechri@gmail.com
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Moncef Mechri <moncef.mechri@gmail.com>

The Dell XPS 13 7390 (Comet Lake) firmware sets StorageD3Enable for
the NVMe drive, so the driver applies NVME_QUIRK_SIMPLE_SUSPEND and
puts the drive into D3hot during s2idle. With an Intel 760p/Pro 7600p
(8086:f1a6) in D3hot, the PCH never enters S0ix: the package is in C10
for nearly all of the suspend, but the SLP_S0 residency counter does
not move. With intel_pmc_core.warn_on_s0ix_failures=1, a resume from
such a suspend logs, for example:

  intel_pmc_core INT33A1:00: CPU did not enter SLP_S0!!! (S0ix cnt=0)

and the SLP_S0 debug status shows, among others, PCIE_LOW_POWER,
USB2_SUS_GATED and MPHY_CORE_GATED as not met. Over several overnight
suspends, the battery charge dropped by 1.5-1.6 percentage points per
hour, roughly 0.8 W based on the battery's design capacity.

The platform does reach S0ix in runtime idle with the display off,
with the drive in D0. Keeping the drive in D0 during s2idle, so that
the driver sets an NVMe power state instead, restores S0ix:

  - nvme.noacpi=1: 556.8 s of S0ix in a 596.7 s suspend
  - this patch, all devices enabled in the BIOS: 556.5 s of S0ix in a
    596.5 s suspend

In both cases about 40 s of the suspend is spent outside S0ix. Over a
20,995 s (5.8-hour) suspend with this patch, the battery charge dropped
by 153 mAh, about 0.38 percentage points of the design capacity per
hour, or roughly 0.2 W.

Add this drive and laptop to the combinations that ignore
StorageD3Enable, as is already done for some Kingston and Samsung
drives. The XPS 13 7390 also shipped with other SSDs, which were not
tested, so the quirk is limited to this drive.

Tested on a Dell XPS 13 7390 (i7-10710U, BIOS 1.29.0) with an Intel
SSDPEMKF512G8 (firmware 7002), on 7.3.6 with this change applied.

The analysis that led to this change, the patch and this changelog were
produced with the help of an AI coding assistant (Claude, by Anthropic),
working from intel_pmc_core debug output, suspend traces and battery
measurements collected on the affected laptop. OpenAI Codex reviewed
the analysis and the patch.

Cc: stable@vger.kernel.org
Signed-off-by: Moncef Mechri <moncef.mechri@gmail.com>
---
 drivers/nvme/host/pci.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 076603df0..1bb88898b 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -3874,6 +3874,16 @@ static unsigned long check_vendor_combination_bug(struct pci_dev *pdev)
 		    dmi_match(DMI_BOARD_NAME, "PH4PRX1_PH6PRX1") ||
 		    dmi_match(DMI_BOARD_NAME, "PH6PG01_PH6PG71"))
 			return NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND;
+	} else if (pdev->vendor == 0x8086 && pdev->device == 0xf1a6) {
+		/*
+		 * Exclude Intel 760p/Pro 7600p from NVME_QUIRK_SIMPLE_SUSPEND
+		 * on the Dell XPS 13 7390. With the drive in D3hot the PCH
+		 * never enters S0ix in s2idle sleep, which more than doubles
+		 * the battery drain while suspended.
+		 */
+		if (dmi_match(DMI_SYS_VENDOR, "Dell Inc.") &&
+		    dmi_match(DMI_PRODUCT_NAME, "XPS 13 7390"))
+			return NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND;
 	}
 
 	/*

---
base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
change-id: 20261129-nvme-xps13-7390-quirk-50f9e84fbcf1

Best regards,
-- 
Moncef Mechri <moncef.mechri@gmail.com>



