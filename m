Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87124606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 19:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RqXX9hQ4;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=CYI4oDxA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0Z3IdHckdzW9ahDpFpezp6AE0qFLOAxYk7v5omUimY0=; b=RqXX9hQ4EWsIuXIRIATrHc1Dn/
	lqSqmfRvTRNghQ5N5EjP4sjo5vnJy4HXorY+59moiLenKqXhMeJsheviEynR8Y5uZPQvuVc6KZwCU
	hHFnlXIRYiYcMlxuCRQZtL/TjsvobUFtMHW2ASn9OvLP4WbS1/+2D5SmfGe3eSNBE92r2O52eHj25
	DRwtEaj3ihYgc0cbRkFOfAbtDBjPmbONF/1n8C7UkdUOYLZusvRyxmrt5TYTwMRpEfGxcsec76huB
	K/9vps6Ri1hwoHy3gLAWV45ePEUFNlre5bqQ3GZ+zu7V1KbwmrzCVIq5nN3m4z42qKimaUAal5ZZX
	2oTeoysg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdC6S-00000008lmB-1h7E;
	Mon, 14 Dec 2026 19:52:56 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdC6Q-00000008llR-1XAi
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 19:52:55 +0000
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEJIEr5339970
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 11:52:53 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=0Z3IdHckdzW9ahDpFpezp6AE0qFLOAxYk7v5o
	mUimY0=; b=CYI4oDxAPo0sUjM2oltP+sMQT0C/ioS+i3lYaZcgmQ2zxTPFG2Oom
	2JX4UN97ZNBIzMizhWZbHijTfuWPvZjLldSSwYOkEuAVwPeBegQQ7mtIZIfjPyFz
	lQlc5SabxLtrzlHMKrfpi0bqXCjcJBQ3ttdUjGc1+dhPmzPuDf64apmaa5Sz9+e8
	1BRrcnmQn+4pLba7V29DV6LI4o5+zv+QFVcWO2hxfHzIKQg7OVpm8MBkNTK0V5Bj
	aAAuk8RPnJw6bIPAKrZj8tG9ouXhdyagxqBeTN53tj0TYkLpspNPHueNt/BSbJzQ
	JSd8T+wqbhb7mNc/i7h4ikeg/uesn8LvQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh4yaujuj-4
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 11:52:52 -0800 (PST)
Received: from twshared26732.04.snb2.facebook.com (2620:10d:c085:108::4) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 19:52:50 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id C480630AC4414; Mon, 14 Dec 2026 09:52:04 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>
Subject: [PATCH 07/11] block: don't bounce user integrity that can be split
Date: Mon, 14 Dec 2026 09:51:48 -0800
Message-ID: <20261214175152.2978421-8-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261214175152.2978421-1-kbusch@meta.com>
References: <20261214175152.2978421-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3OCBTYWx0ZWRfX3nbPS+Mu5KJX
 t2q5Can01rWW0OSr3XiPb/DN68cJpBF0J3bxOYmccZ9XHymMPOuBL6S2t0zvj84kiT/l10zZcdb
 XAwxiMLPBxsZ17xGVxWjz7y3qrnrCVg=
X-Proofpoint-ORIG-GUID: zBewtFseeqrLABdafXoymWmcVLcX9XaZ
X-Authority-Analysis: v=2.4 cv=AIX9oxsx c=1 sm=1 tr=0 ts=6b204914 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=wpfVPzegXHpEFt3DAXn9:22 a=VwQbUJbxAAAA:8 a=SlEGhDIcv-CBt-JTGPkA:9
X-Proofpoint-GUID: zBewtFseeqrLABdafXoymWmcVLcX9XaZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3OCBTYWx0ZWRfXy0RxkMIs8ad0
 Oj3VeEWEgZjRM0f3u4UV59myXkyditRW4TnkcIFShFyAfWm4fQ2LEfcCT0c1Mhud6K7XwS1yUOy
 TdaO5Wo9akKSjzpRp+t47kRotCZRo2dB4oIX1nX5fJ4VuWJ5BddYdHetT61uDK2NXqmrr/wde47
 oSEc9qBNTdoPR4NunZh6ctdUgyJYB3IThS3117vcnTacle5lQgK6bOrullD3lZ1EGHVjo8ZLirU
 1Ti+cbs308i8g8tn1EiuBiSOH01KoW6xVkYPkSd7x07xMc/HpMf7pflyFOAx22JsWuZmnYAnA/s
 ilg8GOcL2f/CKAOz6w93lkO8u03x6Ls4sOaiLMr3bkwbAMaPCXXBhVqPwWwtvYP8p32eM491DW9
 snLXPJ4niMTf2sK12pdL+wwFGlEq8cOao3iVYfN62bZOrWjsF5rMO2EZeUO8q+xzgl5RJYwPp/s
 C0DpwFZ4kbb+eLK52+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_115254_727349_E7E0CB92 
X-CRM114-Status: GOOD (  15.28  )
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

User integrity spanning more than max_integrity_segments is copied into
a single bounce buffer. Bio splitting now handles that limit, so map the
user pages directly, unless the request is passthrough or a metadata
element straddles a vector boundary.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/bio-integrity.c | 26 +++++++++++++++++++++++++-
 block/blk-merge.c     |  8 --------
 block/blk.h           |  8 ++++++++
 3 files changed, 33 insertions(+), 9 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index 704ed759bc1fb..11f0b49f51a92 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -427,6 +427,29 @@ unsigned int __bio_integrity_max_split_bytes(struct =
bio *bio)
 	return (bytes / bi->metadata_size) << bi->interval_exp;
 }
=20
+/*
+ * Bio splitting can keep the integrity payload within the segment limit=
 if
+ * every vector boundary falls between the metadata of two split units.
+ */
+static bool bio_integrity_splittable(struct request_queue *q, struct bio=
 *bio,
+		struct bio_vec *bv, unsigned int nr_bvecs)
+{
+	unsigned int unit =3D bio_integrity_bytes(&q->limits.integrity,
+			bio_split_alignment(bio, &q->limits) >> SECTOR_SHIFT);
+	unsigned int i, offset =3D 0;
+
+	if (blk_op_is_passthrough(bio->bi_opf) ||
+	    !queue_max_integrity_segments(q))
+		return false;
+
+	for (i =3D 0; i < nr_bvecs - 1; i++) {
+		offset +=3D bv[i].bv_len;
+		if (offset % unit)
+			return false;
+	}
+	return true;
+}
+
 int bio_integrity_map_user(struct bio *bio, struct iov_iter *iter)
 {
 	struct request_queue *q =3D bdev_get_queue(bio->bi_bdev);
@@ -491,7 +514,8 @@ int bio_integrity_map_user(struct bio *bio, struct io=
v_iter *iter)
 				   &is_p2p);
 	if (pages !=3D stack_pages)
 		kvfree(pages);
-	if (nr_bvecs > queue_max_integrity_segments(q))
+	if (nr_bvecs > queue_max_integrity_segments(q) &&
+	    !bio_integrity_splittable(q, bio, bvec, nr_bvecs))
 		copy =3D true;
 	if (is_p2p)
 		bio->bi_opf |=3D REQ_NOMERGE;
diff --git a/block/blk-merge.c b/block/blk-merge.c
index 0eaafa06744c9..9c15601348ed1 100644
--- a/block/blk-merge.c
+++ b/block/blk-merge.c
@@ -306,14 +306,6 @@ static bool bvec_split_segs(const struct queue_limit=
s *lim,
 	return len > 0 || bv->bv_len > max_len;
 }
=20
-static unsigned int bio_split_alignment(struct bio *bio,
-		const struct queue_limits *lim)
-{
-	if (op_is_write(bio_op(bio)) && lim->zone_write_granularity)
-		return lim->zone_write_granularity;
-	return lim->logical_block_size;
-}
-
 static inline unsigned int bvec_seg_gap(struct bio_vec *bvprv,
 					struct bio_vec *bv)
 {
diff --git a/block/blk.h b/block/blk.h
index 20da3f3a5a334..51bfd8aeca0db 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -246,6 +246,14 @@ static inline unsigned int blk_queue_get_max_sectors=
(struct request *rq)
 	return q->limits.max_sectors;
 }
=20
+static inline unsigned int bio_split_alignment(struct bio *bio,
+		const struct queue_limits *lim)
+{
+	if (op_is_write(bio_op(bio)) && lim->zone_write_granularity)
+		return lim->zone_write_granularity;
+	return lim->logical_block_size;
+}
+
 #ifdef CONFIG_BLK_DEV_INTEGRITY
 void blk_flush_integrity(void);
 void bio_integrity_free(struct bio *bio);
--=20
2.52.1



