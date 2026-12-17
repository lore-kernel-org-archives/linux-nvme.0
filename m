Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CFB606A323
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 14:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4TEexxoH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0CXhTLST
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=g8xi4qCp8xpnA04QWS13WYd1v0ZJJ0YCpz3nTfihO3o=; b=4TEexxoHIFDWd/XZrzhD+N0MBP
	VNVi8EMexrUdlmZZM/mVJ7E948bTvFLvTr19Zf7+XWWE12qypXsHj6EsQcNUSBnbQbkYr7eYNCqkd
	PecoDiuCya0lu++dsPHruXDn4whPrWdsSBOX5/7bA4dOD9w3LoJay1z9NDTUGD36jg+2YfXUT4uqO
	Z5DwtxT3Lvt6ANhvvjfzZVQ8sWsYubQGIqkYFHUerKKgKP2uP/U7SdDQjypWBufLGujU6GhqGsiPC
	QpFqrk5t9cNFLUgzXGM0H+svlghGlZSO6LnNO+RXblxSL24ES97BnRbuxlFZwfrrv230SuXhPyf3z
	do2fAvQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCZy-0000000H5JQ-2Ivh;
	Thu, 17 Dec 2026 14:35:34 +0000
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCZv-0000000H5Il-0lwh
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 14:35:32 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8f058e2520fso31220b3a.1
        for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 06:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797518130; x=1798122930; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g8xi4qCp8xpnA04QWS13WYd1v0ZJJ0YCpz3nTfihO3o=;
        b=0CXhTLSTgxgpHBTzX7qV1AoEeWBHSza3DEKglI45YDkEO524DZffwzQnIoDYcviL4g
         hn0jam7Oq7v4sGEgqh8fJW8JU6i7am1qhwYMaOKCyvZztbh34vucDk71K92oJuVhMEEL
         6tLLRF9+WZ+7DBOmnHFRxmDV1mNqoyE6IDszxvKAa6KRj34fztDxbRQB5i1j4kpEnYuZ
         kK/2HWVCgVIs0ickgH7ogD7lyqRfKzNhcAzIEcTrs8vf5VQCrYYYMQRWnSqhOi23MiV6
         V0eCiKqO4vBwOqHMtAKL5qnrTfqj3f+KRVeQZwEdiUTxeiD2bnp+mIT41/gGEUPnPHEh
         SdcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518130; x=1798122930;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g8xi4qCp8xpnA04QWS13WYd1v0ZJJ0YCpz3nTfihO3o=;
        b=nJ6oETTcfnKXgLdVVtX3DsuAzVpeUtF8PAJOFT76euXAEdWnyrzLE66B2yVCXQErUC
         oheeUzS6thAqwHcBtbsThHTVt12XlUL1LcL4uSR2byINi9PH8uTZA3xEvMcp9cR2/Mgk
         iL5YE6+slVBuVp4P0E1b3hV08458SJCgcA4Oiwaqf/AbNP2stYsBKriGqYwOEzF1PJz2
         +vU+MUk1tgmT1UBQrYskrYhEAYhQ/LlmiMyDp59tuqdlAqXDORhBVxXk5RUkB6//zzrG
         lFAiU1GbZjORMvqIUfLqQ7PCMLznRmI5wQQO1oalG9mxJGq6kFy6XodqqIgVFCW5iS/x
         7m2Q==
X-Forwarded-Encrypted: i=1; AL+hErHDCYLOnhDe9Rnbp9Q1NEViQNTAcdVkrXSg+OSuncoFeZB1wzKgk66D5HyO1RFfZWM9g5Xk01LqSuJQ@lists.infradead.org
X-Gm-Message-State: AB4q+uHgudNez+bPyNxS6JxEXuA1UeLq0RXsanMw990SNYTIOnK/wR4s
	DJZCio+WbeQ7GkFEXonZGbKJWmPiTtzNPlWLV/88HmUpENFMC/bejmxF
X-Gm-Gg: AZFdTZcCb4beXW/6XRW9nWkQOf5huG+ykax5mHB7jOwmpq8fKlsmVwf9Dvsta1usBGZ
	LM4qwk+67XhRFD8UrMRCek6kyGIrv4Z4FUxgqcUvZ7sq7GxZilJ9dFndkWE1CVvSJz7YpdGUXS/
	N57SXRYuVHfyuaYaWGUniML1n6v7TiEv/PMmTk5JielDKLHRhRn9EZlNkN3cJmV5MyOnZfrKGKG
	cIkY6JeII9XeqYl/ODBcVzZZDvRJZmIr7Jj/z1AK8/DxAsw1ruGIt2hb1QnSVEuOV4W9kU1qm0m
	NY6hPU+GGlSz+3zWhxs2C9/KhmClIOC6fgp/Mvv38VQJ0UDA2WG+YNOu4Gydd8OYOJ6J9aUoUcN
	GjucUwcaXyw7CpId7mzL0FsO7MjH0vLq9RVTjO2uUDGKgj1G3nlPyDZ80uYNxdEhr+/AoFlzgaO
	7GH8hFNpOVqU2/qHNYWNxqB3KnJXLoKjUMgbyPhTRYnoTuJX87NGJ8iu7RKjFVNVGH73wjhOEiy
	ZJEijFtLl015XR+rRkQr/u9mQPLicDEk7QkASZq0RbF2ddaEKG7DsVtZ0VbNC93G7hX9NAKnhnQ
	Ceqtqv3Ds2n122HccsFOJ6Jmejpq4YoA+Kmk6hJWVx5HExJF3cJTr+t7EV6u9uDmdWTdBM1s2Lm
	tMjA9RCO09hSQk1hCFa3BH+wLmWeilf2Y8Xae9U5exJ7VBLhBSSHVJhufBA==
X-Received: by 2002:a05:6a00:c2c2:10b0:8f1:a677:decf with SMTP id d2e1a72fcca58-8f20bd0c28dmr2143686b3a.0.1797518129291;
        Thu, 17 Dec 2026 06:35:29 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8337sm8798512b3a.21.2026.12.17.06.35.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:35:28 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] nvme-loop: set dma_alignment from the namespace backend
Date: Thu, 17 Dec 2026 22:35:04 +0800
Message-ID: <20261217143505.401025-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_063531_238421_A53ECA4B 
X-CRM114-Status: GOOD (  34.42  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvme-loop passes the pages of a request to the backend of the target
namespace as they are: nvmet builds the bios for a block device, and
the bvecs for a file, from them. Since commit 3b2a1ebceba3 ("nvme: set
dma alignment to qword") the host advertises the DMA alignment of an
NVMe controller, now 3, and not the block layer default of 511, and
since commit b1a000d3b8ec ("block: relax direct io memory alignment")
direct I/O only has to meet it. The backend can need more. Direct I/O
from a buffer that starts 4 bytes into a page then fails on a file on
ext4 with an I/O error, and on brd the write succeeds but stores the
wrong data.

Drivers that pass pages on to another device advertise its alignment:
dm and md stack the queue limits, and loop sets dma_alignment from the
backing file since commit 6c8dec275ccc ("loop: set dma_alignment from
the backing file for direct I/O").

Do the same for nvme-loop. When a namespace is enabled, record the DMA
alignment its backend needs: the dma_alignment of a block device, and
for a file the dio_mem_align of the file system, or else the
dma_alignment of its block device, as loop does. A file with
buffered_io needs none. Add a transport method that raises the
dma_alignment of a namespace, and have nvme-loop return the one of the
target namespace. Such direct I/O now fails with EINVAL on the host,
as it does on the backend.

Fixes: 3b2a1ebceba3 ("nvme: set dma alignment to qword")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
Found with dd from uutils, the default dd of Ubuntu 26.04, which does
O_DIRECT from a malloc()ed buffer that is not page aligned: dd
oflag=direct to an nvme-loop namespace backed by a file on ext4 failed
with I/O errors.

Tested on arm64 in a virtme-ng guest with CONFIG_NVME_MULTIPATH, on
nvme-7.5, with "zram: set dma alignment to page size without partial
I/O" [1] applied for the zram namespace. One nvme-loop subsystem with
seven namespaces: a file on tmpfs, a file on ext4, a loop device with
direct I/O, memory backed null_blk, brd, zram, and a file on ext4
with buffered_io. For each, O_DIRECT writes of 4 KiB and 1 MiB from
buffers 0, 4, 16, 512, 0x4a0 and 2048 bytes into a page, read back and
compared, and the same on the backends themselves.

- Before (without this patch): all namespaces report a dma_alignment
  of 3. The file on ext4 and the loop device fail the writes from 4,
  16 and 0x4a0 with I/O errors, brd stores wrong data for them, and
  zram for all but 0.
- After: the namespaces report 3, 511, 511, 3, 511, 4095 and 3, and
  each write reads back the same or fails with EINVAL. For the loop
  device, null_blk, brd and zram that is what direct I/O to the device
  itself does. The multipath head and its path report the same.

blktests 3b78362, before and after, on nvme-7.5 at ea6873f4f014 with
KASAN and lockdep, and with GNU dd:

- The nvme group on nvme-loop, with block device and file backends:
  each test has the same result before and after, and dmesg has no
  warnings. The only failure is nvme/052, the race Shin'ichiro
  reported [3]. With Nilay's fix for it [4], which nvme-7.5 doesn't
  have yet, nvme/052 passes.
- block/042 on nvme-loop namespaces backed by a file on tmpfs, a file
  on ext4, a loop device with direct I/O, null_blk and brd. Before,
  the file on ext4 and the loop device fail with I/O errors, and brd
  with "data corruption at offset 3584". After, all pass except one
  check on brd and the loop device: test_max_vector_limits expects its
  write of 320 vectors to fail when they are smaller than the
  virt_boundary. With a logical block size of 512 and a dma_alignment
  of 511, each vector is one whole logical block, so the write is
  valid. It reads back the same, and the same write to brd itself
  succeeds. With that check fixed, block/042 passes on all five, and
  on the loop device, null_blk and brd themselves.

With uutils dd, nvme/082 on a block device can fail before and after,
depending on where dd's buffer lands: before with EIO from the loop
device behind the namespace, after with EINVAL.

Unlike loop, a file system that reports no dio_mem_align and is not on
a block device adds nothing here, where loop uses 511: nvme-loop
advertised 3 for such files before, and tmpfs takes any alignment.

nvme-loop could instead copy misaligned data to pages of its own, as
the other transports always do. This patch follows loop, so that such
I/O fails at the top with EINVAL, like on the backend.

io_uring with registered buffers can still pass misaligned bvecs, as
__blkdev_direct_IO_async() doesn't check them. "block: check dma
alignment of bvec iters in async dio" [2] fixes that.

W=1 builds of drivers/nvme/host/core.o and the target's core.o,
loop.o, io-cmd-bdev.o and io-cmd-file.o with gcc for arm64 and with
clang for x86_64 have no warnings. The patch also applies to Linus'
master.

Claude Code (Claude Opus 5.5, an AI coding assistant) found this,
wrote this patch and this changelog, and ran the tests above, after I
asked it to look into misaligned direct I/O on nvme-loop. I reviewed
them.

[1] https://lore.kernel.org/r/20261216135548.226368-1-zwwe1f@gmail.com
[2] https://lore.kernel.org/r/20261028164415.1262013-12-axboe@kernel.dk
[3] https://lore.kernel.org/r/ar30Q5H1fuyFtDwM@shinmob
[4] https://lore.kernel.org/r/20261002070249.338225-1-nilay@linux.ibm.com

 drivers/nvme/host/core.c          | 10 ++++++++++
 drivers/nvme/host/nvme.h          |  1 +
 drivers/nvme/target/io-cmd-bdev.c |  1 +
 drivers/nvme/target/io-cmd-file.c | 21 +++++++++++++++++++++
 drivers/nvme/target/loop.c        | 25 +++++++++++++++++++++++++
 drivers/nvme/target/nvmet.h       |  2 ++
 6 files changed, 60 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 487f9544b049..31f8b183fc4b 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -2266,6 +2266,14 @@ static void nvme_set_chunk_sectors(struct nvme_ns *ns, struct nvme_id_ns *id,
 	lim->chunk_sectors = iob;
 }
 
+static void nvme_set_ns_dma_alignment(struct nvme_ns *ns,
+		struct queue_limits *lim)
+{
+	if (ns->ctrl->ops->get_dma_alignment)
+		lim->dma_alignment = max(lim->dma_alignment,
+				ns->ctrl->ops->get_dma_alignment(ns));
+}
+
 static int nvme_update_ns_info_generic(struct nvme_ns *ns,
 		struct nvme_ns_info *info)
 {
@@ -2275,6 +2283,7 @@ static int nvme_update_ns_info_generic(struct nvme_ns *ns,
 
 	lim = queue_limits_start_update(ns->disk->queue);
 	nvme_set_ctrl_limits(ns->ctrl, &lim, false);
+	nvme_set_ns_dma_alignment(ns, &lim);
 
 	memflags = blk_mq_freeze_queue(ns->disk->queue);
 	ret = queue_limits_commit_update(ns->disk->queue, &lim);
@@ -2485,6 +2494,7 @@ static int nvme_update_ns_info_block(struct nvme_ns *ns,
 	ns->head->lba_shift = id->lbaf[lbaf].ds;
 	ns->head->nuse = le64_to_cpu(id->nuse);
 	nvme_set_ctrl_limits(ns->ctrl, &lim, false);
+	nvme_set_ns_dma_alignment(ns, &lim);
 	nvme_configure_metadata(ns->ctrl, ns->head, id, nvm, info);
 	nvme_set_chunk_sectors(ns, id, &lim);
 	if (!nvme_update_disk_info(ns, id, nvm, &lim))
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 6fb169f9178f..90d433b1b3ef 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -713,6 +713,7 @@ struct nvme_ctrl_ops {
 	int (*init_dma_buf_io_ctx)(struct nvme_ctrl *ctrl,
 				   struct dma_buf_io_ctx *ctx);
 	unsigned long (*get_virt_boundary)(struct nvme_ctrl *ctrl, bool is_admin);
+	unsigned int (*get_dma_alignment)(struct nvme_ns *ns);
 };
 
 /*
diff --git a/drivers/nvme/target/io-cmd-bdev.c b/drivers/nvme/target/io-cmd-bdev.c
index 7722f715fec3..7444daaa4411 100644
--- a/drivers/nvme/target/io-cmd-bdev.c
+++ b/drivers/nvme/target/io-cmd-bdev.c
@@ -116,6 +116,7 @@ int nvmet_bdev_ns_enable(struct nvmet_ns *ns)
 	ns->bdev = file_bdev(ns->bdev_file);
 	ns->size = bdev_nr_bytes(ns->bdev);
 	ns->blksize_shift = blksize_bits(bdev_logical_block_size(ns->bdev));
+	ns->dma_alignment = bdev_dma_alignment(ns->bdev);
 
 	ns->pi_type = 0;
 	ns->metadata_size = 0;
diff --git a/drivers/nvme/target/io-cmd-file.c b/drivers/nvme/target/io-cmd-file.c
index 695963dd932e..e0cc2c3878ef 100644
--- a/drivers/nvme/target/io-cmd-file.c
+++ b/drivers/nvme/target/io-cmd-file.c
@@ -30,6 +30,26 @@ void nvmet_file_ns_disable(struct nvmet_ns *ns)
 	}
 }
 
+/*
+ * Direct I/O hands the pages of a command to the file system, so the memory
+ * alignment it needs for direct I/O applies to them.  For a file system that
+ * doesn't report it, use the one of its block device, if it has one.
+ */
+static unsigned int nvmet_file_dma_alignment(struct nvmet_ns *ns)
+{
+	struct block_device *sb_bdev = ns->file->f_mapping->host->i_sb->s_bdev;
+	struct kstat st;
+
+	if (ns->buffered_io)
+		return 0;
+	if (!vfs_getattr(&ns->file->f_path, &st, STATX_DIOALIGN, 0) &&
+	    (st.result_mask & STATX_DIOALIGN) && st.dio_mem_align)
+		return min(st.dio_mem_align - 1, PAGE_SIZE - 1);
+	if (sb_bdev)
+		return bdev_dma_alignment(sb_bdev);
+	return 0;
+}
+
 int nvmet_file_ns_enable(struct nvmet_ns *ns)
 {
 	int flags = O_RDWR | O_LARGEFILE;
@@ -64,6 +84,7 @@ int nvmet_file_ns_enable(struct nvmet_ns *ns)
 		goto err;
 	}
 
+	ns->dma_alignment = nvmet_file_dma_alignment(ns);
 	return ret;
 err:
 	fput(ns->file);
diff --git a/drivers/nvme/target/loop.c b/drivers/nvme/target/loop.c
index 80b67608eb15..01800c21b99b 100644
--- a/drivers/nvme/target/loop.c
+++ b/drivers/nvme/target/loop.c
@@ -489,6 +489,30 @@ static void nvme_loop_reset_ctrl_work(struct work_struct *work)
 	nvme_delete_ctrl(&ctrl->ctrl);
 }
 
+/*
+ * The pages of a request go to the backend of the namespace as they are, so
+ * the DMA alignment the backend needs applies to them.
+ */
+static unsigned int nvme_loop_get_dma_alignment(struct nvme_ns *ns)
+{
+	struct nvmet_sq *sq = &to_loop_ctrl(ns->ctrl)->queues[0].nvme_sq;
+	unsigned int dma_alignment = 0;
+	struct nvmet_ns *tns;
+
+	/* the admin queue keeps the target controller around */
+	if (!percpu_ref_tryget_live(&sq->ref))
+		return 0;
+	if (sq->ctrl) {
+		rcu_read_lock();
+		tns = xa_load(&sq->ctrl->subsys->namespaces, ns->head->ns_id);
+		if (tns)
+			dma_alignment = tns->dma_alignment;
+		rcu_read_unlock();
+	}
+	percpu_ref_put(&sq->ref);
+	return dma_alignment;
+}
+
 static const struct nvme_ctrl_ops nvme_loop_ctrl_ops = {
 	.name			= "loop",
 	.module			= THIS_MODULE,
@@ -501,6 +525,7 @@ static const struct nvme_ctrl_ops nvme_loop_ctrl_ops = {
 	.delete_ctrl		= nvme_loop_delete_ctrl_host,
 	.get_address		= nvmf_get_address,
 	.get_virt_boundary	= nvme_get_virt_boundary,
+	.get_dma_alignment	= nvme_loop_get_dma_alignment,
 };
 
 static int nvme_loop_create_io_queues(struct nvme_loop_ctrl *ctrl)
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index d3bbf3d3a357..6484aad79976 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -106,6 +106,8 @@ struct nvmet_ns {
 	bool			readonly;
 	u32			nsid;
 	u32			blksize_shift;
+	/* the DMA alignment the backend needs for the data of a command */
+	unsigned int		dma_alignment;
 	loff_t			size;
 	u8			nguid[16];
 	uuid_t			uuid;

base-commit: c39d0347ad6ecd2c4047b5112f322fcf134f17be
-- 
2.53.0


