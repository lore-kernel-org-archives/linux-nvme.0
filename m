Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C57606A682
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 15:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YZ0QeXA2;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=N6HGaPXi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uwSeWS+55lrRPz4QwW2gTUCdcYy6Ql9slqzebzX7XcE=; b=YZ0QeXA2re3LMR
	F6t7w3eclGnefCVSRsIa+IEZNMpTtJl6JhCJejAVCevTpiegtpJO5TK6eZOubPNZjGD16PPmSr3OL
	gqaVfJw1xHQRtxyrLcWmJ05cor0CVULVf/xOxdRrNcQDuBTv5IURWJ2VLFZ7QGT92V6+aLC/y8vsm
	QVZ3vodfL6aBMIswiVlEa4Qdq+ZOucGW+5iBvAH5vds5mnNQEW5UDHRXKMPSDlkkiOHc0745jMIXF
	nDO/+hAqflgQxk3duBtH1k2BEvf3+HC68x1Fk8M41gzmDFh4GdU1UB1c4VOxXzzacRl9UlUN5wuAA
	E9Ba/E9dKirkoxH5dFaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgHY-0000000Fnz6-0lOj;
	Thu, 10 Dec 2026 15:42:08 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgHV-0000000FnyZ-2SwG
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 15:42:07 +0000
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9htEQ3484288
	for <linux-nvme@lists.infradead.org>; Thu, 10 Dec 2026 07:42:04 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=uwSeWS+55lrRPz4QwW2gTUCdcYy6Ql9slqzeb
	zX7XcE=; b=N6HGaPXiJNRx4tsPnRvBKafuiqFWe80arFZQs8XKDjmVkYn6e4sC0
	hZQfmq3EK0Dua4OIwKs1CHyzXwzg3kaqf49pIgRP6TRq5J+IqRKeThc4u3zLAPei
	xkdYDT/kEj+fRR0QHDu9TWq7rbGUJ9ZWlAPzmFaIVhzMJTjL9efyUzhEiv6K3Qan
	tPCjtWTDPKBowljezNVfJVuyXpQL/fxsl6mEcZMTg9Mk1q4OTSGjKEoJRjyHP+8D
	Mr2rg3MNqPgkfLSrsvXTKff+1Un5RPwmyX4Xvt9M9510UA3/f+KyFYZ7ZkAUajJf
	y9TdePSJNSz/Emhg3P1asNoakLPD/CVcw==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfsq51u0k-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 10 Dec 2026 07:42:04 -0800 (PST)
Received: from twshared39890.34.frc3.facebook.com (2620:10d:c0a8:1b::2d) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 15:42:02 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id A5BEB3078B58F;
	Thu, 10 Dec 2026 07:39:57 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov
	<security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>,
        Kenta Akagi
	<kenta.akagi@linecorp.com>
CC: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
        <gerencia@idkmanager.com>, <mlombard@arkamax.eu>,
        <stable@vger.kernel.org>
In-Reply-To: <20261208164713.9536-1-kenta.akagi@linecorp.com>
References: <20261208164713.9536-1-kenta.akagi@linecorp.com>
Subject: Re: [PATCH v3 1/2] nvmet-tcp: fix stale comment on
 NVMET_TCP_MAXH2CDATA
Message-ID: <179691719767.2441095.4906558663468609055.b4-ty@meta.com>
Date: Thu, 10 Dec 2026 07:39:57 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX3GVc3VV+Ejo/
 0kS+0VsOcTDfN813qKAtvDxHP+A5D54tY5XtcHlKgJQib7M9jAdErZoewbxjqjIhAyXgM4C/0nx
 Ocm9t5oMtHrsHFD13uqiMq0UTEcILmE=
X-Proofpoint-GUID: PnHTpdPTpS62pQvg6-J8KBDnXRe_CAy8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfXyBuoagYmW+jz
 ER1X4QlsZsbObbUfGQnw2yG3bXipUY8+ebyijdUTV+1oSJrZdwdO5FCIQSWMUPlLYgdn7s3BuXh
 fjO2ICd+yJxeoc3WJmjXo8GU+osQ0aHtbkILu0jUpNNMZrTSIYmAGgAgLYTgS0jwxbXbHoB3SVo
 tF0YG1jBpqvGxl2fNtGfSuWgeJWKdLPyy3euIdVs2yXDDjN0rCd0e4YZWrPT8gpo66v2NJ8zLJl
 8y6WfgO+3/V4f+7DjhlD/BzCQwSnejwianqZom8axw55LCm2PiR87bG8KCg1shv8tFaCl1jcqLi
 E5k6taXjbq8vuIsWKt8SB3jpw0de5/dHridl9YR2DYNAKStvGLBWMby39oOHSGh51RFCDuhSMgz
 mPnmDuuWhej+3jmE9HvJ8zEpvp7IjixzLYDCKB+x6tSUcLDIXDleKfL9JX1TtqOpMQk3V5dJBvy
 ahHWHjwcJIjTWBIptqg==
X-Authority-Analysis: v=2.4 cv=SZdi5fRu c=1 sm=1 tr=0 ts=6b1ac84c cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22
 a=VwQbUJbxAAAA:8 a=CBFZwF10tlfuKXHu7fMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: PnHTpdPTpS62pQvg6-J8KBDnXRe_CAy8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_074205_758867_3BE7CAD4 
X-CRM114-Status: UNSURE (   9.82  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 9 Dec 2026 01:47:12 +0900, Kenta Akagi wrote:
> The constant is 0x400000, 4 MiB, but the comment next to it said 16M.
> Use SZ_4M instead of a value and a comment that can drift out of sync
> with each other.
> 
> The limit is unchanged at 4 MiB.
> 
> 
> [...]

Thanks, applied to nvme-7.5.

[1/2] nvmet-tcp: fix stale comment on NVMET_TCP_MAXH2CDATA
      commit: 088397ab85321d5b0711a2173e5788833d712d2a
[2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
      commit: b87eb5cdc59979211a5d3047a7bf066f46a42110
--
Keith Busch <kbusch@kernel.org>



