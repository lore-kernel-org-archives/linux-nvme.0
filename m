Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E582606A69C
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 16:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VGHGROCs;
	dkim=pass (2048-bit key) header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=pu/x9ILG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZkTY2UiF5vKo5jq7/i81H3aIpYr2JZw50b24xGqldD0=; b=VGHGROCscWIhxY
	DQ6VtUos7ASxVr66qukw9bu748F0ZsOHSf/6bxj2KH6QFahTdcvRdCpCLEhu3FVndLNat1IRdsdb6
	lRqBoVVaVS/gD60n4i4a0eBFZaE4xI4OsjBORia3QfLXlo4B7C48r9GjcO4sRffN2fOLEEvEZddps
	V5hgBJIb5hqDqpX78kwBxsF1XxaMdE56QAz3xADRYH/NfzKUcIeiHL6Trd6sBNzpPTq8UC2thi5cD
	Kd2yiTxnEqBhvG4nPAM54mWaITNrS0skt1mDuEhNJyVqaOvYjt/8hj8OqhG6LrZalbGXXn3Up7Fxv
	6Vb42cai/mRJI1k3TTlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDP6-00000002YTr-44V9;
	Mon, 28 Dec 2026 16:16:56 +0000
Received: from mail.ptr1337.dev ([202.61.224.105])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDP0-00000002YQl-32v3
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 16:16:52 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 894042825EA;
	Mon, 28 Dec 2026 17:16:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cachyos.org; s=dkim;
	t=1798474608; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=ZkTY2UiF5vKo5jq7/i81H3aIpYr2JZw50b24xGqldD0=;
	b=pu/x9ILG0Ed5q0mtcuLesi5ilhqSFmtmdj5hvxlLGsIQfQv7afJ4uQMFPOsguXFusr+tWs
	wmiPcabgZ6QSx1xns7Bs+RY4XfLu7EZwap7S3bIfTwC9I/zMxVcZx/IllPTO2Im0fK++tr
	tvwIakkSUM9G35+PETwHSIUqfrnGJuPkcrRPwNJosM9qEP8cpXhN1BJvLJTSmnibibtEr8
	clEXoqPThV9NbAb4WFyo6eQWe4ezX9Pvw3tbgyCrJ+nmi12wseP53k2DAZX8WLMPiNmqG2
	XQ7c87XW21pIq76w9C2rzcaKMByINF0nqK2bnga4ihWXyTrnG5xik+3JwiW+Rw==
From: Peter Jung <ptr1337@cachyos.org>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	regressions@lists.linux.dev
Subject: [PATCH 3/4] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV3
Date: Mon, 28 Dec 2026 17:16:31 +0100
Message-ID: <20261228161632.188571-4-ptr1337@cachyos.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228161632.188571-1-ptr1337@cachyos.org>
References: <20261228161632.188571-1-ptr1337@cachyos.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_081650_926150_9BDE46AF 
X-CRM114-Status: GOOD (  11.99  )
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
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A Kingston NV3 (2646:5028, firmware SDQ00103) triggered AMD-Vi
faults on two boots of 7.4. Btrfs also reported checksum errors.
Neither symptom occurred on 7.3.10.

Removing the DMA mapping size clamp allows page-aligned 132 KiB
requests that fill a 256-byte PRP list. Align small descriptors to
512 bytes to prevent a full list from ending at a page boundary.

The reporter saw no faults or new checksum errors in about 12 hours
with nvme.quirks=2646:5028:dmapool_align_512. A downstream kernel
with this table entry also ran clean for seven hours with the
override removed and IOMMU translation enabled.

Fixes: 2e8e30b3cf9f ("Revert "nvme-pci: clamp max_hw_sectors based on DMA optimized limitation"")
Closes: https://github.com/CachyOS/linux-cachyos/issues/1263
Link: https://github.com/CachyOS/linux-cachyos/issues/1263#issuecomment-8049493302
Cc: stable@vger.kernel.org
Signed-off-by: Peter Jung <ptr1337@cachyos.org>
---
 drivers/nvme/host/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 0a2627088a9a..3010fb49c9d3 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4519,6 +4519,8 @@ static const struct pci_device_id nvme_id_table[] = {
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
 	{ PCI_DEVICE(0x2646, 0x501E),   /* KINGSTON OM3PGP4xxxxQ OS21011 NVMe SSD */
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
+	{ PCI_DEVICE(0x2646, 0x5028),   /* Kingston NV3 */
+		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x2646, 0x502F),   /* KINGSTON OM3SGP4xxxxK NVMe SSD */
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
 	{ PCI_DEVICE(0x1f40, 0x1202),   /* Netac Technologies Co. NV3000 NVMe SSD */
-- 
2.98.0


