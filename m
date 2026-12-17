Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCBD606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 16:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s8D8v1C2;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=DyDkrXeX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gt6t4amSQLj/JxoMNqNjEqLGWx7piBMFNIChfiAWVEo=; b=s8D8v1C2AtrbHm6IL5pbLnHsjR
	2xkhuHohxolSb4UDYVF2gMZbNl5EgFYMiSLM5lhQn0HEkoixF7wNPzbl0Vs9IhbML2sjNVXKij+tu
	8HS9EoeuFoAR3mGo9BG0pzHrwG4w14sMK1ME3Tny3KDf70XbFDD6Y6rRbEOB/z8JB0swwoS0gxOuZ
	GKgNnTraFdSP4VuRSntZ7Z9QfbvqFTHkOJoQaLj2VdtDC/2oQVo8z15vxE0pgKucjfIdRYEtyJY2U
	IOJmSeu35byvbrJmjtfzdl138IDtEwLNUXjz6kGy2E3+3hBnwxFfOIv2y7qfpaAbpQ9Uowow+c4D0
	5dMNLxEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEZr-0000000HPoo-3m2P;
	Thu, 17 Dec 2026 16:43:35 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEZp-0000000HPoB-2EdJ
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 16:43:34 +0000
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG2D70447746
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:43:32 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=Gt6t4amSQLj/JxoMNqNjEqLGWx7piBMFNIChf
	iAWVEo=; b=DyDkrXeXzy2fb2sNHsRs6VpppOPW4fg+P/tabP53YfKd513DItVrp
	07GmPBMt6/TFh5ueP5C5gOrzXVQJuG1q+RrR+LYld0htntPlMTp9Q21VfNu5YGFC
	VY1A2iwGYrOi1E3inkxMT5mLdWPQzDEXwPpIl1SX9bnYaE3bvNnZb8lvpJG+dnuC
	hIAtKTNG4ZcvET/kjO1H68OCn1Fnx017R5CWOWv6aGqlMMyPSyTiD96IwKZFBCtU
	/NyUM8OJ4hrk7FRMo16KMawIyaQp1xnJ7q8BSKSMQZxCFnCjrwJBxznb/s0r1F17
	t0KiEB2vZhTBsJdBOojBxeT9Y2OOHiN6g==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jmad0305k-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:43:32 -0800 (PST)
Received: from twshared116698.16.frc2.facebook.com (2620:10d:c0a9:76::600c) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:43:31 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id C812930D72FD6; Thu, 17 Dec 2026 08:24:15 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH v2 02/11] blk-mq-dma: don't coalesce integrity mappings
Date: Thu, 17 Dec 2026 08:24:04 -0800
Message-ID: <20261217162413.3308252-3-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261217162413.3308252-1-kbusch@meta.com>
References: <20261217162413.3308252-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NiBTYWx0ZWRfXz8FI+fdA16Up
 rgG6/GfokZkGRUwIOVGq8/KATIL6vQaQYzzu9ugUJQv+vNWpzO1zrZCkeGaT0cRAjmzUCt43Nlw
 ZK8gHUlE9NkhWI0iTUx2aEzrsI3CbkvX+Dhz3sRISRZWDc98PmlxSA2YtEziXIGNelAfn1sYXIw
 YIazJeS2NMGkasU4mIvSqJSL/aHKZXu15AIpObO47FqkXgAVVbJdtfY0ifT0XSWgU9iNdapv+rM
 QvnXUaK4H0qzeX6H7MAeYlCntyTlOvGUOPP+d5FQ5RyvHbiyDAnlpgiUKhnsKnGqd7rVRtKddym
 VVqT4C7BEzjmb0iUMVhiZJyZXQU4K/UDqL/YkeWA58IXSXZVJncirCTg81xWua/Kn5fI2GKpIGR
 NNDSn5XgCf0hnRjPPd6jvFBTnioKhA1poaCa81+LS00DrRkOiMmPTcZhSWY1NPHdYe+IIcNERLY
 qXdR2K09BZszo5tFRGA==
X-Proofpoint-ORIG-GUID: _uvRcToOTRauzBSIVZqQVwCTWcHDYVU8
X-Authority-Analysis: v=2.4 cv=dt5OmFg4 c=1 sm=1 tr=0 ts=6b241134 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=JnKecZnUtZousrUlYMGU:22 a=VwQbUJbxAAAA:8 a=rMJywy_Cj2s-HsxYqbEA:9
X-Proofpoint-GUID: _uvRcToOTRauzBSIVZqQVwCTWcHDYVU8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NiBTYWx0ZWRfXzCRTC7n3OIJQ
 ucC9Kp5mMr1SKdmbuezZNsxEWfyec8bWJiGVw34BQzpTBvMJ9SwbrkiFmNfIOivlEjjguS+eLOR
 lYsPPXiXQr+jMnL7AD3bhSawIonEqQs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_084333_689747_8AB415C6 
X-CRM114-Status: GOOD (  11.01  )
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

The IOVA path requires every segment after the first to start and end on
the IOMMU merge boundary. The request's gap mask only describes the data
segments, so integrity segments that aren't aligned fail to link once
the data allows coalescing. Map integrity segments directly instead.

Fixes: 2f6b2565d43cd ("block: accumulate memory segment gaps per bio")
Cc: stable@vger.kernel.org
Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/blk-mq-dma.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/block/blk-mq-dma.c b/block/blk-mq-dma.c
index aa578d98233bc..5f17d8c2058c9 100644
--- a/block/blk-mq-dma.c
+++ b/block/blk-mq-dma.c
@@ -199,7 +199,8 @@ static bool blk_dma_map_iter_start(struct request *re=
q, struct device *dma_dev,
 		return false;
 	}
=20
-	if (blk_can_dma_map_iova(req, dma_dev) &&
+	/* the request's gap mask describes the data, not the integrity */
+	if (!iter->iter.is_integrity && blk_can_dma_map_iova(req, dma_dev) &&
 	    dma_iova_try_alloc(dma_dev, state, vec.paddr, total_len))
 		return blk_rq_dma_map_iova(req, dma_dev, state, iter, &vec);
 	memset(state, 0, sizeof(*state));
--=20
2.52.1



