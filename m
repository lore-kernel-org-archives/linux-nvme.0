Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7194A606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 19:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jH8DU9MA;
	dkim=pass (1024-bit key, unprotected) header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=G0b48nOZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/RcWyVhDIzSSqyvy/BB0PDd6E4m9oCyh0Mvzg7WUrPk=; b=jH8DU9MAMjeK9Liz0xJw15gndE
	MAKKHJpAHsLOeqKsARnnQ4/d7vgbo5yk5clSULKr/gdyh7NgGMJ1MydkD0zq9KcIknz23xBAskJFc
	vPI97hPXDxbKw2cBwWWaXJJXqfFA+7uiB8OmG/t7foLDaNHnfxa6sYWqgLyE4qr1gb7jjsRHDOtFs
	duFJvSEqSmH6D3bDzON7KpCOvs+nwclMNHaqv/LeihnUaSvdBzlYkQ73/SlD9AH7+9tEFlx6UhZkx
	XgoMVX3MDv+sNtFRTRTtDAPZUwcmnAPWdAI7n6dkuTPj2eWdzddUZbaIYICE5j+PikZeN5GwBvave
	rp3l78tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduS4-0000000EsGk-2oAJ;
	Wed, 16 Dec 2026 19:14:12 +0000
Received: from mail.tuxedocomputers.com ([157.90.84.7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduS1-0000000EsGH-32Fz
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 19:14:11 +0000
Received: from wsembach-tuxedo.fritz.box (business-024-134-105-141.24.134.pools.vodafone-ip.de [24.134.105.141])
	(Authenticated sender: wse@tuxedocomputers.com)
	by mail.tuxedocomputers.com (Postfix) with ESMTPA id D2D7B2FC0049;
	Wed, 16 Dec 2026 20:14:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tuxedocomputers.com;
	s=default; t=1797448443;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=/RcWyVhDIzSSqyvy/BB0PDd6E4m9oCyh0Mvzg7WUrPk=;
	b=G0b48nOZ3X2D2K7Y71DAI3D2lmbQc77qpJW4MT/1M0Z0ZOwvtVRlRMn7T9yJDAk6dt1wEv
	iu//tvi7ESXP8QknuaLCJItxbnyr+0Kfnv3T2A6f+Ntg5+HqYzINTwJpObK5o8qo47aioN
	gHkrqlgOQGIwVMuHPSlMDL9pXqIJ32U=
Authentication-Results: mail.tuxedocomputers.com;
	auth=pass smtp.auth=wse@tuxedocomputers.com smtp.mailfrom=wse@tuxedocomputers.com
From: Werner Sembach <wse@tuxedocomputers.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Georg Gottleuber <ggo@tuxedocomputers.com>,
	Werner Sembach <wse@tuxedocomputers.com>,
	linux-nvme@lists.infradead.org
Subject: [PATCH] nvme-pci: Add NVMe IDs and TUXEDO IBP Gen9/10 Intel
Date: Wed, 16 Dec 2026 20:13:33 +0100
Message-ID: <20261216191400.39429-1-wse@tuxedocomputers.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_111410_239844_18F6DC3C 
X-CRM114-Status: GOOD (  14.11  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Georg Gottleuber <ggo@tuxedocomputers.com>

TUXEDO InfinityBook Pro Gen9 Intel and Gen10 Intel consume too much power
(> 4 watts) in s0ix with various NVMe devices:
- Samsung 970 EVO Plus [144d:a808]
- Samsung 980 [144d:a809]
- Samsung 990 Pro [144d:a80c]
- Samsung 990 EVO [144d:a80d]
- WD_Black SN7100 [15b7:5045]
- WD_Blue SN5100 [15b7:5063]
- Crucial P310 [c0a9:5427]

This patch applies 'Force No Simple Suspend' quirk to achieve a sleep with
a lower power consumption (approx. 0.9 watts).

Signed-off-by: Georg Gottleuber <ggo@tuxedocomputers.com>
Cc: stable@vger.kernel.org
Co-developed-by: Werner Sembach <wse@tuxedocomputers.com>
Signed-off-by: Werner Sembach <wse@tuxedocomputers.com>
---
 drivers/nvme/host/pci.c | 44 ++++++++++++++++++++++++++++++++++++++---
 1 file changed, 41 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index cb05a0f77e150..ada0d54ff9c9f 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -3875,8 +3875,7 @@ static unsigned long check_vendor_combination_bug(struct pci_dev *pdev)
 		    (dmi_match(DMI_BOARD_NAME, "PRIME B350M-A") ||
 		     dmi_match(DMI_BOARD_NAME, "PRIME Z370-A")))
 			return NVME_QUIRK_NO_APST;
-	} else if ((pdev->vendor == 0x144d && (pdev->device == 0xa801 ||
-		    pdev->device == 0xa808 || pdev->device == 0xa809)) ||
+	} else if ((pdev->vendor == 0x144d && pdev->device == 0xa801) ||
 		   (pdev->vendor == 0x1e0f && pdev->device == 0x0001)) {
 		/*
 		 * Forcing to use host managed nvme power settings for
@@ -3887,6 +3886,27 @@ static unsigned long check_vendor_combination_bug(struct pci_dev *pdev)
 		if ((dmi_match(DMI_BOARD_VENDOR, "LENOVO")) &&
 		     dmi_match(DMI_BOARD_NAME, "LNVNB161216"))
 			return NVME_QUIRK_SIMPLE_SUSPEND;
+	} else if (pdev->vendor == 0x144d && (pdev->device == 0xa808 ||
+		   pdev->device == 0xa809)) {
+		/*
+		 * Forcing to use host managed nvme power settings for
+		 * lowest idle power with quick resume latency on
+		 * Samsung and Toshiba SSDs based on suspend behavior
+		 * on Coffee Lake board for LENOVO C640
+		 */
+		if (dmi_match(DMI_BOARD_VENDOR, "LENOVO") &&
+		    dmi_match(DMI_BOARD_NAME, "LNVNB161216"))
+			return NVME_QUIRK_SIMPLE_SUSPEND;
+		/*
+		 * TUXEDO IBP 14/15 Gen9 and IBP 14/15 Gen10 Intel:
+		 * Exclude some NVMes from NVME_QUIRK_SIMPLE_SUSPEND because
+		 * of high power consumption in s0ix.
+		 * - Samsung 970 EVO Plus [144d:a808]
+		 * - Samsung 980 [144d:a809]
+		 */
+		if (dmi_match(DMI_BOARD_NAME, "GXxMRXx") ||
+		    dmi_match(DMI_BOARD_NAME, "XxAR4NAx"))
+			return NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND;
 	} else if (pdev->vendor == 0x2646 && (pdev->device == 0x2263 ||
 		   pdev->device == 0x500f)) {
 		/*
@@ -3912,7 +3932,25 @@ static unsigned long check_vendor_combination_bug(struct pci_dev *pdev)
 		    dmi_match(DMI_BOARD_NAME, "NS5X_NS7XAU") ||
 		    dmi_match(DMI_BOARD_NAME, "PH4PG31") ||
 		    dmi_match(DMI_BOARD_NAME, "PH4PRX1_PH6PRX1") ||
-		    dmi_match(DMI_BOARD_NAME, "PH6PG01_PH6PG71"))
+		    dmi_match(DMI_BOARD_NAME, "PH6PG01_PH6PG71") ||
+		    dmi_match(DMI_BOARD_NAME, "GXxMRXx") ||
+		    dmi_match(DMI_BOARD_NAME, "XxAR4NAx"))
+			return NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND;
+	} else if ((pdev->vendor == 0x144d && pdev->device == 0xa80c) ||
+		   (pdev->vendor == 0x15b7 && (pdev->device == 0x5063 ||
+		    pdev->device == 0x5045)) ||
+		   (pdev->vendor == 0xc0a9 && pdev->device == 0x5427)) {
+		/*
+		 * TUXEDO IBP 14/15 Gen9 and IBP 14/15 Gen10 Intel:
+		 * Exclude some NVMes from NVME_QUIRK_SIMPLE_SUSPEND because
+		 * of high power consumption in s0ix.
+		 * - Samsung 990 Pro [144d:a80c]
+		 * - WD_Black SN7100 [15b7:5045]
+		 * - WD_Blue SN5100 [15b7:5063]
+		 * - Crucial P310 [c0a9:5427]
+		 */
+		if (dmi_match(DMI_BOARD_NAME, "GXxMRXx") ||
+		    dmi_match(DMI_BOARD_NAME, "XxAR4NAx"))
 			return NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND;
 	}
 
-- 
2.43.0


