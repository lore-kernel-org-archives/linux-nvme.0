Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE1C606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 09:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lTG/U8F9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVjJ7feV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SkKoUqO0nadCb3YnWs0rJLUtnemaXFvAdn09O9tsgnA=; b=lTG/U8F9LG6BonaGcK0Di5v7R5
	4Aj7cQWOMmz0OFl8l9dZpB0wSAkuh+SCQpW1Sy62G6I7C7WFfPxayhPyPLO045wXoO5SbhOCS1e+q
	Gdh85vY4sVLGGteSUndAgScFgSQOlQqkZY3j1fFN0jY56iVYv9H21cciprsfJqfTNDEhWap13aXQW
	e2e0yq2PIeUPIOZdyrbaSjyY9JCCJJkwYyoI0I+2m5TOKv4DLwm61pC14Jf+RBkyFBEajFOUA8Hq7
	irjWqRsnNvDrVTUZLxC7NUUqgK7QAXQl+lnxjFTcQbJNi0+Ot8ZUo8MkwaLkVXJedUlKY/aBrqVas
	s8uQJqxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeURy-00000001s6W-1hPi;
	Fri, 18 Dec 2026 09:40:30 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeURu-00000001s4t-3ses
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 09:40:28 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f53ed6a424so11619695ad.2
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 01:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797586824; x=1798191624; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SkKoUqO0nadCb3YnWs0rJLUtnemaXFvAdn09O9tsgnA=;
        b=TVjJ7feVNasNFqoRH7eG2k7ScTwWrkfgA0G5CsIHfnMm+uSVct2o/epW54Ets322Pp
         XRjoRt9T2PZ3dEuig4WwVLYeCNleddvgpHSxksQq5AwSoigS9GE6GlkNHy4+5gJyIDWw
         xyDk8Zam8hRWZhTrdBMQZSbnRi35H0DzxvvrtLRB0eRKY4gH6AVYGJ0BbWA+dvotVB0r
         a7Z//U7oxTeB2b397mFcMMrw/N58doHv5IZ6OGLTCls8kSHzo+UQbGpd2LInN8UIyj7k
         k4FsFz+Yy5KhfFHnC8Ex2iRCS1fpPKN3xu/e4jOKG/YGRqoLgiZ/o1df17uw7M7rnlYY
         lKMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586824; x=1798191624;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SkKoUqO0nadCb3YnWs0rJLUtnemaXFvAdn09O9tsgnA=;
        b=lNZx9VkbAn5EteFaG7oI8G7CuiQxwQboAzHoudPoIlIk6JBfRJjigDoUSJL4yEeg7P
         0OjLw+57meqxn3BofbgxfDbnygKgsZkcZu2MdYC529dmSa8nHA0dw7KI7YhiLFSc6an9
         jzjb03Kne5/Lvr6bY9AU1nJ50jcS3vAitXrAx7LDEHBl5Xg1kG8mYu6DnJSWzYWmpTeR
         mDSWanH4kTP6WIE80TmywJqSsnBBgqEDY3n93Nmb7jsOYIzVjthHDt1V7V7un8Ml8RR5
         YutVuge9hcOdb4q2BVB0o1HaUpgmv6sas6dUGf83dPZrd4HVpUrXCJFCJf0ysTq8y6n7
         ayXQ==
X-Gm-Message-State: AB4q+uG+NO59PStdlDNAzmEorWefP84Q3XH5xJhxBTPvN7enFYEUFL72
	lhJwPERIFrtD5RFrTZNOoC2krXqACRzMp7/S+BPciBHzzweqqda7Xwv8PawOtWDZ
X-Gm-Gg: AZFdTZfSj5dncVw1YlMaVx6mawMPO7+imzTinhdV3pXKpIr9ZQ3MU+3jZ6kmHRBDlbM
	eDtx1y9rpNsSzqYsQHxZo4XbFKrFpiB7mleaZub0KKoe9HvCUwXOtnTKY0CkWJuS1z7AL5bakxl
	oeamKZkLTeIdbevJpmmSmJJ6BUyKlPs9zyXhL9yrDwjkx9XvM3mRB7br6lN/98SwbuM1csTk5ko
	IDk4Q1J/22RxDs4KXyN+2Vcr3MrryLVVVRdkx2KmNZeLYntjIfU5geJy41OO9FtlFzT85ypxmRQ
	FGJi0qscvG0lXGr9lb9baWw0JQT0hDah8+mu/cMjIYeMH6iqY3TCp6rs5v3stuezxzHo2+I3/uc
	PE7UYC9swWe96V98gGLuChBRiHdvIdjW+fjYIRbkNxFJoscgau1zd7J8BytGLsCX+cCUcSyUuIj
	PntInAYOaflUp/Ox/1XV8P/DWf7A7gR4NwiVG1jW5GtQ7bW9M6YzA2euLlnZohIBsgXW2KnBkw+
	kUyaJkKC2Gx2fDtSSNrXy3ZwjIiB2YICawCcu0DrxSwzw2WNcPSGRrSM02iBYyDopJrpfVauKhZ
	kN20z+MyRV2nnlBiFkyAZtO0/7V6WDzWGQYB/BQQfj6FCPp1jI6+j9k4vqGLoEYIunVL6ZpBGff
	+vP07a94MeY5Gc7mbst6fjiI6GxTlH2WGP3HNaKDZuNw/a7dC3M4=
X-Received: by 2002:a17:903:1aeb:b0:2df:9556:6848 with SMTP id d9443c01a7336-2f5488dc4a0mr42639375ad.4.1797586823580;
        Fri, 18 Dec 2026 01:40:23 -0800 (PST)
Received: from greatness.localdomain ([59.93.82.203])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cbd88fsm92226655ad.55.2026.12.18.01.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:40:22 -0800 (PST)
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
To: hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com
Cc: linux-nvme@lists.infradead.org,
	brauner@kernel.org,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>
Subject: [PATCH] nvmet: don't export a zero lba_shift for file-backed namespaces
Date: Fri, 18 Dec 2026 09:39:59 +0000
Message-ID: <20261218093959.48196-1-soumyadipsaha1990@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_014026_997137_F055A240 
X-CRM114-Status: GOOD (  14.86  )
X-Spam-Score: -1.9 (-)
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

The file backend derives the namespace LBA size from i_blkbits of the
backing file and only caps it at 4096 bytes. Overlayfs leaves
i_blkbits at zero, so a namespace backed by a file on overlayfs is
exported with an LBA data size of 0, and the host rejects it with
"invalid LBA data size 0, skipping namespace".

If i_blkbits is below SECTOR_SHIFT, fall back to the direct I/O
alignment of the backing file the way loop does: use STATX_DIOALIGN
if the file system reports it, else the logical block size of the
file system's block device, else 512 bytes, and clamp the result to
the 512 to 4096 byte range. Files with a valid i_blkbits keep their
current LBA size, so existing namespaces do not change format.

Tested with nvmet-tcp in QEMU: a namespace backed by a file on
overlayfs is now exported with 512-byte LBAs and passes fio with 512
and 4096 byte direct I/O; a tmpfs-backed namespace still exports
4096-byte LBAs.

Fixes: d5eff33ee6f8 ("nvmet: add simple file backed ns support")
Signed-off-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
---
 drivers/nvme/target/io-cmd-file.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/io-cmd-file.c b/drivers/nvme/target/io-cmd-file.c
index f3bec4073e1..9307cd0b5bf 100644
--- a/drivers/nvme/target/io-cmd-file.c
+++ b/drivers/nvme/target/io-cmd-file.c
@@ -30,6 +30,25 @@ void nvmet_file_ns_disable(struct nvmet_ns *ns)
 	}
 }
 
+/*
+ * Some file systems, e.g. overlayfs, leave i_blkbits at zero.  Fall back to
+ * the direct I/O alignment of the backing file like loop does.
+ */
+static u8 nvmet_file_fallback_blksize_shift(struct file *file)
+{
+	struct block_device *sb_bdev = file->f_mapping->host->i_sb->s_bdev;
+	unsigned int size = SECTOR_SIZE;
+	struct kstat st;
+
+	if (!vfs_getattr(&file->f_path, &st, STATX_DIOALIGN, 0) &&
+	    (st.result_mask & STATX_DIOALIGN) && st.dio_mem_align)
+		size = st.dio_offset_align;
+	else if (sb_bdev)
+		size = bdev_logical_block_size(sb_bdev);
+
+	return ilog2(clamp(size, SECTOR_SIZE, 4096U));
+}
+
 int nvmet_file_ns_enable(struct nvmet_ns *ns)
 {
 	int flags = O_RDWR | O_LARGEFILE;
@@ -57,8 +76,11 @@ int nvmet_file_ns_enable(struct nvmet_ns *ns)
 	 * i_blkbits can be greater than the universally accepted upper bound,
 	 * so make sure we export a sane namespace lba_shift.
 	 */
-	ns->blksize_shift = min_t(u8,
-			file_inode(ns->file)->i_blkbits, 12);
+	if (file_inode(ns->file)->i_blkbits >= SECTOR_SHIFT)
+		ns->blksize_shift = min_t(u8,
+				file_inode(ns->file)->i_blkbits, 12);
+	else
+		ns->blksize_shift = nvmet_file_fallback_blksize_shift(ns->file);
 
 	ns->bvec_pool = mempool_create(NVMET_MIN_MPOOL_OBJ, mempool_alloc_slab,
 			mempool_free_slab, nvmet_bvec_cache);

base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
-- 
2.53.0


