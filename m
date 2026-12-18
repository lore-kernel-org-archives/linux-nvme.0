Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A75606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 17:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KZONP1oG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=heFisr87
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0bQgyUk79FBiyvTQxCqvMOxyjRELTuzQILHIfOkR9yU=; b=KZONP1oGi3iX4e
	yFWNdwOSD2d4smdwa179p2zh04PiNz18524k42ule0CrpYiwH31h/ZjGTPWUMpjPuhfg58Cf9Zc+w
	N1OAn1iqWmlfQv8ltLgzhnzXYPHrlAcn0K0l1rKBOA1oSflSIi56G0K6OkfqqUDUjF6QmiUMNa6FQ
	LkaZDOBp+JeayvLisQX5p+JtVty14EezPCpm6K8zXD5zpMwWUspLyi9yb1adCvGCsK2UsFuX5CiPD
	0epzIXhMxlJxNWd8rzAQQrfz3pGmQCUCWMU6tGWdxGay8sz1lOdH/tTA01yu2TF8cw3h+90+X9Z9O
	pP6IM2zUT7sG5sPH24KA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebsQ-00000003HY1-1ieU;
	Fri, 18 Dec 2026 17:36:18 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebsM-00000003HXW-3IEE
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 17:36:16 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2553555c88.1
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 09:36:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797615374; x=1798220174; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0bQgyUk79FBiyvTQxCqvMOxyjRELTuzQILHIfOkR9yU=;
        b=heFisr87wZxrv3lZrqoKujzURUDvX3aVmPqjiP7+qO/c2rmNKI+PgsVSu+o7YBbznB
         dn7n7svsLCVVWjHLQZtR9DhdTSjr3XhG1YUEC2wxMVu7k9PV4u8uqq2AcKzrAT+9bxTW
         8YgIngZ6Yznttw9V+YSF700VKLaqovYbpJ/HYVQZCW5Z0M2q5kZq8LwGrxH/FkNQVb0y
         q2uzvDhtgLlJufQIyeByuKKkoQFmV3w+PmxBt5YroabpYrqoB4JCsTamNebAnJ3XV1mM
         rNj+aX9UNgqMlylAZAT59OBSTw8JEhJDwlos4WWP6/nUmv9ac2CbQFlKCbZ23qr4UfBw
         6A2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615374; x=1798220174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0bQgyUk79FBiyvTQxCqvMOxyjRELTuzQILHIfOkR9yU=;
        b=p9pC8iXXfRxnAmSXXq52TyM3h+pAsBxaQle9zJLU9dujPUzXc9hGoX8IZKCSljAczH
         AI1d64VGOZaDbcirmNrM965STZrmd+Dohxvi2veke/xi6tRKLSx47NNsl1zXpzXjgbWu
         hjBgXOYB8R3lHTlST5QgWVxQXmIKlB9PUNuOvQ7KJjQ27dUepjBMZvjoCkmuKE9rGuXG
         2+8YSXpvAAk5K7uYVvXhkKt2SSyQ+6b11uohtz/1sBJ3mwHL9ghmfYHLa8dEGm/gOPh4
         Mc2eZZHgKwWdUXuKaGtqMR9NLc/RoFcRBrBvgDQhyNd3AQXmeh6m7XjgdIxEqWikzAjo
         +tkg==
X-Gm-Message-State: AB4q+uHlylaR18sqVwsYNybn/mfatdNlt7Fkfh2aGjqJUpPXfToIMCcr
	/zwBi4r/5farMUAAMXRLIQ1N55/MCPM7zwU7bsIZBTnjO1ZWDPtBA+NQ
X-Gm-Gg: AZFdTZfin9o+ODtg4C4nSkzM1A4miKWYGHOLI2K7staszh99whyTjur0/8ROTr17+Ch
	4+8/r7fTcJukJT/jcDOiApmWkPTnJ7yfh8vqtO1d7h98G5APz+lWKIqL+2nNF4gVMWWNF/2YHdy
	N73ytjdruKtvApRIZubJn0rJjp7SP/nzELUE2damRiuhx8BUqMc77ZK0Fqz/2eO5FQLglGnOT7j
	GTCWUIJUw0aYxTN0dwVKmSRpWbKoMOI4KO9gLUWvcOyd1Ekn6LBS0yWVuGArx8K/+OpUz/nZjal
	fu9KFWyN4WyHxG2fjPZ4zRt0s82D53363Moya/OwUdKgNPEzyv0D9sbOY4KVqcPDsFi5VFw7rB/
	Z8Z1V6P9JXkbZA/Kt+tVcO5l38n3BrzKtgtWZNjsseoPHX9SE/20K6yr8Al+KgWLt5P8N6xRikK
	jLlogiaDDnoeekzezUloF6Qc+IgVe94J/QW8BbRqwsWCx3vgu1G16crBoiKUv2EuYSm5Rt2yjIr
	8b16uVzRzamT64uQ8zplivj58vFLDamR+6QVBpZ7OBHC4YXe8a0ydkyI4Ck/6v1mpAHnNIFWWTv
	yDMU72IUUjj4QhN+T/CouXOVZQgxYHdnQQM2EMXLsCwLpXrFE8GCgziMhAPGAaWo4DUE1dGDPBq
	ZpheLqB25drpfDgVWywK+jAHd/tz83RmdJXr54+NygAZc72ivzcU=
X-Received: by 2002:a05:701a:cc45:10b0:1b7:7637:2517 with SMTP id a92af1059eb24-1bc07d5d2c0mr5394666c88.8.1797615373660;
        Fri, 18 Dec 2026 09:36:13 -0800 (PST)
Received: from greatness.localdomain ([59.93.82.203])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm27871693c88.1.2026.12.18.09.36.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:36:13 -0800 (PST)
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
To: hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com
Cc: linux-nvme@lists.infradead.org,
	brauner@kernel.org,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>
Subject: [PATCH v2] nvmet: don't export a zero lba_shift for file-backed namespaces
Date: Fri, 18 Dec 2026 17:34:43 +0000
Message-ID: <20261218173443.58263-1-soumyadipsaha1990@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218093959.48196-1-soumyadipsaha1990@gmail.com>
References: <20261218093959.48196-1-soumyadipsaha1990@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_093615_105955_39E81CDA 
X-CRM114-Status: GOOD (  18.54  )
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

If i_blkbits of the file's inode is below SECTOR_SHIFT, look through
stacking file systems at the inode hosting the data with
d_real_data_inode(), as file_check_backing() does, and use its
i_blkbits. Only if that is not usable either, fall back to the direct
I/O alignment of the backing file the way loop does: STATX_DIOALIGN if
reported, else the logical block size of the real inode's block
device, else 512 bytes. Files with a valid i_blkbits keep their
current LBA size, so existing namespaces do not change format.

Tested with nvmet-tcp in QEMU. Files on tmpfs, on overlayfs over
tmpfs, and on overlayfs over ext2 on a loop device with 4096-byte
sectors are all exported with 4096-byte LBAs and pass fio with
4096-byte direct I/O.

Fixes: d5eff33ee6f8 ("nvmet: add simple file backed ns support")
Signed-off-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
---
Changes in v2:
- Look through stacking file systems with d_real_data_inode() and use
  the real inode's i_blkbits and block device, instead of falling
  back to 512 bytes when overlayfs sits on a file system without
  STATX_DIOALIGN (Sashiko).
- Test overlayfs on a 4K-sector device.

v1: https://lore.kernel.org/linux-nvme/20261218093959.48196-1-soumyadipsaha1990@gmail.com/

 drivers/nvme/target/io-cmd-file.c | 44 ++++++++++++++++++++++++++-----
 1 file changed, 38 insertions(+), 6 deletions(-)

diff --git a/drivers/nvme/target/io-cmd-file.c b/drivers/nvme/target/io-cmd-file.c
index f3bec4073e1..b853cba70f2 100644
--- a/drivers/nvme/target/io-cmd-file.c
+++ b/drivers/nvme/target/io-cmd-file.c
@@ -30,6 +30,43 @@ void nvmet_file_ns_disable(struct nvmet_ns *ns)
 	}
 }
 
+/*
+ * Stacking file systems such as overlayfs leave i_blkbits of their own inode
+ * at zero.  Look through them at the inode hosting the data, and if that does
+ * not report a usable block size either, fall back to the direct I/O
+ * alignment of the backing file like loop does.
+ */
+static u8 nvmet_file_blksize_shift(struct file *file)
+{
+	struct inode *inode = file_inode(file);
+	struct block_device *sb_bdev;
+	unsigned int size = SECTOR_SIZE;
+	struct kstat st;
+
+	if (inode->i_blkbits < SECTOR_SHIFT) {
+		struct inode *real_inode = d_real_data_inode(file->f_path.dentry);
+
+		if (!IS_ERR(real_inode))
+			inode = real_inode;
+	}
+
+	/*
+	 * i_blkbits can be greater than the universally accepted upper bound,
+	 * so make sure we export a sane namespace lba_shift.
+	 */
+	if (inode->i_blkbits >= SECTOR_SHIFT)
+		return min_t(u8, inode->i_blkbits, 12);
+
+	sb_bdev = inode->i_sb->s_bdev;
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
@@ -53,12 +90,7 @@ int nvmet_file_ns_enable(struct nvmet_ns *ns)
 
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

base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
-- 
2.53.0


