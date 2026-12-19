Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60593606A68D
	for <linux-nvme@archiver.kernel.org>; Sat, 19 Dec 2026 03:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aQo8l/By;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SxejEam5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wa8Ln3r1kf7xGER48hlBswSV/dZwLxsrfduAgPWmsMY=; b=aQo8l/ByIYF59qu5OBgx8r7oXm
	pvdOVfxJWydWBAcMRn49Ep9whXZ7TDNRuyrCldxSxHSSevcFbQOVo7/CO3puwradkqfJp5pu+tkI+
	FXmtmPILihpYPeGot+QcHmcsS7JWd/veQEnYMg6PXVW7VKL5Uq0N9Kj0AccfxOpJWqyRrzeHGFiWu
	91XEmK2uTc97ZYBSLVqiaQS05Ig4KS2T0Bsh7y9pmy1hnAlpke9xoCsmCssjc0C3b6Zdm318vMOoB
	UDdfDu9gZzI3EMfovxULOdj4blk0GbduykMd7lYv5BTamN9c/6enhxK8IPKQvxQgx/eAivTWaCdKl
	kKcCcTwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xelQa-00000003zoU-18wn;
	Sat, 19 Dec 2026 03:48:12 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xelQX-00000003zo6-08uz
	for linux-nvme@lists.infradead.org;
	Sat, 19 Dec 2026 03:48:10 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f45de3b78eso5320385ad.2
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 19:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797652087; x=1798256887; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wa8Ln3r1kf7xGER48hlBswSV/dZwLxsrfduAgPWmsMY=;
        b=SxejEam5sqo0ZFYRHg09yKr9g+GViR07Wl6a002U1IYh+gATlsM+fBy4yNpB+iWrc2
         r9Pf3PRjDMI75s8x8DZ8lnEkU8FWC9cEsfEjV8q/IVTYIgEUEgI6m5skMhRycAzWKrrO
         lHo/DDb7C2xTLS8hv5KyKTPnZatCGkrtPllcJhhkp39qViyaupwvdm0kiLrSP/9cZehV
         xRRN9W2xtbYRRXT/KUoNeAdJoXMjNlFrxvQbtF+TlgaCVLRehdBSFSwJfrsBXVbC3TUD
         F+VBl+JhWUMkbhmxi/5JsZKdiW48cmZVjQjwacjF/jkyJd4XSWKXMBEJSFAAdGEV9BGL
         Qq3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797652087; x=1798256887;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wa8Ln3r1kf7xGER48hlBswSV/dZwLxsrfduAgPWmsMY=;
        b=tsZT9QNEhHJh3UL/3saXjaxqH8Ut10dSS7VD9O+UxNEvTx3fKZbKbXTNrGFTOi5vKB
         wfIftbXEjIsUdkHbvzj4xNLTua/qmigQYjiTCBFarIQJQtilEai8lmYXZcPe5nCaOaUN
         7j1MNeOqGPHrN6CYTMQ6fet8hmo06yGuebfhuUAGIubHlZHlslW5pk+OeMuwLPnXe6G4
         pUUMpAk7Fj70zrD+jq5sevcz9gsZOp637bl1omFRcmgumIB7zAT7Qf2NmKbv8P9nAyhd
         WgryZU9y1tQqtFGh1NJJ8ooJWfa8sFz3oZTBTEp3kB4t962wjKOPEG/nNRvQMumY8pCz
         +23g==
X-Forwarded-Encrypted: i=1; AL+hErFw0mncEsl0gmvbJqefK9tnaNStMSUdq9fJnuxuwKWt//bwlh/2SNBFLMxsOe40jNH8CHECqk5wyiy4@lists.infradead.org
X-Gm-Message-State: AB4q+uHppbOwUldz1aR96CIa4Xo/m+dbvGCS+LvwpX9kJvWLTyiqnjey
	Dc33KlwWjKpGBAk4jAf6w2kbySOXerL+WPMUE9AEk44pcrPedhf26vCPOqtLxg==
X-Gm-Gg: AZFdTZdDYnnJoTf/SG9aDW3vM5RSdArToj501179DjkYDx7TQitHQrdKrrXpXqMPAUz
	5XwDThGrLQuwb5bPXDsz1m6pVoZQkahMROXI7LMJMaSF4AcMmwkzls+ai4DztzjSOCK2mAqtwv8
	JWgvak+XKgPsH4ZnOhwPhxKMQUr5ThUeO1WBmOB1jdKDefgDuq00qIhZVFmSrJxAPCBgu1+SLfJ
	/NJ860cgLSFv2280YmgvLDQVXeNkBvSJnUigW2mnenIMDpkUHHfCPSPsjrc/VyRoxJahpt3TbWu
	yzMe//6E/4DYI85hrdSF7+aHKGD7I5samho/X1LLmb9Z5D9qGzuvx3KdLcvDdIMnNzzHB8QsvYT
	Wtu9g3BUhNU6RDqvnjZzi9j0jZ3XT9WPAVoOMWBjyqq5yELC4wcIyOV/vp/NvaHQKVTNB6g0+8x
	txj1ZFFA8e0yJzIVcEYw6WrscURSm+o8Tw4WfATHvflIBy9nHmEacLt+fQxynl2FNJXDNHQlMtt
	2NBDXieEWkqeh6dglU2/hiqwKYcjUxhicepq7lFsJJFIWNb1OtIvUKy9p4W3I1Y6iNLwXqyYroa
	kvcXqVK+7ixTH9+Y8wyd9iJEALuTLoB/mjP8Tgjn87VrzB0mSLCGTS5SC92NFZDCv660zU3By5H
	1Igx42wfeWyivwd3RiwVChpnHUrOCUB65UDOu
X-Received: by 2002:a17:902:e5ca:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f58ca828e9mr7975495ad.0.1797652087106;
        Fri, 18 Dec 2026 19:48:07 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50dca5sm2832345ad.43.2026.12.18.19.48.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:48:06 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Al Viro <viro@zeniv.linux.org.uk>,
	linux-nvme@lists.infradead.org
Subject: [PATCH v2] nvmet: use vfs_getattr() for the size and block size of file namespaces
Date: Sat, 19 Dec 2026 11:47:41 +0800
Message-ID: <20261219034741.435692-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_194809_090753_BAB75303 
X-CRM114-Status: GOOD (  28.63  )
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

The file backend takes the size and the block size of the backing file
from its inode.  But file systems report them through ->getattr, and
not all of them set these inode fields: overlayfs, for example, leaves
i_blkbits at 0.  A namespace backed by a file on overlayfs therefore
reports an LBA data size of 0, and the host skips it:

  nvme nvme0: invalid LBA data size 0, skipping namespace

Get the size and the block size with a single vfs_getattr() call
instead.  For a block device used with buffered_io, getattr reports the
size of the device node, so keep taking its size from the block device.

The LBA data size now follows st_blksize, still capped at 4k.  This
changes it where st_blksize is not the i_blkbits used so far: vfat and
exfat report the cluster size, XFS at least PAGE_SIZE, and block
devices at least their block size, which is below 4k when the device
size is not a multiple of 4k.

Fixes: a6518f73e60e ("vfs: don't open real")
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
Changes in v2:
- Take the block size from vfs_getattr() for every file, not only when
  i_blkbits is below 9, and the size too, in one call (Christoph).
- For a block device used with buffered_io, keep taking the size from
  the block device: vfs_getattr() reports 0 for its device node, which
  is why 2caecd62ea51 ("nvmet: use i_size_read() to set size for
  file-ns") moved to i_size_read() of f_mapping->host.
- Fail to enable the namespace if vfs_getattr() fails, and use
  AT_STATX_FORCE_SYNC, as before 2caecd62ea51.  A revalidation that
  fails keeps the old size.
- Shorter commit message (Christoph).
- No Cc: stable, as the LBA data size of existing namespaces changes on
  some file systems.

v1: https://lore.kernel.org/r/20261216135451.226307-1-zwwe1f@gmail.com

Tested on arm64 in a virtme-ng guest with nvme-loop, KASAN and lockdep:
nvme-7.5 (aa83af9da4f6) without and with this patch, and Linus' master
(93204efc930b) with it.  One subsystem with eleven namespaces.  The
LBADS that Identify Namespace reports for each:

                                     before  after  master + this
  tmpfs                                12      12      12
  ext4, 1k blocks                      10      10      10
  overlayfs over tmpfs                  0      12      12
  overlayfs over that ext4              0      10      10
  overlayfs over tmpfs, buffered_io     0      12      12
  vfat, 4k clusters                     9      12      12
  exfat                                 9      12      12
  XFS, 1k blocks                       10      12      12
  XFS, 4k blocks                       12      12      12
  loop, 64 MiB, buffered_io            12       9      12
  loop, 64 MiB + 512, buffered_io      12       9       9

- Before, the host hides the three namespaces on overlayfs.  Each
  namespace it shows takes 32 MiB written with O_DIRECT and reads it
  back the same, before and after.
- The loop devices: st_blksize of a block device is at least its block
  size since e7efca27aa9d ("bdev: do not report a statx block size
  below the block size"), which nvme-7.5 does not have yet.  The block
  size is 4k unless the device size is not a multiple of 4k.  Then the
  namespace also gets the last 512 bytes of the device now.
- Four backends then grow from 64 to 96 MiB, followed by a write to
  revalidate_size.  The host sees the new size of the files on tmpfs
  and XFS and of the 64 MiB loop device before and after this patch,
  and of the file on overlayfs after it.
- lockdep reports a circular locking dependency in the host when a
  namespace grows: nvme_update_ns_info() calls set_capacity_and_notify()
  with the queue frozen.  It does so without this patch too.

blktests (3b78362), the nvme group on nvme-loop with block device and
file backends: each test has the same result without and with this
patch, and dmesg has no warnings.  60 pass, and 13 do not run (10 are
not for loop, 2 need TLS, 1 needs a remote target).  nvme/052 fails
both times with "namespace ... not created within 5 seconds", the race
Shin'ichiro reported [1].  Nilay's fix for it [2] is not in nvme-7.5
yet.

[1] https://lore.kernel.org/r/ar30Q5H1fuyFtDwM@shinmob
[2] https://lore.kernel.org/r/20261002070249.338225-1-nilay@linux.ibm.com

W=1 builds of drivers/nvme/target/io-cmd-file.o with gcc for arm64 and
clang for x86_64 have no warnings.

Claude Code (Claude Opus 5.5, an AI coding assistant) wrote this
version and its changelog from Christoph's review, found the
buffered_io and LBA data size points above, and ran the tests.  I
reviewed them.

 drivers/nvme/target/io-cmd-file.c | 37 ++++++++++++++++++++++++++-----
 1 file changed, 31 insertions(+), 6 deletions(-)

diff --git a/drivers/nvme/target/io-cmd-file.c b/drivers/nvme/target/io-cmd-file.c
index b9d221eeef57..13c592e28db9 100644
--- a/drivers/nvme/target/io-cmd-file.c
+++ b/drivers/nvme/target/io-cmd-file.c
@@ -13,9 +13,31 @@
 
 #define NVMET_MIN_MPOOL_OBJ		16
 
+/*
+ * Ask the file system for the size and block size rather than reading them
+ * from the inode: overlayfs, for one, leaves i_blkbits at 0.  getattr reports
+ * the size of the device node for a block device used with buffered_io, so
+ * take its size from the block device.
+ */
+static int nvmet_file_ns_getattr(struct nvmet_ns *ns, struct kstat *stat)
+{
+	int ret;
+
+	ret = vfs_getattr(&ns->file->f_path, stat, STATX_SIZE,
+			  AT_STATX_FORCE_SYNC);
+	if (ret)
+		return ret;
+	if (S_ISBLK(stat->mode))
+		stat->size = bdev_nr_bytes(file_bdev(ns->file));
+	return 0;
+}
+
 void nvmet_file_ns_revalidate(struct nvmet_ns *ns)
 {
-	ns->size = i_size_read(ns->file->f_mapping->host);
+	struct kstat stat;
+
+	if (!nvmet_file_ns_getattr(ns, &stat))
+		ns->size = stat.size;
 }
 
 void nvmet_file_ns_disable(struct nvmet_ns *ns)
@@ -33,6 +55,7 @@ void nvmet_file_ns_disable(struct nvmet_ns *ns)
 int nvmet_file_ns_enable(struct nvmet_ns *ns)
 {
 	int flags = O_RDWR | O_LARGEFILE;
+	struct kstat stat;
 	int ret = 0;
 
 	if (!ns->buffered_io)
@@ -47,14 +70,16 @@ int nvmet_file_ns_enable(struct nvmet_ns *ns)
 		return ret;
 	}
 
-	nvmet_file_ns_revalidate(ns);
+	ret = nvmet_file_ns_getattr(ns, &stat);
+	if (ret)
+		goto err;
+	ns->size = stat.size;
 
 	/*
-	 * i_blkbits can be greater than the universally accepted upper bound,
-	 * so make sure we export a sane namespace lba_shift.
+	 * The block size can be greater than the universally accepted upper
+	 * bound, so make sure we export a sane namespace lba_shift.
 	 */
-	ns->blksize_shift = min_t(u8,
-			file_inode(ns->file)->i_blkbits, 12);
+	ns->blksize_shift = min(blksize_bits(stat.blksize), 12U);
 
 	ns->bvec_pool = mempool_create(NVMET_MIN_MPOOL_OBJ, mempool_alloc_slab,
 			mempool_free_slab, nvmet_bvec_cache);

base-commit: aa83af9da4f65d3b75e0c7c1012d1423918c45ce
-- 
2.53.0


