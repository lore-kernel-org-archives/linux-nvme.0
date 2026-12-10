Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C029B60A2610
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 15:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TmFqJ3X5;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=hq0liEa+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r8jVIbco4FwQ3tTp+UIlMBPHLTqlHe9YwC5F+MKtzXE=; b=TmFqJ3X5TzAKAz
	AawWQ+zlKJmveHrG+X9+a9M+2eY5UsMZl8CDb/5uxW9E+mv6nOutgDeZ7mI+ca2puz5FB+U278E3B
	wEnktKBYHE1yZtrr06LcHikOmDqBjTparOtYxSBFOLRKn5+/cg2P9SRz6ugyDBESIUkEbeQjJqucf
	SEq/beiRH8l6dhMdcCmOCYlHMSL/MjDGVfNRi6dH+8ml/ic+OJ69SSwyQzva8BSaB7yVNFMNB4JaF
	JjgbKxOjiKHL8YfWPun9Oxcpwxjq1Zvaw+1TDEmGXZEGCyksVnyENvxt/X1j1SeECLqIKx8sSSkt3
	Udz1FVIYvTx5vcfT9ADg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgFg-0000000FnLM-22cx;
	Thu, 10 Dec 2026 15:40:12 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgFc-0000000FnHu-3NDM
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 15:40:09 +0000
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAUii72673055
	for <linux-nvme@lists.infradead.org>; Thu, 10 Dec 2026 07:40:08 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=r8jVIbco4FwQ3tTp+UIlMBPHLTqlHe9YwC5F+
	MKtzXE=; b=hq0liEa+hHU3tOVoYf20zJEVBHbanKUi3IjE9aVOdrVbHn3xFWxW9
	lwmD4i/9zY1oKsrvPcSuJEsaGSPLu+5f5eiJcdj3Lrj3VZrs0qmWVk3SRHkIhLdI
	jsnIA9Pxa6ghV4kx1otixIUwGpLidrw5mIrOCKS7EqZiAbR5nImKMt+5eCWxpjhS
	l56bAi1vFztar6w8xQNo/Rfa0PE3Zo9jEnQ+So7/uTcb8zlLkk48nVIiPD5y65K/
	R6wOsyadSOOouG17YQ1V193FvfBOkDC1nmybrQIsVlKbhRf4eBKq7EBjH/gKclrz
	woM6e+6akKBIeStaArHIjNttgBnM0gP9g==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jex6tbt38-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 10 Dec 2026 07:40:08 -0800 (PST)
Received: from twshared25717.02.snb2.facebook.com (2620:10d:c0a8:1c::11) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 15:40:06 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 7BAF93078B5D6;
	Thu, 10 Dec 2026 07:40:05 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>, Martin George <martinus.gpy@gmail.com>
CC: <hch@lst.de>, <kbusch@kernel.org>, <sagi@grimberg.me>
In-Reply-To: <20261204095711.11971-1-marting@netapp.com>
References: <20261204095711.11971-1-marting@netapp.com>
Subject: Re: [PATCH] nvme: use kvzalloc for the resv report in
 nvme_pr_read_reservation()
Message-ID: <179691720550.2442132.7932437756432241019.b4-ty@meta.com>
Date: Thu, 10 Dec 2026 07:40:05 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-GUID: 5eCHp4RvTXZfXY9XWaHj5zlVtCBsHXUE
X-Proofpoint-ORIG-GUID: 5eCHp4RvTXZfXY9XWaHj5zlVtCBsHXUE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX57NVhF8RNqau
 VJ2F4uVHabLLBCCmGDWI2xq+8hLXbdjVwscJhXVB77FT2anlA7hgORcvQrlgyfKWiCMhXHMsH1Z
 TKFeb0bYP2tyv+PlvBWnY+FfD83uABc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX8mS0ScX/2Xge
 sXCCQV7vhawSjlt0wfKoc8I7V82cyIiorvY27OG1mM1r/eWvJjfzbwMpMRrFx2mJZx9OWJcqMES
 glA0k5ZOhb/Xw6mzeaS+4VnhbjzUf1omBgm3OHl558xetGK+fJK/LPkr5qVBhSWjh257V2RCQiD
 Wk/maPKLq88A2Xst4uttW2zuBC3TRlUpSYjju6+4fzx5pvYKbsI37QttGgOpTjPYzmkL4Xb/MdZ
 fqLm1GHRwWIVQSmoQHi3aSfX+ruhOWdcXici09/k9E0qudPQCjaI/Pg388jg4Fz2LuQSLQWs2tH
 /vs4aeGNCUbZZs+kMAb+HDjkYS7DdSqFbv6TQQH3tXFSp0h5CKJb+u7/zwAmS1iVWh9GRiYNC3O
 zhMJfCzR5WBFmL6LqGyd/Yxbp2RzauLtn4k49wDQco+5F1jnU2VGF1ZfwJG/KVWIlWZS5i1SVgV
 DdbKYAYfNrBQYaZRQFA==
X-Authority-Analysis: v=2.4 cv=NcFzRGD4 c=1 sm=1 tr=0 ts=6b1ac7d8 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=8elwO82fXORLTBIkMd32:22
 a=VwQbUJbxAAAA:8 a=Mp9oIqrfKGr-T2GMKxIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_074008_849199_2F0DEB1F 
X-CRM114-Status: UNSURE (   9.08  )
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

On Fri, 4 Dec 2026 15:27:11 +0530, Martin George wrote:
> nvme_pr_read_reservation() sizes the reservation report buffer from
> num_regs, which is read from the controller's report and can be up to
> 65535. With the extended data structure that is struct_size() of about
> 4 MiB, an order-10 allocation. kzalloc() needs physically contiguous
> pages for that, so it can fail with -ENOMEM on a fragmented system even
> when enough memory is free.
> 
> [...]

Thanks, applied to nvme-7.5-staging.

[1/1] nvme: use kvzalloc for the resv report in nvme_pr_read_reservation()
      commit: aad773ba6f571aa2b3798b2fe248e0c491280b73
--
Keith Busch <kbusch@kernel.org>



