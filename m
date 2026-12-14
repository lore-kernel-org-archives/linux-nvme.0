Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4E7606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 18:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jxLlJMMX;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=kudHGcyO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=15oEYfPkiMyXAqJG2n4UBl1sSmPVi9hyXjOMyEd40vo=; b=jxLlJMMX0eU96kGRV8Z3YAeonr
	VbpD/jRlkm4l7glnlRGFy+/LN/25Uv9xhcV36hy4r5X2g9A7VFEhQLvE4rcKCIMOGrCZl517rJcnR
	WGYicArjtH5EMYvhkmYILbr4YWLAH3why/78kOW+f8+wY+vAYw1YG3bfcylStJ5NHEs1qnKtS8Frn
	tYThUFiq0I+1quQuhsIYyjalLxJpj1US9XxEh2JYoRTt01k8rzNyHaTGLUKKpdK1AEKnndos0qzwN
	RyG9OiQ7KNdf9PqrNigAeYA9KDuDRvpJAatmE5JpoQRtncfNnKzSNkwaaaz/FtSqYCUxY9NUYHnX3
	MBLOZiZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAYY-00000008TfD-3Uem;
	Mon, 14 Dec 2026 18:13:50 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAYV-00000008TeO-3wQY
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 18:13:49 +0000
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEG9nLH3679298
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 10:13:47 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=15oEYfPkiMyXAqJG2n4UBl1sSmPVi9hyXjOMy
	Ed40vo=; b=kudHGcyOpiPdoB8XdGWhP8F/g2flXT2Xfc4wMa5go114WKuAXLd99
	Eny0P2sVdszE/NxBZIgioUV3OBTqEwm7XXAQd41Zd/6Yh3vqcHbxMPJ2gmn4W4wd
	MhVgpT/T0O1g8i+FDBQhYemOHjuolpQE664S/IN7Cw+fcg35O/ouS1OUdjD4u6ek
	5KPUOr1nM+o1hsiGH8dF8po/0Fm9WPuNe4fHm5mkYK/aL2xSrxc92m+n558GkpVM
	DsErMR9zVcb/SGy0mz30xig1sy6/xZg6bTXpehE5y1UBmrAMOwvY6REC0TipZHGR
	yv0FtaEj5fuJW3oDGHidA+ajNsFUsUhSg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jhrw7q92q-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 10:13:47 -0800 (PST)
Received: from twshared26121.54.prn1.facebook.com (2620:10d:c085:108::150d) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 18:13:46 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 3A62030AC43E2; Mon, 14 Dec 2026 09:52:01 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>
Subject: [PATCH 04/11] block: split bios to the integrity segment limit
Date: Mon, 14 Dec 2026 09:51:45 -0800
Message-ID: <20261214175152.2978421-5-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261214175152.2978421-1-kbusch@meta.com>
References: <20261214175152.2978421-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfX/WWDym0U4waM
 jNO35YLxaClo2KxFDrYiKQ16S+Cw6kFgpiuJp2Y+jdyqdE9eDPWEutZKkljrfOwLCyI6mUcAU3Q
 1U9t8dnRgXRxekZDNUFyAJvUD5d9dFRhnytCVdE2kYWC28C/gqQa8JRr4jQBVQn3Kaf7kuPoktE
 0J06JIegN6QGDBaFhBwTzf5CDq1Tuf1DjXhWWmz8SKYDknDAXcJRT8sBNPLHtAqSKbxsM1cbAPD
 RScK7Hg68ye6257pWqmb3iO14cxlCslD1xN75s3BtzPADQTS9WP4lpoVdDNhDL5BdwPlqurntVU
 LHXu04Eqhg9b9pvTB/HHbOHzc22iyx8rfWJgDk/ODhh7d2/EUJL08d6ND7P4Iwg5m0GGN4Bv2qV
 LK0H8RIwUyKtaoZHnCnuBtg7zKBMuatuoi6XeNJ3ifB+BwZe2gMj1RLukGs99hjBv2lsbLza2m9
 +9V3gJAnL2idv0takoQ==
X-Authority-Analysis: v=2.4 cv=PqkG/AM3 c=1 sm=1 tr=0 ts=6b2031db cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=U_y8lYiYyhHBU5rMqhb2:22 a=VwQbUJbxAAAA:8 a=WV1HcQb2h-zSZh6yrt4A:9
X-Proofpoint-GUID: nGTLvGo9pjrsE-6ZBABR5EfuTpkGzwI7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfX6xa5hCUA1rN0
 4lulBpa1Fo+NI4ph/2ntBzCwkbvDmxE8A9CmAR8mrhf2GvWvrZ3xTBEGnaM1ZNaXEytIYTD7Hzd
 RmSBxAvNvd6/Fz+zsPjT8mIWdV8xE00=
X-Proofpoint-ORIG-GUID: nGTLvGo9pjrsE-6ZBABR5EfuTpkGzwI7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_101347_988298_E0C09BEE 
X-CRM114-Status: GOOD (  17.57  )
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
 block/bio-integrity.c | 54 +++++++++++++++++++++++++++++++++++++++++++
 block/blk-merge.c     |  2 ++
 block/blk.h           | 22 +++++++++++++++++-
 3 files changed, 77 insertions(+), 1 deletion(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index aaea5802ecd5d..7a3d57f67c564 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -365,6 +365,60 @@ static unsigned int bvec_from_pages(struct bio_vec *=
bvec, struct page **pages,
 	return nr_bvecs;
 }
=20
+/* Returns true if @iv starts a new integrity segment after @ivprv */
+static bool bip_new_segment(struct request_queue *q, struct bio_vec *ivp=
rv,
+		struct bio_vec *iv, unsigned int seg_size)
+{
+	return !biovec_phys_mergeable(q, ivprv, iv) ||
+		seg_size + iv->bv_len > queue_max_segment_size(q);
+}
+
+/*
+ * Count the integrity segments of @bip, stopping once @max_segs is exce=
eded.
+ * @bytes returns the payload length covered by the first @max_segs segm=
ents.
+ */
+static unsigned int bip_count_segs(struct request_queue *q,
+		struct bio_integrity_payload *bip, unsigned int max_segs,
+		unsigned int *bytes)
+{
+	unsigned int segs =3D 0, seg_size =3D 0, len =3D 0;
+	struct bio_vec iv, ivprv;
+	struct bvec_iter iter;
+
+	bip_for_each_vec(iv, bip, iter) {
+		if (segs && !bip_new_segment(q, &ivprv, &iv, seg_size)) {
+			seg_size +=3D iv.bv_len;
+		} else {
+			if (++segs > max_segs)
+				break;
+			seg_size =3D iv.bv_len;
+		}
+		len +=3D iv.bv_len;
+		ivprv =3D iv;
+	}
+	if (bytes)
+		*bytes =3D len;
+	return segs;
+}
+
+/*
+ * Largest data length of @bio whose integrity payload fits in the queue=
's
+ * integrity segment limit.
+ */
+unsigned int __bio_integrity_max_split_bytes(struct bio *bio)
+{
+	struct bio_integrity_payload *bip =3D bio_integrity(bio);
+	struct request_queue *q =3D bdev_get_queue(bio->bi_bdev);
+	unsigned int max_segs =3D queue_max_integrity_segments(q) ?: UINT_MAX;
+	struct blk_integrity *bi =3D &q->limits.integrity;
+	unsigned int segs, bytes;
+
+	segs =3D bip_count_segs(q, bip, max_segs, &bytes);
+	if (segs <=3D max_segs)
+		return UINT_MAX;
+	return (bytes / bi->metadata_size) << bi->interval_exp;
+}
+
 int bio_integrity_map_user(struct bio *bio, struct iov_iter *iter)
 {
 	struct request_queue *q =3D bdev_get_queue(bio->bi_bdev);
diff --git a/block/blk-merge.c b/block/blk-merge.c
index 6d21091ee9a7a..3a1aa45e6930f 100644
--- a/block/blk-merge.c
+++ b/block/blk-merge.c
@@ -382,6 +382,8 @@ int bio_split_io_at(struct bio *bio, const struct que=
ue_limits *lim,
 		len_align_mask |=3D (bc->bc_key->crypto_cfg.data_unit_size - 1);
 	}
=20
+	max_bytes =3D min(max_bytes, bio_integrity_max_split_bytes(bio));
+
 	if (op_is_dmabuf(bio->bi_opf)) {
 		int ret;
=20
diff --git a/block/blk.h b/block/blk.h
index a6bc24c83135c..da95ab3acf3c4 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -249,6 +249,13 @@ static inline unsigned int blk_queue_get_max_sectors=
(struct request *rq)
 #ifdef CONFIG_BLK_DEV_INTEGRITY
 void blk_flush_integrity(void);
 void bio_integrity_free(struct bio *bio);
+unsigned int __bio_integrity_max_split_bytes(struct bio *bio);
+static inline unsigned int bio_integrity_max_split_bytes(struct bio *bio=
)
+{
+	if (!bio_integrity(bio))
+		return UINT_MAX;
+	return __bio_integrity_max_split_bytes(bio);
+}
=20
 /*
  * Integrity payloads can either be owned by the submitter, in which cas=
e
@@ -326,6 +333,10 @@ static inline bool bio_integrity_endio(struct bio *b=
io)
 static inline void bio_integrity_free(struct bio *bio)
 {
 }
+static inline unsigned int bio_integrity_max_split_bytes(struct bio *bio=
)
+{
+	return UINT_MAX;
+}
 #endif /* CONFIG_BLK_DEV_INTEGRITY */
=20
 unsigned long blk_rq_timeout(unsigned long timeout);
@@ -410,6 +421,7 @@ struct bio *bio_split_zone_append(struct bio *bio,
 static inline bool bio_may_need_split(struct bio *bio,
 		const struct queue_limits *lim)
 {
+	struct bio_integrity_payload *bip;
 	const struct bio_vec *bv;
=20
 	if (lim->chunk_sectors)
@@ -425,7 +437,15 @@ static inline bool bio_may_need_split(struct bio *bi=
o,
 		return true;
 	if ((bv->bv_offset | bv->bv_len) & lim->dma_alignment)
 		return true;
-	return bv->bv_len + bv->bv_offset > lim->max_fast_segment_size;
+	if (bv->bv_len + bv->bv_offset > lim->max_fast_segment_size)
+		return true;
+
+	/* integrity payload may exceed max_integrity_segments */
+	bip =3D bio_integrity(bio);
+	if (!bip)
+		return false;
+	bv =3D __bvec_iter_bvec(bip->bip_vec, bip->bip_iter);
+	return bip->bip_iter.bi_size > bv->bv_len - bip->bip_iter.bi_offset;
 }
=20
 /**
--=20
2.52.1



