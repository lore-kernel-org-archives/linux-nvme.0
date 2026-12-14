Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9B5606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 17:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eARTaONp;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=bRwrZjUv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nIRBR1E/GmvKWEW3EQpfcCyDuqiYEaWAAB5txgtXYck=; b=eARTaONpZSjS43aDx/s/yL5bjl
	CaXM/4wB11MEmLzcaejyzHI/gRh5reUmQhyYQN3VEigp2gxzNnqy37x/DD/+cSZ9mdsgXnpxs7SsH
	1MJaJ+RurCqzslLqgMXPbIoTg+ZO08GADKMR6l4e8t3lW2ig1nnbplMSDHTVHN0LYIn75ex3/VPxW
	hHWe70UcvH6XmOO8UPMJXugOX6VvkDAHLBB0eM4g5d0Wch7gpVcJ4lcBEJj98aw7VawjMaMEGrdi5
	a0Q9P9Pcr7loKL0/r8lFgJBxxjNV7JttLQiGQs4HRTX5okyG6Bvr26Spyr5m5v3pzxcY4W+tLNI+/
	4tPn0zFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdADi-00000008Qbp-1hfm;
	Mon, 14 Dec 2026 17:52:18 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30] helo=mx0a-00082601.pphosted.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdADg-00000008QZ4-005J
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 17:52:17 +0000
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAi7G2027808
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 09:52:15 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=nIRBR1E/GmvKWEW3EQpfcCyDuqiYEaWAAB5tx
	gtXYck=; b=bRwrZjUv+eh/aL94kNxQPSEipXNajaDqYn88t5MOQJN4a0hyyupKQ
	Vxw5VlZos9Jb82oiJ1kultui4TFTKbBneg8IHGT4gwBt3vg0XyLDh3ZKyD3AbJjf
	8L312zjdG50WCLRuZSfMgoYfDeT7ZOen8vhLNXW0yQqHw2WBtS5qX4jixt/8OL1f
	ZS/OIusZ42ctG+Ou27qgvBFoON97x3YQNJzlEt9H3uU6u7Fv3zbUCDCPVQKSpje3
	F5XlBWIsew3R5qWDnHUyx1kwckHqpGUoA2L3IvDDxeHh7uNz6AgHHplx9cR5adtD
	S8l55DR0GpzkHTBy1vbnn8mOzCahiEZrQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jh2msaw5h-12
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 09:52:14 -0800 (PST)
Received: from twshared16294.02.snb1.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 17:52:09 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id C687630AC43E8; Mon, 14 Dec 2026 09:52:02 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>
Subject: [PATCH 05/11] block: cache the integrity segment count
Date: Mon, 14 Dec 2026 09:51:46 -0800
Message-ID: <20261214175152.2978421-6-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261214175152.2978421-1-kbusch@meta.com>
References: <20261214175152.2978421-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Authority-Analysis: v=2.4 cv=GuPXaU1C c=1 sm=1 tr=0 ts=6b202ccf cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=855S8uPTkML1Oy45N9_h:22 a=VwQbUJbxAAAA:8 a=5eOsXOfKQk_PVU25nGIA:9
X-Proofpoint-GUID: LWz9zZi7vtXeMJ7DX08AzoQsVdmQr45q
X-Proofpoint-ORIG-GUID: LWz9zZi7vtXeMJ7DX08AzoQsVdmQr45q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfXw13udo7iUauB
 lEL576b93vBS6Od3AYx42dGR3IDd6zf8Mjqm/RagkY4QfHGbzA27VuUEThVZRQqaJyJGE0dqkL9
 WncakZrMZ2ceopUZQwtqNOSTsXKC/Yc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX82AMpzUmI3HF
 dfZePaWpjinzk63H/kCAKLlgCKUc4jYXqZ/EJ4AqxUsVenOypLkYV2eVLZVscOF4DFTnpl5uS86
 5eHBYjI3dpDbX7ZEM5HOhNCg0F2WiJvRiP4bGIUcHA1gqDIQncM3rnLxUTSJE7m1GU7itFnx1P/
 CSF36oaZpUbmy7hEEMlRjtYi/c6VMISioYglqbc84YleXwXlacuHUAO/HSzK43MlpwEF+UXjirz
 wTE2404Yr4322v1Oj0Wf30ePkFW5hcCKJLiIWyVS7fwTmuKg8dujljwHh2G6DYPm2xZ/SoLmtrx
 mb7FecVifr5YMI/ESKhCJxBbNQ6hW7vkO5svdA/LoyCe+yZbc56QbpOfRp0WpFZh/w3AGp1SMC2
 YoyhfSrUmTb5EgQFffYc4pJIHk2aLCjUL3fE2RGv+egDaWoHOKHoXtl0qGjh9l47wmxSA9rFwzW
 20In9NYeRJqPMyB8vhA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_095216_159880_7FB653FC 
X-CRM114-Status: GOOD (  15.95  )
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

Splitting already walks the integrity payload to count its segments.
Save the count in the bip, and set it wherever a bip is created or
trimmed after splitting, so request setup and merging don't walk the
payload again. Passthrough and cloned requests still count directly.

The new field is put in a pre-existing hole in bio_integrity_payload, so
this does not change the size of the struct.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/bio-integrity.c         | 4 ++++
 block/blk-integrity.c         | 2 +-
 block/blk-merge.c             | 3 +--
 block/blk-mq.c                | 3 +--
 block/blk.h                   | 2 ++
 include/linux/bio-integrity.h | 1 +
 6 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index 7a3d57f67c564..fc6f3671092ba 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -88,6 +88,7 @@ void bio_integrity_alloc_buf(struct bio *bio, gfp_t gfp=
, bool zero_buffer)
 	}
=20
 	bip->bip_vcnt =3D 1;
+	bip->bip_nr_segs =3D 1;
 	bip->bip_iter.bi_size =3D len;
 }
=20
@@ -414,6 +415,7 @@ unsigned int __bio_integrity_max_split_bytes(struct b=
io *bio)
 	unsigned int segs, bytes;
=20
 	segs =3D bip_count_segs(q, bip, max_segs, &bytes);
+	bip->bip_nr_segs =3D segs;
 	if (segs <=3D max_segs)
 		return UINT_MAX;
 	return (bytes / bi->metadata_size) << bi->interval_exp;
@@ -587,6 +589,8 @@ void bio_integrity_trim(struct bio *bio)
 	struct blk_integrity *bi =3D blk_get_integrity(bio->bi_bdev->bd_disk);
=20
 	bip->bip_iter.bi_size =3D bio_integrity_bytes(bi, bio_sectors(bio));
+	bip->bip_nr_segs =3D bip_count_segs(bdev_get_queue(bio->bi_bdev), bip,
+					  UINT_MAX, NULL);
 }
 EXPORT_SYMBOL(bio_integrity_trim);
=20
diff --git a/block/blk-integrity.c b/block/blk-integrity.c
index 8bd31c0fafd82..1ccaaa9b45796 100644
--- a/block/blk-integrity.c
+++ b/block/blk-integrity.c
@@ -189,7 +189,7 @@ bool blk_integrity_merge_bio(struct request_queue *q,=
 struct request *req,
 	    bip->app_tag !=3D bip_bio->app_tag)
 		return false;
=20
-	nr_integrity_segs =3D blk_rq_count_integrity_sg(q, bio);
+	nr_integrity_segs =3D bip_bio->bip_nr_segs;
 	if (req->nr_integrity_segments + nr_integrity_segs >
 	    q->limits.max_integrity_segments)
 		return false;
diff --git a/block/blk-merge.c b/block/blk-merge.c
index 3a1aa45e6930f..0eaafa06744c9 100644
--- a/block/blk-merge.c
+++ b/block/blk-merge.c
@@ -619,8 +619,7 @@ static inline int ll_new_hw_segment(struct request *r=
eq, struct bio *bio,
 	 */
 	req->nr_phys_segments +=3D nr_phys_segs;
 	if (bio_integrity(bio))
-		req->nr_integrity_segments +=3D blk_rq_count_integrity_sg(req->q,
-									bio);
+		req->nr_integrity_segments +=3D bio_integrity(bio)->bip_nr_segs;
 	return 1;
=20
 no_merge:
diff --git a/block/blk-mq.c b/block/blk-mq.c
index b33d9ddae4b94..3060eb093a6cb 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -2747,8 +2747,7 @@ static void blk_mq_bio_to_request(struct request *r=
q, struct bio *bio,
=20
 	rq->nr_phys_segments =3D nr_segs;
 	if (bio_integrity(bio))
-		rq->nr_integrity_segments =3D blk_rq_count_integrity_sg(rq->q,
-								      bio);
+		rq->nr_integrity_segments =3D bio_integrity(bio)->bip_nr_segs;
=20
 	/* This can't fail, since GFP_NOIO includes __GFP_DIRECT_RECLAIM. */
 	err =3D blk_crypto_rq_bio_prep(rq, bio, GFP_NOIO);
diff --git a/block/blk.h b/block/blk.h
index da95ab3acf3c4..db935689614e5 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -470,6 +470,8 @@ static inline struct bio *__bio_split_to_limits(struc=
t bio *bio,
 		if (bio_may_need_split(bio, lim))
 			return bio_split_rw(bio, lim, nr_segs);
 		*nr_segs =3D 1;
+		if (bio_integrity(bio))
+			bio_integrity(bio)->bip_nr_segs =3D 1;
 		return bio;
 	case REQ_OP_ZONE_APPEND:
 		return bio_split_zone_append(bio, lim, nr_segs);
diff --git a/include/linux/bio-integrity.h b/include/linux/bio-integrity.=
h
index a954c97be0b33..9d5b57a36dcfb 100644
--- a/include/linux/bio-integrity.h
+++ b/include/linux/bio-integrity.h
@@ -27,6 +27,7 @@ struct bio_integrity_payload {
 	unsigned short		bip_max_vcnt;	/* integrity bio_vec slots */
 	unsigned short		bip_flags;	/* control flags */
 	u16			app_tag;	/* application tag value */
+	unsigned short		bip_nr_segs;	/* cached segment count or 0 */
=20
 	struct bio_vec		*bip_vec;
 };
--=20
2.52.1



