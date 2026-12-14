Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D188C606A326
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 18:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qJamGFz1;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=TL9pA56e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v9t5rFiaIrnHweH9/o51+GI/mYlZx8LPDVelj+2gLPk=; b=qJamGFz1ZlX6lNPAVEyhoAchx7
	nRLPb5op0tGcx2m4EZLYpPbl9y9q9gvKEKt3adO09MqJpUys8LAO0hUQH5MTf19N+vhpPatEjXaOI
	Yhi6KnLFDH25gsIn2XOorLqCBVUAUDQAMzpgE8wPbHfO+zb9SuNiP77/B9+qB3zZPiJXuju+Lpq74
	j5LirTfQb1SsjoX4Vmb3K9VfTg8Ay93b+fxMRKoGr0PyNWYLwzULjD45SMv7Krtx697+v6X2PuXoW
	mWknD8V8fFJcX3416+Ric3dPbwbLIz0dyJqW6CCm1Eid076or2rOqY1YWiZVFn/v8sFuQwFENcqRW
	QkWF5LLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAUe-00000008Sj2-06LD;
	Mon, 14 Dec 2026 18:09:48 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAUb-00000008Sh8-20Ze
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 18:09:46 +0000
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAbjv4105092
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 10:09:44 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=v9t5rFiaIrnHweH9/o51+GI/mYlZx8LPDVelj
	+2gLPk=; b=TL9pA56eA8rsD3nSwT+B8BF/FaSZrwSDBo/Lfq9ClDZTJkGIXlGL5
	ilCt5csnC0pHDEaGTZ+LAjVCpgK5bM9hdAeEFUiEP7ru2Z1KcDePkyzOk3WGtU7Z
	wHQemAnZdgKf0TSyAn0KoPG8DHDDITaqWvvM57YtIL7rWXo2w1gEGP8WJTJy+DEr
	pPwwxuRW56ZZvGkA9emyjLwuQ+erbDYmon4w0K5WNEDBNOvK3JxxDBd9oewxq51V
	6uMnhXepPUr712qMX3Qh7GCQXFS0a0+VXQ4PfTwDTYKimkNqU6zJ4L+HoyIFsypb
	tK+zmCLAP1buWK4SkRKZJmwoJA0OB8oCg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh4yatms5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 10:09:44 -0800 (PST)
Received: from twshared53479.51.prn1.facebook.com (2620:10d:c0a8:1c::11) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 18:09:43 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 18C3130AC4419; Mon, 14 Dec 2026 09:52:06 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>
Subject: [PATCH 08/11] block: limit user integrity size only for passthrough
Date: Mon, 14 Dec 2026 09:51:49 -0800
Message-ID: <20261214175152.2978421-9-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261214175152.2978421-1-kbusch@meta.com>
References: <20261214175152.2978421-1-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfX4qROoXvbucHZ
 AxfUwVDhAA7tccdXQt6yR54ccY0Ti4OKxmuw+s5S94tezmi0Vop+wJO2SIp6cZcMM3ebtPO24DZ
 3971L1cwBircGqgCDwV7zPYRU9fZnHQ=
X-Proofpoint-ORIG-GUID: BV8nO9gkavJoy3_aTr9GUk6kAQywMnj8
X-Authority-Analysis: v=2.4 cv=AIX9oxsx c=1 sm=1 tr=0 ts=6b2030e8 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=wpfVPzegXHpEFt3DAXn9:22 a=VwQbUJbxAAAA:8 a=zFMgGl8dmHi-n74vOxIA:9
X-Proofpoint-GUID: BV8nO9gkavJoy3_aTr9GUk6kAQywMnj8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfX9oTjUubTbhMb
 Cre70yeqCbE3PGLWsX7IjHcFSAFKbo2OmwYzMU1ePfR4qx7hLMUkA0CVOldhooVqj6s5qRjl6Y5
 h4vRu0vqV3FcHDR9HYVD+0tubE5sAm0+Ubw7X0saRfVgdGml9NeW2b12Z3ss+ek6TpZEyuh0qMg
 dxgaSJJPF6U30FFKeHzgQUqHXWqHBay16ipDn46LldNzWYMpx1vssxopYozpFzL2tB8WTE0G/Uw
 mQ2dzlmY7/+USyBxulLfME0i9kzp75ZFTna6abs1Ik5Q+W+JYuPMDqbAi6hOJeoKSS9aXgGnbPL
 PgLJfggpVEnciZdPg58Za0ZrzTgWMnTcAoej+mWJ7/X03wiFBdTey7++2n+RBLgHO+ojJwuq/xy
 puarE42fY08+q+hdr8vMvdWvfXcwkacUqv5QP/YVVaaTxhX+5rEYK0k578lsLS3jRYqDKfbraMS
 ptWvFkQM9U7S3Defhhg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_100945_649850_7A34CF4E 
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

The max_hw_sectors check on the integrity length only matters for
passthrough, where the bio can't be split. Move it there so direct I/O
can map integrity for bios larger than a single request.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/bio-integrity.c | 2 --
 block/blk-integrity.c | 3 +++
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index 11f0b49f51a92..20410b9176af9 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -463,8 +463,6 @@ int bio_integrity_map_user(struct bio *bio, struct io=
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



