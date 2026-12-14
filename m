Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CDAB606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 18:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sUAaDFuL;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=bdyl0vhw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YRN0XKTeHCef7o1Ea9VZZsyw0HU7Rakd9sbIVaMouGU=; b=sUAaDFuLb4drcsoBJ0fwFj+t8E
	960mI1RnWY+oOFPOHPxjNZYEQPr55V7ulN9YyuydiJ70aDbZBIW6VAahuoUYV+eHh0a2IQ3vWOEFE
	t5jujGm7xwANHYR9iC68QpdnfhN/nEnljJu3pWoxM19QW43pmdKDoxHyLhz4tkIYReYbVHAef40JT
	1Q5Ww0bS3qOAgCR1e5L2f1p9En3IIVfCVWFLpSVfoQaBM6r8ayFQ8Utm4vg3cUh8go36F0KiS92ko
	iJRBh4JM1QHsrwR77wkM3xgF7WN929fx1/Etd/GuCaR22n9JvnDVR0C+da/4heJ95iuPAPHKvnYCD
	7i3cm4aQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAY2-00000008TWr-2xD7;
	Mon, 14 Dec 2026 18:13:18 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAY0-00000008TWS-20rS
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 18:13:17 +0000
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEG9Zip4141244
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 10:13:16 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=YRN0XKTeHCef7o1Ea9VZZsyw0HU7Rakd9sbIV
	aMouGU=; b=bdyl0vhw9zX6d5qGfC3W+vqmQK/onsrD9zvb1qGEOdEOQu4GljVX5
	Lo3q8MqrVOdRupVj75DxngacB3xLWDXP8McSdOsUFgsKNtWI8FmEFlD2NL8qElw8
	AnTErDvMGcKPXgK6jvX/Affq+t72wToCDKAn8f7FNCk/V1R3ZRMqSuNhue7aVES2
	iAmyYq3ICfKGQHylZt7Qzep0+TRZ0HqguvEFSr4Zvo4wvZm+oKQaE8uoCjBi1gbx
	Bey0XwFTPWfXrwbHDkTeC+X8CosT4PgnmSRG1DKtWhtxBzKHyW6Cg6tZv0PpRtw2
	L81y4XK9bz5pQy8gCu7mOCFIDSll9qNQQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jhurmetrf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 10:13:15 -0800 (PST)
Received: from twshared26732.04.snb2.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 18:13:14 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 73DEB30AC43DD; Mon, 14 Dec 2026 09:52:00 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH 03/11] nvme-pci: fall back to the DMA iterator for a multi-vector MPTR payload
Date: Mon, 14 Dec 2026 09:51:44 -0800
Message-ID: <20261214175152.2978421-4-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261214175152.2978421-1-kbusch@meta.com>
References: <20261214175152.2978421-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfXziUSqFac3Vdc
 PleVpt0PrqqxOoQbEfAimrGjQHIQfCs4YtC0ZXhMVrmoXNSzIsXJ9bPqtEMjd7DwBaDTcSWxI+Y
 K4Grj5FctbvkGdUZhmO8up1l6mlWCl9LrVi3me/rJEgMjbXKedFRqzKhADZbY5RckNf7Ly2Ies7
 B6MjNyZMTTxg1QeVO1Xb1J2FaLptSSJM2ZKuLlcilTHK6wfcog4FCN66J5n72hDvDq8BFtN9O1c
 uN5fnYPSFyJ3l7CtYKHfTrCvVvBEIaMR5i7KpO6eFPJfaJU/aywCKbJMz3fofCPt0Y/nMnTP5br
 GK7ZrgYonm2obsz11R0fJjQ+TIC9FzLJbhRb74wTTeWsZ9DF3WNDSRd6wFElsiglcVyMUbYkKoX
 NOOfwN/cBN7J3O1CpbIrVvJKRkgVqnvMT2Wd0JmLMd1b0VBUDCxh/mbNR2OSVDSWlBf0cajV3Ta
 gWeDOzLFaLJAOZsMBqQ==
X-Proofpoint-ORIG-GUID: m8xtFgCrdmrfd6QEN_8vvvfLlTWXQD9L
X-Authority-Analysis: v=2.4 cv=FqCQbGrq c=1 sm=1 tr=0 ts=6b2031bc cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=_1IyUuN4QrATX339ibzo:22 a=VwQbUJbxAAAA:8 a=JgwBFJ4kb2DjPBQR328A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfX4rOSlZRvD+CX
 cu5YbpKsLjWf6duhv4ZdtYzbTohRDoji7H/NadVOrf2jlaCNDGem7Ug0r3jJHFz9sw1QeCyOak9
 3Wsczb7jStt/NUMQAs0Zw2AfQqoR3js=
X-Proofpoint-GUID: m8xtFgCrdmrfd6QEN_8vvvfLlTWXQD9L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_101316_522039_FB68695F 
X-CRM114-Status: GOOD (  12.72  )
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
queue. The controller then transfers metadata beyond the DMA mapping.
Use the coalescing DMA iterator whenever the first vector doesn't cover
the command's metadata.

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



