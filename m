Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691C9606A682
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 20:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aOzcgVUc;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aEoFz0nn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iHtnIGyxa/loFuFV6ahAjlJ09nqEUE6OxEOC9f478jg=; b=aOzcgVUc9vlj/C
	CIEQKWcjUaw6o2/hIgpIr0MmjYZ49oY7JRpMwbrIEdaKLen/+H1acbJ32oaM2D29EkLwHnEmjJraY
	R63g5oucM02gmIMOxICqalp9HV+CKngq3Snt2nt7DljlVUvmJZqAKHwL/rDFIbQSQA/UnKppJDw9c
	4wtcAS3nVAQIQPgrvsdb+wQQziGBneNJEt0cNjRJWjNqB1d0cHGFNCX/p63HnW/lmUgrCFeGQmafd
	bQi+ZPkcxuSNYzlIZkSxVf3jwN6k2sWgITwDFlQoVY5egJakHgsSMMDarpzJT7w1y4oXIsw8BHStK
	O1RudjxRqKzCwbs52x4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHcj-00000002r9k-0H8H;
	Mon, 28 Dec 2026 20:47:17 +0000
Received: from mgamail.intel.com ([192.198.163.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHcf-00000002r7d-0uxk
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 20:47:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798490833; x=1830026833;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=iHtnIGyxa/loFuFV6ahAjlJ09nqEUE6OxEOC9f478jg=;
  b=aEoFz0nnU4V6jNZBAFhmVzUawf1lIg/WcEyLxxGigt4sKyyzcaSV8J1c
   w/ADLP7aOsFwKdBcKtV+raufb5nZe5ANuDY4bdhcHomkirzvsEoBPbFWm
   h2qnyDqQ5zCHJLNH77xRmIq+unJfBRZDxyJSV5E+xP/UEUTzLuRYCvHjI
   bFC5v+YnohzGF50K8Jjn2ZfPJagYJ2kQCLNpddQNh6SsmrMkVNCZAIFD8
   H45CTUhgXpLM+UaMHbfOspLuDetGYGVptGNExIKHWP2DwBEF/ydLN1xBV
   kNmaC2QB6Ywi/U9HbiympBuVgLFdQDhV9RJPHFfdxvX4Zjcvpc6zdySAP
   A==;
X-CSE-ConnectionGUID: AVDV9kvhQsqkuAWqAXbAAQ==
X-CSE-MsgGUID: +BVpTjY4R6GJuybZaAG+Og==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7396570"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7396570"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 12:42:58 -0800
X-CSE-ConnectionGUID: HgC27iHeSaWc0g+3yp8/NA==
X-CSE-MsgGUID: zA8fqWHmQAC/SSng/dbqog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="20179429"
Received: from ubuntu.igk.intel.com ([10.102.114.174])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 12:42:55 -0800
From: Szymon Durawa <szymon.durawa@linux.intel.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Len Brown <lenb@kernel.org>,
	Lukas Wunner <lukas@wunner.de>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Nirmal Patel <nirmal.patel@linux.intel.com>,
	linux-acpi@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Szymon Durawa <szymon.durawa@linux.intel.com>
Subject: [PATCH 2/2] ACPI: PM: Honour StorageD3Enable of the DMA device for devices below VMD
Date: Mon, 28 Dec 2026 23:11:33 +0000
Message-ID: <20261228231133.337933-3-szymon.durawa@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228231133.337933-1-szymon.durawa@linux.intel.com>
References: <20261228231133.337933-1-szymon.durawa@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_124713_270514_8772EAFE 
X-CRM114-Status: GOOD (  14.51  )
X-Spam-Score: -5.5 (-----)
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Storage devices below Intel VMD have no ACPI companion of their own (at
most the root ports below VMD have one, see vmd_acpi_find_companion()).
Firmware declares StorageD3Enable once on the VMD controller instead
(e.g. \_SB.PC00.VMD0._DSD), so acpi_storage_d3() returns false for them
and the nvme driver keeps the drives in D0 during suspend-to-idle. On
Nova Lake-S desktops with VMD and Modern Standby, this keeps PS_ON#
asserted in s2idle.

For PCI devices, read StorageD3Enable from the companion of
pci_real_dma_dev(), which is the VMD controller for devices below VMD
and the device itself otherwise. Non-PCI devices (e.g. AHCI controllers
bound by ahci_platform) keep using their own companion.

Tested by the reporter on Nova Lake-S (the drive enters D3hot and PS_ON#
de-asserts in s2idle) and on Arrow Lake-S (drives below VMD enter D3 and
resume correctly).

Signed-off-by: Szymon Durawa <szymon.durawa@linux.intel.com>
---
 drivers/acpi/device_pm.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/acpi/device_pm.c b/drivers/acpi/device_pm.c
index d975700936e8..43164b6b9133 100644
--- a/drivers/acpi/device_pm.c
+++ b/drivers/acpi/device_pm.c
@@ -15,6 +15,7 @@
 #include <linux/acpi.h>
 #include <linux/export.h>
 #include <linux/mutex.h>
+#include <linux/pci.h>
 #include <linux/pm_qos.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
@@ -1526,15 +1527,23 @@ EXPORT_SYMBOL_GPL(acpi_dev_pm_attach);
  * Although the property has storage in the name it actually is
  * applied to the PCIe slot and plugging in a non-storage device the
  * same platform restrictions will likely apply.
+ *
+ * For a PCI device, the property is read from the ACPI companion of
+ * pci_real_dma_dev(), which is the device itself unless its DMA is handled
+ * by another PCI device (e.g. an Intel VMD controller, on which firmware
+ * describes the policy for all devices below it).
  */
 bool acpi_storage_d3(struct device *dev)
 {
-	struct acpi_device *adev = ACPI_COMPANION(dev);
+	struct acpi_device *adev;
 	u8 val;
 
 	if (force_storage_d3())
 		return true;
 
+	if (dev_is_pci(dev))
+		dev = &pci_real_dma_dev(to_pci_dev(dev))->dev;
+	adev = ACPI_COMPANION(dev);
 	if (!adev)
 		return false;
 	if (fwnode_property_read_u8(acpi_fwnode_handle(adev), "StorageD3Enable",
-- 
2.43.0


