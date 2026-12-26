Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D747C606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 12:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vij5wgLe;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hjssWejL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/rEuBxYBnSEcdPw4cNpTAK+rIf9CV6iL+WtHRX7m7iI=; b=Vij5wgLeORjBIpj750qGwARA4v
	yN/EAp5suWcKNeeubZLlaa76WTPiORRMJD87aCOBiyZAr0WBMfa8N9HDAQqjHfgcjmk4qpV9PO8qb
	j0VT1DKAqh6HGz4oexou3czwE4eRN5yjeSrMKUFzAWs9W6FUInZGG8wrO/Fn1s2jYHlmMfmKNhUUF
	JJv3naAAxGXZR0VdYNkXYNgPhmWyd4g/hotDYrexGxOliSnbTyef6sPXLeReD7NwX/Jw5I+SDYpEl
	MjXMj+1tpMXaWhEw5HiC9mXyIT3F085k6KRKZhRep8MT2IR9WBPmAA15QQGpKrlu+bsYYdo+LnGAi
	wp16h6Tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhR0b-0000000HRWM-1Hjh;
	Sat, 26 Dec 2026 12:36:25 +0000
Received: from m16.mail.163.com ([117.135.210.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhR07-0000000HRUc-3KVJ
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 12:36:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/r
	EuBxYBnSEcdPw4cNpTAK+rIf9CV6iL+WtHRX7m7iI=; b=hjssWejLcjHeSrmE3m
	GbGwKMP7qvBqPMIqZ9AXMhtt9e4LGwOGX/P4D5Xv2e5qMbsgzlriKf325HGpykzL
	oPZhR9fWZOGU9no/KCZwDZFDprwUNYZrhftl0tk1rUrldyZYL5zyszelQk4xDZIh
	2CqP6rnPnxCPrM2ymKaFk+PWg=
Received: from tarsin-notebook (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDnDz18tC9rbSpzSg--.54009S2;
	Sat, 26 Dec 2026 20:35:09 +0800 (CST)
From: Qingxiang Yuan <yuanqingxiang233@163.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH 1/2] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston OM8SEP4
Date: Sat, 26 Dec 2026 20:34:59 +0800
Message-ID: <20261226123500.10-1-yuanqingxiang233@163.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnDz18tC9rbSpzSg--.54009S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur47Jw1ruw4fXr1ktF4DCFg_yoW5Jr4rpF
	WY9a1v9FnrWrWxX3yFkF47ZFyUZayvy3yjga45K34jgF45ur4fWwn5Kw4YvFyUZr1kGw1a
	yF47Xryv9Fs8XF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j-fHUUUUUU=
X-CM-SenderInfo: x1xd01xlqj5xxdqjjjqt6rljoofrz/xtbC0h3yQGsvtH3ZCgAA3j
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_043559_210087_72A646CB 
X-CRM114-Status: GOOD (  13.91  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Kingston OM8SEP4 (2646:5014) firmware prefetches past the end of a
PRP list that completely fills a 256 byte small pool block.  When that
block is the last one in its dmapool page, the prefetch lands on the
next page, which the device doesn't have permission to read, and the
IOMMU faults it:

  nvme 0000:03:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT domain=0x0011 address=0xe8760000 flags=0x0050]
  nvme 0000:03:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT domain=0x0011 address=0xe8260000 flags=0x0050]
  nvme 0000:03:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT domain=0x0011 address=0xe8060000 flags=0x0050]

The prefetch fails without corrupting data, so the only effect is the
IOMMU event.  Still, every boot without the quirk logged one within
seconds of starting up (nine events over three boots, all to page
aligned addresses).  Two bcachefs scrubs of the rootfs, a RAID0 across
both drives, did not reproduce it with the quirk.  Seen on a KINGSTON
OM8SEP4, firmware SBI00111.

Filling the block requires a slightly larger write, and those became
possible with commit 2e8e30b3cf9f ("Revert "nvme-pci: clamp
max_hw_sectors based on DMA optimized limitation"").  The faults do not
reproduce on v7.3, so this is a v7.4 regression.

Do what we do for other disks and use 512 byte aligned small pool
blocks for this controller.

Fixes: 2e8e30b3cf9f ("Revert "nvme-pci: clamp max_hw_sectors based on DMA optimized limitation"")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Qingxiang Yuan <yuanqingxiang233@163.com>
---
 drivers/nvme/host/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index ab4ed0ac23a7..05f74cfece8a 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4505,6 +4505,8 @@ static const struct pci_device_id nvme_id_table[] = {
 		.driver_data = NVME_QUIRK_NO_DEEPEST_PS, },
 	{ PCI_DEVICE(0x2646, 0x5013),   /* Kingston KC3000, Kingston FURY Renegade */
 		.driver_data = NVME_QUIRK_NO_SECONDARY_TEMP_THRESH, },
+	{ PCI_DEVICE(0x2646, 0x5014),   /* KINGSTON OM8SEP4 NVMe SSD */
+		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x2646, 0x5018),   /* KINGSTON OM8SFP4xxxxP OS21012 NVMe SSD */
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
 	{ PCI_DEVICE(0x2646, 0x5016),   /* KINGSTON OM3PGP4xxxxP OS21011 NVMe SSD */
-- 
2.98.0


