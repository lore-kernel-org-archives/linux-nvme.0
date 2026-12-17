Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 639A3606A323
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 16:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aItGr9Tr;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=F1ZdCxio
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gdAUJsmHn4Z3qMX6Qvo4Dl9QSvjcuBo11bokFDOxY0s=; b=aItGr9TrYR5fARzEnu1WQvX0x3
	0ClV6avFDKGMBfyAqtDYeyDKDyzWAc92+233jovnrsl7sC7kWoNwF6e+xvEK2EsnvVRFzM79bB/T3
	WJNfEBWJcg1jC5oeTdoAf68msDRLWxk8dWpL++N3gHqCuauRfLzTfeY7/jiBQLncy4EDYcp4GDEh8
	aUc2v1z4myMhEVtMoumgSu9M2Lb9A4mSjKuGH0TR1hCDmV8Qb7pFOPTnrlMarsXKkmbQ4zmSau0WW
	u5nIVWQsYtG9+HBPOw1VRDu/AOyKa83aoCGPSAZhOAr8slF2bGo60TdRjndfyOACZrbveoliXHV5B
	BUjxYW8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEHS-0000000HM4A-1XrY;
	Thu, 17 Dec 2026 16:24:34 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEHI-0000000HLwD-2sDF
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 16:24:31 +0000
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG1cb9513214
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:24:24 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=gdAUJsmHn4Z3qMX6Qvo4Dl9QSvjcuBo11bokF
	DOxY0s=; b=F1ZdCxio0MNkYfJHqjOM+tZRdXMu5EjXTfnawD7wvmGpAVKmvwDg0
	0Y6/dJEXZfo4uKF5kUSSpchL/MX6dwurCv29brnmjFHN/wMNw2EkjCCXxPxzkunA
	n1i6YDJN/0Rsp+IIUGrZ2z1gA7Iz3UWL7pr6mBDlPOTW7Qgny3ocUo7BRhkwfLZR
	dIwhEdSTuFCLv/XyBMnCM1QZo5E9rhQPyViEd9RITZC4De3PIutD2WTivdi3A0R1
	SuBTDhdYQNN9dvbRuntvTPW9LgKq7wXnHml4/RHiUn/7h6Mdctu1k5XXmCL7M40P
	h2EFYarm+adRET3ktYo/UoSr437bs3rPQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm57uv8rj-11
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:24:24 -0800 (PST)
Received: from twshared20028.01.snb2.facebook.com (2620:10d:c0a9:76::7fd) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:24:18 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id EC7ED30D72FDE; Thu, 17 Dec 2026 08:24:15 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>
Subject: [PATCH v2 06/11] block: remove blk_rq_count_integrity_sg
Date: Thu, 17 Dec 2026 08:24:08 -0800
Message-ID: <20261217162413.3308252-7-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261217162413.3308252-1-kbusch@meta.com>
References: <20261217162413.3308252-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX7uwP2lbpbq1B
 j4M1lHXbsD/POSm4dbkOzjtsaAuEORU81dg+voVpW9zKpfVppgHOuXXmTfS1TsBT/jdR0+6RkWk
 VKuv7I8mnfFyD1LBLhYSKS2hcwWljOU=
X-Proofpoint-GUID: WJOOc85I9145Kfc2w6p68yBFGWJMlrz4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX5QpqrqdU/Zop
 ELj1bwOlGILI4g3twp4iB3HU/OD+e9KODqXxZvagUCkC64tuc9WfBO7DrsoXUL3N2rBtTsNvC1W
 YIrkV+bwED4UKGwRW5eBZcVWjquUe1bt73mUzIF4KV/5Je2WvBFYKOj57vbq5o+TcyRnOGQGkKA
 glYlSdx14nJGFF4CI9MnQDOKlY10HPXHYtu08gxBN9BNztSu1bpwGqWweMINPvLb/L+GEb5o1VA
 q1n2o4JnRDnAdhp4N+4/RTZeyKY6uVlqf4mmcC6TqxaqW5rtU+ECnLp4Ppis0BM76EluPyxXGXO
 a6WPWLqMxtyiVvvUj9dWap6j4R8EobUzrFv+a2rx9NsqkNf1LxKCab3L4eaERWvikzU7qy6HF46
 xfDeWoFlWWi6kIRHR2PC0n87zKm8izyddWP5QebMD9251iw0P5LbqNQyBJKzdKpVkPPhS5FgaNO
 9EkCKARZ6a/Zyghxz8Q==
X-Authority-Analysis: v=2.4 cv=Zox4uN7G c=1 sm=1 tr=0 ts=6b240cb8 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=_1IyUuN4QrATX339ibzo:22 a=VwQbUJbxAAAA:8 a=zn4cjzGYGG7Kmsf-NAEA:9
X-Proofpoint-ORIG-GUID: WJOOc85I9145Kfc2w6p68yBFGWJMlrz4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_082424_881471_76144BB7 
X-CRM114-Status: GOOD (  15.34  )
X-Spam-Score: -2.8 (--)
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

Passthrough and cloned requests are the only remaining users. Count
their segments with the same per-bio walk bio splitting uses so there is
a single definition of an integrity segment.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/bio-integrity.c         |  6 +++++
 block/blk-integrity.c         | 42 +----------------------------------
 block/blk-mq-dma.c            |  3 +--
 block/blk-mq.c                |  7 ++++--
 block/blk.h                   |  6 +++++
 include/linux/blk-integrity.h |  6 -----
 6 files changed, 19 insertions(+), 51 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index a4c7646cda9f1..0aeece747f207 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -411,6 +411,12 @@ static unsigned int bip_count_segs(struct request_qu=
eue *q,
 	return segs;
 }
=20
+/* Count the integrity segments of @bio against the limits of @q */
+unsigned int bio_integrity_nr_segs(struct request_queue *q, struct bio *=
bio)
+{
+	return bip_count_segs(q, bio_integrity(bio), UINT_MAX, UINT_MAX, NULL);
+}
+
 /*
  * Largest data length of @bio, up to @max_bytes, whose integrity payloa=
d fits
  * in the queue's integrity segment limit.
diff --git a/block/blk-integrity.c b/block/blk-integrity.c
index 1ccaaa9b45796..6e85f54ce4890 100644
--- a/block/blk-integrity.c
+++ b/block/blk-integrity.c
@@ -17,46 +17,6 @@
=20
 #include "blk.h"
=20
-/**
- * blk_rq_count_integrity_sg - Count number of integrity scatterlist ele=
ments
- * @q:		request queue
- * @bio:	bio with integrity metadata attached
- *
- * Description: Returns the number of elements required in a
- * scatterlist corresponding to the integrity metadata in a bio.
- */
-int blk_rq_count_integrity_sg(struct request_queue *q, struct bio *bio)
-{
-	struct bio_vec iv, ivprv =3D { NULL };
-	unsigned int segments =3D 0;
-	unsigned int seg_size =3D 0;
-	struct bvec_iter iter;
-	int prev =3D 0;
-
-	for (; bio && bio_integrity(bio); bio =3D bio->bi_next) {
-		bip_for_each_vec(iv, bio->bi_integrity, iter) {
-			if (prev) {
-				if (!biovec_phys_mergeable(q, &ivprv, &iv))
-					goto new_segment;
-				if (seg_size + iv.bv_len >
-				    queue_max_segment_size(q))
-					goto new_segment;
-
-				seg_size +=3D iv.bv_len;
-			} else {
-new_segment:
-				segments++;
-				seg_size =3D iv.bv_len;
-			}
-
-			prev =3D 1;
-			ivprv =3D iv;
-		}
-	}
-
-	return segments;
-}
-
 int blk_get_meta_cap(struct block_device *bdev, unsigned int cmd,
 		     struct logical_block_metadata_cap __user *argp)
 {
@@ -133,7 +93,7 @@ int blk_rq_integrity_map_user(struct request *rq, void=
 __user *ubuf,
 	if (ret)
 		return ret;
=20
-	rq->nr_integrity_segments =3D blk_rq_count_integrity_sg(rq->q, rq->bio)=
;
+	rq->nr_integrity_segments =3D bio_integrity_nr_segs(rq->q, rq->bio);
 	rq->cmd_flags |=3D REQ_INTEGRITY;
 	return 0;
 }
diff --git a/block/blk-mq-dma.c b/block/blk-mq-dma.c
index 5f17d8c2058c9..d14ef449396ff 100644
--- a/block/blk-mq-dma.c
+++ b/block/blk-mq-dma.c
@@ -401,8 +401,7 @@ EXPORT_SYMBOL_GPL(blk_rq_integrity_dma_map_iter_next)=
;
  *
  * Description: Map the integrity vectors in request into a
  * scatterlist.  The scatterlist must be big enough to hold all
- * elements.  I.e. sized using blk_rq_count_integrity_sg() or
- * rq->nr_integrity_segments.
+ * elements.  I.e. sized using rq->nr_integrity_segments.
  */
 int blk_rq_map_integrity_sg(struct request *rq, struct scatterlist *sgli=
st)
 {
diff --git a/block/blk-mq.c b/block/blk-mq.c
index 3060eb093a6cb..bd883bbc0a5ff 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -3356,9 +3356,12 @@ blk_status_t blk_insert_cloned_request(struct requ=
est *rq)
 	 */
 	if (blk_integrity_rq(rq) && rq->bio) {
 		unsigned short max_int_segs =3D queue_max_integrity_segments(q);
+		struct bio *bio;
=20
-		rq->nr_integrity_segments =3D
-			blk_rq_count_integrity_sg(rq->q, rq->bio);
+		rq->nr_integrity_segments =3D 0;
+		__rq_for_each_bio(bio, rq)
+			rq->nr_integrity_segments +=3D
+				bio_integrity_nr_segs(rq->q, bio);
 		if (rq->nr_integrity_segments > max_int_segs) {
 			printk(KERN_ERR "%s: over max integrity segments limit. (%u > %u)\n",
 				__func__, rq->nr_integrity_segments,
diff --git a/block/blk.h b/block/blk.h
index f6eb1d636dd52..f8abee79c2cc7 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -258,6 +258,7 @@ static inline unsigned int bio_integrity_max_split_by=
tes(struct bio *bio,
 		return UINT_MAX;
 	return __bio_integrity_max_split_bytes(bio, max_bytes);
 }
+unsigned int bio_integrity_nr_segs(struct request_queue *q, struct bio *=
bio);
=20
 /*
  * Integrity payloads can either be owned by the submitter, in which cas=
e
@@ -340,6 +341,11 @@ static inline unsigned int bio_integrity_max_split_b=
ytes(struct bio *bio,
 {
 	return UINT_MAX;
 }
+static inline unsigned int bio_integrity_nr_segs(struct request_queue *q=
,
+		struct bio *bio)
+{
+	return 0;
+}
 #endif /* CONFIG_BLK_DEV_INTEGRITY */
=20
 unsigned long blk_rq_timeout(unsigned long timeout);
diff --git a/include/linux/blk-integrity.h b/include/linux/blk-integrity.=
h
index b1b530613c342..5f1c36915ff85 100644
--- a/include/linux/blk-integrity.h
+++ b/include/linux/blk-integrity.h
@@ -29,7 +29,6 @@ static inline bool queue_limits_stack_integrity_bdev(st=
ruct queue_limits *t,
 #ifdef CONFIG_BLK_DEV_INTEGRITY
 int blk_rq_map_integrity_sg(struct request *, struct scatterlist *);
=20
-int blk_rq_count_integrity_sg(struct request_queue *, struct bio *);
 int blk_rq_integrity_map_user(struct request *rq, void __user *ubuf,
 			      ssize_t bytes);
 int blk_get_meta_cap(struct block_device *bdev, unsigned int cmd,
@@ -107,11 +106,6 @@ static inline int blk_get_meta_cap(struct block_devi=
ce *bdev, unsigned int cmd,
 {
 	return -ENOIOCTLCMD;
 }
-static inline int blk_rq_count_integrity_sg(struct request_queue *q,
-					    struct bio *b)
-{
-	return 0;
-}
 static inline int blk_rq_map_integrity_sg(struct request *q,
 					  struct scatterlist *s)
 {
--=20
2.52.1



