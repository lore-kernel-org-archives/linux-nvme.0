Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA95606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 16:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RMIcmgJu;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=jv0qeOYG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JFZ6lQEDNcztHyh/7JibJGaxXupXwnNUbBIa0MCa4H4=; b=RMIcmgJuC7vfNcZ3qzIP5s8EwN
	ERqRHGKP2JoqsR5BXTLCcNH47t0NZJxwIwOX3fL2HT2Cd1uz7zo6KuoeirDq65vTkAqQqSxFDvztf
	XRd9xvHwmpNvcrcGSq119XyGiSugJSHguAzUATk0wGyafxARopomNr4zM0oILbVo/OOHI6sqAezBn
	7fDpNx+8+RpbfAjZvm59iBKnBcWP6gBfeG5xFCO2/v9Up4KiMv2Wjp7REkqXvke8kd1fQdYibd3Qq
	X0MVbxK9OJtrFwOOkvsRgE7JnVMi1xLtNUs0ZcUySRA7qrrL59nAdNG2In44fhT3YkzJyWwJvsmye
	kRgbWPVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEWB-0000000HPIr-3HmZ;
	Thu, 17 Dec 2026 16:39:47 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEW7-0000000HPHW-2xR7
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 16:39:46 +0000
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG1ZGD3453916
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:39:43 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=JFZ6lQEDNcztHyh/7JibJGaxXupXwnNUbBIa0
	MCa4H4=; b=jv0qeOYGkIxA1Q/bmjwwkZIQJRRjYn4Bqo+9kh2prbrnIh4unJ87V
	fUmZDqQtAmuvDzl8ZJIDGfMTs38fJtiLXnnCZkr6qVFTlxFEmWYenqDbl5taOyZN
	7U1Y76Mt+Vne+s/8r4WkBwe1IWRnUIJ7lr9Snys4Dlp7o/IJl39jaBUP+tZOBivi
	FAOO6EjpnNCQ6CDgpq5SvFOt0d9SD8W/vniru7VvxKAUx2xgvw6OU1GZzGrOeOk0
	OSi2t/Si8vFuHGXGRZ81BJgujh4hBxJyDYZ6K2R3LKVxlHG/lalTB/QXZA9vh+5V
	IapkmxB+8xEid8R9hbEPHfF5jfC1ejwaA==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jkh83m9u1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:39:42 -0800 (PST)
Received: from twshared53479.51.prn1.facebook.com (2620:10d:c08b:7f::4fac) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:39:41 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id C2B4F30D72FD4; Thu, 17 Dec 2026 08:24:15 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH v2 01/11] block: stop integrity walks at the end of the payload
Date: Thu, 17 Dec 2026 08:24:03 -0800
Message-ID: <20261217162413.3308252-2-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261217162413.3308252-1-kbusch@meta.com>
References: <20261217162413.3308252-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Authority-Analysis: v=2.4 cv=fe04WEQF c=1 sm=1 tr=0 ts=6b24104e cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=8elwO82fXORLTBIkMd32:22 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8
 a=wvjc4QHKlFd-eSX0DKYA:9 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-ORIG-GUID: 6lDtdSC98HvZHlzIScvGTf5A_LyilvQz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NiBTYWx0ZWRfXxVdt9m6jPNX5
 B9vZmQO1G93DGYdi4qYcVak+eU98ZtY4ixaUC4UiWy0iNdlfS4x8N7VXNVKuhVpsvzIEkBhYTyV
 CTPqFvDhVP1GzVN6L4c5TDOHnY8uybUDC4Ks9mphx3KThNEUVbZSI4neNxSKZ1wnoeS7ETPV41b
 0CAUGuKJFvnTiLE3NBQxdo1EP+VtGkp9lfH/jpqoGHARCyO6yDrdEwVXkrjxFveEJrpnx3/w648
 JrWtdJFcT2PcXA8T2zBeZ5iVoJOX99mTKdtRelFj4ufjH35QWdM3Q31c648jakarWjxuvnKtELG
 0UFZ350VqDCN6RJNX+DAKMjIXFSiX7DERxgsT9edpQ0jTvbBwlc7Jnkq3Y1qvyOudzCo6sorYmL
 DpcukaZTgNQJ4oAsRB+iZE0GOY5zLpSUbj2foCu4xxY8sBxe3oXMYXwaTFdmSDvkJvJyjJrpwxg
 2lZZ8PQSLhxfDWL3wHQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NiBTYWx0ZWRfXyX+MM0Nsq7lC
 QxAyxMaB57obAiEWOmAL1VlyHlG8RLozkGhY5lF/c/2zizdps2o9/TGN0y7Xiu2ZiRc2S0F5FAH
 1TFC/mtVYarx5Wba6j23VG+T2iFH2FU=
X-Proofpoint-GUID: 6lDtdSC98HvZHlzIScvGTf5A_LyilvQz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_083944_737462_6E263DC8 
X-CRM114-Status: GOOD (  14.77  )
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
bio chain and dereference a NULL payload on a second bio. User space can
build such a request with a vectored command whose buffers have
different page maps, like system memory followed by p2pmem, since bio
extraction stops at the pgmap change. Stop the walks at the first bio
without a payload.

Fixes: d2c5b1faccd5e ("block: provide a request helper for user integrity=
 segments")
Fixes: fec9b16dc5550 ("blk-mq-dma: add scatter-less integrity data DMA ma=
pping")
Cc: stable@vger.kernel.org
Signed-off-by: Keith Busch <kbusch@kernel.org>
---
I submitted a blktests patch that triggered the kernel patch here:

  https://lore.kernel.org/linux-block/20261215171524.2631442-1-kbusch@met=
a.com/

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



