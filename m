Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F85606A31F
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 09:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Iq2CTe5H;
	dkim=pass (2048-bit key) header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=A+iT421P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0Hy++g6XwIixkyp4pA/EJslkAZye6EAHHQHN1pMqwI0=; b=Iq2CTe5HlZgse8
	nnAsl2e6N5dJjmL8SBVwrlEsRcgCtVEpd9PkZcUXagi2k7VPWtBfvo2/qhZJ/K7kKkXzwdDjziVaM
	81vsCOU8Mg4RobjMS3Z3psMVYQvoj3LkSVP3RV0n9JNw1P71A57wQvNjPhTruDrp4D78MHia+XKRI
	yzWRWrFMw2Y5ZcApm1dW7gsZcTuou8HyDKKZXy4aejPTMGDy8/fnNayubx37x/QcALQ6Ec0KdTw7K
	I5frpqp8b+Rlcoy0rCNoLGifIPKlk8iYaZPGeQDk20dy0L73kutBA8uOFrEe+8kH+bVX3sgN+lkS4
	/jjt8rUsJchd5+sZOjFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTWP-00000003izi-1Dab;
	Tue, 29 Dec 2026 09:29:33 +0000
Received: from mail.ptr1337.dev ([202.61.224.105])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTWM-00000003ixt-32jS
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 09:29:32 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 82A282815DE;
	Tue, 29 Dec 2026 10:29:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cachyos.org; s=dkim;
	t=1798536568; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=0Hy++g6XwIixkyp4pA/EJslkAZye6EAHHQHN1pMqwI0=;
	b=A+iT421PdCpT9e+FT2nLvjeR8XV+57En0K2clVWIHSh8DZ9RWP56as5BCmcZIs7dvscOI2
	kqkM1wamU+z4WhKZI0QFGRQS9RHNEAUnmhu1X/2x5hPGH62AepO3ib7W6kevMBvShRX8KE
	FZQIMtyaZ6TCZJGjp+MZpTaaBLwgvS9UiL+K4tyVGDJlgezAf0VrqxHgiDCD6mIEpikh9O
	vk5XrO7aojl0iccB7Z0jHqBaAHLo8Ar8KI5jlOowYHayoUPKINR2PwA5WlnWooIhnqmVT/
	3uVa+xY7Wrwx6J9h50Le3wFRfJorPWkRc95yl1RW5W1tKZSbVnygOjBvvXlaTQ==
From: Peter Jung <ptr1337@cachyos.org>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Laurence Oberman <loberman@redhat.com>,
	regressions@lists.linux.dev
Subject: [PATCH 1/3] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for WD_BLACK SN8100
Date: Tue, 29 Dec 2026 10:29:12 +0100
Message-ID: <20261229092914.79885-2-ptr1337@cachyos.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229092914.79885-1-ptr1337@cachyos.org>
References: <20261229092914.79885-1-ptr1337@cachyos.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_012930_920272_81F4D168 
X-CRM114-Status: GOOD (  13.24  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

My WD_BLACK SN8100 2 TB (15b7:5050, firmware 830ZRR0A) logged 13
AMD-Vi IO_PAGE_FAULT events in five hours on 7.4.0-7-cachyos.
The first fault appeared about 32 minutes after boot.

On the next boot of the same kernel with
nvme.quirks=15b7:5050:dmapool_align_512, I saw no faults in 16.5
hours of normal use. IOMMU translation stayed enabled and
max_sectors_kb remained at 1024.

Align small descriptors to 512 bytes so a full 256-byte PRP list
cannot end at a page boundary.

Link: https://lore.kernel.org/linux-nvme/12b37283-4300-43d1-86de-16431369d010@cachyos.org/
Cc: stable@vger.kernel.org
Signed-off-by: Peter Jung <ptr1337@cachyos.org>
---
 drivers/nvme/host/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index d594160b14e5..97700d209304 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4444,6 +4444,8 @@ static const struct pci_device_id nvme_id_table[] = {
 	{ PCI_DEVICE(0x15b7, 0x5009),   /* Sandisk SN550 */
 		.driver_data = NVME_QUIRK_BROKEN_MSI |
 				NVME_QUIRK_NO_DEEPEST_PS },
+	{ PCI_DEVICE(0x15b7, 0x5050),	/* WD_BLACK SN8100 */
+		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x1987, 0x5012),	/* Phison E12 */
 		.driver_data = NVME_QUIRK_BOGUS_NID, },
 	{ PCI_DEVICE(0x1987, 0x5016),	/* Phison E16 */
-- 
2.98.0


