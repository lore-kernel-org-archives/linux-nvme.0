Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADB4606A329
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 16:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hK0D0+1S;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=hM1v2vPu;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Z6zLouL+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Wjj0DPAnbvwQpH/8wGrb6OzIpvVZgX6iDomG6JU4wM0=; b=hK0D0+1S6ARFxlAhgDV9qm4iVI
	ue1UYMY9CeA7b08ka98tMnzi6OO59FVPcyORLyM2H4wrjMEzoSySIiyTECzSm1qi+wwIj4oisxIAK
	xflxvg3/WTmzzf8l8j0iEcDtcPeGmmRTCmKYX0rlUFvP2P7fQLdMPDZdrMtYZ9w7Pl33a3ADpXyeG
	Q7Eag9WdYIqR+nlR9N/a2tMC2Dzh550rNvWZBhkd/e8Ack1ms2rREGVzHamTVcNhhiUOB+KwhXnED
	kch5OSOa3qVzZBCV8WtMebe/BWArsq5YlhaNyCncd3xLJ5MPd+s9cvTC1hI9InDwfvFdhD3OGw4TY
	BCpVVk/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEHa-0000000HMC6-1HzW;
	Thu, 17 Dec 2026 16:24:42 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEHS-0000000HM4B-47at
	for linux-nvme@bombadil.infradead.org;
	Thu, 17 Dec 2026 16:24:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=Wjj0DPAnbvwQpH/8wGrb6OzIpvVZgX6iDomG6JU4wM0=; b=hM1v2vPu2+/4/cFelk6UOtba7s
	tyoSzNABZORVfxttUX5wAJx5psXRQC0X2oENyyDXNhZ8b5EN10M5HW+mT1UsXXtcChZtWyyYkDGK1
	gWPunL00RBQoCfhMb87P/nb4Ao5AFp8taG4+g5KfGAuiBagEJAtDeWMMPsLOEvtMyWENifC0CKAUY
	YXGILUmkATUi7sx+xTi+x6AeLpmOwdwixZLQl2lnyC13fN75C4AsnoZ500QFhV18Jom376Y2u+cJ7
	Gs7yt7yh2VMZu39rCb/ndN1ynUsPDeHaWNH/5AseJmJEgkTOYQa7EW1zvQKa7N1mrZ7DXfMFALN9X
	Gwl5qv0w==;
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEHP-00000007mB1-01BG
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 16:24:33 +0000
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG1gwu3545110
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:24:26 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=Wjj0DPAnbvwQpH/8wGrb6OzIpvVZgX6iDomG6
	JU4wM0=; b=Z6zLouL+6bhryEAF4xQFxt/BXGbaxb/kwkdXI5CltwsGpLF1ecOuN
	Ss7NzIzEjiJDWdXYfTcqgKGjfYeF7W/LaLawr1Ell0z+qMf8jH6d5HVZWLdiS1Ob
	vSZk/JmeGej3GL4VwScWBaw/44s+LEyB3Y0Z5r/foB57PCDlQCz9oD7eOcdRtTLD
	OFZ5TJ/B85SenDcb3xC4Q/O+3GuMCIBZduEwujBWiizpf3UBnLGadgp7gq+OSZc5
	2fdkowZHoUsYt1tXcvS1SnMY3WRX1YSQ6vTv3X+uXm8GGGOmMgiTHGqRZIK2p+m/
	eyv+TYde9ZsCnxqbiLQAnVffBirzp4qDw==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm5bxc6ya-19
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:24:26 -0800 (PST)
Received: from twshared77365.15.frc2.facebook.com (2620:10d:c08b:7f::c847) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:24:23 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id E8F9530D72FDC; Thu, 17 Dec 2026 08:24:15 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>
Subject: [PATCH v2 05/11] block: cache the integrity segment count
Date: Thu, 17 Dec 2026 08:24:07 -0800
Message-ID: <20261217162413.3308252-6-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261217162413.3308252-1-kbusch@meta.com>
References: <20261217162413.3308252-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX6jzQJbRpxrJq
 a+I6hONotS0EJBALTSolMEJCRfc2Wow6g2Et3Zqztfeqccbs1nO3SfY1TMvTFYbRoSBeGzDY+UE
 mgxNnWZYMfZetlMNdw7tRHaFdrSCqDk=
X-Proofpoint-GUID: xzsKE81ufLD-C1DPkRMVGCPZ7iHWTJzY
X-Authority-Analysis: v=2.4 cv=XPCl2ghE c=1 sm=1 tr=0 ts=6b240cba cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=4h92JMTCafKA-fb_NiOh:22 a=VwQbUJbxAAAA:8 a=62WSDkdKuMvYDAeUXEQA:9
X-Proofpoint-ORIG-GUID: xzsKE81ufLD-C1DPkRMVGCPZ7iHWTJzY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX6e5KN/ym7u0i
 6zFwqj+5mNwErqaagvQm4q9WY5zJjHvUKGKQb2TCtjR3uHul7TMwuIcge1HsdLKEjUC4YN2S57f
 SE85Z5pz+EelsifKXeD/mnGOVenK9geVNDuaNr3HKmZr3oMAQTLJ9skLVc7TLfdwrrO3J8etiId
 UQ8B/NiK640nlZujtAAw1MiZL+Bn4hYfb2dumN6Id8KppMv8WXuGkYvSQQvG/4wHb3CWZyXtGBk
 QIXXtp56jdcLHU9XzV9AERkXZFPTVQzEmh0jNDNGnhpGA21ny2e8DfT07ZXapCVt1f+nG4fwomM
 o6z02aSpToc1kQCc8TqjPd1Drw7ptfH9WRcwfH6FaEaE82n7jIRKPipgr1pOSZBwIeV61prUXbz
 Fb/njbFAuJfqLpz6Z5SCJDgYPxnhRu9Zapl7gs2XV3Ok3QSCOsmlCooG/pC1q919jk37lamPWpL
 Sv5n42WNYTu5Z/U3fYA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_162431_519548_2301AEC5 
X-CRM114-Status: GOOD (  18.06  )
X-Spam-Score: -0.9 (/)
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
this does not change the size of the struct on 64-bit.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/bio-integrity.c         | 14 ++++++++++++++
 block/blk-integrity.c         |  2 +-
 block/blk-merge.c             |  3 +--
 block/blk-mq.c                |  3 +--
 block/blk.h                   |  2 ++
 include/linux/bio-integrity.h |  1 +
 6 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index f471f030b6e7a..a4c7646cda9f1 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -17,6 +17,10 @@ struct bio_integrity_alloc {
=20
 static mempool_t integrity_buf_pool;
=20
+static unsigned int bip_count_segs(struct request_queue *q,
+		struct bio_integrity_payload *bip, unsigned int max_segs,
+		unsigned int max_len, unsigned int *bytes);
+
 static bool bi_offload_capable(struct blk_integrity *bi)
 {
 	return bi->metadata_size =3D=3D bi->pi_tuple_size;
@@ -89,6 +93,8 @@ void bio_integrity_alloc_buf(struct bio *bio, gfp_t gfp=
, bool zero_buffer)
=20
 	bip->bip_vcnt =3D 1;
 	bip->bip_iter.bi_size =3D len;
+	bip->bip_nr_segs =3D bip_count_segs(bdev_get_queue(bio->bi_bdev), bip,
+					  UINT_MAX, UINT_MAX, NULL);
 }
=20
 void bio_integrity_free_buf(struct bio_integrity_payload *bip)
@@ -421,6 +427,7 @@ unsigned int __bio_integrity_max_split_bytes(struct b=
io *bio,
 	segs =3D bip_count_segs(q, bip, max_segs,
 			bio_integrity_bytes(bi, max_bytes >> SECTOR_SHIFT),
 			&bytes);
+	bip->bip_nr_segs =3D segs;
 	if (segs <=3D max_segs)
 		return UINT_MAX;
 	return min_t(u64, (u64)(bytes / bi->metadata_size) << bi->interval_exp,
@@ -593,8 +600,15 @@ void bio_integrity_trim(struct bio *bio)
 {
 	struct bio_integrity_payload *bip =3D bio_integrity(bio);
 	struct blk_integrity *bi =3D blk_get_integrity(bio->bi_bdev->bd_disk);
+	struct request_queue *q =3D bdev_get_queue(bio->bi_bdev);
=20
 	bip->bip_iter.bi_size =3D bio_integrity_bytes(bi, bio_sectors(bio));
+	/* blk-mq recounts bios remapped from a bio based queue */
+	if (queue_is_mq(q))
+		bip->bip_nr_segs =3D bip_count_segs(q, bip, UINT_MAX, UINT_MAX,
+						  NULL);
+	else
+		bip->bip_nr_segs =3D 0;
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
index c5be4bd7e0ed4..3db14f2c7d9b5 100644
--- a/block/blk-merge.c
+++ b/block/blk-merge.c
@@ -622,8 +622,7 @@ static inline int ll_new_hw_segment(struct request *r=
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
index 69da6dc161a66..f6eb1d636dd52 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -475,6 +475,8 @@ static inline struct bio *__bio_split_to_limits(struc=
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



