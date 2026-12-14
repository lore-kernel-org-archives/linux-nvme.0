Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0230606A32C
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 17:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SlJcmSJ5;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ItLaau72
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cdFHMsdStJFQfdkekeJBpN/3plNz0cdps+1yBPnzyg4=; b=SlJcmSJ5MDwOxjRYBdj1UOdNvW
	eHk+UZA4TDnEdJ/vBv71F5LDGJOiX247NBvvfKW0/ZSAxTUocOhkM75MjZ5WSxm9Lzeny2G4nRG3+
	JOXFDbPuBlCpjq+suAbMaFNDXIo1Hku34oKMOupRWvwXpxY5Xr7zGeE6aLsr4m1RJOYdSY/BAYfIQ
	gpOpZmR40yNU8MWRuBy5Bbr1M5rHw4LSewtfjNKHlMUg6cFdpU2Qs57HWCLXJrjfHS6t7/BRSNG13
	97T5SwWDeN0tFxIB8JglYprW3xIgsXtk2se68I+DTM6DkGdr2kQ1NkEi7pY/bv5hR++NEb9KsV7dG
	R/uYp54A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdADh-00000008QaN-110s;
	Mon, 14 Dec 2026 17:52:17 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdADe-00000008QWI-0c2Y
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 17:52:15 +0000
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEG9nHx3679298
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 09:52:13 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=cdFHMsdStJFQfdkekeJBpN/3plNz0cdps+1yB
	Pnzyg4=; b=ItLaau72k2qW+wyvwTrhRI9cSeVGHNP26aWObGVaXxdFNMmUVH0HP
	E9fT7O6unBZ9GqSXg8Bby+jFgwDJHXVDNuupDN1u24gVl8u7s3IoF+Owyg+EQn4O
	i8fK0oFkw4aNTdqw7705+BfDHVQXT2OyyXV0LLZJ56ZzOiiJ2FASC5DtFiqnQe+C
	2Z69K97Ya7RqVBG8PyhF3sjVFVV4vGzkfos7ZRqbmvaI3L1XmeP3jNH64TkYi0xM
	l3vx0K2hsXeEFUqQZcBILYZ/30XqGbcGpDQ2Gc1t4XfGDHqkWH+U4RODyuXuwvFb
	OC5FqI76ktSBn8Ea3LBRK1JrnFhMQ9c/w==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jhrw7q2t1-5
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 09:52:13 -0800 (PST)
Received: from twshared116698.16.frc2.facebook.com (2620:10d:c085:108::4) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 17:52:11 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 0AB7A30AC445B; Mon, 14 Dec 2026 09:52:09 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>
Subject: [PATCH 10/11] block: cache the integrity segment gaps
Date: Mon, 14 Dec 2026 09:51:51 -0800
Message-ID: <20261214175152.2978421-11-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261214175152.2978421-1-kbusch@meta.com>
References: <20261214175152.2978421-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfXyI5lx0ZPHshM
 3srvEFrAmVmp8a507UIz8HYIb6N70nJBQ1J1nQ7Kc8rKt2W/Lc8sPZK4KrLHb/NgBsMaEn97CrG
 NeBbpInZEFA4YVFRkCh65vIkKxF1FXYifzYtuCoQk6ughlUI93gi7IikDcgg8uBz60wqBUyHP0D
 neLczalcpHjDPBqxi3kUsIKYfGS9kMW/XBKiJ9K+YDplEXC1FqmWkVGJ64IQchNHqHZ66hJtBb7
 p04SjguQkht4rXHoGmQ/tIw00dtLrosDTES8XMQcy+l2OPNxYFpwXsTDttDkTwSGq3onsjZuzaS
 DILruh4j/wvo9YH4/3pfS+PtxMvK040w76+UIl6sMBKA7+7ZNbQsoWr/74XpXK2YuUeB8tT5Ivb
 tZUq+/5GkMfYZJY49suWwIakwRls9tnBSwuvNOffjT2bWaNtQHVvz3YfDd8JEtP2ht1EKaS0JZc
 5knLIewSG8QyM+ipq2w==
X-Authority-Analysis: v=2.4 cv=PqkG/AM3 c=1 sm=1 tr=0 ts=6b202ccd cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=U_y8lYiYyhHBU5rMqhb2:22 a=VwQbUJbxAAAA:8 a=RMRcVc0WXLOpq1XzU1cA:9
X-Proofpoint-GUID: dx8w6fQdgjriqDn3tWj3Bk4BXevy8cZk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX9Km3P2CzqOey
 rbS2kUJ0tYZUse8/iy2kHUrxwLlDxTQo822+PkG1xTcL+v0+UjSTnHSrxif19DjFQ9sz7jYEdnF
 9o8ZaGQOH+ON+VHQHHARW0ROkhqi7FU=
X-Proofpoint-ORIG-GUID: dx8w6fQdgjriqDn3tWj3Bk4BXevy8cZk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_095214_205689_12AC09DE 
X-CRM114-Status: GOOD (  17.62  )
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
index d42ce58fbd13b..9bab78e8cb3b1 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -88,8 +88,8 @@ void bio_integrity_alloc_buf(struct bio *bio, gfp_t gfp=
, bool zero_buffer)
 	}
=20
 	bip->bip_vcnt =3D 1;
-	bip->bip_nr_segs =3D 1;
 	bip->bip_iter.bi_size =3D len;
+	bip_set_single_seg(bip);
 }
=20
 void bio_integrity_free_buf(struct bio_integrity_payload *bip)
@@ -375,14 +375,15 @@ static bool bip_new_segment(struct request_queue *q=
, struct bio_vec *ivprv,
 }
=20
 /*
- * Count the integrity segments of @bip, stopping once @max_segs is exce=
eded.
+ * Count the integrity segments of @bip, stopping once @max_segs is exce=
eded,
+ * and cache the gaps between them.
  * @bytes returns the payload length covered by the first @max_segs segm=
ents.
  */
 static unsigned int bip_count_segs(struct request_queue *q,
 		struct bio_integrity_payload *bip, unsigned int max_segs,
 		unsigned int *bytes)
 {
-	unsigned int segs =3D 0, seg_size =3D 0, len =3D 0;
+	unsigned int segs =3D 0, seg_size =3D 0, len =3D 0, gaps =3D 0;
 	struct bio_vec iv, ivprv;
 	struct bvec_iter iter;
=20
@@ -392,11 +393,15 @@ static unsigned int bip_count_segs(struct request_q=
ueue *q,
 		} else {
 			if (++segs > max_segs)
 				break;
+			if (segs > 1)
+				gaps |=3D bvec_seg_gap(&ivprv, &iv);
 			seg_size =3D iv.bv_len;
 		}
 		len +=3D iv.bv_len;
 		ivprv =3D iv;
 	}
+	bip->bip_gap_bit =3D ffs(gaps);
+	bip->bip_tail_bit =3D segs ? ffs(ivprv.bv_offset + ivprv.bv_len) : 0;
 	if (bytes)
 		*bytes =3D len;
 	return segs;
diff --git a/block/blk-merge.c b/block/blk-merge.c
index 9c15601348ed1..4ca671bc9ba34 100644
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
index 51bfd8aeca0db..3af4fbee3d03b 100644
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
@@ -485,7 +501,7 @@ static inline struct bio *__bio_split_to_limits(struc=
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
index 49dfbbeceeccf..198fc3e0e4df0 100644
--- a/include/linux/bio-integrity.h
+++ b/include/linux/bio-integrity.h
@@ -28,6 +28,8 @@ struct bio_integrity_payload {
 	unsigned short		bip_flags;	/* control flags */
 	u16			app_tag;	/* application tag value */
 	unsigned short		bip_nr_segs;	/* cached segment count or 0 */
+	u8			bip_gap_bit;	/* lowest bit of segment gaps */
+	u8			bip_tail_bit;	/* lowest bit of the end offset */
=20
 	struct bio_vec		*bip_vec;
 };
--=20
2.52.1



