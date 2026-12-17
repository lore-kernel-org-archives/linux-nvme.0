Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2748A606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 16:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mCKUI5/T;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=WHMFr1hE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=//YRtibT47Yr1n/WYC3L3klFdAI6krNcm8CSVXlnwMs=; b=mCKUI5/TqhdYuWSDXZB5ITFaX0
	pbdmyjBpVjVX/AlrMqAJBCE5/B2AVOd2/EODKUHc1hwRKWF3UDf1RWWdzTGz7fxv8aXy37J3HJEQc
	EVceiJCbASl7vy8Mn7QezEcR33VPS94p2AqNRxr8PWu+D3kZTgJfsl7OIUDDlt4Dew6IwXBmAmz21
	tWh/BGa7iQL1CetrszfM5lGqKniyxcwxCAVAovYsoqiq89fcM8MVtHv2LLhAFAaqvSUOevaQdDS8A
	PBJkXGrZMqsn/d80kWNtoobNMhg56joTQxw936mZ55RJqRrhcf3BFEPZs3+P+KCf0iCvbW6boeD9F
	C8FLWYUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEHO-0000000HM0O-3Ir0;
	Thu, 17 Dec 2026 16:24:30 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEHG-0000000HLtD-0Z89
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 16:24:29 +0000
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG1gwk3545110
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:24:21 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=//YRtibT47Yr1n/WYC3L3klFdAI6krNcm8CSV
	XlnwMs=; b=WHMFr1hEYaECBLEqpXkbu7EFXOQmMQDa50tXE0yr2HNMgHBLcpXEe
	YZ6LMGbzsTNow6C9geMJRSA6reVp6ZKEInWROORqpXPUqJzIJfRg8yz3YYu+rkIW
	K9FZS3La1VF/xKaa4rCoGD1oPuThFYQwMB7gePsRtq4qGqvNn/9CW2ls3Cj/5ZdE
	BrURhTobCAcw2XDq/7sHaBgZQsoktUODDU6/qFmRaKj711c8bCfr3WvO+02/lTha
	fyx6jfXZQz15qkADFbupPACPLUZ/J5WOHeoXG4rsKnUFaf8/oRuvnJwDwSY9Amwn
	QtJyS55Sg8VmS0je4NN01uJzayDhGPlZQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm5bxc6ya-9
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:24:21 -0800 (PST)
Received: from twshared0334.02.snb1.facebook.com (2620:10d:c08b:7f::2ddd) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:24:18 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 037BE30D72FE0; Thu, 17 Dec 2026 08:24:15 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>
Subject: [PATCH v2 07/11] block: don't bounce user integrity that can be split
Date: Thu, 17 Dec 2026 08:24:09 -0800
Message-ID: <20261217162413.3308252-8-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261217162413.3308252-1-kbusch@meta.com>
References: <20261217162413.3308252-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfXwSi2Z1iXuoxf
 bJDYC3+L9xIRYYBekVYlzZfN98CN0TUKPKsPlY2wsKSBktECWiePN7bRdbaQrNELE3XFPVhtmzK
 QLgCd7qXA3jcGOdWRRHcMZhLT6Roh+s=
X-Proofpoint-GUID: sMnKnuwukju72e3gBCsqlAUprgzCg45a
X-Authority-Analysis: v=2.4 cv=XPCl2ghE c=1 sm=1 tr=0 ts=6b240cb5 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=4h92JMTCafKA-fb_NiOh:22 a=VwQbUJbxAAAA:8 a=SlEGhDIcv-CBt-JTGPkA:9
X-Proofpoint-ORIG-GUID: sMnKnuwukju72e3gBCsqlAUprgzCg45a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX3kX/dZINOKam
 451DxqiQqL+nC4bdDopVv7tFMJiZBeWMWAX21ef0IRWjK87BKcgYEsKHv9FSDW/wWYl318/VpkN
 Y3PpfxipyTI2LES1Dgsim8Ia/nlyzB8rLc4i/CkfrKByLyMi7ch8xHqV6YZb+GxFEf6gGKeafFm
 wt1m76Rgl3dbfcOXz+Mnz66XKsn8p3/BHtFfeg9ihI5u13b5T78RUyBAw4srhDOdlZxoUQPRk2O
 6i+1UqvQBcjXuIPMbb1hdFPY83jH/oryGzVCC3aEO0aFUxgMdcVMNu2MrWdmuhjuZRUmItYMQUG
 kuK+r5Lcuuv1NBPzFhHmtp1uhpH4I905B+E7B8/PsdwRKwd01sQtt0um95SpqskTCH2wf9E0iqJ
 awzN7ARs5gKI+EhitCs0hdnRDN4LFJn4x6RHWv+ASN2lJ/dOdXASbeDuTfpNPvHyHVP/O4FNWIj
 HDQo3XA0AAAYDNI/tdA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_082422_178811_9661A986 
X-CRM114-Status: GOOD (  15.60  )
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
 block/bio-integrity.c | 27 ++++++++++++++++++++++++++-
 block/blk-merge.c     |  8 --------
 block/blk.h           |  8 ++++++++
 3 files changed, 34 insertions(+), 9 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index 0aeece747f207..634b8beea71c8 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -440,6 +440,30 @@ unsigned int __bio_integrity_max_split_bytes(struct =
bio *bio,
 		     UINT_MAX);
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
+	/* nowait bios fail with -EAGAIN if they need a split */
+	if (blk_op_is_passthrough(bio->bi_opf) || (bio->bi_opf & REQ_NOWAIT) ||
+	    !queue_max_integrity_segments(q) || !unit)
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
@@ -504,7 +528,8 @@ int bio_integrity_map_user(struct bio *bio, struct io=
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
index 3db14f2c7d9b5..15c8931fa5e57 100644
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
index f8abee79c2cc7..7a72eacc63cff 100644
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



