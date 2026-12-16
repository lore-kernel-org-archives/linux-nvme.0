Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DE2606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 13:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tbv8gGGf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDgPY3/z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uNDMhU4efcDJW2RMRGVd1BZnCrez2QX8oD6bRbYdcsw=; b=Tbv8gGGfoN6IXMKPpdE/rVUwdZ
	3YbVZE6wQGCnqTsl8XiSRRhA8A+u4GAgRRRWB/+gkTihSYSx/xM22v++uOklgDs6fSEhc1b0tPOqB
	y+0cvcpHYtIYgr4Z/YhZTGz+y3gcZ03GH97fA9ht+Ac8T2b8DVMzc/Jo66vibUAhWenXfaw6h4P5A
	8TpBkyqt697tYvz36K7QPNwLv6QCnnF8g3HpeVC0/KQrpmztBu5KlLL32vn1XDuGKJiZd0fWZSKpm
	067cqEZRHbbHynjzQaI4FsBAivNC2ac+PK0PER/3yo3Zxqi3SqZtfKQWBdzsyZowu/3qbznpwX4gH
	g3TeqASw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpTX-0000000DvzW-0zH0;
	Wed, 16 Dec 2026 13:55:23 +0000
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpTU-0000000Dvyp-1Jd2
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 13:55:21 +0000
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3b53c453402so139874a91.3
        for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 05:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429319; x=1798034119; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uNDMhU4efcDJW2RMRGVd1BZnCrez2QX8oD6bRbYdcsw=;
        b=YDgPY3/ztSsbyJtM6aFxMpxOTgKl69fpOWV3B4ZlaNQOV7XXFsa3BUxBvTOrLmBn7f
         HKRtAUP2sMuOB2e8o8zbbQyENuW7Bg2TYGHpc08xsLrwj/lVAY4sJfxjeqMxEyAs8aB/
         uh63iwWC2HHXOSI/s/772jbDM/N+OpifrZTkuXoMYvWzj17aTXeCl/s4RvtTwTbXa350
         VYfWtHZM4U8vuvAXMCIfy1I9Yu5VuuUbQGPna597MaOZqTEGZWgYEYmMn6x1Psx+czn3
         Lq+KSFRQEj0qAKaz0Ssfk1U//YZzHbxn6unsUuWxqbRht7JpPZ6IF+HmAdGpreXz2xcF
         2eww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429319; x=1798034119;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uNDMhU4efcDJW2RMRGVd1BZnCrez2QX8oD6bRbYdcsw=;
        b=WkkJBbWAUUQ4ULMcmD7hfWcF1UOv8gsb5dpnN/o9rz7X1jA2u3A3iC84zFYp3ywziU
         MdkxvE0J+lDSkKznao6Ri/rfSPMygxfiItzHn3+ucYZO+LSaTyya6Sn6U6B5p/Qv0M73
         zA25VJvjhN2ZZ/l1AyBdU6dX2Z++UmH3oaYseqgpRIat5rXER5DV0I5eplkYq80nDtiA
         hAeRVbpSdSjbX+VZ7YDoS00R6Tzzo3G4ImiMCwRob9pNH/t6W1ovwJi9mT0ON3wA6/Ey
         u+Sk24Sng5K9B6Hqs17SgsMKehgW5DsaFI3u8mr+2KFaPElRUh4nQ9dlch8oq29/NXWA
         Cxcw==
X-Forwarded-Encrypted: i=1; AL+hErGv0QH0xeAelgEjNwSk9DRbNgiS5MEGbP7sugkgmdpQYUHCJSxLm+ac4+IMS6wxkEOuXc4Uk1O/c6xI@lists.infradead.org
X-Gm-Message-State: AB4q+uFlJWOno04ZAU90xTriDyP/LWgUeSeSt46la7QIxKD5emmiqqW1
	iibcxgivx9mnzS5ZcRs/ZW8sQ2O3UKUit1wM9dvmL9abmBEdc51NhlvS
X-Gm-Gg: AZFdTZeqJPMGOM8NVbSgZTBoEYVp0p6RVGhi+hixj0EVQOxc4KaIIhHqw2jCtateNOT
	SOXTN9J4An9AOUxICiKs1XfqYlIOvdDaKjaJHrJHTeusYcR634VFCpztEjnJCnDWa63Y+rroBmi
	2Crcgo87M32D3nWhHftLstsCtl2ChxqgH8S/xTEDxDSOuqrt2/R/8eSJ0gjJOzW8HNAW34FUCIW
	NVVvMY31Ai23dP7i6wxI9Suz4IKA/4oUMLwN1uvCd5aazw5DHT33oh8EXHN0gPicEPspL+viLTn
	TaxLfjPn7PbOOOv11b9l9cQtN9IpRBfohh/0tEKAKaBq0pdjbKx7Mjve9XCj20G4d2CinD7mMkg
	/3sJ2pIrAWOIQ05Q6ctKS2IDcybTGI1WRc70DHJaGK9G9rttUuYG6MSluijYHpzrdbQcPLrDYWP
	5w5W1llLGPtYbqbSbQJQh8IkLuu3kLSi+cv/w1VQ7YPDT0cerFlYHV9TENa5tzo3WI60q08zd/1
	eSjifhzr/Jvxq7mRa/RfaEr91Fajqs18wRS1S1Bs8atKu5Xdor7LhWUIQLwmoo5fRX1AnEA+5wz
	hJOhQIq+OVzbCZXOnPxJyajwOs7oyS9u2/8nybDehZ34flLK21emgc5hpJJX7dfvmhQKmFNKmc5
	uk99kZA==
X-Received: by 2002:a17:90b:398c:b0:3a7:a463:54bb with SMTP id 98e67ed59e1d1-3b9461dd9a6mr4629135a91.5.1797429319190;
        Wed, 16 Dec 2026 05:55:19 -0800 (PST)
Received: from lima-ssd.hitronhub.home ([104.28.223.57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef797055f3sm5281404b3a.16.2026.12.16.05.55.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:55:18 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Al Viro <viro@zeniv.linux.org.uk>,
	linux-nvme@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] nvmet: fix the LBA data size of file namespaces on overlayfs
Date: Wed, 16 Dec 2026 21:54:51 +0800
Message-ID: <20261216135451.226307-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_055520_360618_60D0C895 
X-CRM114-Status: GOOD (  24.62  )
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

A file-backed namespace takes its LBA data size from the i_blkbits of
the file's inode. overlayfs does not set the block size of its super
block, so its inodes have an i_blkbits of 0, and a namespace backed by
a file on overlayfs reports an LBADS of 0. An LBADS of 0 means that the
LBA format is not currently available (NVM Command Set Specification
1.3, Figure 125), and the Linux host skips the namespace:

  nvme nvme0: invalid LBA data size 0, skipping namespace

Before commit a6518f73e60e ("vfs: don't open real"), opening a file on
overlayfs opened the underlying file, so the namespace got the
i_blkbits of the underlying file system.

When i_blkbits is less than 9, take the block size from ->getattr.
overlayfs reports the st_blksize of the underlying file system, which
is the block size on most file systems, so a file on ext4 or tmpfs
gets the same LBA data size with and without overlayfs. Clamp the
result to at least 512 bytes, as it is already clamped to at most 4k.
Files with an i_blkbits of 9 or more keep the LBA data size they have
now.

Fixes: a6518f73e60e ("vfs: don't open real")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
Found while testing "nvmet-tcp: use an aligned buffer for the TLS
record type" in a virtme-ng guest, whose /tmp is an overlayfs: the
file namespace there never showed up on the host.

FIGETBSZ hit the same zero block size in 2018. Commit 8f97d1e99149
("vfs: fix FIGETBSZ ioctl on an overlayfs file") fixed it in the
ioctl, not in overlayfs, which still sets no block size.

Tested on arm64 in a virtme-ng guest, with nvme-loop and five file
namespaces in one subsystem: a file on tmpfs, one on ext4 with 1k
blocks, one on an overlayfs over tmpfs, one on an overlayfs over that
ext4, and one on an overlayfs over tmpfs with buffered_io. For each,
the LBADS that Identify Namespace reports, and 32 MiB written with
O_DIRECT and read back.

- Before: the three files on overlayfs report LBADS 0, and the host
  hides their disks. The files on tmpfs and ext4 report 12 and 10 and
  read back the same.
- After: the files on overlayfs report 12 over tmpfs and 10 over ext4,
  the same as the files below them, and all five read back the same.

st_blksize and not STATX_DIOALIGN: the dio alignment can be smaller
than the block size (512 for ext4 with 4k blocks on a 512e disk), and
then a file would get a different LBA data size through overlayfs.
st_blksize differs from the block size in rarer setups: XFS reports at
least PAGE_SIZE, so a file on XFS with 1k blocks gets 4k through
overlayfs and 1k without it.

W=1 builds of drivers/nvme/target/io-cmd-file.o with gcc for arm64
and with clang for x86_64 have no warnings.

Claude Code (Claude Opus 5.5, an AI coding assistant) found this,
wrote this patch and this changelog, and ran the tests above, after I
asked it to find bugs to fix in the NVMe drivers. I reviewed them.

 drivers/nvme/target/io-cmd-file.c | 33 +++++++++++++++++++++++++------
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/drivers/nvme/target/io-cmd-file.c b/drivers/nvme/target/io-cmd-file.c
index 695963dd932e..14942b4d5567 100644
--- a/drivers/nvme/target/io-cmd-file.c
+++ b/drivers/nvme/target/io-cmd-file.c
@@ -18,6 +18,32 @@ void nvmet_file_ns_revalidate(struct nvmet_ns *ns)
 	ns->size = i_size_read(ns->file->f_mapping->host);
 }
 
+/*
+ * The LBA data size of the namespace: the block size of the file system the
+ * file is stored on, from 512 bytes up to 4k.
+ */
+static unsigned int nvmet_file_blksize_shift(struct file *file)
+{
+	unsigned int blkbits = file_inode(file)->i_blkbits;
+	struct kstat stat;
+
+	/*
+	 * overlayfs does not set i_blkbits, but its ->getattr reports the
+	 * st_blksize of the underlying file system, usually its block size.
+	 */
+	if (blkbits < SECTOR_SHIFT &&
+	    !vfs_getattr(&file->f_path, &stat, STATX_BASIC_STATS,
+			 AT_STATX_SYNC_AS_STAT) &&
+	    stat.blksize)
+		blkbits = ilog2(stat.blksize);
+
+	/*
+	 * i_blkbits can be greater than the universally accepted upper bound,
+	 * so make sure we export a sane namespace lba_shift.
+	 */
+	return clamp(blkbits, SECTOR_SHIFT, 12);
+}
+
 void nvmet_file_ns_disable(struct nvmet_ns *ns)
 {
 	if (ns->file) {
@@ -49,12 +75,7 @@ int nvmet_file_ns_enable(struct nvmet_ns *ns)
 
 	nvmet_file_ns_revalidate(ns);
 
-	/*
-	 * i_blkbits can be greater than the universally accepted upper bound,
-	 * so make sure we export a sane namespace lba_shift.
-	 */
-	ns->blksize_shift = min_t(u8,
-			file_inode(ns->file)->i_blkbits, 12);
+	ns->blksize_shift = nvmet_file_blksize_shift(ns->file);
 
 	ns->bvec_pool = mempool_create(NVMET_MIN_MPOOL_OBJ, mempool_alloc_slab,
 			mempool_free_slab, nvmet_bvec_cache);

base-commit: c39d0347ad6ecd2c4047b5112f322fcf134f17be
-- 
2.53.0


