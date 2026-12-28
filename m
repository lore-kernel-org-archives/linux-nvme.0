Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF78606A68C
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 16:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OvJ9VZec;
	dkim=pass (2048-bit key) header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=VEVs2sCV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sK7ab4lvi6ncsIen9HMroZ3ELoo8fHw8FNikBkMO+mE=; b=OvJ9VZecLWjHhe
	2idrcLW3Wn8j7wds71rxs+J6+tnGGeyA2Vw9KL6n3fpia85pbZ6RhqriD1MFNtrIBTbpY84mI9pP3
	5XHi+ExEdIikYcx22Yfoh4HsLRlLZ6goExeouFEu41VsBGoiHxdHMOCfDL4lz8lPP1LX+R8hWkwja
	8vl8O6ZbcAjMZ1mxhDe1Ln4kBX53D89URxvMGzbrz+Dm5sId309qEH6jyJnQAwDRF5u9fGSq6wBnC
	ufLKLPfQRDQRPH3+8eNqoyX09DCgMml0t8cjsDOt3Au5tok1yYaZwh/hVzAiPS/8x71E0zEu/WoK7
	zKzVJ96+8fMPRGOSZxtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDP2-00000002YRt-1ZZL;
	Mon, 28 Dec 2026 16:16:52 +0000
Received: from mail.ptr1337.dev ([202.61.224.105])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDOy-00000002YQE-3Gak
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 16:16:50 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BBB492825D8;
	Mon, 28 Dec 2026 17:16:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cachyos.org; s=dkim;
	t=1798474605; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=sK7ab4lvi6ncsIen9HMroZ3ELoo8fHw8FNikBkMO+mE=;
	b=VEVs2sCVLTqWRf8/XXsdYHrYd5ev2v1/yjisrgwn8X0nFRh5gqlpaHpSsoJqdSX7UxhA8q
	wo3FAmtNzGwiXL8DsHLhmEzcbQS8NZvw6ylR98ycPbID2CqE+N91ZoOAxgETF/VEqjiAUt
	9lrlOipnalc/PnrR2HeME2BljKppKu3ArVQFjDIwQZbqFCepNaPKdmt91m21T7t/2W7A8I
	D57nSnllZ5Jwm0Lmm2K7bpKAviYrHipvGD9cp/iygwOd1f7bf3SEn0dj80JIE3rdg0Tjr1
	jsyZz9CF7h46Np+i4+fFYOBNYmGBtPy6tome1BGdq5uIbTnIdO3PHltF0jHEew==
From: Peter Jung <ptr1337@cachyos.org>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	regressions@lists.linux.dev
Subject: [PATCH 1/4] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Intel 670p
Date: Mon, 28 Dec 2026 17:16:29 +0100
Message-ID: <20261228161632.188571-2-ptr1337@cachyos.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228161632.188571-1-ptr1337@cachyos.org>
References: <20261228161632.188571-1-ptr1337@cachyos.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_081648_980659_5F19F2D0 
X-CRM114-Status: GOOD (  12.93  )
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

An Intel 670p (8086:f1aa, firmware 002C) logged AMD-Vi read faults
after upgrading to 7.4. Limiting requests to 128 KiB stopped them.

On a second 670p running a distribution kernel with a 256 KiB request
limit, all 60 faults logged during 242,709 reads of 132 KiB came from
requests with the PRP list at offset 0xf00 in a 4 KiB page. Each
page-aligned read of this size fills the 256-byte list exactly.

Align small descriptors to 512 bytes so the list cannot start at
0xf00. With this quirk set via nvme.quirks and the request limit
unchanged, the same test logged no faults in 242,968 reads.

Fixes: 2e8e30b3cf9f ("Revert "nvme-pci: clamp max_hw_sectors based on DMA optimized limitation"")
Link: https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8081114913
Link: https://github.com/omacom/omarchy/issues/24182#issuecomment-7977169910
Cc: stable@vger.kernel.org
Signed-off-by: Peter Jung <ptr1337@cachyos.org>
---
 drivers/nvme/host/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index ab4ed0ac23a7..73a96c8296ad 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4403,6 +4403,8 @@ static const struct pci_device_id nvme_id_table[] = {
 				NVME_QUIRK_DISABLE_WRITE_ZEROES, },
 	{ PCI_VDEVICE(INTEL, 0xf1a6),	/* Intel 760p/Pro 7600p */
 		.driver_data = NVME_QUIRK_IGNORE_DEV_SUBNQN, },
+	{ PCI_VDEVICE(INTEL, 0xf1aa),	/* Intel 670p */
+		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_VDEVICE(INTEL, 0x5845),	/* Qemu emulated controller */
 		.driver_data = NVME_QUIRK_IDENTIFY_CNS |
 				NVME_QUIRK_DISABLE_WRITE_ZEROES |
-- 
2.98.0


