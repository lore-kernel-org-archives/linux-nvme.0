Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 087D5606A693
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 20:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MHBnlNsS;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a3+DyAB7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FKkSldHVgajy43jCPHGYhnlE0tQfpPWKUDEL7SARmd4=; b=MHBnlNsS1Fz131
	j5ZvKKDtp2Wzt7vnONuIAoxVDNfLXkImFhi+BDEO3P+mX6g20/OIcB7DVazdexsSEN1DTMIg15ziO
	gB72DYCR0hOiHLKXuiX+9ibXPXDL9ifeWYaLqV+CVfs34CiyGsfklj5hud8unqK4uy5gxea06X8eo
	QY91naj9GTG9oonuW/rmtMK1KGLF1fSty7hFr/e8yefp6v5MlcXh69Fv031cjz6da8LB1qP394zwv
	GFLNms7v7NdmyqrtvVIoel+HrZah9gy6ngW9STHgT2fhR0LnDAxYb2tMxN6HHYPldmi4ix47X+BC0
	H5lu+inz3isl4RWmDBrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHcg-00000002r8j-43QP;
	Mon, 28 Dec 2026 20:47:14 +0000
Received: from mgamail.intel.com ([192.198.163.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHce-00000002r7r-0C9z
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 20:47:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798490832; x=1830026832;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=FKkSldHVgajy43jCPHGYhnlE0tQfpPWKUDEL7SARmd4=;
  b=a3+DyAB73aYYEo4Edi8PJPFF0tdmGEcc9mVjRUKXOI35s5/G8BPo9PT8
   dhn9/uUUSfI5OGYoyF9YHc4ayHQM93v9wVunKH8Tm0HfHO50Y3yOcwHPO
   MT9+qLPP/y9njqcp7+pJnkHcwxiiaxBz0HCaeXLzB8aBK/Cq7jD3B83lH
   1QbKjler7uV2hekzd1S8xhdCzEZnPDriCoRgGXiBzhtgkjBZcjLImpYTN
   yLfRWCj1RduMY+41DsHzTouTeRGj7lMmewOzpYpjVyI3S2Ig8fUBd+/lq
   u0ZL45c8LIKyQbjyuF24+CpKfsHw9IyC7dVeMfZbZlU4lwRFVPZGiBawn
   A==;
X-CSE-ConnectionGUID: +uo5l9ODQ7+3qVPXMH+V0w==
X-CSE-MsgGUID: mVOK2WYdR5e+SNDhLG71sw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7396555"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7396555"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 12:42:55 -0800
X-CSE-ConnectionGUID: mNVqNjuSSOyuJpPAiqqUCg==
X-CSE-MsgGUID: iP6+JVOjRv+jiWGG/Vl7bw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="20179426"
Received: from ubuntu.igk.intel.com ([10.102.114.174])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 12:42:53 -0800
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
Subject: [PATCH 1/2] PCI: Add pci_real_dma_dev() stub for CONFIG_PCI=n
Date: Mon, 28 Dec 2026 23:11:32 +0000
Message-ID: <20261228231133.337933-2-szymon.durawa@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228231133.337933-1-szymon.durawa@linux.intel.com>
References: <20261228231133.337933-1-szymon.durawa@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_124712_114601_74A09DAB 
X-CRM114-Status: GOOD (  10.63  )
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

pci_real_dma_dev() is only declared for CONFIG_PCI=y, so callers outside
the PCI core that are built with CONFIG_PCI=n have to wrap it in #ifdef.

Add a stub to the !CONFIG_PCI section which returns the device passed to
it, matching the default (__weak) implementation. This allows
acpi_storage_d3() to use it without #ifdef in the next patch.

Suggested-by: Lukas Wunner <lukas@wunner.de>
Signed-off-by: Szymon Durawa <szymon.durawa@linux.intel.com>
---
 include/linux/pci.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/linux/pci.h b/include/linux/pci.h
index 4c1b1e557a60..0b0eda10d72e 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -2301,6 +2301,11 @@ static inline unsigned int pci_irq_type(struct pci_dev *pdev)
 {
 	return 0;
 }
+
+static inline struct pci_dev *pci_real_dma_dev(struct pci_dev *dev)
+{
+	return dev;
+}
 #endif /* CONFIG_PCI */
 
 /* Include architecture-dependent settings and functions */
-- 
2.43.0


