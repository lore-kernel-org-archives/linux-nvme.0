Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9DF606A32D
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 15:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I6VReUTn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T8C4kVrYCcP6Oss1YMeSzuYjaer/KT1AeLr6moWmp4E=; b=I6VReUTnYQyoQ3
	E9MpDHeN9QnzjKYNJM6rdmLde4TWwASpYlVAqDfr/COJ1YDqvBxfgTSlozXO3QAr06EE8fLYyQ1Pi
	5O+P7Qu5Icz5FVppkFK3szLUvbl+JXBgkdTdBVXM5bAzi1af2Ptwm3yZsz05RhHBNeA3BOTwTNJdv
	F3WT2liONO5uebZTerHjFKKd8wDkQgckAG69Hj1O/yeJx/NcarjMSg+mmOM6vDDcPe7TWzXgo1BFy
	kswhJub2z7Dkzm8HJCTjWYT/jSU0k9EyK/jYtofw/dzAZwu4Wit8+P2HxF0sjwVbqVL1lMzyu1gEV
	WDqXnzruJLm52a9JQzpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVMW-00000000nCp-2I12;
	Fri, 04 Dec 2026 15:38:16 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVKo-00000000mpv-1xpE
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 15:36:38 +0000
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4FVhbU259052
	for <linux-nvme@lists.infradead.org>; Fri, 4 Dec 2026 07:36:29 -0800
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jbq7kk0u2-5
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Fri, 04 Dec 2026 07:36:28 -0800 (PST)
Received: from twshared9449.02.snb2.facebook.com (2620:10d:c085:108::150d) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 4 Dec 2026 15:36:26 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 51F9B300D15B9;
	Fri,  4 Dec 2026 07:36:04 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>, Pengpeng Hou <hppiscas@163.com>
CC: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <179635028452.74470.12081064276340771080@163.com>
References: <179635028452.74470.12081064276340771080@163.com>
Subject: Re: [PATCH] nvme: handle the compat submit-I/O command without
 copying tail padding
Message-ID: <179639856433.1243276.15120418978643974450.b4-ty@kernel.org>
Date: Fri, 4 Dec 2026 07:36:04 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MiBTYWx0ZWRfXyF0qQwZGXeyV
 Zubmcx5Hfhv9OsDLa7tDFdfZQF1DumS9EHHxgJzyCCJ3hLrSN0gJxxK2vf8aOx5CvHD18cUPFJ6
 PXgIID7Vn4v6TIkKWxk5d8WGfuPAuQ4zv2a1m/Hmf/PdncKzi/iYAdUYi2Lx3TTygOa6otQoDU1
 EqhDuC9rzQc7cab3may+L+lhs42yiMpAzaXLm7XImpGgxHVimbugiyW7o17MWEPKFShuR/XBAXe
 vvrUhGZM/KfChrmITqTtyyEmhMnoWl2lGB0XirFpzodRVjFdr6HmqFhXC8gjta1aNYLVkjFPMU0
 yWHy9UJw6y37AC5P5Sv/BxwMY/mG28EVU54nWGE1rk1a6+6qAOkI+DU/AKhTC9uyu8DLPMuxntm
 hmCR+/oOHNGKDF8wLFFhsckSP6r5mZXuB7P1BwB/vTfjxY8I5arcHxHKzGWkG/fxJWFVOZJgpYe
 c8qkxQeRiySaZGAO8ag==
X-Proofpoint-GUID: _Yh8xIPhZ--ivKHE8c0MZUAjCLSBQq1o
X-Proofpoint-ORIG-GUID: _Yh8xIPhZ--ivKHE8c0MZUAjCLSBQq1o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MiBTYWx0ZWRfX3O+/LIYukIK9
 fw5W40wMhn4tGLc+dTEGILkGC3tqvhF728dRuL4aOY6EHHqrDIEYq0bu89fgL/KbBbC0CnhpFbV
 +lczQZDPJCnUCkuBHpS8Sg3vp2NKCQQ=
X-Authority-Analysis: v=2.4 cv=O/WsLx9W c=1 sm=1 tr=0 ts=6b12ddfc cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=VwQbUJbxAAAA:8 a=lFzLRiqfNha0hBEpJn4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_073631_166529_994B94C5 
X-CRM114-Status: GOOD (  10.23  )
X-Spam-Score: -1.4 (-)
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 10:11:24 +0800, Pengpeng Hou wrote:
> On ABIs with less trailing padding in the compat submit-I/O request,
> the encoded command number differs from the native one. The old compat
> translation handled that command separately. Commit 89b3d6e60550
> ("nvme: simplify the compat ioctl handling") folded the paths together
> but guarded the compat case with the bare COMPAT_FOR_U64_ALIGNMENT
> name, so dispatch misses the request on those ABIs.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme: handle the compat submit-I/O command without copying tail padding
      commit: 9355a9275ffd32eb8a445b1c4741950563d0cbf2
--
Keith Busch <kbusch@kernel.org>


