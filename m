Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7011A606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 03:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0n2b9BKi;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=E/Mt7PHN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=m0OlP+Sh3Jhb8xJ6v6EGDbeQ4k/B5YAQDDP0JH6noQw=; b=0n2b9BKiaKsPYhQXX298egMScc
	aHGzwcpXZGCR3uUuTlgHzHei9lBlrLdOR14ESH1eXsdJ/j6qBhOz2M9i6rrbGEACnlKcW63HYAHXu
	CkGN50n2+Uueob24njyqxob6Za/Mx5y0hXCm6AcNRGY5dvijptsrcrrr1HBIHu3d7/UCo5+yC4HuA
	JHUPBtwzhJGuXQnty2eLZxeKbs69Pqj1x27XyYpy5+aoMdiNZoaPK4Q1hKc/36b7ETKR0I97DmEsj
	+M13R8Dqnw10tuQgywqCBeq3ldG9jr6e+TipsvzEvjxLEPgSHFc2dby+2Kte8DBL2MiT30qnmD1LX
	HHEdwO7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikS8-000000050Ik-3waw;
	Wed, 30 Dec 2026 03:34:16 +0000
Received: from mailout-l3b-97.contactoffice.com ([212.3.242.97])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikS6-000000050HV-0jAo
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 03:34:16 +0000
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id 47523242E;
	Wed, 30 Dec 2026 04:34:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1798601645;
	s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com;
	h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From;
	bh=m0OlP+Sh3Jhb8xJ6v6EGDbeQ4k/B5YAQDDP0JH6noQw=;
	b=E/Mt7PHNKv+gfadkwU/AdrFdTSBV7mHuBoHTjjI2bsuVNbXOEtvJ7yu/BhONpvN6
	rgjIriga+a6ucPQxC6E+NIrwY6xxlt0gD0KIFoDjX+s1/fVn5gGBx5LH9g0owsBhieS
	rMcOsKnBBMIUJ2ZV8pX9bnxZD6SyxiOMPDPQ+Pwg0ZVMHQ3gor8HpoYlWg07mgjmEMr
	K9u+lO8fQbvPf3D8fdCGKyaYoq2sZSwwMW6/plUYNquAHhiwbPERpQSpa9Cfkq6LtJI
	xJ1x5HO9554HwDqtSaekyYDNiCjx9MHgohg6eEWx27w1BZnOlFS4W7047FYUJ2RUqht
	CHyiwSwu/A==
Received: by smtp.mailfence.com with ESMTPSA ; Wed, 30 Dec 2026 04:34:04 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV3 (2646:5025)
Date: Wed, 30 Dec 2026 04:34:05 +0100 (CET)
Message-ID: <20261230033352.10149-1-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CO-INDEX: uLZl8B+QhtEKUEyn8jq52mQITbTN8316U8Mft6NIzjc=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_193414_650752_FD086E2B 
X-CRM114-Status: GOOD (  11.80  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A Kingston NV3 with PCI ID 2646:5025 (KINGSTON SNV3S2000G, TC2201
controller, firmware P3BR0A27) logged 580 page-aligned AMD-Vi
IO_PAGE_FAULT events (flags=0x0000) across 16 of 24 boots on v7.4
(68.4 hours), and none on v7.3 (4 boots) or v7.2 (31 boots). On a
faulting boot, the fault address matched the exclusive end of a 4 KiB
small NVMe descriptor pool page.

With nvme.quirks=2646:5025:dmapool_align_512 on the same v7.4 kernel,
4 boots totaling 9.8 hours (including a kernel build on the root
filesystem) logged zero faults.

Add NVME_QUIRK_DMAPOOL_ALIGN_512 for 2646:5025 alongside the existing
2646:5028 Kingston NV3 entry.

Cc: stable@vger.kernel.org
Signed-off-by: Brian Witte <brianwitte@mailfence.com>
---
 drivers/nvme/host/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index d594160b14e5..e4c45c46b5c4 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4523,6 +4523,8 @@ static const struct pci_device_id nvme_id_table[] = {
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
 	{ PCI_DEVICE(0x2646, 0x501E),   /* KINGSTON OM3PGP4xxxxQ OS21011 NVMe SSD */
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
+	{ PCI_DEVICE(0x2646, 0x5025),   /* Kingston NV3 (TC2201) */
+		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x2646, 0x5028),   /* Kingston NV3 */
 		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x2646, 0x502F),   /* KINGSTON OM3SGP4xxxxK NVMe SSD */

base-commit: 64e4446f19f661322bbf332b8f656e564fda1b18
-- 
2.47.3


