Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10F0606A682
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 16:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ppq5qfHM;
	dkim=pass (2048-bit key) header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=qEjQpzI+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6qFUWV1CDR7kQkCTs9BP5Io2kq3ns/VzU9KV3T/b15U=; b=Ppq5qfHMirEbkK
	Zr+O7WcJEeShuxVOyUfRy5jYDb41DJemrrsn4VQUirZMWOIbu2fh0Nw4c6fdNm93h0cv2rBTfezPx
	A/lKTSYCDQnnk9Mi0zLfTG1TEgkPFxKrfVQ6uJMRvXdxXvohvek7Au9S3ywJOawyLDtp8jsXxL2Om
	YTL2+rTAzzTChftfDr6W3eT/7NlZxairVOtvpTSOOhsIaA2gSows3fzcnXxHGyKF5L7k+X0ebSIX/
	cyE9uWzVv189rdRgZS8UM8EzAhhgRMDZP2pcJG3zDTF3+Fs04dFRcEl/0BrQhN+YiRjPnDpn30Ryg
	iysgS8aiYe0VhaOH1e3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDP2-00000002YS1-2C0F;
	Mon, 28 Dec 2026 16:16:52 +0000
Received: from mail.ptr1337.dev ([202.61.224.105])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDOz-00000002YQF-0xq7
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 16:16:51 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C101A2825DE;
	Mon, 28 Dec 2026 17:16:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cachyos.org; s=dkim;
	t=1798474607; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=6qFUWV1CDR7kQkCTs9BP5Io2kq3ns/VzU9KV3T/b15U=;
	b=qEjQpzI+ZYTwVcoxZJ5jjKkyk44e87nV8PQYH7BISTjcOc9uXzi66YmjuIPIZIl7dRYd+T
	IkATJcanf4vpRnlx7xKqtvkzkDVrSSul6vHmDjL1N/2xMnMlDhY2czU4Z9f7bc3lVHbOVo
	Uv4D115+4+pAC3nWQw2Sa8ajnj0Qk9bfApE0sb3xIk5gfxnxa86lgzclNktTu2BnA2kTU0
	W0iVIBeuHau/gJidmfKwt0iPtQDYIb+4F+/QeEMdZr2vsGwZgppPvseMxdC79FFMlfxdgF
	RmoHAjSU1t3LppjKvTwAzy7Qep13wkYy3tu6poFgi2A8XX1MhTBRVFYzf6y/pA==
From: Peter Jung <ptr1337@cachyos.org>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	regressions@lists.linux.dev,
	BadgyHedgehog <BadgyHedgehog@proton.me>
Subject: [PATCH 2/4] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV2
Date: Mon, 28 Dec 2026 17:16:30 +0100
Message-ID: <20261228161632.188571-3-ptr1337@cachyos.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228161632.188571-1-ptr1337@cachyos.org>
References: <20261228161632.188571-1-ptr1337@cachyos.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_081649_453098_AF0F1951 
X-CRM114-Status: GOOD (  12.27  )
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

A Kingston NV2 (2646:5017, firmware SBM02103) logged 164 AMD-Vi
faults in five hours on 7.4. The maximum request size had increased
from 128 KiB to 256 KiB since 7.3. On another NV2 with the same
firmware, 1,500 random 132 KiB direct reads reproduced about ten
faults per run.

A page-aligned 132 KiB read fills a 256-byte PRP list. Align small
descriptors to 512 bytes to keep such lists away from the end of
the page. With dmapool_align_512 enabled, the first drive logged
no faults during 1.7 TB of reads and 180 GB of writes, and the
second no longer reproduced the faults with fio.

Fixes: 2e8e30b3cf9f ("Revert "nvme-pci: clamp max_hw_sectors based on DMA optimized limitation"")
Reported-by: BadgyHedgehog <BadgyHedgehog@proton.me>
Closes: https://lore.kernel.org/linux-nvme/z9X39ZW_RD7Ta0u5QaexrUpJr56-wESoacLbT3UM3iCK2wHZxOF65ALfejyvBQrztAudXAPCdvW9NMGkKXg2hhIjhgtCSO3p1QZK64jmSWo=@proton.me/
Link: https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8059598070
Cc: stable@vger.kernel.org
Signed-off-by: Peter Jung <ptr1337@cachyos.org>
---
 drivers/nvme/host/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 73a96c8296ad..0a2627088a9a 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4511,6 +4511,8 @@ static const struct pci_device_id nvme_id_table[] = {
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
 	{ PCI_DEVICE(0x2646, 0x5016),   /* KINGSTON OM3PGP4xxxxP OS21011 NVMe SSD */
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
+	{ PCI_DEVICE(0x2646, 0x5017),	/* Kingston NV2 */
+		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x2646, 0x501A),   /* KINGSTON OM8PGP4xxxxP OS21005 NVMe SSD */
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
 	{ PCI_DEVICE(0x2646, 0x501B),   /* KINGSTON OM8PGP4xxxxQ OS21005 NVMe SSD */
-- 
2.98.0


