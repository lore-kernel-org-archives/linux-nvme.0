Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C3B606A683
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 16:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=43YSZYNx;
	dkim=pass (2048-bit key) header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=mSdEH7jH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BP6EjvlsUfcz+cF87vBgyg+Bz5zthPLhvWFZsUCnIeg=; b=43YSZYNxBqAq89
	Jvv3kuQzctwfUaU6ULigKz3zXI21aBPWu7CsQnEyrxhwUg6J8LSJOzfWEI2N3BGkwGl2IxUTg4ter
	6TP8yi91h6CavpFrN2GsnrgcvcnYnj1Wf6vRHC289zB/N2jt+BBRttBJhNlmhiZ47EqKKAbFsRmFO
	QmqQnBpnBWcMYtasfnHKSX1vK5s4MREzSzL3yr4yprqEMF8gE1jMP9IFHQJ7jGnoOh9TKNaScn71m
	0qziN0rkPcjqzEb5gzrVC6EBy8v8BXdH9B9tANvKuMsojJenL7wufr8MGLLBbgQHk39fTXqbNQunW
	EISfxxvlP/KZS5bdjIGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDP7-00000002YUE-0ehc;
	Mon, 28 Dec 2026 16:16:57 +0000
Received: from mail.ptr1337.dev ([202.61.224.105])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDP1-00000002YRB-3wAj
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 16:16:53 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C429B2825E3;
	Mon, 28 Dec 2026 17:16:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cachyos.org; s=dkim;
	t=1798474610; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=BP6EjvlsUfcz+cF87vBgyg+Bz5zthPLhvWFZsUCnIeg=;
	b=mSdEH7jH+mlV27v/YsqWcemDFV1/j0fATUhZE7TFT57/zjh5eYGvQW7WSs7yfnmUaOftFm
	b3zVTLsaVMgakOi1C1zfOVS6pt4I/krlp/Bn2uuhsi8uyCaF1fE9G+oNArMZOIBCpR0VQV
	p4FK05zNnezFNLOG54eBs0ndsk5FPmBLLMOWV+h1ny7xPQXgShTM/0eL67jllazyOU/TBK
	Ja/N1oEBljhSlhCO6X6RibzMwDUOwO+CUqCZ8IpkpDDcXKS8uJlMOtRJPvJYU/yEGad9+G
	D1CkqBSdoo+f79vvaLseSaA2iCvDTBv4CkeYubWDv3mjZvdBSfVFgS2hjkGTnA==
From: Peter Jung <ptr1337@cachyos.org>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	regressions@lists.linux.dev
Subject: [PATCH 4/4] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for ADATA LEGEND 800
Date: Mon, 28 Dec 2026 17:16:32 +0100
Message-ID: <20261228161632.188571-5-ptr1337@cachyos.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228161632.188571-1-ptr1337@cachyos.org>
References: <20261228161632.188571-1-ptr1337@cachyos.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_081652_173117_125C5670 
X-CRM114-Status: GOOD (  12.89  )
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

An ADATA LEGEND 800 (1cc1:627a, firmware V1122B0) logged seven
AMD-Vi faults within eight seconds on 7.4. The reporter reproduced
the faults with concurrent NVMe passthrough reads that filled all
32 entries in a small PRP list. The passthrough test bypassed the
queue limit, which was 128 KiB before enabling the quirk.

With page-aligned buffers, all four rounds of 132 KiB reads logged
faults and none of the four 128 KiB rounds did. With a 512-byte
buffer offset, even 128 KiB reads filled the list and both rounds
logged faults.

Align small descriptors to 512 bytes to keep full lists away from
the end of the page. With the quirk enabled on the same kernel,
none of the six aligned 132 KiB rounds or three unaligned 128 KiB
rounds logged faults.

Link: https://github.com/CachyOS/linux-cachyos/issues/1263#issuecomment-8138726985
Cc: stable@vger.kernel.org
Signed-off-by: Peter Jung <ptr1337@cachyos.org>
---
I left out a Fixes tag here because the passthrough test reproduces
the fault independently of the block layer request limit.

 drivers/nvme/host/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 3010fb49c9d3..3d94905e74d9 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4539,6 +4539,8 @@ static const struct pci_device_id nvme_id_table[] = {
 		.driver_data = NVME_QUIRK_BOGUS_NID, },
 	{ PCI_DEVICE(0x1cc1, 0x5370),   /* ADATA XPG GAMMIX S70 BLADE */
 		.driver_data = NVME_QUIRK_NO_FUA, },
+	{ PCI_DEVICE(0x1cc1, 0x627a),	/* ADATA LEGEND 800 */
+		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x1dbe, 0x5216),   /* Acer/INNOGRIT FA100/5216 NVMe SSD */
 		.driver_data = NVME_QUIRK_BOGUS_NID, },
 	{ PCI_DEVICE(0x1dbe, 0x5236),   /* ADATA XPG GAMMIX S70 */
-- 
2.98.0


