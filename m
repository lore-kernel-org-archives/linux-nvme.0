Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9AD606A329
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 16:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4m9A9VFv;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=CBoAPTFp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1WOH3KgO1rrx2UCwlDzTq4oC4HUCP4WUkDtXnfyVdEg=; b=4m9A9VFv0lybQ5gmYkZeeemmZa
	SySmeiTQZD/pSEKqZCRIBfNAxPg1kaKAOMrBpvW8xUXVyo9PppZuG0waJtYH6gzD2COXmj/EyJGmE
	jCcnxTMsvOIfU/T2+7fAKMeUOtzsLjKj5t5+RS6pGxpiElyR1s63f2fY4G6ibRUyZHno1EXVPAaXZ
	uP382Ohxoqbyhb7fHAiWt1hX2sqwNvqkAX5bDcWGoPWvYNw0d2Ho4JDC5o9mDYz1wCnMX/KsZeEXV
	ZR3/R4OxBFQq6surVvjDNSAvVEWcWMYcEMPm1FnyI+pWDzc/5U/62gdemhvcCZ0TsY1FgQPBQAiOB
	MAzDg8Xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEHR-0000000HM3P-3tvP;
	Thu, 17 Dec 2026 16:24:33 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEHH-0000000HLuS-3dyG
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 16:24:30 +0000
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG1hRE572519
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:24:23 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=1WOH3KgO1rrx2UCwlDzTq4oC4HUCP4WUkDtXn
	fyVdEg=; b=CBoAPTFpxvXhN3P0N7am22oftcrh5PT5D0QJ/SvehGXtEX50YE23U
	w/1IYCLhn0J86wAOhzlTAMOH5GVn/A47CWOVQEO/v/jlsigk4KYs2dK1vTO/m/vr
	Y1rMZi4zSpxrC3YyJVZrpKArLzh5PmkW1lI9D0x0oCbpEH/6dObYkOmaqlrPdnH/
	QB5GSqPj6U5Q6TeTQYVVKPOaoRN/vYXUfcF5MAOLpm6gVFpvf5x1QPlaCEz/Fj8v
	bpqMnOVVhlv0ePtmNS18Qrmg9A5DUopya023YgkkC4UQiQvHyw+ilZmmgZLSVeag
	JwOMJJAk+mQ49/JDdgqddyhaUG0zUCZqQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jme1t1x2n-13
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:24:22 -0800 (PST)
Received: from twshared20028.01.snb2.facebook.com (2620:10d:c0a9:76::dac1) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:24:17 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id DAEDB30D72FDA; Thu, 17 Dec 2026 08:24:15 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>
Subject: [PATCH v2 04/11] block: split bios to the integrity segment limit
Date: Thu, 17 Dec 2026 08:24:06 -0800
Message-ID: <20261217162413.3308252-5-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261217162413.3308252-1-kbusch@meta.com>
References: <20261217162413.3308252-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfXxMp2GEfZtajz
 coWzmzisc6QG81GXkFupj5QD07cINS5jfxtGnDTBhnnUL4FyQfThEU4k8X8d3+kXoqruju3rKBP
 TBcbX9e2o85H5cP3nnnkI263T4E3f2pHI1Yg49c2d/+fNMnX9EuGhjASwjJDC9jIc+yun79p1Dy
 TaXfdg20seQ6nKJ3ceTeqfiOg3wd3Lu8MDS7QVC/RwR+A8NT12eMPLZ7L+Wz4sUQc11MYsDn3mG
 Of7OpVJHIAcP5z0a8OE1RGZqIm0BheFdy6UWdq5Qp5S49xC0glyZPx6cGRjS/7SWZFQbxBFHw1X
 IeOhc7kZGOhqJZArAa5XAzuJwzpQJi1TbkqG9kqJcfL51q5hp0gCDoQy4xosNPblEOjuS7TWusz
 bixXTvmB99XdJJ3rW1wGujq1qBHr7tf0FjZqR/myJCPbchKUZ+A8/1uEey8z/Kyta7QsWq2mTTA
 DqSw74BvpLdD3z5KkcQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX/JmgQgE5+vhs
 sdzPBnfOg5FSULBgqCKfA2AV7tckUwGPsqtSpbyqLYnCSUuAqB/7sHoxuAWoy+NQhZYnuq5OBbg
 EOULEOQGVuiMnZj4iE6J/+sNpV4rP8I=
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b240cb6 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=wpfVPzegXHpEFt3DAXn9:22 a=VwQbUJbxAAAA:8 a=OHCktlW6SGwHDA0uj5sA:9
X-Proofpoint-GUID: pgVxm71uzKpo-bHiB8DA9Foy_8O6Db6M
X-Proofpoint-ORIG-GUID: pgVxm71uzKpo-bHiB8DA9Foy_8O6Db6M
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_082424_034582_58860AF3 
X-CRM114-Status: GOOD (  16.42  )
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

The bio splitting only considers the data payload, so a bio whose
integrity payload spans more than max_integrity_segments produces a
request the driver can't map. Limit the split size to the data covered
by the integrity segments that fit.

If the integrity payload spans multiple vectors, that can exceed
max_integrity_segments, so add this check to the split check criteria
as well.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/bio-integrity.c | 62 +++++++++++++++++++++++++++++++++++++++++++
 block/blk-merge.c     |  5 ++++
 block/blk.h           | 25 +++++++++++++++++
 3 files changed, 92 insertions(+)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index aaea5802ecd5d..f471f030b6e7a 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -365,6 +365,68 @@ static unsigned int bvec_from_pages(struct bio_vec *=
bvec, struct page **pages,
 	return nr_bvecs;
 }
=20
+/*
+ * Count the integrity segments of @bip, stopping once @max_segs is exce=
eded
+ * or @max_len bytes are covered.
+ * @bytes returns the payload length covered by the first @max_segs segm=
ents.
+ */
+static unsigned int bip_count_segs(struct request_queue *q,
+		struct bio_integrity_payload *bip, unsigned int max_segs,
+		unsigned int max_len, unsigned int *bytes)
+{
+	unsigned int segs =3D 0, len =3D 0, max_size;
+	struct bvec_iter iter =3D bip->bip_iter;
+	struct bio_vec seg, next;
+
+	/* build the segments the same way blk_map_iter_next() maps them */
+	while (iter.bi_size && len < max_len) {
+		seg =3D mp_bvec_iter_bvec(bip->bip_vec, iter);
+		max_size =3D get_max_segment_size(&q->limits, bvec_phys(&seg),
+						UINT_MAX);
+		seg.bv_len =3D min(seg.bv_len, max_size);
+		bvec_iter_advance_single(bip->bip_vec, &iter, seg.bv_len);
+
+		while (iter.bi_size && !iter.bi_offset) {
+			next =3D mp_bvec_iter_bvec(bip->bip_vec, iter);
+			if (seg.bv_len + next.bv_len > max_size ||
+			    !biovec_phys_mergeable(q, &seg, &next))
+				break;
+			seg.bv_len +=3D next.bv_len;
+			bvec_iter_advance_single(bip->bip_vec, &iter,
+						 next.bv_len);
+		}
+
+		if (++segs > max_segs)
+			break;
+		len +=3D seg.bv_len;
+	}
+	if (bytes)
+		*bytes =3D len;
+	return segs;
+}
+
+/*
+ * Largest data length of @bio, up to @max_bytes, whose integrity payloa=
d fits
+ * in the queue's integrity segment limit.
+ */
+unsigned int __bio_integrity_max_split_bytes(struct bio *bio,
+		unsigned int max_bytes)
+{
+	struct bio_integrity_payload *bip =3D bio_integrity(bio);
+	struct request_queue *q =3D bdev_get_queue(bio->bi_bdev);
+	unsigned int max_segs =3D queue_max_integrity_segments(q) ?: UINT_MAX;
+	struct blk_integrity *bi =3D &q->limits.integrity;
+	unsigned int segs, bytes;
+
+	segs =3D bip_count_segs(q, bip, max_segs,
+			bio_integrity_bytes(bi, max_bytes >> SECTOR_SHIFT),
+			&bytes);
+	if (segs <=3D max_segs)
+		return UINT_MAX;
+	return min_t(u64, (u64)(bytes / bi->metadata_size) << bi->interval_exp,
+		     UINT_MAX);
+}
+
 int bio_integrity_map_user(struct bio *bio, struct iov_iter *iter)
 {
 	struct request_queue *q =3D bdev_get_queue(bio->bi_bdev);
diff --git a/block/blk-merge.c b/block/blk-merge.c
index 6d21091ee9a7a..c5be4bd7e0ed4 100644
--- a/block/blk-merge.c
+++ b/block/blk-merge.c
@@ -350,6 +350,8 @@ static inline int bio_split_io_at_dmabuf(struct bio *=
bio,
 	 */
 	max_segs_bytes =3D (u64)lim->max_segments << seg_shift;
 	bytes =3D min_t(u64, bytes, max_segs_bytes - offset);
+	if (!bytes)
+		return -EINVAL;
 	if (bytes !=3D bio->bi_iter.bi_size)
 		return bytes;
 	return 0;
@@ -382,6 +384,9 @@ int bio_split_io_at(struct bio *bio, const struct que=
ue_limits *lim,
 		len_align_mask |=3D (bc->bc_key->crypto_cfg.data_unit_size - 1);
 	}
=20
+	max_bytes =3D min(max_bytes,
+			bio_integrity_max_split_bytes(bio, max_bytes));
+
 	if (op_is_dmabuf(bio->bi_opf)) {
 		int ret;
=20
diff --git a/block/blk.h b/block/blk.h
index a6bc24c83135c..69da6dc161a66 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -249,6 +249,15 @@ static inline unsigned int blk_queue_get_max_sectors=
(struct request *rq)
 #ifdef CONFIG_BLK_DEV_INTEGRITY
 void blk_flush_integrity(void);
 void bio_integrity_free(struct bio *bio);
+unsigned int __bio_integrity_max_split_bytes(struct bio *bio,
+		unsigned int max_bytes);
+static inline unsigned int bio_integrity_max_split_bytes(struct bio *bio=
,
+		unsigned int max_bytes)
+{
+	if (!bio_integrity(bio))
+		return UINT_MAX;
+	return __bio_integrity_max_split_bytes(bio, max_bytes);
+}
=20
 /*
  * Integrity payloads can either be owned by the submitter, in which cas=
e
@@ -326,6 +335,11 @@ static inline bool bio_integrity_endio(struct bio *b=
io)
 static inline void bio_integrity_free(struct bio *bio)
 {
 }
+static inline unsigned int bio_integrity_max_split_bytes(struct bio *bio=
,
+		unsigned int max_bytes)
+{
+	return UINT_MAX;
+}
 #endif /* CONFIG_BLK_DEV_INTEGRITY */
=20
 unsigned long blk_rq_timeout(unsigned long timeout);
@@ -410,6 +424,7 @@ struct bio *bio_split_zone_append(struct bio *bio,
 static inline bool bio_may_need_split(struct bio *bio,
 		const struct queue_limits *lim)
 {
+	struct bio_integrity_payload *bip;
 	const struct bio_vec *bv;
=20
 	if (lim->chunk_sectors)
@@ -425,6 +440,16 @@ static inline bool bio_may_need_split(struct bio *bi=
o,
 		return true;
 	if ((bv->bv_offset | bv->bv_len) & lim->dma_alignment)
 		return true;
+	if (bv->bv_len + bv->bv_offset > lim->max_fast_segment_size)
+		return true;
+
+	/* integrity payload may exceed max_integrity_segments */
+	bip =3D bio_integrity(bio);
+	if (!bip)
+		return false;
+	bv =3D __bvec_iter_bvec(bip->bip_vec, bip->bip_iter);
+	if (bip->bip_iter.bi_size > bv->bv_len - bip->bip_iter.bi_offset)
+		return true;
 	return bv->bv_len + bv->bv_offset > lim->max_fast_segment_size;
 }
=20
--=20
2.52.1



