Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D8E606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 12:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Cy0NQ7y;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Sd7UT7aa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=19eW91QZTgo4FX4UBA+MgwYVKwuRsW51FHjhpQ+GUP0=; b=0Cy0NQ7yt1Qp+u
	wzifPkor7t0JDJndp2kwTfQjlq/2qjUWY+CRHN0RqKBX3qHb3z8v47We9ytgZhedVZ7kzzuKKEXJh
	e7uzoUd0sxjDfT3qClGSsyZ5dUTa7zWePbu3K70VHIVsoP0gg1mhZJicw9V6ptU+bXqzY0DVc9dS7
	YtDfvvcjdQl1col73SLhePJM5jUzU15z/OnwenVEoWpkubu4py1uCgk3hVaf957EOmya90y+bqQYs
	Tdk6A7zHeYWyouWbKtfWViCBzu0DVsbBI5qV/5vUKrjUEgGJ3h+zya8jcCnFSw5J71DAaaa2h3zlK
	7vT5nxDCDYp2NlEBc0Sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhR0a-0000000HRW9-1qBB;
	Sat, 26 Dec 2026 12:36:24 +0000
Received: from m16.mail.163.com ([220.197.31.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQzv-0000000HRUM-2erx
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 12:36:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=19
	eW91QZTgo4FX4UBA+MgwYVKwuRsW51FHjhpQ+GUP0=; b=Sd7UT7aaZr1GrWA9Zt
	Zbw36xrJ+T6wWRF3li/l/trsLxjkOPNb8Wchyqx6bn2tJQP7S66S1cjzLjx1+b1K
	YdiJTl+DYNARVCURIRYPdqFh/7tsdBZzenr/3ciYhw1UKkON+wPYWfOuJWtCm4P2
	pRGp0M/MSLrmhZNncqnAASYEI=
Received: from tarsin-notebook (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDnDz18tC9rbSpzSg--.54009S3;
	Sat, 26 Dec 2026 20:35:09 +0800 (CST)
From: Qingxiang Yuan <yuanqingxiang233@163.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH 2/2] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Great Wall P300
Date: Sat, 26 Dec 2026 20:35:00 +0800
Message-ID: <20261226123500.10-2-yuanqingxiang233@163.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226123500.10-1-yuanqingxiang233@163.com>
References: <20261226123500.10-1-yuanqingxiang233@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnDz18tC9rbSpzSg--.54009S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7tw4UuF13XryxZFWDAFy7Jrb_yoW8ZF17pF
	WavayvkFnxWF4UJ34kAF47uFy5Aan5t3yagFyUK34UKw4jkFs5Xrs2gayYvFyjqr1kWaya
	qF4DXa4UWF4qyF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jDAwxUUUUU=
X-CM-SenderInfo: x1xd01xlqj5xxdqjjjqt6rljoofrz/xtbC9B3yQGsvtH00yAAA3q
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_043544_302868_285FD59B 
X-CRM114-Status: GOOD (  14.21  )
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

The Great Wall P300 (1d89:0280) firmware prefetches past the end of a
PRP list that completely fills a 256 byte small pool block.  When that
block is the last one in its dmapool page, the prefetch lands on the
next page, which isn't mapped, and the IOMMU faults it:

  nvme 0000:01:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT domain=0x000f address=0xff810000 flags=0x0000]

The prefetch fails without corrupting data, so the only effect is the
IOMMU event.  A boot without the quirk logged one 756 seconds after
starting up.  Two bcachefs scrubs of the rootfs, a RAID0 across both
drives, did not reproduce it with the quirk.  Seen on a Great Wall
P300, firmware 21A3628A.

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
index 05f74cfece8a..31a975a0cfa2 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4562,6 +4562,8 @@ static const struct pci_device_id nvme_id_table[] = {
 		.driver_data = NVME_QUIRK_BOGUS_NID, },
 	{ PCI_DEVICE(0x1e95, 0x9100), /* SSSTC CL1 series */
 		.driver_data = NVME_QUIRK_NO_NS_DESC_LIST, },
+	{ PCI_DEVICE(0x1d89, 0x0280),   /* Great Wall P300 */
+		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(PCI_VENDOR_ID_AMAZON, 0x0061),
 		.driver_data = NVME_QUIRK_DMA_ADDRESS_BITS_48, },
 	{ PCI_DEVICE(PCI_VENDOR_ID_AMAZON, 0x0065),
-- 
2.98.0


