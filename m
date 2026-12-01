Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89EF606A32F
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 08:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=igE85vF1;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=JPGnIvI8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hMEAlc6RZANpo6VydxR8Zf6J81GofLQj9CPZjlP4LOI=; b=igE85vF1lpKaFLzBOS4FTphRID
	bSJdlQlP7sV4xn9RXJ7vo1zrherMn+C+i76wpCh815OsUNA2SW+d+jb4KFd07C7xTNuPO0zy9JuWS
	sBspaPQoZaY+O3AczamkajrB+7WVOa8gP0sqWd3YCI7dSrdbYMmBLrJOLDrei5B/2b7D4GZJLemJX
	WrQKFrymnjnbJA0++RR+2BNwhpHCQNOEIOlZJaoR3kF4WSgeXtohWmIU4ykWP0zquz3qHjHP6JY23
	Zrh4VdmCmINHr/pw0/2SfIDQGO7R6vpf5xJTLS3CbjAoWqA5KMQvp7co0o0AubeiPTDdKyBUuWL5N
	3pF+9oEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJKw-000000072gp-0FH1;
	Tue, 01 Dec 2026 08:35:42 +0000
Received: from out30-101.freemail.mail.aliyun.com ([115.124.30.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJKQ-000000072J9-0Vud
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 08:35:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796114101; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=hMEAlc6RZANpo6VydxR8Zf6J81GofLQj9CPZjlP4LOI=;
	b=JPGnIvI8wSC3FMSkr+f2MXqeRgG1QHaC4lvktcKJyVMgRrQpjJwRmil2CULath7D1FG/zprpmqCSfUX0WSUct6sZWSra92Icd0QDYX3OdfXsr7iuD1Zd8u+lzq1LcMDxSob048/xQ1KmDCPwJ/SIrgQxLqp1Ndm/fAwevgmS4OI=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R891e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XFxgDtF_1796114100;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XFxgDtF_1796114100 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 16:35:00 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH] nvmet: bound zone append to BIO_MAX_VECS segments
Date: Tue,  1 Dec 2026 16:34:55 +0800
Message-ID: <20261201083456.1221724-1-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_003521_850646_E73B02E2 
X-CRM114-Status: GOOD (  13.59  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvmet_bdev_execute_zone_append() builds a single bio with req->sg_cnt
entries. A fabric host can submit a zone append whose data length
exceeds BIO_MAX_VECS pages, and bio_alloc() then hits the BUG() in
biovec_slab(), killing the target. Unlike the read/write path, zone
append cannot be split into multiple bios.

The ZASL advertised to the host is derived from the backend device
limit without accounting for this, so even a host that respects the
advertised limit can trigger the BUG.

Cap the advertised ZASL at BIO_MAX_VECS pages, mirroring the passthru
mdts cap, and reject commands with more segments than a single bio
can hold with Invalid Field.

Fixes: aaf2e048af27 ("nvmet: add ZBD over ZNS backend support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
Found by code inspection, reproduced and verified on a QEMU loopback
nvmet-tcp target (7.3.0, KASAN) with a zoned null_blk namespace
(max_sectors 8 MiB) and port mdts 9.

Reproduction: a 2 MiB Zone Append passthru (512 pages) hits
"kernel BUG at block/bio.c:64" in biovec_slab(), called from
bio_alloc_bioset() via nvmet_bdev_execute_zone_append(); the target
I/O work dies and the command times out on the host. With this patch
the same command completes with Invalid Field (DNR) and the target
stays alive.

With the ZASL cap the controller advertises zasl 8 (1 MiB) instead of
9 (2 MiB), and a 1 MiB append through the host block layer succeeds.
A 257-page passthru append is rejected with Invalid Field; zone reset
and report zones keep working.

Note: the null_blk backend defaults to max_segments 128, so a 1 MiB
append whose receive pages are fragmented (> 128 segments) is rejected
by the block layer with Internal status on both the base and the
patched target; this is pre-existing device-limit behavior, unchanged
by this patch.

 drivers/nvme/target/zns.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/zns.c b/drivers/nvme/target/zns.c
index cea05b4bc740..3575047dd0c2 100644
--- a/drivers/nvme/target/zns.c
+++ b/drivers/nvme/target/zns.c
@@ -34,7 +34,12 @@ static int validate_conv_zones_cb(struct blk_zone *z,
 
 bool nvmet_bdev_zns_enable(struct nvmet_ns *ns)
 {
-	u8 zasl = nvmet_zasl(bdev_max_zone_append_sectors(ns->bdev));
+	/*
+	 * Zone append is submitted as a single bio, so limit the ZASL
+	 * based on BIO_MAX_VECS as well.
+	 */
+	u8 zasl = nvmet_zasl(min_t(u32, bdev_max_zone_append_sectors(ns->bdev),
+				   BIO_MAX_VECS << PAGE_SECTORS_SHIFT));
 	struct gendisk *bd_disk = ns->bdev->bd_disk;
 	int ret;
 
@@ -565,6 +570,12 @@ void nvmet_bdev_execute_zone_append(struct nvmet_req *req)
 	if (!nvmet_check_transfer_len(req, nvmet_rw_data_len(req)))
 		return;
 
+	if (req->sg_cnt > BIO_MAX_VECS) {
+		req->error_loc = offsetof(struct nvme_rw_command, length);
+		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
+		goto out;
+	}
+
 	if (data_len >
 	    bdev_max_zone_append_sectors(req->ns->bdev) << SECTOR_SHIFT) {
 		req->error_loc = offsetof(struct nvme_rw_command, length);
-- 
2.43.7


