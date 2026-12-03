Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EF7606A330
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 18:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ArGMTxDm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Geh9wRHU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Nm7JsAK7lAltY5C3eAyUJONJDsGMlpMi50QVbyJKOxY=; b=ArGMTxDmyJSueD
	eBEG0d6kS9un1EWOC0LcigpwgsLDezMe2N1TFH1QUj+0tzhHnULF0KJ4fK9EWLZpEgjKjUxUpxfhc
	SGpAAs1qaV7e0RlgoYOpR+ddXrg5UJ3g3mgSzZdBK0eKOYMIg0xPapywBd4aeDazAm5J4wvfcZ+lb
	T6UP0BykztA5HaJzFQu1g/7uGfElGYWvKA81yucp7y8FU5Cnn5hk5UHs/xNaf+yxSXGUa1EHwqElK
	JHdYbxoz4CKz5b15Knu0QFAgYjvZ9QFAoCGJEBG+bIE0B+voij3KjjDO8+vKEegL+3ie9k/jv4bZA
	qLFMF4bFf2N8n77csJlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZC0K-0000000FfQn-09u7;
	Thu, 03 Dec 2026 18:58:04 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZC0I-0000000FfPp-0zF3
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 18:58:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A84E6614B0;
	Thu,  3 Dec 2026 18:58:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 102F61F00896;
	Thu,  3 Dec 2026 18:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796324281;
	bh=Nm7JsAK7lAltY5C3eAyUJONJDsGMlpMi50QVbyJKOxY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Geh9wRHUGJcb063pNjO0TnASfWHPCiEO1/eA+WFmA26+01tl0c3c4sJwWsmuc7I77
	 2RVPDEumcqb8GKf0dWAGqvAkh1Hpbvu0VJVzAAGDKPbI3CnC7imi20gXXAg3aw7tAH
	 Phf2Nnp1CoGj3GDTunvR6fVm19Z6wkvyvsrQDvVh8X9s6hVJYYzezTCTLOpdMtli6/
	 oFAiP9yZN2ElcCm6ds9L1hxZNMUPZYCZIIp2Awy3BX5QSSZ6wZul/upsJGsa2TUMNe
	 L2xSlSgSo1uWFsekAkAYdnGCDMK4KL3UcQXLfHCGH1/ym1zkxBlbxrrR+6yJgRNI2R
	 SEHE5sqzuettw==
From: Daniel Gomez <da.gomez@kernel.org>
Date: Thu, 03 Dec 2026 19:56:20 +0100
Subject: [PATCH 1/2] block: add BLK_FEAT_ATOMIC_WRITE_MULTI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-nvme-mam-v1-1-edad0281b1f7@samsung.com>
References: <20261203-nvme-mam-v1-0-edad0281b1f7@samsung.com>
In-Reply-To: <20261203-nvme-mam-v1-0-edad0281b1f7@samsung.com>
To: Jens Axboe <axboe@kernel.dk>, Keith Busch <kbusch@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-nvme@lists.infradead.org, Andres Freund <andres@anarazel.de>, 
 Pankaj Raghav <pankaj.raghav@linux.dev>, 
 Arthur Simchaev <arthur.simchaev@sandisk.com>, 
 Daniel Gomez <da.gomez@kernel.org>, GOST <gost.dev@samsung.com>, 
 Daniel Gomez <da.gomez@samsung.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796324276; l=7342;
 i=da.gomez@samsung.com; s=20240621; h=from:subject:message-id;
 bh=9bjN9kFFis6VxeWYuc/Dt/wrhUiH+7lL8lCZ5M9LVd8=;
 b=Wx4x3hPHFx2TcrD5RUuqmOWYQrLCBE4w7JR0HAfLsfmmbcBRtHtA7PLT+F6Ao2n2PnF1Gq+S9
 d2PxR0TcWeTD14CWDYVRNW2Ayamn/KKEwdPWXgASEvDQwl2aTCM4L4Y
X-Developer-Key: i=da.gomez@samsung.com; a=ed25519;
 pk=BqYk31UHkmv0WZShES6pIZcdmPPGay5LbzifAdZ2Ia4=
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daniel Gomez <da.gomez@samsung.com>

Add a feature flag that allows the block layer to merge atomic write
commands into larger ones that are not atomic as a whole but are later
divided by the device at the atomic write boundaries, with each subrange
treated as atomic. NVMe calls this Multiple Atomicity Mode (MAM).

When the flag is set, stop limiting merged atomic writes at
the atomic write boundary and cap them at max(max_sectors,
atomic_write_max_sectors). Each individual atomic write still fits one
boundary window and every window is written atomically by the device, so
each merged write stays untorn.

The feature flag can only be enabled when an atomic write boundary
is set.

Show it as queue/atomic_write_multi, so users can tell whether atomic
writes merge across the boundary.

No consumer yet, so no behavior changes.

Signed-off-by: Daniel Gomez <da.gomez@samsung.com>
---
 Documentation/ABI/stable/sysfs-block | 13 ++++++++++++-
 block/blk-merge.c                    |  9 ++++++++-
 block/blk-settings.c                 |  5 +++++
 block/blk-sysfs.c                    |  3 +++
 block/blk.h                          |  6 +++++-
 include/linux/blk_types.h            |  2 +-
 include/linux/blkdev.h               |  7 +++++++
 7 files changed, 41 insertions(+), 4 deletions(-)

diff --git a/Documentation/ABI/stable/sysfs-block b/Documentation/ABI/stable/sysfs-block
index 900b3fc4c72d0..19d9c250371f2 100644
--- a/Documentation/ABI/stable/sysfs-block
+++ b/Documentation/ABI/stable/sysfs-block
@@ -72,7 +72,18 @@ Description:
 		power-of-two and at least the size as in
 		atomic_write_unit_max_bytes.
 		Any attempt to merge atomic write I/Os must not result in a
-		merged I/O which crosses this boundary (if any).
+		merged I/O which crosses this boundary (if any), unless
+		atomic_write_multi is 1.
+
+
+What:		/sys/block/<disk>/queue/atomic_write_multi
+Date:		November 2026
+Contact:	Daniel Gomez <da.gomez@samsung.com>
+Description:
+		[RO] 1 if the device writes each atomic write boundary window
+		of an I/O atomically. Contiguous atomic writes may then be
+		merged across atomic_write_boundary_bytes. Each write remains
+		atomic, but the merged I/O as a whole does not. 0 otherwise.
 
 
 What:		/sys/block/<disk>/diskseq
diff --git a/block/blk-merge.c b/block/blk-merge.c
index 501ddc01c4499..30c5845dbe558 100644
--- a/block/blk-merge.c
+++ b/block/blk-merge.c
@@ -575,7 +575,14 @@ static inline unsigned int blk_rq_get_max_sectors(struct request *rq,
 	struct request_queue *q = rq->q;
 	struct queue_limits *lim = &q->limits;
 	unsigned int max_sectors, boundary_sectors;
-	bool is_atomic = rq->cmd_flags & REQ_ATOMIC;
+	/*
+	 * The merged command is itself one atomic write and must not cross the
+	 * atomic write boundary. But in the BLK_FEAT_ATOMIC_WRITE_MULTI case,
+	 * the device writes each boundary window atomically, so its merged
+	 * commands are not atomic as a whole and may cross the boundary.
+	 */
+	bool is_atomic = (rq->cmd_flags & REQ_ATOMIC) &&
+			 !(lim->features & BLK_FEAT_ATOMIC_WRITE_MULTI);
 
 	if (blk_rq_is_passthrough(rq))
 		return q->limits.max_hw_sectors;
diff --git a/block/blk-settings.c b/block/blk-settings.c
index 1f5ee2453269f..f0488dedb0b80 100644
--- a/block/blk-settings.c
+++ b/block/blk-settings.c
@@ -309,6 +309,10 @@ static void blk_validate_atomic_write_limits(struct queue_limits *lim)
 
 	boundary_sectors = lim->atomic_write_hw_boundary >> SECTOR_SHIFT;
 
+	if (WARN_ON_ONCE((lim->features & BLK_FEAT_ATOMIC_WRITE_MULTI) &&
+			 !boundary_sectors))
+		lim->features &= ~BLK_FEAT_ATOMIC_WRITE_MULTI;
+
 	if (boundary_sectors) {
 		if (WARN_ON_ONCE(lim->atomic_write_hw_max >
 				 lim->atomic_write_hw_boundary))
@@ -333,6 +337,7 @@ static void blk_validate_atomic_write_limits(struct queue_limits *lim)
 	return;
 
 unsupported:
+	lim->features &= ~BLK_FEAT_ATOMIC_WRITE_MULTI;
 	lim->atomic_write_max_sectors = 0;
 	lim->atomic_write_boundary_sectors = 0;
 	lim->atomic_write_unit_min = 0;
diff --git a/block/blk-sysfs.c b/block/blk-sysfs.c
index 520972676ab46..f92de9ad86ec5 100644
--- a/block/blk-sysfs.c
+++ b/block/blk-sysfs.c
@@ -369,6 +369,7 @@ static ssize_t queue_##_name##_show(struct gendisk *disk, char *page)	\
 
 QUEUE_SYSFS_FEATURE_SHOW(fua, BLK_FEAT_FUA);
 QUEUE_SYSFS_FEATURE_SHOW(dax, BLK_FEAT_DAX);
+QUEUE_SYSFS_FEATURE_SHOW(atomic_write_multi, BLK_FEAT_ATOMIC_WRITE_MULTI);
 
 static ssize_t queue_poll_show(struct gendisk *disk, char *page)
 {
@@ -637,6 +638,7 @@ QUEUE_LIM_RO_ENTRY(queue_atomic_write_boundary_sectors,
 		"atomic_write_boundary_bytes");
 QUEUE_LIM_RO_ENTRY(queue_atomic_write_unit_max, "atomic_write_unit_max_bytes");
 QUEUE_LIM_RO_ENTRY(queue_atomic_write_unit_min, "atomic_write_unit_min_bytes");
+QUEUE_LIM_RO_ENTRY(queue_atomic_write_multi, "atomic_write_multi");
 
 QUEUE_RO_ENTRY(queue_write_same_max, "write_same_max_bytes");
 QUEUE_LIM_RO_ENTRY(queue_max_write_zeroes_sectors, "write_zeroes_max_bytes");
@@ -757,6 +759,7 @@ static const struct attribute *const queue_attrs[] = {
 	&queue_atomic_write_boundary_sectors_entry.attr,
 	&queue_atomic_write_unit_min_entry.attr,
 	&queue_atomic_write_unit_max_entry.attr,
+	&queue_atomic_write_multi_entry.attr,
 	&queue_max_write_zeroes_sectors_entry.attr,
 	&queue_max_hw_wzeroes_unmap_sectors_entry.attr,
 	&queue_max_wzeroes_unmap_sectors_entry.attr,
diff --git a/block/blk.h b/block/blk.h
index 105fff157bfbd..61e3f918114e8 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -241,8 +241,12 @@ static inline unsigned int blk_queue_get_max_sectors(struct request *rq)
 	if (unlikely(op == REQ_OP_WRITE_ZEROES))
 		return q->limits.max_write_zeroes_sectors;
 
-	if (rq->cmd_flags & REQ_ATOMIC)
+	if (rq->cmd_flags & REQ_ATOMIC) {
+		if (q->limits.features & BLK_FEAT_ATOMIC_WRITE_MULTI)
+			return max(q->limits.max_sectors,
+				   q->limits.atomic_write_max_sectors);
 		return q->limits.atomic_write_max_sectors;
+	}
 
 	return q->limits.max_sectors;
 }
diff --git a/include/linux/blk_types.h b/include/linux/blk_types.h
index 1a5812fa40529..2a006f759dd3b 100644
--- a/include/linux/blk_types.h
+++ b/include/linux/blk_types.h
@@ -407,7 +407,7 @@ enum req_flag_bits {
 	__REQ_SWAP,		/* swap I/O */
 	__REQ_DRV,		/* for driver use */
 	__REQ_FS_PRIVATE,	/* for file system (submitter) use */
-	__REQ_ATOMIC,		/* for atomic write operations */
+	__REQ_ATOMIC,		/* for atomic write operations or carriers */
 	__REQ_DMABUF,		/* Using premmaped dma buffers */
 	/*
 	 * Command specific flags, keep last:
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 215753171cef0..6c6b445bfa381 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -360,6 +360,13 @@ typedef unsigned int __bitwise blk_features_t;
 #define BLK_FEAT_RAID_PARTIAL_STRIPES_EXPENSIVE \
 	((__force blk_features_t)(1u << 15))
 
+/*
+ * Device writes each atomic write boundary window of a command atomically. A
+ * merged REQ_ATOMIC request is then an atomic carrier command: one atomic write
+ * per bio, not atomic as a whole. Needs a non-zero atomic_write_hw_boundary.
+ */
+#define BLK_FEAT_ATOMIC_WRITE_MULTI	((__force blk_features_t)(1u << 16))
+
 /*
  * Flags automatically inherited when stacking limits.
  */

-- 
2.56.1


