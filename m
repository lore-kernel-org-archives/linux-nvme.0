Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810FD606A323
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 16:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=17S482Df;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ggKNLyEm;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=e9ypbsaX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TV1AafyIjd3uVoBCcCtNlE3HRiqfY5H5b9zezRCnP8w=; b=17S482DfUsfHiRGO6w5u2VEv5W
	fe4a4Ac0pFZBMLX1Q7ISVGXpROex4bcCUo/gvLeu6JySdrKvlnAVs5nkSvWkhnF6uSyZq3yOUwScR
	GPUpAb6xVmvZUfZF0LDe6aq8OPqQLNdP9pqQTkbTj9OYf9/v0Dtivvrx85oZ/Ny8TKEZ4bh9dZYUo
	v7J6dMGdOhpXLHiIq6Tbkf5SYAQeLV/48/FNDEcMjrfK55yOpKskJlCJhIaKDpDcZ0UyO7yppuGqB
	kHB2abQ/N3UHYd6xNUtwnJezAOTrttMIuWfxyCYkTMS1MbjbhwMB11e+qGQC3ePXlJI3ZlEHlf5ii
	sNVlFOZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEHa-0000000HMBp-0SNx;
	Thu, 17 Dec 2026 16:24:42 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEHT-0000000HM4Y-0i7k
	for linux-nvme@bombadil.infradead.org;
	Thu, 17 Dec 2026 16:24:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=TV1AafyIjd3uVoBCcCtNlE3HRiqfY5H5b9zezRCnP8w=; b=ggKNLyEmwewionsteP4/xY46QV
	jr0rWz9YsiscRKv6uNv4uDqtaMBvHeM4Lbyh7dJTbgO89WnIDZaAzQTCKvA9UG4f83Zi1yb3tSQK+
	JKlkYrZ3xuZg/Hn7Rrfz3zOkhwQKfq9puZBNlxrd9opGVtT4uoJNqMw6Tu33YvoW4YBEUraqxm9Wx
	7bM1ztOE7i6DQxfrZtz4UPLClHlTZcegxvuT7SsTiR2yiqzyE58P0Sn7cDg6aLCw8tM0G/LVeSXCH
	PywBJ8CQ3un3sIlydqmTTaJ5EnZ4DRQCyADzNiw1+/wetpfyfBE67EBvxbcQJiVtSkT9xbJ+YBU20
	S18J+GWg==;
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEHP-00000007mB7-0HdH
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 16:24:34 +0000
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG1cbE513214
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:24:27 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=TV1AafyIjd3uVoBCcCtNlE3HRiqfY5H5b9zez
	RCnP8w=; b=e9ypbsaXgLtFNl6K/zsexFqSA3LFbkWtVsGFcct9yI1XoOyl0ErPu
	hc0fC1lq1YilavbQDaA7BojouwuPzXiMC8f/v6B1VDV8bgdLxlmf5bQpAZ3r9ntI
	vI2Uvwdc7hcNLMHoKBmpQecm7qyNVB/TRj1eeGkfVG6nUi3KpqA1bWsYzVGL3gUL
	EMqKQg9ZvrdUvNvQZthAhaMFIX62k9iDCb5UjHUryibauUE3GwricrNbPvJgrkHU
	gCjd7h4oE+Zm9+o65ZRs+HNOfX2Rl0rbsANK7UT25clOpdxE/dA4QOB+o+MrWOY3
	ximf8OLli4c8P9SiQUzqfeXW0NhEvdhFw==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm57uv8rj-16
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:24:27 -0800 (PST)
Received: from twshared11016.03.snb2.facebook.com (2620:10d:c0a9:76::dac1) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:24:18 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 163D030D72FE4; Thu, 17 Dec 2026 08:24:16 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>
Subject: [PATCH v2 09/11] block: cap direct I/O bios to the mappable integrity size
Date: Thu, 17 Dec 2026 08:24:11 -0800
Message-ID: <20261217162413.3308252-10-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261217162413.3308252-1-kbusch@meta.com>
References: <20261217162413.3308252-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX78ssodttAY2M
 nu06XNeHLtEaNZLSrU4T4Ou0IN5GRAu0LLiigT34g0NTnkpz+jBMFOeOrc8LOK7XxlizvAWWstU
 LnfTcF9xy+4s/31ILj6+YpvPCUZFbRw=
X-Proofpoint-GUID: kJrI9PBq-zpIp-WXk2UncUOGPMTv4rwY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX/I/4pKgtcRj5
 XcO3C/gHAR+PZtGbB+DMv1jyKRVzHbrMADPF56gCPLCqiI+K37EVLL6oLyLqflj5pz5pYJtwIjt
 LIuP972bD7V+k2WkDz7I+OQ/FeFOQmvluXEgSkF7BLxeie5TajVqklIdQj5tf9j6U5yZpcw48Wd
 Gjf7sLhFDG7IzbadyCbReiKuqxKrpY0jzAq/XfzuFfmiWB77camS9lxe+RIg8UGybM9j2aIVaQI
 eQ1NUfRsh03lbjDlA22kR2K1NBjgN6kXa3Jg7VAvLm5UNmkk2G+7eGXjTyPcb7+ocCdGGRX7tnY
 k2qsqvLum4BgCDKByrKMi4P94ngGDxmdaFyYLRvUUBDxaSlTmcL0u588BAoLb2KkaOmaB9jZ6K8
 2C979biJpdHOSKz0NRgg8vsbnStan3KPWCqhjzQd5lWZRKCps3pcmJyAVMj3ep7sADf1S5eDSEp
 q/tymG1uGUEeP9CF5gQ==
X-Authority-Analysis: v=2.4 cv=Zox4uN7G c=1 sm=1 tr=0 ts=6b240cbb cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=_1IyUuN4QrATX339ibzo:22 a=VwQbUJbxAAAA:8 a=C4aaxh9kWjqH9WjTrtEA:9
X-Proofpoint-ORIG-GUID: kJrI9PBq-zpIp-WXk2UncUOGPMTv4rwY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_162431_528794_2C38F538 
X-CRM114-Status: GOOD (  17.82  )
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Keith Busch <kbusch@kernel.org>

bio_integrity_map_user() can map at most BIO_MAX_VECS pages of user
integrity, which a large direct I/O can exceed with registered buffers
or multi-page bvecs. Limit each bio to the data whose integrity fits.

A capped bvec or dma-buf bio no longer consumes the whole iterator, and
bio_iov_vecs_to_alloc() returns 0 for those, so end the submission loop
on an empty iterator instead.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/bio-integrity.c         | 20 ++++++++++++++++++++
 block/fops.c                  | 19 +++++++++++++++++--
 include/linux/bio-integrity.h |  8 ++++++++
 3 files changed, 45 insertions(+), 2 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index 9ad5785aa02a4..25f9db9f884d4 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -565,6 +565,26 @@ static void bio_uio_meta_to_bip(struct bio *bio, str=
uct uio_meta *meta)
 	bip->app_tag =3D meta->app_tag;
 }
=20
+/*
+ * Largest data length whose metadata fits in what bio_integrity_map_use=
r()
+ * can map from the current position of @meta.
+ */
+unsigned int bio_integrity_max_map_bytes(struct block_device *bdev,
+		struct uio_meta *meta)
+{
+	struct blk_integrity *bi =3D blk_get_integrity(bdev->bd_disk);
+	unsigned int ms =3D bi ? READ_ONCE(bi->metadata_size) : 0;
+	size_t bytes;
+
+	if (!ms || !iter_is_ubuf(&meta->iter))
+		return BIO_MAX_SIZE;
+
+	bytes =3D min_t(size_t, BIO_MAX_VECS * PAGE_SIZE -
+			offset_in_page(meta->iter.ubuf + meta->iter.iov_offset),
+		      BLK_INTEGRITY_MAX_SIZE);
+	return min_t(u64, (u64)(bytes / ms) << bi->interval_exp, BIO_MAX_SIZE);
+}
+
 int bio_integrity_map_iter(struct bio *bio, struct uio_meta *meta)
 {
 	struct blk_integrity *bi =3D blk_get_integrity(bio->bi_bdev->bd_disk);
diff --git a/block/fops.c b/block/fops.c
index da7a7c54d9fd3..ca0830d2dd138 100644
--- a/block/fops.c
+++ b/block/fops.c
@@ -226,6 +226,8 @@ static ssize_t __blkdev_direct_IO(struct kiocb *iocb,=
 struct iov_iter *iter,
 	blk_start_plug(&plug);
=20
 	for (;;) {
+		size_t shorted =3D 0;
+
 		bio->bi_iter.bi_sector =3D pos >> SECTOR_SHIFT;
 		bio->bi_write_hint =3D file_inode(iocb->ki_filp)->i_write_hint;
 		bio->bi_write_stream =3D iocb->ki_write_stream;
@@ -233,7 +235,20 @@ static ssize_t __blkdev_direct_IO(struct kiocb *iocb=
, struct iov_iter *iter,
 		bio->bi_end_io =3D blkdev_bio_end_io;
 		bio->bi_ioprio =3D iocb->ki_ioprio;
=20
+		/* Cap the bio so its metadata can be mapped */
+		if (iocb->ki_flags & IOCB_HAS_METADATA) {
+			unsigned int align =3D max(bdev_dma_alignment(bdev) + 1,
+				bio_split_alignment(bio, bdev_limits(bdev)));
+			size_t len =3D round_down(bio_integrity_max_map_bytes(
+					bdev, iocb->private), align);
+
+			if (iov_iter_count(iter) > len) {
+				shorted =3D iov_iter_count(iter) - len;
+				iov_iter_truncate(iter, len);
+			}
+		}
 		ret =3D blkdev_iov_iter_get_pages(bio, iter, bdev);
+		iov_iter_reexpand(iter, iov_iter_count(iter) + shorted);
 		if (unlikely(ret)) {
 			bio_endio_status(bio, errno_to_blk_status(ret));
 			break;
@@ -270,11 +285,11 @@ static ssize_t __blkdev_direct_IO(struct kiocb *ioc=
b, struct iov_iter *iter,
 		dio->size +=3D bio->bi_iter.bi_size;
 		pos +=3D bio->bi_iter.bi_size;
=20
-		nr_pages =3D bio_iov_vecs_to_alloc(iter, BIO_MAX_VECS);
-		if (!nr_pages) {
+		if (!iov_iter_count(iter)) {
 			submit_bio(bio);
 			break;
 		}
+		nr_pages =3D bio_iov_vecs_to_alloc(iter, BIO_MAX_VECS);
 		atomic_inc(&dio->ref);
 		submit_bio(bio);
 		bio =3D bio_alloc(bdev, nr_pages, opf, GFP_KERNEL);
diff --git a/include/linux/bio-integrity.h b/include/linux/bio-integrity.=
h
index 9d5b57a36dcfb..3e3c3eef8c07b 100644
--- a/include/linux/bio-integrity.h
+++ b/include/linux/bio-integrity.h
@@ -81,6 +81,8 @@ int bio_integrity_add_page(struct bio *bio, struct page=
 *page, unsigned int len,
 		unsigned int offset);
 int bio_integrity_map_user(struct bio *bio, struct iov_iter *iter);
 int bio_integrity_map_iter(struct bio *bio, struct uio_meta *meta);
+unsigned int bio_integrity_max_map_bytes(struct block_device *bdev,
+		struct uio_meta *meta);
 void bio_integrity_unmap_user(struct bio *bio);
 void bio_integrity_prep(struct bio *bio, unsigned int action);
 void bio_integrity_advance(struct bio *bio, unsigned int bytes_done);
@@ -104,6 +106,12 @@ static inline int bio_integrity_map_iter(struct bio =
*bio, struct uio_meta *meta)
 	return -EINVAL;
 }
=20
+static inline unsigned int bio_integrity_max_map_bytes(
+		struct block_device *bdev, struct uio_meta *meta)
+{
+	return BIO_MAX_SIZE;
+}
+
 static inline void bio_integrity_unmap_user(struct bio *bio)
 {
 }
--=20
2.52.1



