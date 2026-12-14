Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB4D606A33E
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 16:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qEwe9R0Y;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=C5q9JVEO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2jKeMIGkZ6CtiJtqY/Mv8Q98M5usBuxtozn5kn+1vOc=; b=qEwe9R0YS2RHKU
	1gBKJHmnx9DjZGUEyXhS5wwx1v5ZXHmmdyKe3TIJjllYUVj5ugKVXWB4uf7gJV0B3KLnuyq2Dy5RJ
	YgchsYXP/QGnw6oB0x8xslA85DGCuTM6E6t5ZHVWjBWd+W5nTmvj42vKXcsKIaljTUJaMEsxmPqXf
	3HHyEZp5KSP4O7uGxOW7yNTClXE/QlOamtxyam7sTaw7Pp7YvYDi0v0R8gKAKXDUDAE0+U0lXyZKv
	q/B74hVlpYnKO20feLp1f5y+58l30kB7XOa+pwKH/Jt84KKyqGu4b+wbUz6LDtn7WUp4V1SBfrhk7
	y3KHmSxccSFqpMsBTBgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd902-00000008CXe-47tY;
	Mon, 14 Dec 2026 16:34:06 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30] helo=mx0a-00082601.pphosted.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8zz-00000008CTg-2Jf1
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 16:34:04 +0000
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAu8G2028026
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:34:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=2jKeMIGkZ6CtiJtqY/Mv8Q98M5usBuxtozn5k
	n+1vOc=; b=C5q9JVEObAKxbHj3iNS3iY4ShkHIcTdS6z8sb6+Wo6tR+b3bwEL1v
	XC2IesQ4fcR2iCCeJjq74UIh3QKdhJbXaph5NUYkdkD+JlyXDfN11PR8lxEuaMqA
	4c1PMrii6/Tpo2NRpxV+undJBuWs/vCMJbgZlN62CUCMIVTDjJ2ao3uzb5udKiRD
	s/yBYR+KBKpgHY7diS1r7AWwkc71YFg0aksTpwWQ1o2EjWSrwVSueRaXdPDscwoa
	WP2YbRCRnuizvzDUFba9UbjloMQW+YM0bEk9+LjbPovM+8NRJjmurqTC0T8pA3/c
	GKXqMcnGDLQ9kcDKtKd036wgILRWbL0QA==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jh2msa8fc-6
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:34:02 -0800 (PST)
Received: from twshared98031.17.frc2.facebook.com (2620:10d:c0a8:1b::2d) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:34:01 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id EDB5F30AA4AF8;
	Mon, 14 Dec 2026 08:33:52 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>, Chung-Wei Lan <zwwe1f@gmail.com>
CC: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        John Garry
	<john.garry@linux.dev>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Nilay Shroff
	<nilay@linux.ibm.com>,
        Daniel Gomez <da.gomez@kernel.org>
In-Reply-To: <20261214-nvme-awupf-v2-1-cef9745f09f1@gmail.com>
References: <20261214-nvme-awupf-v2-1-cef9745f09f1@gmail.com>
Subject: Re: [PATCH v2] nvme: log ignored AWUPF once per controller
Message-ID: <179726603296.2108814.12537107474893536065.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:52 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=GuPXaU1C c=1 sm=1 tr=0 ts=6b201a7a cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=VwQbUJbxAAAA:8 a=-GbHnXhopB2UqSyUHw0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: LteBIRMmnS4j_x3RWl1u7Xyb-l5eRtWw
X-Proofpoint-ORIG-GUID: LteBIRMmnS4j_x3RWl1u7Xyb-l5eRtWw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX+/xmaooUfjUV
 Eq3OtoRqBkCrNhlz13xhuDwEEJ+iDIWQJ4NTCVwXOQS8HvgLrY8MeP+BpMDkuoR1EtxDIUTRLzK
 9s3zzH2bo3CktdFb+8Ye5HYlomMInp4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX/PoMDfrwaA9K
 BIET4amJvjuDgzhIn+y8HuQEs8lcihGXv/tL1tDvY1KE4aVCCJJsT4TusdVRZNCrfFNf8MsVnXM
 kXUcNkvfl6vKCnyffD3a/v6G96aC2ZaaHS/oWnPNVwFRcdNkFLN9Z2mNt8rAd6pvYVdEDqUpdUx
 6AyEFoy1CS8KuW+xmoTUajv0aNfxlSUcIbGiNc3BifNhbXYmpyAvWfldm47Wt0wCGK7hMJm2dQB
 TaUwlr8f1adb/TkrBgd82tDw40MzpwDwpZr/1wnuaM8TUp3k7hKrUEhj3yc9KT/Ky8xAwziGdnm
 Upr3a3PvLrDgpT14KPV8TclyR6skbkRyUWtCnpKE61SRH9ODrqy33sJI595Wp6ED7+ht/xs2PA0
 gnVzl/zeF3oF8CVTJbo3sMRy/LomF0x37flAOVtMTkGiuZRDCjFf+3eDUzYHdh9GEt+G5yRWmLs
 8Ak04LxgWGRo7UeRO5A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_083403_738040_3E59CE23 
X-CRM114-Status: GOOD (  12.04  )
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

On Mon, 14 Dec 2026 05:36:56 +0800, Chung-Wei Lan wrote:
> Commit ac30cd304347 ("nvme: stop using AWUPF") added an info message so
> that users know AWUPF is ignored. It uses dev_info_once(), so only the
> first controller that ignores AWUPF gets the message. Other controllers
> that report AWUPF but not NAWUPF get none.
> 
> Since AWUPF is a controller field, print the message once per
> controller. Add a bool to struct nvme_ctrl and set it with cmpxchg(),
> so that other namespaces, rescans and resets of the same controller do
> not print it again.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme: log ignored AWUPF once per controller
      commit: a92c0807f4f560b55b3c91610cfbfd2cad746938
--
Keith Busch <kbusch@kernel.org>



