Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A401C606A32C
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 16:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o5FaSi2+;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=YUvDEjKc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fEbffWzcnaDdoGF6p8oDsFCIzndVoT4/SwHxTCWLQcM=; b=o5FaSi2+rxWS3G
	zxsAzCOdJN1zNSuzU7bZuSThMF2smawLDJM9QtM1Y4Lf9OibGTulhXuUebHK62GiUYozQEyJdcmu8
	Fz5O2a6n9PL4swJqX62DRu0A5soxQ8Z0dbxrtyKEd5q9LWNtgK/L479XDs/AavG9aXHKT5dMQj5Uc
	C8ZPQiyB2F+4j7y6JPRvQjCLBLCg9zY9uMeqNAOwxVEYcQxBvwUmmJ7e7E7mURF8i8XeZ2YWrQnfY
	jqgnVFpLevsAV4xnHPjXggZ+g1uzqEWA0B8/J8SvcrdqwgJxcJK3c5z1Vp/LVHkTm+X8Rp09bCTt0
	YyEBnzcuI3LOofc0ov8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd90H-00000008Cpy-1GT9;
	Mon, 14 Dec 2026 16:34:21 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd90B-00000008Cgi-043x
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 16:34:18 +0000
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGACpK3981944
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:34:14 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=fEbffWzcnaDdoGF6p8oDsFCIzndVoT4/SwHxT
	CWLQcM=; b=YUvDEjKcMww4lU6cmyo/DzHttGyHOgXQddF4CcMfdccyjpv2F8reu
	Ih/CTiRa4IcpVnovn1x7cT4xWBzD0kkJ2e78WCzR0g56OIGX8LmkLZ/fjusc9VzT
	I37/1ZPogl9Usyl2XS+r1goe1P9T9se780AGurE79BzKgO5qUN9WXX/nnYI0c5at
	RRLiwxtvVxcyZSCxlvCc7PNfjPzGvoUgWyKUL2eo+XaUmLXiisRynsVwltxg3HoB
	8iBu1kOu1gMKQSrS+D8yhwgMtFy82OkCjsar3mluS2hCDdcoie4hweO0nDrJJz47
	T0Xkh4WH6snpKV3sTRqV1weuEcBNYukwA==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh4nfhx1e-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:34:14 -0800 (PST)
Received: from twshared39890.34.frc3.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:34:12 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id BF35E30AA4B07;
	Mon, 14 Dec 2026 08:33:53 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <kbusch@kernel.org>, Christoph Hellwig <hch@lst.de>
CC: <sagi@grimberg.me>, <linux-nvme@lists.infradead.org>
In-Reply-To: <20261214161922.487928-1-hch@lst.de>
References: <20261214161922.487928-1-hch@lst.de>
Subject: Re: [PATCH] nvme-pci: remove an outdated comment
Message-ID: <179726603378.2108814.14177010253559413026.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:53 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX29zOWGSU9uEE
 CDsn3fjZY5ENY8wfomZ9HtI4wBVBOy9/OGnaBJr8wam7U6FCrHCiU3X4+fr/hnRTkEaYcckOEkA
 ihQFeqQiDf9FDI/7sMZPv/U2U2oShq8=
X-Authority-Analysis: v=2.4 cv=d+xgWhjE c=1 sm=1 tr=0 ts=6b201a86 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22
 a=VwQbUJbxAAAA:8 a=aM4lY5vR_UI4a55B0hgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: qga4kqf6EF5znck7cmF5pjipNqPWauIj
X-Proofpoint-GUID: qga4kqf6EF5znck7cmF5pjipNqPWauIj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfXyb+VXIjVlOwB
 ESjUJ9up6oc5KT69yu1fJVmsmObeLGkNpqsHre3M5SqgO1AirdoyTXVrZr4x/S4nlLS/5IkCvfs
 XXxTxpjdGbkwDbPfGSI7Wj1yJE7+kM2PRaUVgEQpZ34XrJmeSB7it4yqlMIYTqv/8AdJJiZzgy9
 44zzu5uWkd7V5z/zjwq4DrfIJd8Wm20dPvIpShO0JFR8ERQdxmwNkxYox6zJ2n1o2Pj62aqhusT
 6Ej+3K4Z7OZVelznSOXQFSos2PrJY9TnV6Bpidp/P3na1EkX/2BCl5V6S3VsS5UhLQazKoZnZk/
 2QF7crRVubtOE3PpKHh2qVnL3DljobNY1DTzZ1w7SvQpZ1UgAJ+XyUHktmwSyYtEFo2tiEkSmfH
 TS7lkfxZHl2wWg5BohlaCqc/rhfQw7AnDJpH41iwLvAhvG1vz1QHqwKNS2y3u2RtLvdJ4/KeHle
 ITrsCSMZFKazgceGeHQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_083415_175087_A11AFCA3 
X-CRM114-Status: UNSURE (   7.68  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 17:19:22 +0100, Christoph Hellwig wrote:
> iod->sg is gone since commit 7ce3c1dd78fc ("nvme-pci: convert the data
> mapping to blk_rq_dma_map"), and NVME_MAX_BYTES is just an arbitrary
> upper bound now.
> 
> 

Thanks, applied to nvme-7.5.

[1/1] nvme-pci: remove an outdated comment
      commit: e6c53e0684b9506607e5dda637450ed9abbafa57
--
Keith Busch <kbusch@kernel.org>



