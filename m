Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C43606A32C
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 16:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=smMehNbH;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=d85+vV+/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SKvf5xS09zEf8ZTOJZSV3r3FjjjSQt8qDGZnb5mVX5M=; b=smMehNbHLHFYTypkqL3uDodQWQ
	W9vOee2C+K6UcJ/+ZVlPZWALbSc0mgLhStV5+PN6IPSZ/QHQRrS7mvmWmD986EJEhz0RMUCeg/h5+
	2m5BnEfMbX2XZETBbAmZmaxhimaxj0XraTgNH+d0/R7UKvF7Hk3OoHEZxVJGYOuszsp7dMNcncrWK
	EVJw6w+hViCI/boGj69y386XIwfoCVMZaAruOGUJT5ovMh8ynhn97Vo7ahozBq6WdrsUdkEhAJ94Y
	9s3MzUKANINsG3jsawTvjKaNpUCv3DgeRHHLXSzvQ1mHSey4tNPKRMx+mOea+xYXv+0j/hbRYDhRV
	lUA1ufkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEHS-0000000HM3n-0a8j;
	Thu, 17 Dec 2026 16:24:34 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEHH-0000000HLuG-284F
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 16:24:30 +0000
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG1hRD572519
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:24:22 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=SKvf5xS09zEf8ZTOJZSV3r3FjjjSQt8qDGZnb
	5mVX5M=; b=d85+vV+/3ICAM7o/xUKDsFNBH2XEFt65jQirtjB4gvnv480o12nyH
	2glWHAn5KD/o84AaAnutjlIrn7BGozUdSZbK80uB9fOoSMVawN5wLom8LDBINpwQ
	cbKTRiLS58ZZbyczU2YrJi2a+OkeT3j391HJUgfb8V+bLOzSJNY+R8/gyxeIZHnk
	0d7g760DCETLKfS83dlbOxKLoPuOYtMES+uRDFmrtpoztNDk/qCmv7aMXr0Qk4IF
	sp5SSA6quHQkxJh7VQfkLfSvNlcAJYbb0SATSmd4b/wtn3AJDwY8StZQwRLfg6Kg
	xIBQTWqSb+jrBM0W1RjAD8qP/ae5xwswg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jme1t1x2n-12
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:24:22 -0800 (PST)
Received: from twshared116698.16.frc2.facebook.com (2620:10d:c0a9:76::7fd) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:24:17 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id D76B430D72FD8; Thu, 17 Dec 2026 08:24:15 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH v2 03/11] nvme-pci: fall back to the DMA iterator for a multi-vector MPTR payload
Date: Thu, 17 Dec 2026 08:24:05 -0800
Message-ID: <20261217162413.3308252-4-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261217162413.3308252-1-kbusch@meta.com>
References: <20261217162413.3308252-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX2UYGE3gfiZr8
 9kr7U57b+2qC2NW0V9lUhPwvJ3n6ReKWFzc8GUnRbxYKtIcotabLA4fm3IoGLfmVl+JGYqIv9d2
 7bVYyB4KROX9uwMhT/b+UV5+tfnXF93/xcNmU4SUtWmZ4fN/OQF10u8kHPJ3u6/oZX0rAMUTZ4/
 nKgZlCYA7eGthJo5mD0vNs+oowLv9RmpdRAGz3wWpFNVMBCYxQekZVP9pE/VPT7ekgKZX2mNL5u
 S6te424VCsOrZiAM3dUd2BEMDpRpW7TaNdeDt6sytdXQeJZMssHhdKFNZUy3hlF8sYOtFH0Lt/Y
 he+w4XWdX684QVpYI895/HS/sKbJyrG1SGO2p9f70L+LW5hMQuHRf4ASXMLsoL9qGQRy1DattUZ
 M150AA/CMxlOU8EpevotVZc+x/hu2IaxKCdGWQzTpglhKlCYeRc1GlZxqu0sjYAH0LG0ngUMVri
 eM9aZglBz65AhS/Cugw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX4AosTJH5ZWP7
 06Um0gwveBeBrk2RpHMc1LDZozoMaPBJ6igP43quSPnzjkgvEAZQKABTES+YzZqDwh5vyzdkiOY
 Jm39l0ev45lvvUR8bFRMRfaQUWuATD8=
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b240cb6 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=wpfVPzegXHpEFt3DAXn9:22 a=VwQbUJbxAAAA:8 a=JgwBFJ4kb2DjPBQR328A:9
X-Proofpoint-GUID: R0656Xx5R7Ho7E43O5vJul4b1n-XZeQ2
X-Proofpoint-ORIG-GUID: R0656Xx5R7Ho7E43O5vJul4b1n-XZeQ2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_082423_676883_4974658B 
X-CRM114-Status: GOOD (  12.69  )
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

The single metadata pointer fast path maps only the first integrity
vector, but a single integrity segment can span several physically
contiguous vectors, or several bios in a request recounted for a stacked
queue. The controller then transfers metadata beyond the mapping. Use
the coalescing DMA iterator whenever the first vector doesn't cover the
command's metadata.

Fixes: 3d8b5a22d4043 ("block: add support to pass user meta buffer")
Fixes: 2c6e6a18a37b9 ("block: recompute nr_integrity_segments in blk_inse=
rt_cloned_request")
Cc: stable@vger.kernel.org
Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 drivers/nvme/host/pci.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 72c95342afeb1..f4a6c6105ae29 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -1602,7 +1602,10 @@ static blk_status_t nvme_pci_setup_meta_mptr(struc=
t request *req)
 	struct nvme_queue *nvmeq =3D req->mq_hctx->driver_data;
 	struct bio_vec bv =3D rq_integrity_vec(req);
=20
-	if (is_pci_p2pdma_page(bv.bv_page))
+	/* the payload may span multiple vectors or bios */
+	if (is_pci_p2pdma_page(bv.bv_page) ||
+	    bv.bv_len < bio_integrity_bytes(&req->q->limits.integrity,
+					    blk_rq_sectors(req)))
 		return nvme_pci_setup_meta_iter(req);
=20
 	iod->meta_dma =3D dma_map_bvec(nvmeq->dev->dev, &bv, rq_dma_dir(req), 0=
);
--=20
2.52.1



