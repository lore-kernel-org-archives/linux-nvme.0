Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6467A606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 16:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TZL6uUvq;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=AE0UwS06
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3rts7EpXmr4fYZhcF/N+ZCAxF0eid7KIyJNY7u79iRY=; b=TZL6uUvqDm7XTH6yOE43mimdUM
	eOzBmjSLJ8sFeeg6sf9OyVyYHWoXeKrF7k0HegagzB1YHCQblQS4WiP18OC7CGoXGYQ/AXVSld0Md
	oWaYtOP79YhedmsM1hncT3X8SmwJGW4rMsBVT62SH23jrpmJwMoar7fcHEzVeuq0UEfYzJPiYABkf
	9MN+34jEBS/NgJPQIMITh9fA6ZQ3oHkR4uTJ0cqzDvLH6BcZPKaiHiR/QaMejBifes3NNYnmVC2z2
	zKXViFMXYGh3TMgWQongUBKfU+JFPV+AipIZpBfWQScyvFl/4jmanbFxdWjoKa+q7ELjkU67AuXaH
	AJJ2oYng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEWN-0000000HPNH-09fV;
	Thu, 17 Dec 2026 16:39:59 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEWK-0000000HPLq-14d7
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 16:39:57 +0000
Received: from pps.filterd (m0528004.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG26s3668372
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:39:55 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=3rts7EpXmr4fYZhcF/N+ZCAxF0eid7KIyJNY7
	u79iRY=; b=AE0UwS060DBadyV4AyTBl+y10rK8BQE6a2ICtNIisQ4k4FrVe3XIT
	TFqhYWq+7z5Uarxll3wYw+K5mshJlInGS+SkvaSg1xVVtRRkj87cN8CD8LwGh8kD
	4pcsWoneHu9D+IDBxf/U6eft4/VeWY9cCNnw0cbIg1Djqc5f8ypw3oNLkeYb1Jpe
	5N1qM19eR1S/ZACdqD98wDzU7UEi7QjXwFDkniM8x+9zcQ7a93KjdYs6aYjPKw6K
	6yUgxLgjONmKoFfhPXIc7LigV1Ks1wS09ji8i3p9dFOr7mWhOAorxld6nfshDxcH
	J3NDsZ+X5KrGhgL0rRc/b6P/ymcfkjrKw==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm6vmbv42-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:39:55 -0800 (PST)
Received: from twshared108295.02.prn6.facebook.com (2620:10d:c08b:7f::3696) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:39:53 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 0F9E430D72FE2; Thu, 17 Dec 2026 08:24:16 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>
Subject: [PATCH v2 08/11] block: limit user integrity size only for passthrough
Date: Thu, 17 Dec 2026 08:24:10 -0800
Message-ID: <20261217162413.3308252-9-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261217162413.3308252-1-kbusch@meta.com>
References: <20261217162413.3308252-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-ORIG-GUID: XsQR8FfTZF1aIYo2Uc_eg14vD9rK63tr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NiBTYWx0ZWRfX6fAhEJrBU1EQ
 fVWrJG2on4ktE+EwEBIzNy3Ak9MHbJKGm/eLvTcZw4wztT2Ebl615+wK8C9qH/T8Szk6BxRiM4A
 X0WGgsKRO2oAF5ACLxrshlJS6SHxeHo=
X-Proofpoint-GUID: XsQR8FfTZF1aIYo2Uc_eg14vD9rK63tr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NiBTYWx0ZWRfX7g6RGDKw0w/D
 bNb70ARr9xILJ6iPuuRsy1LU4xSiDU3aOfm/qj1awNoUJGK373eOl5froUgrod1t8V++LEIDTpj
 hUglgUi1t3ORAuvvD1BeNGN9WpdfO3kdcTUrhvK06Kc8csETAoG9I5s4h7LWGxxci/CV5AFEmAF
 h5JDun1cC9ZyhouJgQCIWhTQbuGRJ/JqjeDRYZDsFHZCrdGlQ9UQXLjIy/Qe2jiyyJsdJHvX2UH
 1uWSto+3einp7QAbpWRLDKCnYUBfp7cin3YsS3JRBWYBYESP//ePMuBAlz7GSbn6J4kR3IGlb9O
 taX/5jBHEysDM/BCSAW0/cskcQVCiIvWWiK+SXIeDtMqWS4tEqTrje8YSskSxAfmMaobrr59kKL
 gfcIbTDlrO4pfDQLVP7cct2fqa8+bUbe/8+1k7R5Qml/OOCgkWKKI0WZnsM9cyArGTgTwPEATbz
 v8Q6EsjrFTnEVt7JC+Q==
X-Authority-Analysis: v=2.4 cv=YcEodARf c=1 sm=1 tr=0 ts=6b24105b cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=GbPsI2Ihf5RTnMjR_gZv:22 a=VwQbUJbxAAAA:8 a=zFMgGl8dmHi-n74vOxIA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_083956_412363_4A025714 
X-CRM114-Status: GOOD (  11.12  )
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

The max_hw_sectors check on the integrity length only matters for
passthrough, where the bio can't be split. Move it there so direct I/O
can map integrity for bios larger than a single request.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/bio-integrity.c | 2 --
 block/blk-integrity.c | 3 +++
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index 634b8beea71c8..9ad5785aa02a4 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -477,8 +477,6 @@ int bio_integrity_map_user(struct bio *bio, struct io=
v_iter *iter)
=20
 	if (bio_integrity(bio))
 		return -EINVAL;
-	if (bytes >> SECTOR_SHIFT > queue_max_hw_sectors(q))
-		return -E2BIG;
=20
 	nr_vecs =3D iov_iter_npages(iter, BIO_MAX_VECS + 1);
 	if (nr_vecs > BIO_MAX_VECS)
diff --git a/block/blk-integrity.c b/block/blk-integrity.c
index 6e85f54ce4890..171f5c73f6803 100644
--- a/block/blk-integrity.c
+++ b/block/blk-integrity.c
@@ -88,6 +88,9 @@ int blk_rq_integrity_map_user(struct request *rq, void =
__user *ubuf,
 	int ret;
 	struct iov_iter iter;
=20
+	if (bytes >> SECTOR_SHIFT > queue_max_hw_sectors(rq->q))
+		return -E2BIG;
+
 	iov_iter_ubuf(&iter, rq_data_dir(rq), ubuf, bytes);
 	ret =3D bio_integrity_map_user(rq->bio, &iter);
 	if (ret)
--=20
2.52.1



