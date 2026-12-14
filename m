Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60614606A327
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 17:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HNxYVe+1;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=eWJDQH6c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i3bnMJEaN4UfI6ZzoB9SRDCCsNaDa+VZUzHUrCQPhRk=; b=HNxYVe+1X6Q5v4P9W/M9tHC7Nv
	gGhWvwLEbfZZA/14JwAtKlRBklNxXVBWfPCuQXdA1SNO6tupVt7+pH/b1CcfcerLHaASDIwFfCZci
	WjeTugH41ZTD15el+h/YpwOSLmKJ7R9q0GrlHdG3VAmNn3prItXd60auAo1X/9ThNs1dXsanlo7Fu
	+fbWBKag4HenxBrBC1JtjxiwNjqKiBIo8tegZ2eEaZs3wtckbzsCfsWR8m6jbSdnwVmy3jH1l6SH1
	OZnw+9JVFgJdIbEnaFJEMWLcV5uMLXB5k/bPpcFO8PAwL/r83ImpEGJDwpQ8o9CjCoYaMjQeVXT6R
	wlNtw/lA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdADb-00000008QV3-2vEf;
	Mon, 14 Dec 2026 17:52:11 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdADZ-00000008QTQ-0KpZ
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 17:52:10 +0000
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAmXN3142022
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 09:52:07 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=i3bnMJEaN4UfI6ZzoB9SRDCCsNaDa+VZUzHUr
	CQPhRk=; b=eWJDQH6cn8jxzlYSz5gPrzeyGad+00Qy/HMu9gVUWrF8ELYT3FMf9
	PtUJ++lO2irMd+mNaMzafWM1+KIR59ZtYq1oxx/y5xRocEVXjwPO29zrrNEYektE
	pOJUpwYE4sp9RoOQ2JehT7NYKQ4ClXXsOMweWIvrUx/W9oZRk6+m+woKcXCTc+Hd
	gLfdqx+aUfxFIMc1U1WpCLsIw1mXONxbudcIiih1FkbDNSA8zUZU/v3//d/Nl388
	mIv0Pe41kMK4NEIuaIrJtiegP+sBeMw8Vek2O9WYk4CwhxivTrdwceNEUeSqD/rH
	AAovx/6flLGCtHoHA5FWP+t/JZdwnBWBg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jhqsnybr1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 09:52:07 -0800 (PST)
Received: from twshared26732.04.snb2.facebook.com (2620:10d:c085:108::4) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 17:52:06 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 0A79A30AC4408; Mon, 14 Dec 2026 09:52:03 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>
Subject: [PATCH 06/11] block: remove blk_rq_count_integrity_sg
Date: Mon, 14 Dec 2026 09:51:47 -0800
Message-ID: <20261214175152.2978421-7-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261214175152.2978421-1-kbusch@meta.com>
References: <20261214175152.2978421-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfXyKjk7nLLNjKh
 tshVscwVrCyY/Gj7yFnHXIx7GXu8tgLv655ifPMS06JKnM5D92x4r1Vud+UaXzAF6CcBFx0XLlF
 lSnpVWqMg6xKUsPtZtAk86WEFNNyPQI=
X-Proofpoint-GUID: XUfMT8bqO-tGDRCMwfoFqqtmO_86gP6R
X-Proofpoint-ORIG-GUID: XUfMT8bqO-tGDRCMwfoFqqtmO_86gP6R
X-Authority-Analysis: v=2.4 cv=aen0Dhot c=1 sm=1 tr=0 ts=6b202cc7 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=kkcUborcUVj0H7zxAXTl:22 a=VwQbUJbxAAAA:8 a=zn4cjzGYGG7Kmsf-NAEA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX5g/gQ6anc6gd
 W3pqhjL+9BvdhPSoMmuMX1IDW5LFFPv+81c3gA9ZGQpXsDLf9D6wVdDbpn5p/fzKY/IO1LXTcI7
 YJHRFrB51D92axj6sAVpTKoT2FHemFJzXT23cBzy1MP5LTKu3ZeLMPZfUxz9jupxEyWcM2uSYxv
 agg6SMCS0HL+z34Ob8DYu9iCWPnE9rQ9eWU1kWrn7/6sg55oL35a+yUyu/3bhDYPV300x8nbBXu
 9maq0kjPnS84vsYnQ0sJUETbZsa8rASnN6KwkAPrIblrg7idOl94JaBrSpjAoFZZXgbNJO/upZJ
 7TB9Zzea7rCR9kUQXTnQsJfSgmi/8Qh4wYwYPz5tnIWXZASdPqhczgsja0DqTqfY9eZKXs0+w4C
 KyoSoaiWv8kcuILMZP2sorar6vuwKLVdxmX/E9xc9g+xXqP3wAO1Blvr4NZcKbTiEK8/Bhs6xJa
 3IaV2dLyWcKd14eykZg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_095209_239665_146FF8B7 
X-CRM114-Status: GOOD (  15.77  )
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
index fc6f3671092ba..704ed759bc1fb 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -402,6 +402,12 @@ static unsigned int bip_count_segs(struct request_qu=
eue *q,
 	return segs;
 }
=20
+/* Count the integrity segments of @bio against the limits of @q */
+unsigned int bio_integrity_nr_segs(struct request_queue *q, struct bio *=
bio)
+{
+	return bip_count_segs(q, bio_integrity(bio), UINT_MAX, NULL);
+}
+
 /*
  * Largest data length of @bio whose integrity payload fits in the queue=
's
  * integrity segment limit.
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
index db935689614e5..20da3f3a5a334 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -256,6 +256,7 @@ static inline unsigned int bio_integrity_max_split_by=
tes(struct bio *bio)
 		return UINT_MAX;
 	return __bio_integrity_max_split_bytes(bio);
 }
+unsigned int bio_integrity_nr_segs(struct request_queue *q, struct bio *=
bio);
=20
 /*
  * Integrity payloads can either be owned by the submitter, in which cas=
e
@@ -337,6 +338,11 @@ static inline unsigned int bio_integrity_max_split_b=
ytes(struct bio *bio)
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



