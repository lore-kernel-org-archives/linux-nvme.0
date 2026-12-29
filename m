Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D305F606A335
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 09:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bpg4s8FE;
	dkim=pass (2048-bit key) header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=PtFdGvA/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VBHkWQYVCzczevtZWf66evk+T1nr9i5Gi28hJR/x50s=; b=bpg4s8FEFKErs3
	gbEwY73bi57pJVmRcnO96M2KTNwCD0x8YxeSpTRTz1smgxKX9TbM7/J/UnakE0HuZSn1+Y28ZeQKe
	XJmHOAWHFHWRXtXpMnIecHWcLgno55A/piN5h7rOqqSliC2j9u/QWzNKEq1Ir9sVmHNA78eBfpBY/
	fNrqD0m/VUeRRUktdXNGtAwNeDXR8jpb8XsXqIppkNrBJHigXQ6hjh4QlyQ9RDPSFDzAMWimRuKhi
	CS1N4iz0j+GejRiBAgwufZXO12uJMPCRjpKgWSFx3SgIvm653g/PU1lA4SQTO5sDDw00Kwiew9wkm
	D29LpN4mxrA6N75f87Dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTWS-00000003j2e-2BJx;
	Tue, 29 Dec 2026 09:29:36 +0000
Received: from mail.ptr1337.dev ([202.61.224.105])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTWP-00000003iyy-0sEX
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 09:29:34 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 286A3282594;
	Tue, 29 Dec 2026 10:29:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cachyos.org; s=dkim;
	t=1798536571; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=VBHkWQYVCzczevtZWf66evk+T1nr9i5Gi28hJR/x50s=;
	b=PtFdGvA/AJcbnN1aOb4N0CFaYmrHZkXltvX8Q2sCawZI3QLSZ20t85OOrnBK2QrenuASHn
	gOMVvrdLwV3zdBlAiEI6+NHRm9EiUAWZqY+fUmFZyP7Cdzwm0GabsXdmukx58tUkNgULAw
	FDdjVtkq11P0y4dsg1Euk8zE7hOOJqObobYFTqmk/OxMe4q5tMtltxOy86vhU1fFcIJbCP
	uHwBp4u+u95tNcL9KDTdXeqHWPyCJKcVC0cdqqAX871dyWv9HQ0Y8t+Tsqbt3nWqU93s6Y
	QiJB6n+pLgXPiqLAH5XrROcj6r6FnUBmGoNlO0UXyDCi3qFchzfPGql4vDQ6dw==
From: Peter Jung <ptr1337@cachyos.org>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Laurence Oberman <loberman@redhat.com>,
	regressions@lists.linux.dev
Subject: [PATCH 3/3] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for YMTC PC41Q
Date: Tue, 29 Dec 2026 10:29:14 +0100
Message-ID: <20261229092914.79885-4-ptr1337@cachyos.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229092914.79885-1-ptr1337@cachyos.org>
References: <20261229092914.79885-1-ptr1337@cachyos.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_012933_416856_7FC4E809 
X-CRM114-Status: GOOD (  12.76  )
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
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A YMTC PC41Q-2TB-B (1e49:1081) logged 2,361 AMD-Vi IO_PAGE_FAULT
events in a single boot on a Strix Halo system running 7.4.

The reporter enabled nvme.quirks=1e49:1081:dmapool_align_512 and
restored the request limit to 256 KiB. No further faults appeared
in seven hours.

Set the same quirk in the PCI ID table to prevent a full 256-byte
PRP list from occupying the last slot in a 4 KiB page.

Link: https://github.com/1bit-MONSTER/engine/issues/2478
Link: https://github.com/1bit-MONSTER/engine/issues/2478#issuecomment-7054885049
Cc: stable@vger.kernel.org
Signed-off-by: Peter Jung <ptr1337@cachyos.org>
---
 drivers/nvme/host/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 482caeb1dc27..2e7eb011b2cf 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4557,6 +4557,8 @@ static const struct pci_device_id nvme_id_table[] = {
 		.driver_data = NVME_QUIRK_NO_DEEPEST_PS, },
 	{ PCI_DEVICE(0x1e49, 0x0041),   /* ZHITAI TiPro7000 NVMe SSD */
 		.driver_data = NVME_QUIRK_NO_DEEPEST_PS, },
+	{ PCI_DEVICE(0x1e49, 0x1081),	/* YMTC PC41Q */
+		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x1fa0, 0x2283),   /* Wodposit WPBSNM8-256GTP */
 		.driver_data = NVME_QUIRK_NO_SECONDARY_TEMP_THRESH, },
 	{ PCI_DEVICE(0x025e, 0xf1ac),   /* SOLIDIGM  P44 pro SSDPFKKW020X7  */
-- 
2.98.0


