Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E69606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 16:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3971UtNK;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=l7qG0ims
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mNS9lu6kHDuJTpyEnv7CtWAVnh8eckw+CB6IoPNvWlE=; b=3971UtNK3d5XoOCNzIbijwZ+i8
	+1vfJWvdlToE4JMMaRVQ3p680l+gy1NB8oJVPiCzbhHUX0pvl4ChzMDo7rI3YXVfFjASq8B0McQ7s
	ZGnhB19Z0kP1A0dTjsFydwtk1bGtM0m2Be8TzV5mjDSNR1KM59KUTT+cOJt0wi6DLoagz9TuoAfev
	zIWZyn5uUtxWNO68xcmeQfMVSlMICYPUvN6VriuxQft809PtfwnL7xDmGkAmzmd/7Nb0VrbZasJy4
	Pcb/MjRXWaf/D94cTZpsOqEFv0vTe0nRucZ2LGBu7EfU1oU0tw7AL7a3w/KWTnCCU3LrwTD0+CjlO
	axQGxVxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEHf-0000000HMJe-44jU;
	Thu, 17 Dec 2026 16:24:47 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEHM-0000000HLyH-0LqE
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 16:24:42 +0000
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG1cbF513214
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:24:27 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=mNS9lu6kHDuJTpyEnv7CtWAVnh8eckw+CB6Io
	PNvWlE=; b=l7qG0imsdO++nKuFpNJL4gY4qZbDTQuXl/Fh4DrX+pOsiON2syLsc
	KWxE3Tg8gI5i+yO19afOHcNZdkrihMufgc0vZB43/BqeNplMOvNbbtA/nXy1u9rv
	7ydaiL1hC31DN66Llqw9lNqtSipoXT8oHjOKcRhnVZs6M/KxT/MKtYBkCvOfk0rW
	YHd1yUP0SyGfK2wfmTUciGUkjy8NgG812OTgRM+AoslF+HnjeC6KTbRyl8nZZmAS
	QaxFH5t/uBCqek06AyZkUjEXrkmMh5kqynfuQSbQRmCp6ql1Q358iSydeTWSjFRP
	EGQTC1m+3CSlC8Jb5CdOf8+8t87iQs6dQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm57uv8rj-17
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:24:27 -0800 (PST)
Received: from twshared20028.01.snb2.facebook.com (2620:10d:c0a9:76::9274) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:24:19 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 19EF730D72FE6; Thu, 17 Dec 2026 08:24:16 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>
Subject: [PATCH v2 10/11] block: cache the integrity segment gaps
Date: Thu, 17 Dec 2026 08:24:12 -0800
Message-ID: <20261217162413.3308252-11-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261217162413.3308252-1-kbusch@meta.com>
References: <20261217162413.3308252-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX1VxGtwR4aSy0
 UDM1808RdeuJ1i0Dwvj5onhZWhFPR8t59o0oLWLaFo7IAiv1tcx/Iyz03FaA59SIgwHXtL4f/zg
 iQOPrb+N/WytsbXNQkMi45SJqS9tIhI=
X-Proofpoint-GUID: yjw24JBXa6LAxh7VrUJH7t6Z1wG2UE96
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX1fSu2xFgxfh5
 7JQgOyDkR5PWOablhmBD1dv8WRjs2D3L2IC/m/veXSS9pydYUZGndS1L/EuRw+0ZmjbbE8qv/Oz
 a6pypXsAHktAyHNTDh0q3alzvVb39nIMHcW8sKhU8cgvtTpcJ+jMSXbsP5X52Bjln5dG397NQfr
 D3Dv1V0gb87eYSKtu5z1TRmmFAIiazfP1/XXittdvu1All3GsE+/+wpilw2n1xXE22jpp83TvKt
 QTGWQkG0/yB4eHTdAkE5Q4sH8gYOa7KICzJKupru7ra17g1u8MNjh8JUkBcyfc56UC1J201muEc
 PKMxUSd19zXMVkJawiKP0pER5nK52eHdstylutH3Vwd4uSW2V1R8zAnh/B6tz/NLXU2MGYlXR7D
 TPh4odruzVltTTdZ/QtZ4zy2BR2yG7+KrFuL2Ie1gV/ITHIc18WdW3cGwbwwztTCIv0B4dBEh9X
 0J0QFd5NG4i5O1asqwQ==
X-Authority-Analysis: v=2.4 cv=Zox4uN7G c=1 sm=1 tr=0 ts=6b240cbb cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=_1IyUuN4QrATX339ibzo:22 a=VwQbUJbxAAAA:8 a=RMRcVc0WXLOpq1XzU1cA:9
X-Proofpoint-ORIG-GUID: yjw24JBXa6LAxh7VrUJH7t6Z1wG2UE96
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_082428_764882_12C06F8A 
X-CRM114-Status: GOOD (  17.01  )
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

Record the lowest set bit of the gaps between integrity segments, and of
the payload's end offset, while counting the segments. DMA mapping can
use these to decide if the integrity payload may be coalesced without
walking it again.

The new fields fill the rest of the hole in bio_integrity_payload, so
the struct size doesn't change.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/bio-integrity.c         | 11 ++++++++---
 block/blk-merge.c             |  6 ------
 block/blk.h                   | 18 +++++++++++++++++-
 include/linux/bio-integrity.h |  2 ++
 4 files changed, 27 insertions(+), 10 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index 25f9db9f884d4..5a2640da10520 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -373,16 +373,16 @@ static unsigned int bvec_from_pages(struct bio_vec =
*bvec, struct page **pages,
=20
 /*
  * Count the integrity segments of @bip, stopping once @max_segs is exce=
eded
- * or @max_len bytes are covered.
+ * or @max_len bytes are covered, and cache the gaps between them.
  * @bytes returns the payload length covered by the first @max_segs segm=
ents.
  */
 static unsigned int bip_count_segs(struct request_queue *q,
 		struct bio_integrity_payload *bip, unsigned int max_segs,
 		unsigned int max_len, unsigned int *bytes)
 {
-	unsigned int segs =3D 0, len =3D 0, max_size;
+	unsigned int segs =3D 0, len =3D 0, gaps =3D 0, max_size;
 	struct bvec_iter iter =3D bip->bip_iter;
-	struct bio_vec seg, next;
+	struct bio_vec seg, next, prv;
=20
 	/* build the segments the same way blk_map_iter_next() maps them */
 	while (iter.bi_size && len < max_len) {
@@ -404,8 +404,13 @@ static unsigned int bip_count_segs(struct request_qu=
eue *q,
=20
 		if (++segs > max_segs)
 			break;
+		if (segs > 1)
+			gaps |=3D bvec_seg_gap(&prv, &seg);
 		len +=3D seg.bv_len;
+		prv =3D seg;
 	}
+	bip->bip_gap_bit =3D ffs(gaps);
+	bip->bip_tail_bit =3D segs ? ffs(prv.bv_offset + prv.bv_len) : 0;
 	if (bytes)
 		*bytes =3D len;
 	return segs;
diff --git a/block/blk-merge.c b/block/blk-merge.c
index 15c8931fa5e57..f34b93f0938c1 100644
--- a/block/blk-merge.c
+++ b/block/blk-merge.c
@@ -306,12 +306,6 @@ static bool bvec_split_segs(const struct queue_limit=
s *lim,
 	return len > 0 || bv->bv_len > max_len;
 }
=20
-static inline unsigned int bvec_seg_gap(struct bio_vec *bvprv,
-					struct bio_vec *bv)
-{
-	return bv->bv_offset | (bvprv->bv_offset + bvprv->bv_len);
-}
-
 static inline int bio_split_io_at_dmabuf(struct bio *bio,
 		const struct queue_limits *lim, unsigned *segs,
 		unsigned max_bytes, unsigned len_align_mask,
diff --git a/block/blk.h b/block/blk.h
index 7a72eacc63cff..3b7d39e075c23 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -254,6 +254,22 @@ static inline unsigned int bio_split_alignment(struc=
t bio *bio,
 	return lim->logical_block_size;
 }
=20
+static inline unsigned int bvec_seg_gap(struct bio_vec *bvprv,
+					struct bio_vec *bv)
+{
+	return bv->bv_offset | (bvprv->bv_offset + bvprv->bv_len);
+}
+
+/* Integrity payloads in a single vector have one segment and no gaps */
+static inline void bip_set_single_seg(struct bio_integrity_payload *bip)
+{
+	struct bio_vec bv =3D mp_bvec_iter_bvec(bip->bip_vec, bip->bip_iter);
+
+	bip->bip_nr_segs =3D 1;
+	bip->bip_gap_bit =3D 0;
+	bip->bip_tail_bit =3D ffs(bv.bv_offset + bv.bv_len);
+}
+
 #ifdef CONFIG_BLK_DEV_INTEGRITY
 void blk_flush_integrity(void);
 void bio_integrity_free(struct bio *bio);
@@ -490,7 +506,7 @@ static inline struct bio *__bio_split_to_limits(struc=
t bio *bio,
 			return bio_split_rw(bio, lim, nr_segs);
 		*nr_segs =3D 1;
 		if (bio_integrity(bio))
-			bio_integrity(bio)->bip_nr_segs =3D 1;
+			bip_set_single_seg(bio_integrity(bio));
 		return bio;
 	case REQ_OP_ZONE_APPEND:
 		return bio_split_zone_append(bio, lim, nr_segs);
diff --git a/include/linux/bio-integrity.h b/include/linux/bio-integrity.=
h
index 3e3c3eef8c07b..97f9fac7ba23a 100644
--- a/include/linux/bio-integrity.h
+++ b/include/linux/bio-integrity.h
@@ -28,6 +28,8 @@ struct bio_integrity_payload {
 	unsigned short		bip_flags;	/* control flags */
 	u16			app_tag;	/* application tag value */
 	unsigned short		bip_nr_segs;	/* cached segment count or 0 */
+	u8			bip_gap_bit;	/* lowest bit of segment gaps */
+	u8			bip_tail_bit;	/* lowest bit of end offset */
=20
 	struct bio_vec		*bip_vec;
 };
--=20
2.52.1



