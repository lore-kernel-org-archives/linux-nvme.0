Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F72E606A326
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 17:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tzlnu35r;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=cbdZbGV0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gt6t4amSQLj/JxoMNqNjEqLGWx7piBMFNIChfiAWVEo=; b=Tzlnu35rg4bVT+UjfLDi9STto8
	Grc8JNt53DcuHUg5jAHEnwEiL/kSnvJcMPTGHY+3FycqJqE3j9jtZVne21bs63oEkzb7U2DassDHG
	HKaKyS2o5PG7LvW+TWkfs7grtiRYLPjZ6ru3CKuGvW5kXLLTF9V2KOIQ3FDCIa+aYfIYU8IajaNw8
	YtemzG02/Od/LlKtTMcbG6m/McV/qXJUB9KfcSvQuUI8zld6e2v70XY8jp70TLim4erG8Dw4UZ5xG
	MN0RYxoly50gZHaelFybyM5fvGzK0wVGFGz9FHETnfln6ii/K42nVoA4dTeC8IQKqEpjiFE0hGAS0
	rrh9inMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdADb-00000008QV9-3UOu;
	Mon, 14 Dec 2026 17:52:11 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdADZ-00000008QTh-3Sic
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 17:52:10 +0000
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAmXO3142022
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 09:52:09 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=Gt6t4amSQLj/JxoMNqNjEqLGWx7piBMFNIChf
	iAWVEo=; b=cbdZbGV0KTk55oVFbBMUir68G1Rg0pnIyjlbDGMPUdq7neZ0jEBgI
	9LCxoJaG3Ekxgz2kmEta5lbJOcs/k3IWPuWiEBHGVRTZoTOUCWbu+XTuK4rbyANd
	KhJHcLFrukJPdKJ1l7XpXVidtaWtwbSppohtur1SqJfwgEAHqbk6VD2Ezan9ijB3
	CobUAFyUzwRz8IJy7GTZlBVvwqAAiUall32bh8RC82FqhgpvcaOEZE+px9RixOJ3
	qbGSChcqCF1F43AU2QwWeXnOBR13kfoxFqLoooG0eiP+seDKPqBBcBHt/Xnx9DGB
	GRfWG53bpqw6cHDcOJOiD6O6TwPw5zPkA==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jhqsnybr1-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 09:52:08 -0800 (PST)
Received: from twshared116698.16.frc2.facebook.com (2620:10d:c085:108::150d)
 by mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 17:52:07 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 2A20C30AC43D5; Mon, 14 Dec 2026 09:51:58 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH 02/11] blk-mq-dma: don't coalesce integrity mappings
Date: Mon, 14 Dec 2026 09:51:43 -0800
Message-ID: <20261214175152.2978421-3-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261214175152.2978421-1-kbusch@meta.com>
References: <20261214175152.2978421-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfXytYzB6tg0S3W
 1ke7LTomhRHehBcjR6TNw5dSGuLAncC52kYmet9PJJsLln/AAM1wkIr7dYAWflp4kM6qI9aL/og
 eWYVD2kywc9luG7xA97FrRfaA4cEWI4=
X-Proofpoint-GUID: Pbm7AxhQ914B65bD8lZHz_1MLsZra1BM
X-Proofpoint-ORIG-GUID: Pbm7AxhQ914B65bD8lZHz_1MLsZra1BM
X-Authority-Analysis: v=2.4 cv=aen0Dhot c=1 sm=1 tr=0 ts=6b202cc8 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=kkcUborcUVj0H7zxAXTl:22 a=VwQbUJbxAAAA:8 a=rMJywy_Cj2s-HsxYqbEA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX/bHXwRcGow7M
 Y1iKaZtq6JbOrCi5GNZgret7JmP2U2FIAyWHWcCNrKACCqeackfxoLJ+jqlTLKXh8g3ezA5I41C
 +1zB5EMSyq9V/klcaqdXt25GKRMvmJEEwA+suUuPrcmdkqbebrpjauVu0jiqX6vEmufIk/59oOG
 LTqsTmFy4jbSiI0C3d38ShZ4Rw7tsww+XRuvZmeoYQpV2UdviAx2uPobG0053LvEDdaTQo30rQb
 wlwCe3YjCr/YQ+ThswVbdd41wsVwSWCfzTiRmueHscJdjFytXcqL54CcUBEriZNEaZAdOd9ffSz
 Qj4QuAy/Z+5jWgngh8vWfs+61PqjCz+6203SP5c29Eyjdkvt09ngG6HNpUK66THI9tbURpL6rCx
 EgrTTTZUZlMxOE03L2C4PHG7rp3VHAfAs1LGlbBmDf+hzRVCLba0PhBOfEbg4ckWza8ySG8G74O
 X42aGBQUh2mcLLeH5EA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_095209_982907_04C45876 
X-CRM114-Status: GOOD (  11.33  )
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



