Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B6C606A330
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 09:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GcgI2S4f;
	dkim=pass (2048-bit key) header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=IlUCQyBW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=V8VBuUvZm9p7ocNjEYc0ttA71j5Vg7Vbz9MK7Rupc2c=; b=GcgI2S4fZhQotq
	OGP4gz5QLXbXEzsaoMwUxEAoF7C6EZmZitT2i1uW/V4mT3AsaF1vw5z2KumfX4jDFPqhB72veiLx7
	1CjV0SWNOFwxKuzhrVd+YfNwV8R+Sv3wq4dsKGJ7GYShECTr4dLiIupe7XPz/xaD2P+x0yqwBb7yJ
	fx/HDdDVKaXybRuDz27hxG5yiqVaGQKLpsQlvnhi+B6/TnKWg9IuRbMX9mrSOGiPSTulOkqWUeiGk
	r/4tHP0s6fPSmqwyJ/vu0baiyPy28GR6lxDKMNwe33PqCACv95Mm5px7/x4K9SW5FbI3PCIfOC6Ep
	CuQyuJvzlRWL+shbt2FA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTWS-00000003j2M-1eK9;
	Tue, 29 Dec 2026 09:29:36 +0000
Received: from mail.ptr1337.dev ([202.61.224.105])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTWO-00000003iyS-0k6H
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 09:29:33 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C69722821D6;
	Tue, 29 Dec 2026 10:29:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cachyos.org; s=dkim;
	t=1798536570; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=V8VBuUvZm9p7ocNjEYc0ttA71j5Vg7Vbz9MK7Rupc2c=;
	b=IlUCQyBWNyn5QlJx8MzyNLIM+iBOx3i+e1E7vWA5Tehy+BaBqKpOXos+xZVmE8Gq9F58N8
	KhQuWCFO2ObL+hyjqYqHfG4wFOodFsBuCPrSAUw2EGT8uZ9LX0xwUP0Q5pXOx9qJ+G0Amb
	LMRdt/hNLNoz7W/PcXQ3Dsb3R2k7tU99cnOBlVsm7hB5XN6ycZpXMkSJyNNfNYYm5ddIhn
	g00jEnhfoRX7JORjZJFQr54YiqTQGyX4cyJ6fAXdLApQQoioBjykGL7TprDpMm7EDA7i6i
	w1wg89fPnB0rw18MVy70AocKQ1ujixwMRjCVF3wHeeTklAyyW/Avk3QlZOQ0zw==
From: Peter Jung <ptr1337@cachyos.org>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Laurence Oberman <loberman@redhat.com>,
	regressions@lists.linux.dev
Subject: [PATCH 2/3] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for ADATA LEGEND 960
Date: Tue, 29 Dec 2026 10:29:13 +0100
Message-ID: <20261229092914.79885-3-ptr1337@cachyos.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229092914.79885-1-ptr1337@cachyos.org>
References: <20261229092914.79885-1-ptr1337@cachyos.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_012932_392553_C4E7DE45 
X-CRM114-Status: GOOD (  12.81  )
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

An ADATA LEGEND 960 (1cc1:622a) triggered an AMD-Vi IO_PAGE_FAULT
44 seconds into a 7.4 boot. The reporter had seen no such faults
across 24 boots on 7.3.

With dmapool_align_512 enabled and max_sectors_kb left at 256,
the drive logged no faults during more than 250,000 reads larger
than 128 KiB, including 132 KiB reads. The original boot logged
only one fault and the workloads differed between boots.

A page-aligned 132 KiB read fills a 256-byte PRP list. Align small
descriptors to 512 bytes to keep the last entry of such a list
away from the page boundary.

Link: https://github.com/CachyOS/linux-cachyos/issues/1263#issuecomment-8124462047
Cc: stable@vger.kernel.org
Signed-off-by: Peter Jung <ptr1337@cachyos.org>
---
 drivers/nvme/host/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 97700d209304..482caeb1dc27 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4545,6 +4545,8 @@ static const struct pci_device_id nvme_id_table[] = {
 		.driver_data = NVME_QUIRK_BOGUS_NID, },
 	{ PCI_DEVICE(0x1cc1, 0x5370),   /* ADATA XPG GAMMIX S70 BLADE */
 		.driver_data = NVME_QUIRK_NO_FUA, },
+	{ PCI_DEVICE(0x1cc1, 0x622a),	/* ADATA LEGEND 960 */
+		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x1cc1, 0x627a),	/* ADATA LEGEND 800 */
 		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x1dbe, 0x5216),   /* Acer/INNOGRIT FA100/5216 NVMe SSD */
-- 
2.98.0


