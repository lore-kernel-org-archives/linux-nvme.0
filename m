Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD90606A31D
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 09:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NzwLCt7C;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PnipYXqy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gBNfBO9ztxEwUrqcpYa7FY9Fdw9URkOlASE1drvnUBg=; b=NzwLCt7CxpeTLQX9K33qwjexK/
	JFiqmjFaiOWhDmQEuZBb6anYkbYgOjrzfN8pyig2MKiCwGONVVIeaCZ5n2V8EAN7j3pGcuMeU91WU
	xvYXLf2Jx01+IQzsXff6UiFSDgvdRVDhde6/h+gXeeWFrjOuWuUNYaxPgEVKWjcHmJfDou/oslkTu
	zPd9UfnHkHG11T/iEVbl+xx+WHfMAt+1tslafuonrOcTqmj0JpGxfcCYmuDxU17AoLQ3BPZrUevzA
	V9Xxlf/Byfz9O4QNSu46tchtbFQoa5qJx7bSj52APxBlbKFDDNM4/0kp2g60gWELc2RHJcs+nY6d2
	noUlYhKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVF7-000000057xX-1LfI;
	Mon, 07 Dec 2026 09:42:45 +0000
Received: from m16.mail.163.com ([117.135.210.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVF2-000000057w5-1iOw
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 09:42:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=gB
	NfBO9ztxEwUrqcpYa7FY9Fdw9URkOlASE1drvnUBg=; b=PnipYXqyjl27rXt31e
	7CPDeksFnyUjlMfGtdQCTXikVrBeI5CQLm8se/d16p+P+7Ua6XWHxjUpbHrSEYqw
	7KKG3lQrtz1OCdjyIkqgcdL4x/ZubV4GHD6pE0EoHgi8VU46N6suBhvWmhKeC5Po
	hpgUxLbri5mvscQp4xS+Thlk0=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDHQ4FvfxZrtL6_KQ--.17460S2;
	Mon, 07 Dec 2026 17:42:09 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: kbusch@kernel.org,
	axboe@kernel.dk,
	hch@lst.de,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>
Subject: [PATCH v2] nvme: round physical block size down to a power of two
Date: Mon,  7 Dec 2026 17:42:06 +0800
Message-Id: <20261207094206.3060084-1-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PygvCgDHQ4FvfxZrtL6_KQ--.17460S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAr45tr1rWw17KrWDZr13Jwb_yoW5Ar17pF
	s0vF4rWw4UWr1Uu342vF4xZ3Z8tws3Ka4Fva43KrWrXrnIy3yxWFs7Gas8WFZ0qrn8Kw1a
	vFs0yFyFkF17ur7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07joGQDUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3RFcC2sWf3GWoQAA3f
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_014241_738624_05006D95 
X-CRM114-Status: GOOD (  12.89  )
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

From: Li Youhong <liyouhong@kylinos.cn>

NPWG is a preferred write granularity and is not required to produce a
power-of-two byte size. Combined with Atomic Write Unit Power Fail,
nvme_update_disk_info() can therefore set physical_block_size to a
non-power-of-two value such as 1536 when LBA size is 512, NPWG is 2
(3 LBAs) and the atomic unit is larger.

The block layer assumes physical_block_size is a power of two: stacking
checks use bitmask arithmetic, and blk_validate_limits() rejects other
values since commit 1da67b5b1754 ("block: Enforce power-of-2 physical
block size").

Round the derived physical block size down to the nearest power of two.
Guard the NPWG multiplication with check_mul_overflow() and warn when a
bogus Identify value would overflow, falling back to the logical block
size. Leave io_min as the NPWG-derived phys_bs so the preferred write
granularity is still advertised; if that is not a multiple of the
rounded physical block size, blk_stack_limits() will report the
topology as misaligned.

Fixes: 81adb8633491 ("nvme: set physical block size and optimal I/O size")
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
Changes in v2:
- Guard the NPWG size calculation with check_mul_overflow() and warn on
  overflow.
- v1: https://lore.kernel.org/linux-nvme/20261204063559.1044548-1-dayou5941@163.com/

 drivers/nvme/host/core.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f4aa02869b79..9ebdeb14ad51 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -2124,7 +2124,13 @@ static bool nvme_update_disk_info(struct nvme_ns *ns, struct nvme_id_ns *id,
 		optperf &= NVME_NS_FEAT_OPTPERF_MASK;
 	if (optperf) {
 		/* NPWG = Namespace Preferred Write Granularity */
-		phys_bs = bs * (1 + le16_to_cpu(id->npwg));
+		if (check_mul_overflow(bs, 1U + le16_to_cpu(id->npwg),
+				       &phys_bs)) {
+			dev_warn(ctrl->device,
+				 "nsid:%u ignoring out-of-range NPWG:%u\n",
+				 ns->head->ns_id, le16_to_cpu(id->npwg));
+			phys_bs = bs;
+		}
 		/* NOWS = Namespace Optimal Write Size */
 		if (id->nows)
 			io_opt = bs * (1 + le16_to_cpu(id->nows));
@@ -2137,6 +2143,14 @@ static bool nvme_update_disk_info(struct nvme_ns *ns, struct nvme_id_ns *id,
 	 */
 	lim->logical_block_size = bs;
 	lim->physical_block_size = min(phys_bs, atomic_bs);
+	/*
+	 * NPWG is only a preferred write granularity and need not yield a
+	 * power-of-two size (e.g. LBA=512, NPWG=2 -> 1536). The block layer
+	 * requires physical_block_size to be a power of two.
+	 */
+	if (!is_power_of_2(lim->physical_block_size))
+		lim->physical_block_size =
+			rounddown_pow_of_two(lim->physical_block_size);
 	lim->io_min = phys_bs;
 	lim->io_opt = io_opt;
 	if ((ctrl->quirks & NVME_QUIRK_DEALLOCATE_ZEROES) &&
-- 
2.25.1


