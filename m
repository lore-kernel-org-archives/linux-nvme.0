Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A73606A324
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 18:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tXqUS1EB;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=XSlEMwnj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zyPPwt8zOnpFWHoAzM0K7PEbSopiSHzQrtpoGubGFmA=; b=tXqUS1EB2TXgdCgV9H8IAcugzk
	GjGb2DnF4SR+SSqOOBnkWOmcSx95P9ep/GUSJDhDuaVHq5sEzBaK4AtCJhvDw/LR1tCPpGn+12hgu
	zmxUGyCRQqScOGE7+fVjZMhsRVNGZZyBnTSWA0YxIJNyktN7ZmCkR6rQf12N6k9gD2805q/lIG/tM
	wpz5uOY4G+DY/0gLdePzYuuCOsoW0YulezKJhbjc6+UL88AQE4Y/Gmwk4bQvOgygZVBX7Kbfn5RLx
	fBe58rCrh5jdjKb/EYbh9d9VmNwvw/PGNTWfNSnE/W10qqfdtZTJ4AghYH59KIWH0NZi70Tuf+XR2
	JmBmbijA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAWw-00000008TLD-29Zw;
	Mon, 14 Dec 2026 18:12:10 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAWu-00000008TKe-0rso
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 18:12:09 +0000
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEG9dGk2909759
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 10:12:07 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=zyPPwt8zOnpFWHoAzM0K7PEbSopiSHzQrtpoG
	ubGFmA=; b=XSlEMwnj4gFw8YiBgQ6MKuYbdIlUho5wWXmXJzMpi15dIxUPypHrj
	rrwRRqnqQMZAZBafhwA5QhDfQEGmKN8HDA103kTA2pB86MUi2Pj894QTDobE15NF
	2br1n4zEBHG08QTHNy4TOxSBPQaQbhmRYbmeq9jWWMQ081l9xoJbyp87yJYrw69n
	CCgQltAh0Nnmz3ggCRW+ae5dm8mmV6y1Xd7Dfh8jCZ3vBaTJQ94yHu0KwIseVuRT
	co24PFvz1CyhdLmFTP69YtUO0Gr0eju2y2tMbVbu9X4ar+6v0qWNxJFiugC1edjl
	HTHRFw9ovNlIQ17cNL1PYnsJ4NqTwTXLw==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh2f231vv-10
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 10:12:07 -0800 (PST)
Received: from twshared43513.53.prn1.facebook.com (2620:10d:c085:108::150d) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 18:12:06 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 980C330AC43AE; Mon, 14 Dec 2026 09:51:56 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>
Subject: [PATCH 01/11] block: stop integrity walks at the end of the payload
Date: Mon, 14 Dec 2026 09:51:42 -0800
Message-ID: <20261214175152.2978421-2-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261214175152.2978421-1-kbusch@meta.com>
References: <20261214175152.2978421-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-ORIG-GUID: Qf5cN6KkO4wH4j8a849NrNi2660NQhji
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfX9cshXLt4+ciG
 hOSNjbpWg52bJ2tuypzgsXaVkfBnn2mN7dNMZuJfoD12DqPCbIjT/mvK14cP1j0xeyElW8Lvgk5
 B7mb4o2bh1J9Dj+JV1IzxBNUrfUUXMM=
X-Authority-Analysis: v=2.4 cv=Yp6a1IYX c=1 sm=1 tr=0 ts=6b203177 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=8elwO82fXORLTBIkMd32:22 a=VwQbUJbxAAAA:8 a=V50o_AHWBSVKaSu-nwwA:9
X-Proofpoint-GUID: Qf5cN6KkO4wH4j8a849NrNi2660NQhji
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfXxMPZH+mlGYD3
 BUTBkjlf1BQ/dnVpwe6aOUTZdjw93Uf1NJ1jFzD7WdZJWKjAg9/AVEQZhD7/zcqVHWNS2MhaXgg
 mgjEuui5uXo7yvZRB9YNqIxBNH5YrJu8Go3ZEE6Ms4DG0a+pvBMZD+xpsIr+rV13Jn67GgoUvjB
 fpMK4kwj2N3Yw72enaPXLtm09CCnEktNyFSdWMV8M8F/YxdUXJxWprOwRJXYMx/5E0kVaMXfup4
 wQD1iyOVuXVRduvzkQ5esZlxCotzi4Hd0HO7X8MelkAAz0ymg+KhbZGXEiYsR/tC0j0es14A7aB
 UN3FEsdzTW7QUn8sdw8f5t45kK7L5thDzbD1ZZq19wbyPHmpOdYJ1A8Phi+tKdrvQ6pGuQiPRyK
 /Sp/X/vDWcF9L1WinoaHMzkUiREGBdQ04BOXmT8JsDYE9tU9qAnIiALYn9LGalM8l/mPteOvRYb
 zqMX0PzU4NpimyS8JBA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_101208_271341_5A39221D 
X-CRM114-Status: GOOD (  14.18  )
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

Passthrough attaches the integrity payload to the first bio only, but
counting the integrity segments and mapping them for DMA walk the whole
bio chain and would dereference a NULL payload on a second bio. Current
drivers can't build such a request, since it would exceed the segment
limits currently used, but stop the walks at the first bio without a
payload anyway.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/blk-integrity.c | 32 +++++++++++++++++---------------
 block/blk-mq-dma.c    |  3 +++
 2 files changed, 20 insertions(+), 15 deletions(-)

diff --git a/block/blk-integrity.c b/block/blk-integrity.c
index 964eebbee14d0..8bd31c0fafd82 100644
--- a/block/blk-integrity.c
+++ b/block/blk-integrity.c
@@ -33,23 +33,25 @@ int blk_rq_count_integrity_sg(struct request_queue *q=
, struct bio *bio)
 	struct bvec_iter iter;
 	int prev =3D 0;
=20
-	bio_for_each_integrity_vec(iv, bio, iter) {
-
-		if (prev) {
-			if (!biovec_phys_mergeable(q, &ivprv, &iv))
-				goto new_segment;
-			if (seg_size + iv.bv_len > queue_max_segment_size(q))
-				goto new_segment;
-
-			seg_size +=3D iv.bv_len;
-		} else {
+	for (; bio && bio_integrity(bio); bio =3D bio->bi_next) {
+		bip_for_each_vec(iv, bio->bi_integrity, iter) {
+			if (prev) {
+				if (!biovec_phys_mergeable(q, &ivprv, &iv))
+					goto new_segment;
+				if (seg_size + iv.bv_len >
+				    queue_max_segment_size(q))
+					goto new_segment;
+
+				seg_size +=3D iv.bv_len;
+			} else {
 new_segment:
-			segments++;
-			seg_size =3D iv.bv_len;
-		}
+				segments++;
+				seg_size =3D iv.bv_len;
+			}
=20
-		prev =3D 1;
-		ivprv =3D iv;
+			prev =3D 1;
+			ivprv =3D iv;
+		}
 	}
=20
 	return segments;
diff --git a/block/blk-mq-dma.c b/block/blk-mq-dma.c
index b89f4e6a17c35..aa578d98233bc 100644
--- a/block/blk-mq-dma.c
+++ b/block/blk-mq-dma.c
@@ -12,6 +12,9 @@ static bool __blk_map_iter_next(struct blk_map_iter *it=
er)
 		return true;
 	if (!iter->bio || !iter->bio->bi_next)
 		return false;
+	/* passthrough attaches the whole integrity payload to the first bio */
+	if (iter->is_integrity && !bio_integrity(iter->bio->bi_next))
+		return false;
=20
 	iter->bio =3D iter->bio->bi_next;
 	if (iter->is_integrity) {
--=20
2.52.1



