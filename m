Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5850606A31A
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 16:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dt4m0W+1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=leg/0toH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=A/x/d6wEmNCnFTKC11Xe1P4ZmVS477pGRh2jghCaZWc=; b=dt4m0W+1C7vsTQwjA4s1Fcv3JW
	9mPhobpdv9LE6IzrnOForc5zw2+eitqVBrthJQYzsU9otPlalKp3+/7E7u9lnPzqO7I8+w6AW+mod
	Xeeb96ppRalfSfZYUPcq3xI/lJ27HMtrhP8obFUoJZFEBebhFgfK2NngIjoDmv6j52Kb1PqAVm0Sk
	VAN6tQooZ7/Huf7zeR+s1Sa81POI1v/Qay4WxB3/L1UGEAiMXi136xb+sFTIykmG8/o6tK84qsXRk
	tHlCHArBje9G3m0qFMmTtsjWV+xVvZcHHos95SnzQjChQ1apvNID/swLQgc0vecBkGipnVn/Sd73O
	esp3QQ3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfK6t-00000006Zje-0cGl;
	Sun, 20 Dec 2026 16:50:11 +0000
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfK6m-00000006ZjK-2wY0
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 16:50:06 +0000
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f45de3b78eso7918875ad.2
        for <linux-nvme@lists.infradead.org>; Sun, 20 Dec 2026 08:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797785403; x=1798390203; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A/x/d6wEmNCnFTKC11Xe1P4ZmVS477pGRh2jghCaZWc=;
        b=leg/0toHecLkvpXZ8aD2UtN2z/vVmeTtJv4irWDol/JHOzr7TUOGyRcagzo63sjF26
         tw+eMwGwBAd8BuTCuWW2cAmDG9txkWiP0ufycYlH2YNyO8F28YCZsTiADP3Vl59kn9o0
         6laFjpdki5jQb+lMfd4djBdtag7nCXD16cU0iHyQnbmALxrwi/K/6fPltgUz8bptLZMg
         xVW1ZtrAwfVitwz+BcgJGRfE4aqb9rBaP9fcDkseO4D5Lb3QIKjxizZfoFR92qwGCubC
         AG1u6SpKjEDpwnrd8IZq33lFHr7tyOI+PoLRBe5PI6Bv5PoodfrSeswH3H+5EABfwvgM
         o66g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797785403; x=1798390203;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/x/d6wEmNCnFTKC11Xe1P4ZmVS477pGRh2jghCaZWc=;
        b=OEOHaZHScq7qzF/rMXtikoDbXrVlB29HphFDyWyGf5g6UZ92nF/6ssv1hoyNTYFlcn
         aX1wbADqLavExqKp1LTeJpVetJLAAgooyN8VdSKKxVjaM8hzwR4E3Oc2ceEOaLqKJdK0
         AxzW9iBNoGo/ZwrlUNsIu0oPGUK/LD1cPPXF2W6NNmVy0ymCgNF8UOtuSYRYNUY7eRE5
         FyzU01RSQlbJzC8+RRcVx3eZiwdNvRfZv/9jlWO0/JfhFbwJWhYHU+tqNFPelF2j7Zjl
         2HPtcYdOA5hg//zzAebedzrepYnhKNxjXQ66QcbCPnq+8cT+V/rUFrOwAvAdTaV54JOi
         yTWg==
X-Forwarded-Encrypted: i=1; AL+hErGR7CuyCSPeH3sv0PZgzItcy9K9ckKAi/SdLjUHxRQGGCyHDxlSud/r64GIec56gAMFG4YEFU5aRKYW@lists.infradead.org
X-Gm-Message-State: AB4q+uEA+s01TzoDyVuQUJNfrKEs3kdozSTeu/MpPIgKau3i7nM1CIV7
	LrhcfzwBHr/4DB/6oiJ9ABu8iDwVNnIdDfdLH4608jnsZaTllvDzAhqE
X-Gm-Gg: AZFdTZe8ITwZsIo4Vtzm8UcPVZzZ3XacnmVQ8t7/6mECWymPoGywyVYC+SD/awGimmC
	RjtEDLKqfj9Scxw9hYTpDJpkej2ktM5hs4cpZp245JHzfw5EPPy+Xc1f52OoVo6GGR4GEe8yc2y
	07MVrJPnjibUGB5axbX3cu9N1AH9J36ox+dOHkrtKF7EigSE+2zo6mHVEiZtQ80o38eilpTOlny
	E8GlOfRCZnpx5alD+aRj6GaDxVsZ5JbEZXkH2BbSONjZc9naNQnHUO2On1yXJbf3Y73uQgkHEhp
	Zy9Gaf0/Ia4GtJWzbSInoI4hOY0av61467neBaQuv3gagmywCw+HIIbjov8rrJEhdSOEX/chRyn
	KNAUpa9R1cOXmDYvLUbZaVLkYJQ/mNKG9L30ADpQZ0h/MDk1iCFxyZhIZK5xjr6kd5hbHurp5K6
	AdjoPzDFuygFYacMdeBcwzSzgyyRMROD+EHNcarI3+hncfcEZsQn0y9E1cZ3T4PhxMAP1/aKkpk
	u5ZTbCCscCLRQNvP34Qltfn7Bd7H4/nw+uTfqj9GRp+8yFdcoroZqZmMbZAuDo7ZysIYLrP/AFU
	RuD401KkuLx/KZA4H1M0ZszjRX/MJt2cGTaeqWu4bo9YmNHFykW8tuPW1f98had1G0LsScQCOJl
	+3qV24p6OMvmTT9cR9wL4sJHewPa+efpxeUWSuv4=
X-Received: by 2002:a17:90b:55cf:b0:3b9:576f:17e9 with SMTP id 98e67ed59e1d1-3b9b44f46c7mr5550257a91.6.1797785403006;
        Sun, 20 Dec 2026 08:50:03 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm8340897a91.12.2026.12.20.08.49.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:50:02 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Al Viro <viro@zeniv.linux.org.uk>,
	linux-nvme@lists.infradead.org
Subject: [PATCH v3] nvmet: use vfs_getattr_nosec() for the size and block size of file-ns
Date: Mon, 21 Dec 2026 00:49:40 +0800
Message-ID: <20261221-nvmet-file-blksize-v3-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_085004_773375_6903DFF6 
X-CRM114-Status: GOOD (  29.08  )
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

Get the size and the block size with a single getattr call instead.
Use vfs_getattr_nosec() with the query flags of stat(), as loop does:
the file was opened when the namespace was enabled, and its size is
revalidated on every Identify Namespace, from the transport's workers.
For a block device used with buffered_io, getattr reports the size of
the device node, so keep taking its size from the block device.

The LBA data size now follows st_blksize, still capped at 4k.  This
changes it where st_blksize is not the i_blkbits used so far: vfat and
exfat report the cluster size, XFS at least PAGE_SIZE, and block
devices at least their block size, which is below 4k when the device
size is not a multiple of 4k.

Fixes: a6518f73e60e ("vfs: don't open real")
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
Changes in v3:
- vfs_getattr_nosec() with the query flags of stat(), not vfs_getattr()
  with AT_STATX_FORCE_SYNC, as loop does since 47b71abd5846 ("loop: use
  vfs_getattr_nosec for accurate file size").  From Sashiko's review of
  v2: Identify Namespace revalidates the size from a transport worker,
  so the security check ran with that worker's credentials, and
  AT_STATX_FORCE_SYNC made every Identify Namespace a round trip to the
  server of a network file system.
- The subject names vfs_getattr_nosec(), and the commit message says
  why.

v2: https://lore.kernel.org/r/20261219034741.435692-1-zwwe1f@gmail.com
v1: https://lore.kernel.org/r/20261216135451.226307-1-zwwe1f@gmail.com

On next-20261217 this conflicts in text with 98703b143dfb ("nvmet:
refuse files on pseudo filesystems as namespace backing files"), which
adds a file_check_backing() call right before the
nvmet_file_ns_revalidate() call that this patch replaces.  Keeping that
check ahead of the getattr resolves it.

Tested on arm64 in a virtme-ng guest with nvme-loop, KASAN and lockdep:
nvme-7.5 (aa83af9da4f6) without and with this patch, and Linus' master
(93204efc930b) with it.  One subsystem with eleven namespaces.  The
LBADS that Identify Namespace reports for each, the same as with v2:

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
file backends, without and with this patch in turn, twice each: each
test has the same result in all four rounds, and dmesg has no warnings.
60 pass, and 13 do not run (10 are not for loop, 2 need TLS, 1 needs a
remote target).  nvme/052 fails each time with "namespace ... not
created within 5 seconds", the race Shin'ichiro reported [1].  Nilay's
fix for it [2] is not in nvme-7.5 yet.

The new blktests test nvme/085 [3] backs a namespace with a file on
overlayfs.  It fails in all 40 runs without this patch and passes in
all 40 with it.

[1] https://lore.kernel.org/r/ar30Q5H1fuyFtDwM@shinmob
[2] https://lore.kernel.org/r/20261002070249.338225-1-nilay@linux.ibm.com
[3] https://lore.kernel.org/r/20261221-blktests-nvme-085-v1-1-zwwe1f@gmail.com

W=1 builds of drivers/nvme/target/io-cmd-file.o with gcc for arm64 and
clang for x86_64 have no warnings.

Claude Code (Claude Opus 5.5, an AI coding assistant) wrote this
version and its changelog from the review of v2, and ran the tests.  I
reviewed them.

 drivers/nvme/target/io-cmd-file.c | 36 +++++++++++++++++++++++++------
 1 file changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/nvme/target/io-cmd-file.c b/drivers/nvme/target/io-cmd-file.c
index b9d221eeef57..bd9c3266d3b7 100644
--- a/drivers/nvme/target/io-cmd-file.c
+++ b/drivers/nvme/target/io-cmd-file.c
@@ -13,9 +13,30 @@
 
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
+	ret = vfs_getattr_nosec(&ns->file->f_path, stat, STATX_SIZE, 0);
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
@@ -33,6 +54,7 @@ void nvmet_file_ns_disable(struct nvmet_ns *ns)
 int nvmet_file_ns_enable(struct nvmet_ns *ns)
 {
 	int flags = O_RDWR | O_LARGEFILE;
+	struct kstat stat;
 	int ret = 0;
 
 	if (!ns->buffered_io)
@@ -47,14 +69,16 @@ int nvmet_file_ns_enable(struct nvmet_ns *ns)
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


