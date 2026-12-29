Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99DB606A683
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 11:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KbOL+Y90;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ZPgQeKlG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZWqDwl/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0CDfnaNVXnuNlUs0yv1+og/MrOaL+4crTaU8wEKLSk4=; b=KbOL+Y9095NQOq
	N68Pxl/6dSaATXz4UuTuE52ZZW7yb+39dlMO2/A06PXfNgSKbHzulSrEgsl57PITLVPrxrfKcRoFp
	JaR8XeZRvbJ5BO+DKrnL6qc+yTGkXmXkEsnwbethO9v7aGiYk4vCcBQVRgMTn20XlgiSaCAP8jEtA
	Yi4SZIAmnU0/luU5Yj2kACHSqPXswzcr/4DWoI8IouidnDszxLa1wd/OociudpVOWiXUHxG1irUF2
	NuXZp4f9T4DyiggCy7CNZ8O9Guzk6wChV9J/aYHe6ZGH8RT4nL0HYFn1ti8OZBi8DMVGb27VnEyT9
	qF63uMonLmY2rUn+6ecA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVcL-00000003rxb-1qSu;
	Tue, 29 Dec 2026 11:43:49 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVcJ-00000003rvA-40wU
	for linux-nvme@bombadil.infradead.org;
	Tue, 29 Dec 2026 11:43:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=0CDfnaNVXnuNlUs0yv1+og/MrOaL+4crTaU8wEKLSk4=; b=ZPgQeKlGNVCs5BiQCg64Q7wf3Q
	mEPAS3WVUGL9e6qsGd8xIxUH2VC2y3cR8iKI0oTVyvDideqF7EOTFA+u7yAU1tA26XQrgLUqhkeHO
	LtNOQi0/MraO2XcP7S05rLAHOVQioShTNtktbavlJ1DfJa6rhly0Xjib5n3iyybHW1ZTq1wSleWrq
	L53kLFqbWvTFaXZWdRIMA7EOtSz+RG+qxcfCWidX/aW1TBCE3G+r4RT5TSq3R2nbhwYeCYnQAB3M6
	rW49+MxHptCrxNbF9FkkjosQMWEBqFQbgaSeSBcTKq+Ksda9bVBD4ijeuq/ZXnRVHPHASmA5EgtgS
	FKx/nJOQ==;
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVcG-0000000FZcG-3GUf
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 11:43:46 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8f23e273f34so2752200b3a.1
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 03:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544623; x=1799149423; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0CDfnaNVXnuNlUs0yv1+og/MrOaL+4crTaU8wEKLSk4=;
        b=qZWqDwl/kVv2XWnX0OjAG8dAHUbMAHQk8FfyxIuc2y2VAJOcEho9uF9VR++h9EnzZt
         xl4TuPPKi6cFK8xUWeW0tM6zTdsDV7fim2EE/oaKIBsc9ztr3CBKbROD7arB0MSH/ZEr
         6PGUmmKUB5y+1OMR7fUNqqauY4jn5e33IUemo4H2l8/DCEKLgJV3xJBcRW5HBI2u/HbS
         WwK+OOtdw9NH+mh7jQnREmK2ZPGLl7ZZq1+KcubGGF9f2hewj+7jkdUHNv4pN6zsGSHI
         gNourVfSdFBXhr5y5O9b+FQ3LGJSgBiv8/mvECSg/lNLYiWjJvrF/kNZ8i+iTeEjB/ti
         yw4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544623; x=1799149423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0CDfnaNVXnuNlUs0yv1+og/MrOaL+4crTaU8wEKLSk4=;
        b=tnb1T/worncIlsjpsBEXW4oU7li+RZos+R3wfBg1ESSl8kskDeWy8+0Ce6n8/TDTDp
         StUNStgtSBiwfD6JsA3MZPzEaFE/tUujwkX+lmUEwA8B/2sT3dCpD5jQTGccSbaFE/6q
         3FRwIt9W2AxgGq3jhHWZlUy0r+p8r6rPqtuwukggTaSQ7w00CiUTwujt7hQGpbS0dB0B
         uWk+Bodxz8ZLTG/ehcpHgXS5EjrckNZ6o+AD7U/skekRVHI6q09CTkXLb9zbkVyI2ciV
         bEglw48WoBU6X52reOAwoSNqb4amPDhFx3kCoxBpsV6LLL8LbtSAHzB45qEFPeY97iUh
         hwTg==
X-Forwarded-Encrypted: i=1; AL+hErHuhGN0VpZRM6+ivZT5xA+LXy0NY8f64/Z3/3p7pFWbDWLf6vvb63F1KSPuIbBpPcEgaYyV7IOc7Zcc@lists.infradead.org
X-Gm-Message-State: AB4q+uFrEZYlMcO/K7dsWQFa1UINk5T3JLIw5qS9oZCkrRYmQu2TL5QW
	zF3MkPf47hzZD9JauewmbDAE7XR5/5lLWH2ggLRzPGJhItMnAuTKGUKf
X-Gm-Gg: AZFdTZfozNozw1rvjdF98EojhJDwZkFfAUpxv9/udaeDBcjKKzC+S1kYeG+0t8859Up
	nZZJzMspzpMUOkFYGYFf+8vtyQn8j1EKYpNejTkU6wNGKHdCrB9UCpHyAcD28amFvO4IxFH1nfP
	5EM4qOTrjPKBgCy5Lcq+PYxFp8sJnbsQjgaFZRi2lMY15imzs/1hKP6j+4bP+7bYBaE9XOdfWDT
	7d2hFo7cssg4xHFeGkuKlYQZ7AjLnpLWr464jN57lFMDtLv0WA3GIEk1eOTew7gnnUyFS9kXR3m
	/3wCBsXhhMv1taR7x4qJGp7SLM78+rdnArTMZfqZsz7Hbe8Ysf6pcHlFuDCWvRA03WqCDbT0srf
	xgggGZR70n/RGeGAkl5Atw7P9wMVQ+d/pH9tupO9tS+rJWKcyV/YHZ1XWM/4v4QF/oCEwmegC54
	j5r+ZajqV0w+4vYLUU6G/C9zjxV+fzf0P5RgMOvzQytdAp/2VTv/fXJ2qz1gdgWho36CKdNhvj7
	fIIcBF20c2TAqe7dqU9ZcYGW5zLFlziokJpupat7mi737zapgJ78BfzQc8Ps8rIax4i8UuPFG2l
	v3dgsdIgsmqMEK+lo2x7VPtYkNAl547tbZEhX3jSj/P9eiQEo+7t0WPpckQ8RQVTM3HmA1h6ZbQ
	=
X-Received: by 2002:a05:6a00:234b:b0:8e3:671d:c37b with SMTP id d2e1a72fcca58-8f274d8938dmr17119956b3a.34.1798544622457;
        Tue, 29 Dec 2026 03:43:42 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3casm22386063b3a.16.2026.12.29.03.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:43:42 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 1/2] block: split capacity change notification from set_capacity_and_notify()
Date: Tue, 29 Dec 2026 19:43:30 +0800
Message-ID: <20261229114331.694765-2-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261229114331.694765-1-zong.carry@gmail.com>
References: <20261229114331.694765-1-zong.carry@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_114345_025326_13739C8D 
X-CRM114-Status: GOOD (  19.15  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

set_capacity_and_notify() updates the gendisk capacity and then emits a
RESIZE=1 uevent via kobject_uevent_env(), which acquires
uevent_sock_mutex.  Drivers that must update the disk capacity while
the request queue is frozen (for example NVMe namespace revalidation,
which sets capacity to zero under blk_mq_freeze_queue() to block I/O on
unsupported metadata formats) cannot emit uevents before unfreezing
without creating a lock ordering inversion with fs_reclaim ->
q_usage_counter.

Split the logging and uevent notification out of
set_capacity_and_notify() into a new exported helper,
disk_notify_capacity_change(), so callers can update the capacity with
set_capacity() while the queue is frozen and emit the resize
notification after blk_mq_unfreeze_queue().
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 block/genhd.c          | 39 +++++++++++++++++++++++++++++----------
 include/linux/blkdev.h |  2 ++
 2 files changed, 31 insertions(+), 10 deletions(-)

diff --git a/block/genhd.c b/block/genhd.c
index 251a5b07baff..f703c9d646de 100644
--- a/block/genhd.c
+++ b/block/genhd.c
@@ -69,39 +69,58 @@ void set_capacity(struct gendisk *disk, sector_t sectors)
 }
 EXPORT_SYMBOL(set_capacity);
 
-/*
- * Set disk capacity and notify if the size is not currently zero and will not
- * be set to zero.  Returns true if a uevent was sent, otherwise false.
+/**
+ * disk_notify_capacity_change - log and announce a disk capacity change
+ * @disk: disk whose capacity was changed with set_capacity()
+ * @old_capacity: capacity before the change, in 512-byte sectors
+ * @new_capacity: capacity after the change, in 512-byte sectors
+ *
+ * Send a RESIZE=1 uevent unless the capacity changed from or to zero.  This
+ * may sleep and allocate memory with GFP_KERNEL, so it must not be called
+ * while the queue of @disk is frozen.
+ *
+ * Return: true if a uevent was sent, otherwise false.
  */
-bool set_capacity_and_notify(struct gendisk *disk, sector_t size)
+bool disk_notify_capacity_change(struct gendisk *disk, sector_t old_capacity,
+				 sector_t new_capacity)
 {
-	sector_t capacity = get_capacity(disk);
 	char *envp[] = { "RESIZE=1", NULL };
 
-	set_capacity(disk, size);
-
 	/*
 	 * Only print a message and send a uevent if the gendisk is user visible
 	 * and alive.  This avoids spamming the log and udev when setting the
 	 * initial capacity during probing.
 	 */
-	if (size == capacity ||
+	if (new_capacity == old_capacity ||
 	    !disk_live(disk) ||
 	    (disk->flags & GENHD_FL_HIDDEN))
 		return false;
 
 	pr_info_ratelimited("%s: detected capacity change from %lld to %lld\n",
-		disk->disk_name, capacity, size);
+		disk->disk_name, old_capacity, new_capacity);
 
 	/*
 	 * Historically we did not send a uevent for changes to/from an empty
 	 * device.
 	 */
-	if (!capacity || !size)
+	if (!old_capacity || !new_capacity)
 		return false;
 	kobject_uevent_env(&disk_to_dev(disk)->kobj, KOBJ_CHANGE, envp);
 	return true;
 }
+EXPORT_SYMBOL_GPL(disk_notify_capacity_change);
+
+/*
+ * Set disk capacity and notify if the size is not currently zero and will not
+ * be set to zero.  Returns true if a uevent was sent, otherwise false.
+ */
+bool set_capacity_and_notify(struct gendisk *disk, sector_t size)
+{
+	sector_t capacity = get_capacity(disk);
+
+	set_capacity(disk, size);
+	return disk_notify_capacity_change(disk, capacity, size);
+}
 EXPORT_SYMBOL_GPL(set_capacity_and_notify);
 
 static void part_stat_read_all(struct block_device *part,
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 888da05da931..0e2104c7f1d8 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -845,6 +845,8 @@ static inline bool bdev_read_only(struct block_device *bdev)
  */
 #define	BLK_DEV_MAX_SECTORS	(LLONG_MAX >> SECTOR_SHIFT)
 
+bool disk_notify_capacity_change(struct gendisk *disk, sector_t old_capacity,
+				 sector_t new_capacity);
 bool set_capacity_and_notify(struct gendisk *disk, sector_t size);
 void disk_force_media_change(struct gendisk *disk);
 void bdev_mark_dead(struct block_device *bdev, bool surprise);

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.49.0


