Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C03DC606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 18:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aaIGNt7/;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=AS2SxVAl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IoK+FLfbUiqMGBdTCxcIzy7DxQ5nLLoInXyKbNipAkk=; b=aaIGNt7/YTeZiPufCQ64uE/lGA
	dxI7mNvVnrvGuhR5qscyXvBJdlJIfQqH3OXjmTBSaY2wpG7Khm5rCI76R8TOfuSjY6odeS7l86UXB
	xrpLjv7sMUdNwOlDOlwYwive3UNUk7paJQTeCaWG1oGwVZcs1ab33np9lmjR5hBuzTfNiGDsskPJq
	97qGPugVyn8N0wOgOMv7tTm1VLe1XBw67mlQMVRWJ8CNRylTkpqc2CYZQMYj3GyO6NMHa4CJ6lwkm
	r2sCJanr9CpkEXRFzFUznZYfQ80UyY6TK/OmwtNULI9c5l90OZcD/7tx140qafdTP+RQix5ZZi4AY
	xl1GexFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAaj-00000008U6n-3dNO;
	Mon, 14 Dec 2026 18:16:05 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAah-00000008U6L-0vBu
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 18:16:04 +0000
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEG9aaU4141256
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 10:16:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=IoK+FLfbUiqMGBdTCxcIzy7DxQ5nLLoInXyKb
	NipAkk=; b=AS2SxVAlG27HMcWGdtHOOY/A8KPb3x4QBudronYCCgSGw9QJQTExS
	bkKLV12pKZRBRzmUoRYPKeY/B/mEpYB5LYBSGTR5Jl1RoD02+tieZ/LI3pmYJAJm
	jMe3NM0l72MtUEjDPaW9fKtX/l51EgJpQr3E6zJs6uurRam6jcup951Ufc/CSr56
	e67lW9Wa2op3edhNSxtKql5LBjwV0vi+yQisl98T23jLquQ3kyEkRN3+I46sqfmW
	oHO75gBvckQ0fhrJpvTlSBOBMKDAE2RTRMHMpvuQGLhy5DtDi419UJIJmgHbc+mY
	Bd6xTTMFJE6L9YpdzBID1gIpyz3RKBaJw==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jhurmeupd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 10:16:02 -0800 (PST)
Received: from twshared24185.03.snb2.facebook.com (2620:10d:c0a8:1b::2d) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 18:15:48 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id EC57330AC4463; Mon, 14 Dec 2026 09:52:10 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>
Subject: [PATCH 11/11] blk-mq-dma: coalesce aligned integrity mappings
Date: Mon, 14 Dec 2026 09:51:52 -0800
Message-ID: <20261214175152.2978421-12-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261214175152.2978421-1-kbusch@meta.com>
References: <20261214175152.2978421-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfX/5CSpMmB0AQk
 Y3QwB57nH6RR5Q5biP8DEDuwpD49VxKkhO+U49EI89jHyWDdTp9JxQ/kX5nxmqINGgxEtO5ZgD6
 AuKLyaNUJRO5J4z4DAstwDZgIiNEb1Ja8Whq7DqefbICAqAAs8zjhFrXJsf0MEV+pj9f73iwTc/
 g5td4/HB56Mde84bwcwkJZUqfEVvbfg/lxka2LgKkxMMk0q7eFsaCTPxd7G+7QBXxOEHpYngkFZ
 Zg2WhmTxXZLcZoSDpir/3ScGZpf9IJwgEb19U8NftFwC3/lJfim42LgyQVuiGwZG8yFFGuRaDbY
 EG+D01MHZoZGtJdVhdkUkT19AIl0hBPFUOEAdmWzCwfrWQm29PztkJVChSz5nLMGIcQk4962kgc
 cYyFxO1kJj1V6DhZmpE/An4pYF1Ewa+Lf1S1f+vYHyIyCZ6a24tkKRzk4tKZQVA0RHjNcXlAyJY
 tu0PwyG+tFc/3JUyBxQ==
X-Proofpoint-ORIG-GUID: nKRstlcIGCChtAFbA5k8UedOrYspYAn6
X-Authority-Analysis: v=2.4 cv=FqCQbGrq c=1 sm=1 tr=0 ts=6b203262 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=_1IyUuN4QrATX339ibzo:22 a=VwQbUJbxAAAA:8 a=-vcUWiCrUDm9xfL7YfcA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfX9CnY60LpX6x/
 +7HDJD/94W3pI6i0mdaoxTceDxNK0Z/tWDULBRbQPsl8XjLbfHH2/yBWmqfIqJYlTh3aEiTeXoB
 lh5GLbwRUBS2A487HkQMxBBo1qYqS64=
X-Proofpoint-GUID: nKRstlcIGCChtAFbA5k8UedOrYspYAn6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_101603_285963_C5A4ADBC 
X-CRM114-Status: GOOD (  15.94  )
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

Integrity mappings were excluded from IOVA coalescing because the
request's gap mask only describes the data. Build a gap mask for the
integrity payload from the gaps cached in each bio's payload and the
boundaries between them, and allow coalescing when it is aligned.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/bio-integrity.c |  7 +++++--
 block/blk-mq-dma.c    | 47 ++++++++++++++++++++++++++++++++++++-------
 2 files changed, 45 insertions(+), 9 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index 9bab78e8cb3b1..28a48261edc54 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -407,10 +407,13 @@ static unsigned int bip_count_segs(struct request_q=
ueue *q,
 	return segs;
 }
=20
-/* Count the integrity segments of @bio against the limits of @q */
+/* Count and cache the integrity segments of @bio against the limits of =
@q */
 unsigned int bio_integrity_nr_segs(struct request_queue *q, struct bio *=
bio)
 {
-	return bip_count_segs(q, bio_integrity(bio), UINT_MAX, NULL);
+	struct bio_integrity_payload *bip =3D bio_integrity(bio);
+
+	bip->bip_nr_segs =3D bip_count_segs(q, bip, UINT_MAX, NULL);
+	return bip->bip_nr_segs;
 }
=20
 /*
diff --git a/block/blk-mq-dma.c b/block/blk-mq-dma.c
index d14ef449396ff..064305b9070c1 100644
--- a/block/blk-mq-dma.c
+++ b/block/blk-mq-dma.c
@@ -74,10 +74,10 @@ static bool blk_map_iter_next(struct request *req, st=
ruct blk_map_iter *iter,
  * Note that there is no point in using the slightly more complicated IO=
VA based
  * path for single segment mappings.
  */
-static inline bool blk_can_dma_map_iova(struct request *req,
+static inline bool blk_can_dma_map_iova(unsigned long gap_mask,
 		struct device *dma_dev)
 {
-	return !(req_phys_gap_mask(req) & dma_get_merge_boundary(dma_dev));
+	return !(gap_mask & dma_get_merge_boundary(dma_dev));
 }
=20
 static bool blk_dma_map_bus(struct blk_dma_iter *iter, struct phys_vec *=
vec)
@@ -166,7 +166,7 @@ static inline void blk_rq_map_iter_init(struct reques=
t *rq,
=20
 static bool blk_dma_map_iter_start(struct request *req, struct device *d=
ma_dev,
 		struct dma_iova_state *state, struct blk_dma_iter *iter,
-		unsigned int total_len)
+		unsigned int total_len, unsigned long gap_mask)
 {
 	struct phys_vec vec;
=20
@@ -199,8 +199,7 @@ static bool blk_dma_map_iter_start(struct request *re=
q, struct device *dma_dev,
 		return false;
 	}
=20
-	/* the request's gap mask describes the data, not the integrity */
-	if (!iter->iter.is_integrity && blk_can_dma_map_iova(req, dma_dev) &&
+	if (blk_can_dma_map_iova(gap_mask, dma_dev) &&
 	    dma_iova_try_alloc(dma_dev, state, vec.paddr, total_len))
 		return blk_rq_dma_map_iova(req, dma_dev, state, iter, &vec);
 	memset(state, 0, sizeof(*state));
@@ -234,7 +233,8 @@ bool blk_rq_dma_map_iter_start(struct request *req, s=
truct device *dma_dev,
 {
 	blk_rq_map_iter_init(req, &iter->iter);
 	return blk_dma_map_iter_start(req, dma_dev, state, iter,
-				      blk_rq_payload_bytes(req));
+				      blk_rq_payload_bytes(req),
+				      req_phys_gap_mask(req));
 }
 EXPORT_SYMBOL_GPL(blk_rq_dma_map_iter_start);
=20
@@ -321,6 +321,38 @@ int __blk_rq_map_sg(struct request *rq, struct scatt=
erlist *sglist,
 EXPORT_SYMBOL(__blk_rq_map_sg);
=20
 #ifdef CONFIG_BLK_DEV_INTEGRITY
+/*
+ * Gap mask of the integrity payload from the gaps cached within each bi=
o's
+ * payload and the boundaries between them.
+ */
+static unsigned long blk_rq_integrity_gap_mask(struct request *req)
+{
+	struct bio_integrity_payload *prev =3D NULL;
+	unsigned int gap_bit =3D 0;
+	struct bio *bio;
+
+	__rq_for_each_bio(bio, req) {
+		struct bio_integrity_payload *bip =3D bio_integrity(bio);
+		struct bio_vec bv;
+
+		if (!bip)
+			break;
+		/* gaps are only cached along with the segment count */
+		if (WARN_ON_ONCE(!bip->bip_nr_segs))
+			return ~0UL;
+		gap_bit =3D min_not_zero(gap_bit, (unsigned int)bip->bip_gap_bit);
+		if (prev) {
+			bv =3D mp_bvec_iter_bvec(bip->bip_vec, bip->bip_iter);
+			gap_bit =3D min_not_zero(gap_bit,
+					(unsigned int)prev->bip_tail_bit);
+			gap_bit =3D min_not_zero(gap_bit,
+					(unsigned int)ffs(bv.bv_offset));
+		}
+		prev =3D bip;
+	}
+	return ~(((1UL << gap_bit) >> 1) - 1);
+}
+
 /**
  * blk_rq_integrity_dma_map_iter_start - map the first integrity DMA seg=
ment
  * 					 for a request
@@ -358,7 +390,8 @@ bool blk_rq_integrity_dma_map_iter_start(struct reque=
st *req,
 		.bvecs =3D bio_integrity(bio)->bip_vec,
 		.is_integrity =3D true,
 	};
-	return blk_dma_map_iter_start(req, dma_dev, state, iter, len);
+	return blk_dma_map_iter_start(req, dma_dev, state, iter, len,
+				      blk_rq_integrity_gap_mask(req));
 }
 EXPORT_SYMBOL_GPL(blk_rq_integrity_dma_map_iter_start);
=20
--=20
2.52.1



