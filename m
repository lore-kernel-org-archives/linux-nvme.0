Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D51F3606A683
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 20:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g48JWHGw;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lxNBxS66
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0ST/V23Mk53etXvkiDEqXMJpTcLONpYIhSw5s6bIuMU=; b=g48JWHGwhEUPNhuOgM8mUs2BIc
	QeJcerahBHupIKa5oXwTTh3EuvdFLzBW+1iai3YCRQhp5gsQxVG/7ULvVPaBcAZ/spwQfiUG3qZBT
	eooyCplITb2GMcxesupCoHVcRb9GDdzgFeMrel+FMco2Q7oLCnS91hpfxrbAp9mMaYyjqJuZXbo7D
	TpXqJq/EiBnQ0j9JS5HpIgOhSHv8qGCjqJv6Q6WE88X5Al2ogD2ypOB6KGGAvTbRyMnffGVhClRoj
	9+vbXuxWm2PY4zINlY/0bNbC4DWmwfErSdd0TcCaKhBHJSP5EWx8gtAHbYO35ho8qcUn5OOyD66EE
	jg9E1zig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHcf-00000002r8W-3XOx;
	Mon, 28 Dec 2026 20:47:13 +0000
Received: from mgamail.intel.com ([192.198.163.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHcd-00000002r7d-1gC3
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 20:47:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798490832; x=1830026832;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=0ST/V23Mk53etXvkiDEqXMJpTcLONpYIhSw5s6bIuMU=;
  b=lxNBxS66pdwaM8o1i8yaZOEe6ae60LVsoPOaMXjG1taPd7Dq8oEpIasg
   XK8bizCARrtCRPBFnkVdOcpLa3M5dl3ZaoDxcqTDk5fVUk3BRkrNCw2DE
   mX80hqAQM92X6XOg/6WTgJJgf3OPl01WwRrbWgMcM5b0UEeL0inZOVAhP
   9FOItk3wFkO6YVx71M+rZR5jGalKi09SAV+Iw4fht4LuS/whWhNhLRPnc
   1Xj6K8H8YC3OK8m98Bs1GdieLVGCqykqnCyK77LKpYNBKjWfxkw52ERa3
   hCvukLBy9LDq35yv4CL/ku0CIjuP+cAC9qPh/LpPT3jhcBKHhnoy2EDtO
   g==;
X-CSE-ConnectionGUID: /tUbKng7Rm+ty3zqlUsfKw==
X-CSE-MsgGUID: JfO3bTgZRcWzv294SsUovA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7396544"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7396544"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 12:42:53 -0800
X-CSE-ConnectionGUID: NAXK32brQK+00a4LJ60cqA==
X-CSE-MsgGUID: z0FVipOhThqkEJfUyq3H9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="20179423"
Received: from ubuntu.igk.intel.com ([10.102.114.174])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 12:42:50 -0800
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
Subject: [PATCH 0/2] ACPI: PM: Honour StorageD3Enable for devices below VMD
Date: Mon, 28 Dec 2026 23:11:31 +0000
Message-ID: <20261228231133.337933-1-szymon.durawa@linux.intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_124711_459843_D5B5B3B6 
X-CRM114-Status: UNSURE (   7.62  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Storage devices below Intel VMD have no ACPI companion of their own, so
acpi_storage_d3() ignores the StorageD3Enable property that firmware
puts on the VMD controller, and the drives stay in D0 in s2idle.

Patch 2 reads the property from the companion of pci_real_dma_dev().
Patch 1 adds a !CONFIG_PCI stub for it, so patch 2 needs no #ifdef.
Patch 2 depends on patch 1, so it would be easiest to take both through
the ACPI tree.

Szymon Durawa (2):
  PCI: Add pci_real_dma_dev() stub for CONFIG_PCI=n
  ACPI: PM: Honour StorageD3Enable of the DMA device for devices below
    VMD

 drivers/acpi/device_pm.c | 11 ++++++++++-
 include/linux/pci.h      |  5 +++++
 2 files changed, 15 insertions(+), 1 deletion(-)


base-commit: 7161004595a766697526af856704f9cebad77ff6
-- 
2.43.0


