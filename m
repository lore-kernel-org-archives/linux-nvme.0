Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C3C606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 19:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3CrGPmwr;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=XZNsXRLH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XqmlYOnnPbHCu3UpchHe9r9Tagmvhyr+8iVyHJmYlW4=; b=3CrGPmwrXHdlGDa7Yo00jXeBmL
	35wgU8Pste+FSQ1W6G48nArrOs29exUF58EE9R6KD3tU8L7+X2YUfTtPAMJHA1wi8QLFGl3Wf2u/T
	GVHSUqs/jHsS55R9S+yJgWAwBiAvuR1zimhn5s/PpDsIaXeaRge5zql9gvTlPSTlhtMVv0XecfHTq
	1RbQKlTr/CysL3WxgebtMAwZ9YzowQnQke0VkJGHoNGrk/30GM/cy4muUhkWQ2HCP/mk7476bog6N
	PtQp2uDXMjXufwm3R3stftA0aUtC3c4hlXAmAXDd8ulboTwF8hTKKj1BZNfl2HBes/ZFcvWoUA5YT
	x2QQZDlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNMU-0000000D98X-3cYV;
	Wed, 09 Dec 2026 19:29:58 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNMR-0000000D97v-33xl
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 19:29:57 +0000
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9J1HwP1528075
	for <linux-nvme@lists.infradead.org>; Wed, 9 Dec 2026 11:29:55 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=XqmlYOnnP
	bHCu3UpchHe9r9Tagmvhyr+8iVyHJmYlW4=; b=XZNsXRLHm70vQ0C8rrmmrqlTu
	q4RaUPEom03kSip9Gzt7XjMgUAg1X0ol5jAykiDFZV5EBZPhPlua95n19RQXVcL0
	L90V/Q/ggydGkAHTM8fTWMgDZJRULELuusMZPN5oLG/Wben+qdMbQ/aj32tILnws
	zEAV9fiqQRLQDeUKsiL/79u6Z5Q1dDGibChyiev+2/k2UHfiGc6wmx+KS8q7mn5t
	eC7QMbISVmuHajfLvWCWaHC8+Ejw/LhS/+W4l4vCIuS/R8W0t8oz/xinWKT8NZVz
	z6kTspbeRDvPzXb722EmtbK63r7bLzoYfgmCRgSbsBjzxQ5k2U5bS/CChOTTg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jex6t5gbq-13
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 09 Dec 2026 11:29:55 -0800 (PST)
Received: from twshared77421.17.frc2.facebook.com (2620:10d:c0a8:1b::2d) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 9 Dec 2026 19:29:53 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 5FCEC306DC55A; Wed,  9 Dec 2026 11:29:42 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>
CC: <paul.ely@broadcom.com>, <nareshgottumukkala83@gmail.com>, <hch@lst.de>,
        Keith Busch <kbusch@kernel.org>
Subject: [PATCH] MAINTAINERS: remove bounced email from nvme-fc
Date: Wed, 9 Dec 2026 11:29:27 -0800
Message-ID: <20261209192927.3530591-1-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-GUID: ojQQgwOXcwM5XDKAA5gbDxLjY-GE3dfW
X-Proofpoint-ORIG-GUID: ojQQgwOXcwM5XDKAA5gbDxLjY-GE3dfW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfXyu2HKQOrxOGd
 uQM7K2S39riqXMVPUHEDftzfSq9lF78bTL69di3MRxdKZYyVWAallRjCmh8dlctJ1TFYZ5xrKMR
 AHEujd8v1d+tk/cw4zgvxNKjCo2pbMM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfXzv2JY0K9zrOp
 89g2BU4z1iHNI6+wqbkYptTsuIRF9+IsI+bNQbc0vE3RGnDeZEXm9qM5An90lIZsMXv7ZheSjxJ
 VL+VQzmrtauCRQTZg5NEK9mt3dXm381za8M8XRA/sxPHMyl5HhbyLu2Cxq6TqN6/gIcjg90zkzw
 9CN5KbUxpbTlVLrJk/GhRzjFvihN1Cxx7TfLrfTo7h2uo+B1/4c6ywJZRWMpcil30DyWxgrD3Hs
 Kc4ijay5UGh3ZAa3rDG/dZdmoWdGAA8bIYY4qyMtL+XUEk2cM0x9QhEDzf4Qo2eGvgZQ1GNBBG8
 DGUOYRFtO6GSM+X1EeVwLCcMQILEJhyIOn4Oe/c0WFmtCPmkayPd3u0pxtsofKk/ARBR6P1LQK2
 VUxcTzCpYnIOVq9sDV+agrsJXDx9L9ylqnzQPPN/7vDateQDpZo7ohpREU9M3TiK4lUSiSIoNrr
 zoKMSA+HS2cdyFRPEqg==
X-Authority-Analysis: v=2.4 cv=NcFzRGD4 c=1 sm=1 tr=0 ts=6b19ac33 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=8elwO82fXORLTBIkMd32:22 a=VwQbUJbxAAAA:8 a=Q-fNiiVtAAAA:8 a=pGLkceISAAAA:8
 a=JfrnYn6hAAAA:8 a=7iWRQxURR0Lyc1pQSJYA:9 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112955_769635_309ED1F7 
X-CRM114-Status: UNSURE (   9.35  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Keith Busch <kbusch@kernel.org>

The email address is bouncing. Remove the entry from the NVMe FC
transport entry.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065d..a22507016204d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20057,7 +20057,6 @@ F:	drivers/nvme/target/fabrics-cmd-auth.c
 F:	include/linux/nvme-auth.h
=20
 NVM EXPRESS FC TRANSPORT DRIVERS
-M:	Justin Tee <justin.tee@broadcom.com>
 M:	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>
 M:	Paul Ely <paul.ely@broadcom.com>
 L:	linux-nvme@lists.infradead.org
--=20
2.52.1



