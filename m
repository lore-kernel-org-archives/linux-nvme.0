Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34892606A331
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 08:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W2vVYNHv;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=WV3h+6xq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:Cc:To:
	From:Mime-Version:Date:Message-ID:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ituGYorOZwSMvbm5VtrSYMVfa6mYW0S26eFpcek9Dq8=; b=W2vVYNHvh5cet7hgcsjUCID82P
	ii9pgdhT7y+JVowYR9uBODAPGSinHn43GuJu1Yd5meP4D8/eqI1W3AaMLCt1/uf3USrNMAWKd8bUn
	nKMZlGPYGxBGMYz1XGBKzJWj9GwgwLH5rsShsv5d35Vg+ciSmFQ/X8kL7XiqSfvdmLftn4BJFzCjc
	HBxgHWi/bQUL2wGJEYIx1NVGzKKk+nOpkAFJeRN24T2ykQt/EO5eZjiBUDWtMpVkYkFgycbnFw4cC
	/Iju+su5oeuvQhaV4sOJpFsFkxUsf0yoaCynFFfgWxGw2ij/6nBXdvGTX09/9yMYENX7/ceaA3poV
	JaZ5fBSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcI4r-00000002fFb-026J;
	Sat, 12 Dec 2026 08:03:33 +0000
Received: from mxhk.zte.com.cn ([160.30.148.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcI4n-00000002fF7-3o9O
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 08:03:32 +0000
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jmf8F49hYz8Xrnt;
	Sat, 12 Dec 2026 16:03:25 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797062605;
	bh=VsBn/DtTWu0kwjARxgyCRCxITCcCfajqSgjSwsKmCgE=;
	h=Date:From:To:Cc:Subject;
	b=WV3h+6xqsfY01UNaWFKO7Yj59YKCHYN3T/tSvqQbxjtvB2sl9nX5XGnvjp+euzE1d
	 0dtfdvq2ZNMuF2M2z8G7NZ/VGPN2psG/0OZpCM6OAyW+6QgmuGoHos0Ua5scDxNbwZ
	 QveeHYyiuDfBfC/YOkwIzVdmbL64bDSVf7keEQaL7h5JCF+RroDAOhnDf9VTLMjQyq
	 r730MJ+afg4+MF/jOd6xaFOW5stX2ZnMx00qmvvWufQ77O0H9CeUw4RgdqxR27oPBP
	 WeXLe0r6rGuiBRCwZKGE5+6u17RtWBQRsfTcNuoC9lDg7JChXhxR22Y5v5Fx7W0TN3
	 fGQ4tQXCK3XsA==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl1.zte.com.cn with SMTP id 6BC83Jcx056961;
	Sat, 12 Dec 2026 16:03:19 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Sat, 12 Dec 2026 16:03:21 +0800 (CST)
X-Zmail-TransId: 2afa6b1cffc973e-61809
X-Mailer: Zmail v1.0
Message-ID: <20261212160321829IiLzJZHW7tIxAKQaoFeF_@zte.com.cn>
Date: Sat, 12 Dec 2026 16:03:21 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@kernel.org>
Subject: =?UTF-8?B?W1BBVENIIHYyXSBudm1ldDogcmVqZWN0IGFuIG92ZXJmbG93aW5nIFNMQkEgaW4gdGhlIGJkZXYgSS9PIGNvbW1hbmRz?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl1.zte.com.cn 6BC83Jcx056961
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Sat, 12 Dec 2026 16:03:25 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1CFFCD.000/4jmf8F49hYz8Xrnt
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_000330_467889_1FD9A451 
X-CRM114-Status: GOOD (  19.78  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shao Mingyin <shao.mingyin@zte.com.cn>

nvmet_lba_to_sect() shifts the host supplied LBA into a 512-byte sector
without checking that the shift fits.  For a 4 KiB block size an LBA of
2^61 wraps to sector 0, and the read, write, discard, write zeroes, zone
append and zone management handlers then operate on LBA 0 instead of
rejecting the command; the block layer sees a valid bio and the command
completes with NVME_SC_SUCCESS.

Commit bcd5316e708d ("nvmet: use overflow-safe range checks in the file
backend") added an overflow-safe range check to the file backend.  The
bdev backend still converts first, and its read and write path never
compares the result with the namespace size.

Move that check into nvmet.h, make the byte offset output optional, and
use it in the bdev read, write, discard, write zeroes, zone append and
zone management paths before using the converted address.  Return
NVME_SC_LBA_RANGE for an overflowing or out-of-range LBA when completing
the command directly, as the existing zone management capacity check
does.  If discard has already queued a bio, report the failure through
the existing bio error path.

For zone management send and zone append, use the shared helper to check
only the starting LBA.  The existing device capacity and zone-start
alignment checks remain in place, and the block layer checks the range
of the zone operation or append.  Checking the full extent before
alignment could return NVME_SC_LBA_RANGE for an in-range, unaligned SLBA
in the last zone, where the alignment check returns NVME_SC_INVALID_FIELD.

The same issue in the file backend was assigned CVE-2026-143511.

Fixes: a07b4970f464 ("nvmet: add a generic NVMe target")
Cc: stable@kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---

Changes in v2:
- Drop the ineffective `error_slba` assignment in the bdev discard check;
  without `error_loc` the error log is skipped, and `blk_to_nvme_status()`
  zeroes `error_slba` for `nvme_cmd_dsm` when a bio was already queued
  (Sashiko).
- Pass 0 as the length to `nvmet_check_lba_range()` in the ZNS send and
  append paths, keeping the capacity/alignment checks, so an unaligned
  SLBA in the last zone stays `NVME_SC_INVALID_FIELD` (Sashiko).

v1: https://lore.kernel.org/all/20261209221813508XoToKpfkxOEERQV7rRXNq@zte.com.cn/

Tested on next-20261130 (QEMU/TCG guest) with a 4 KiB null_blk namespace
exported over nvmet-loop.

The guest writes 4 KiB at SLBA 0x2000000000000000 and then reads LBA 0:

  unpatched                            patched
  write status=0x0, LBA 0 = 0xaa       write status=0x4080, LBA 0 = 0x00

The unpatched target shifts 2^61 by three bits, wraps to sector 0 and
reports success; the patched target returns NVME_SC_LBA_RANGE.  The
read/write path is unchanged in v2; the discard and ZNS changes are
compile-tested only (no runtime for those paths).

 drivers/nvme/target/io-cmd-bdev.c | 23 ++++++++++++++++++++++-
 drivers/nvme/target/io-cmd-file.c | 27 +++++++--------------------
 drivers/nvme/target/nvmet.h       | 21 +++++++++++++++++++++
 drivers/nvme/target/zns.c         | 20 ++++++++++++++++++++
 4 files changed, 70 insertions(+), 21 deletions(-)

diff --git a/drivers/nvme/target/io-cmd-bdev.c b/drivers/nvme/target/io-cmd-bdev.c
index 72618dced191..f52813f6cb47 100644
--- a/drivers/nvme/target/io-cmd-bdev.c
+++ b/drivers/nvme/target/io-cmd-bdev.c
@@ -271,6 +271,14 @@ static void nvmet_bdev_execute_rw(struct nvmet_req *req)
 		return;
 	}
 
+	if (!nvmet_check_lba_range(req, le64_to_cpu(req->cmd->rw.slba),
+				   nvmet_rw_data_len(req), NULL)) {
+		req->error_slba = le64_to_cpu(req->cmd->rw.slba);
+		req->error_loc = offsetof(struct nvme_rw_command, slba);
+		nvmet_req_complete(req, NVME_SC_LBA_RANGE | NVME_STATUS_DNR);
+		return;
+	}
+
 	if (req->cmd->rw.opcode == nvme_cmd_write) {
 		opf = REQ_OP_WRITE | REQ_SYNC | REQ_IDLE;
 		if (req->cmd->rw.control & cpu_to_le16(NVME_RW_FUA))
@@ -392,6 +400,12 @@ static void nvmet_bdev_execute_discard(struct nvmet_req *req)
 
 		nr_sects = (sector_t)le32_to_cpu(range.nlb) <<
 			   (ns->blksize_shift - 9);
+		if (!nvmet_check_lba_range(req, le64_to_cpu(range.slba),
+					   (u64)nr_sects << SECTOR_SHIFT,
+					   NULL)) {
+			status = NVME_SC_LBA_RANGE | NVME_STATUS_DNR;
+			break;
+		}
 		__blkdev_issue_discard(ns->bdev,
 				nvmet_lba_to_sect(ns, range.slba), nr_sects,
 				GFP_KERNEL, &bio);
@@ -438,9 +452,16 @@ static void nvmet_bdev_execute_write_zeroes(struct nvmet_req *req)
 	if (!nvmet_check_transfer_len(req, 0))
 		return;
 
-	sector = nvmet_lba_to_sect(req->ns, write_zeroes->slba);
 	nr_sector = (((sector_t)le16_to_cpu(write_zeroes->length) + 1) <<
 		(req->ns->blksize_shift - 9));
+	if (!nvmet_check_lba_range(req, le64_to_cpu(write_zeroes->slba),
+				   (u64)nr_sector << SECTOR_SHIFT, NULL)) {
+		req->error_slba = le64_to_cpu(write_zeroes->slba);
+		req->error_loc = offsetof(struct nvme_rw_command, slba);
+		nvmet_req_complete(req, NVME_SC_LBA_RANGE | NVME_STATUS_DNR);
+		return;
+	}
+	sector = nvmet_lba_to_sect(req->ns, write_zeroes->slba);
 
 	ret = __blkdev_issue_zeroout(req->ns->bdev, sector, nr_sector,
 			GFP_KERNEL, &bio, 0);
diff --git a/drivers/nvme/target/io-cmd-file.c b/drivers/nvme/target/io-cmd-file.c
index f3bec4073e13..49b13136876b 100644
--- a/drivers/nvme/target/io-cmd-file.c
+++ b/drivers/nvme/target/io-cmd-file.c
@@ -121,19 +121,6 @@ static void nvmet_file_io_done(struct kiocb *iocb, long ret)
 	nvmet_req_complete(req, status);
 }
 
-static bool nvmet_file_check_lba_range(struct nvmet_req *req, u64 slba,
-				       u64 len, loff_t *pos)
-{
-	u64 pos64;
-
-	if (check_shl_overflow(slba, req->ns->blksize_shift, &pos64) ||
-	    pos64 > req->ns->size || len > req->ns->size - pos64)
-		return false;
-
-	*pos = pos64;
-	return true;
-}
-
 static void nvmet_file_io_complete(struct kiocb *iocb, long ret)
 {
 	kiocb_end_write_iter(iocb);
@@ -154,9 +141,9 @@ static bool nvmet_file_execute_io(struct nvmet_req *req, int ki_flags)
 	if (req->f.mpool_alloc && nr_bvec > NVMET_MAX_MPOOL_BVEC)
 		is_sync = true;
 
-	if (unlikely(!nvmet_file_check_lba_range(req,
-						 le64_to_cpu(req->cmd->rw.slba),
-						 req->transfer_len, &pos))) {
+	if (unlikely(!nvmet_check_lba_range(req,
+					    le64_to_cpu(req->cmd->rw.slba),
+					    req->transfer_len, &pos))) {
 		ret = -ENOSPC;
 		goto complete;
 	}
@@ -315,8 +302,8 @@ static void nvmet_file_execute_discard(struct nvmet_req *req)
 
 		if (check_shl_overflow((u64)le32_to_cpu(range.nlb),
 				       req->ns->blksize_shift, &len64) ||
-		    !nvmet_file_check_lba_range(req, le64_to_cpu(range.slba),
-					len64, &offset)) {
+		    !nvmet_check_lba_range(req, le64_to_cpu(range.slba),
+					   len64, &offset)) {
 			req->error_slba = le64_to_cpu(range.slba);
 			status = errno_to_nvme_status(req, -ENOSPC);
 			break;
@@ -371,8 +358,8 @@ static void nvmet_file_write_zeroes_work(struct work_struct *w)
 
 	if (check_shl_overflow((u64)le16_to_cpu(write_zeroes->length) + 1,
 			       req->ns->blksize_shift, &len64) ||
-	    !nvmet_file_check_lba_range(req, le64_to_cpu(write_zeroes->slba),
-				len64, &offset)) {
+	    !nvmet_check_lba_range(req, le64_to_cpu(write_zeroes->slba),
+				   len64, &offset)) {
 		nvmet_req_complete(req, errno_to_nvme_status(req, -ENOSPC));
 		return;
 	}
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index e33884a81efc..4a35ef673fb7 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -16,6 +16,7 @@
 #include <linux/mutex.h>
 #include <linux/uuid.h>
 #include <linux/nvme.h>
+#include <linux/overflow.h>
 #include <linux/configfs.h>
 #include <linux/rcupdate.h>
 #include <linux/blkdev.h>
@@ -962,6 +963,26 @@ static inline sector_t nvmet_lba_to_sect(struct nvmet_ns *ns, __le64 lba)
 	return le64_to_cpu(lba) << (ns->blksize_shift - SECTOR_SHIFT);
 }
 
+/*
+ * Check a host LBA and byte length against the namespace before converting
+ * the LBA to a byte offset.  The conversion is overflow checked so that a
+ * large LBA cannot wrap around to a valid offset.  @pos is optional and is
+ * only filled in on success.
+ */
+static inline bool nvmet_check_lba_range(struct nvmet_req *req, u64 slba,
+					 u64 len, loff_t *pos)
+{
+	u64 pos64;
+
+	if (check_shl_overflow(slba, req->ns->blksize_shift, &pos64) ||
+	    pos64 > req->ns->size || len > req->ns->size - pos64)
+		return false;
+
+	if (pos)
+		*pos = pos64;
+	return true;
+}
+
 static inline bool nvmet_use_inline_bvec(struct nvmet_req *req)
 {
 	return req->transfer_len <= NVMET_MAX_INLINE_DATA_LEN &&
diff --git a/drivers/nvme/target/zns.c b/drivers/nvme/target/zns.c
index 3575047dd0c2..bc0b39b3c41a 100644
--- a/drivers/nvme/target/zns.c
+++ b/drivers/nvme/target/zns.c
@@ -156,6 +156,12 @@ static u16 nvmet_bdev_validate_zone_mgmt_recv(struct nvmet_req *req)
 	sector_t sect = nvmet_lba_to_sect(req->ns, req->cmd->zmr.slba);
 	u32 out_bufsize = (le32_to_cpu(req->cmd->zmr.numd) + 1) << 2;
 
+	if (!nvmet_check_lba_range(req, le64_to_cpu(req->cmd->zmr.slba), 0,
+				   NULL)) {
+		req->error_loc = offsetof(struct nvme_zone_mgmt_recv_cmd, slba);
+		return NVME_SC_LBA_RANGE | NVME_STATUS_DNR;
+	}
+
 	if (sect >= get_capacity(req->ns->bdev->bd_disk)) {
 		req->error_loc = offsetof(struct nvme_zone_mgmt_recv_cmd, slba);
 		return NVME_SC_LBA_RANGE | NVME_STATUS_DNR;
@@ -516,6 +522,13 @@ static void nvmet_bdev_zmgmt_send_work(struct work_struct *w)
 		goto out;
 	}
 
+	if (!nvmet_check_lba_range(req, le64_to_cpu(req->cmd->zms.slba),
+				   0, NULL)) {
+		req->error_loc = offsetof(struct nvme_zone_mgmt_send_cmd, slba);
+		status = NVME_SC_LBA_RANGE | NVME_STATUS_DNR;
+		goto out;
+	}
+
 	if (sect >= get_capacity(bdev->bd_disk)) {
 		req->error_loc = offsetof(struct nvme_zone_mgmt_send_cmd, slba);
 		status = NVME_SC_LBA_RANGE | NVME_STATUS_DNR;
@@ -588,6 +601,13 @@ void nvmet_bdev_execute_zone_append(struct nvmet_req *req)
 		return;
 	}
 
+	if (!nvmet_check_lba_range(req, le64_to_cpu(req->cmd->rw.slba),
+				   0, NULL)) {
+		req->error_loc = offsetof(struct nvme_rw_command, slba);
+		status = NVME_SC_LBA_RANGE | NVME_STATUS_DNR;
+		goto out;
+	}
+
 	if (sect >= get_capacity(req->ns->bdev->bd_disk)) {
 		req->error_loc = offsetof(struct nvme_rw_command, slba);
 		status = NVME_SC_LBA_RANGE | NVME_STATUS_DNR;

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.27.0

