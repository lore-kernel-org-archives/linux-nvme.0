Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309BA606A32D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 16:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ahi2vER2;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Y5VP/HR+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lyvVJXSjPOpnWFZKEHuz+cpXLjmhznvA8lU3quYUhTg=; b=ahi2vER2Rxe1Jz
	4yqaNI2QqyNrJRaht5HQnPJNCtPOTV4+dGbA0fzw0/wk8pH6IqgtblRbYKabmMkCbRcCRpLy4BKcs
	1QhOyYtwNeB1YMSKu36FpwQ/ObbkbsLaOd4ktb8st6LS0Y+yZtHjATHO25tdaBIKH5DLBaBus1apG
	7jvb0EyU/sCVjZFBQq5pSj+MopTlkcDVkzDQQZbiQuL6cycYSl9OUgEq6tOmxqn8sap0FsvMv7xbO
	P8lh2o72xxDlAAFA01oAAlQiLVxf3m4jzURRYzozeBb5Lz85xeAKVimGMYvbfsaLtnD/74pJJ55Qj
	G+/CebDf0pJKbXSrasdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8zz-00000008CU9-1wDd;
	Mon, 14 Dec 2026 16:34:03 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30] helo=mx0a-00082601.pphosted.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8zx-00000008CSX-2080
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 16:34:02 +0000
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAu8B2028026
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:34:00 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=lyvVJXSjPOpnWFZKEHuz+cpXLjmhznvA8lU3q
	uYUhTg=; b=Y5VP/HR+qShB0baozMiIltEWrb9kOGmf6rZBaueRXUk6DxAJM6aFz
	rmYebsiGhfMQTXWKMkUtuVEG3I7kfNJ4DwYcS5UteMxYSDN8vBj3UCcjhd/ja2BN
	79y695QYiUJot2lefszfHanCYz9xKhHp54jbz4Sgg+NZ/ijRdO63MAzodPTTWVrs
	FQJSROWa1hyIDsD+WGDm7JNZ2vFa+vBPtxK1WhCHQUB7Su+8K3qZfJB+h/rkrDf8
	+RGWSeuG/xqJ53PoiPs97+PILklwwjCpc7N31LIbXvxRmnsB5uhfo198R8OjD+Hx
	NBWYc2fIWqFYqoSKS46LKufdYRVBG2yng==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jh2msa8fc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:33:59 -0800 (PST)
Received: from twshared116698.16.frc2.facebook.com (2620:10d:c0a8:1b::30) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:33:59 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 6333330AA4A9B;
	Mon, 14 Dec 2026 08:33:45 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>, Bin Luo <luob87709@gmail.com>
CC: Keith Busch <kbusch@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>,
        <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261211035746.500-1-luob87709@gmail.com>
References: <20261211035746.500-1-luob87709@gmail.com>
Subject: Re: [PATCH v4] nvmet: fix passthru reference lifecycle and locking
 races
Message-ID: <179726602503.2108814.10396548205087064785.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:45 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=GuPXaU1C c=1 sm=1 tr=0 ts=6b201a77 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=VwQbUJbxAAAA:8 a=GhtkEJ9Mwr5xl_8FPrIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: DnNCz4joQLPUREwVVNVSk75iRocYEZVf
X-Proofpoint-ORIG-GUID: DnNCz4joQLPUREwVVNVSk75iRocYEZVf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfXzOCTRjEJyYOh
 bGdBqgrwFKaQJZQvLFiKz7T2DH2EUL/uWYehoyw5rcL/UAw9kIq3virYp7hbmM1tYAuQr051bAj
 PGvyVmYGXNBmjoufyRMIyYJuDpZArM4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX4gN/SutaKajB
 clfNwTitKEEdq/Elywq17xH9ZJt+jKoDDbDdkaOthaFxw+Ahdyff0SnnOZ374lZHm33iZtbQpya
 9Gcg0SwykOSYObiT5ZbaH4eW4E4nHFgntos4zSktV7yqPuDO3mYvoV1B6KsqF9HA+jBJhrKd9Hu
 6PLxI2RSWqkRH1/GjaDEaCOmAcJfTZEgepaYQ8vvxpOwVdMLAesplUP3qcDqA7nchpLLGkQdY/O
 jvCYebtomtol6InwUaGSHCZLQwT1Cz8GVWhZblKzGXTwsFffin+2kljNoLNavlgs1yST/W0ylAc
 HfHC50DkL1ZKpERMo4XbHms8kFnPi24vrF4+V6cEU6yjL0DhwRuRv2iscp7DzqgU/DV3dznwNqY
 JZnFdGPK8SXADJWML9zkvGKKEvX1bpJBUlBHQu1tWadJw73HXO8XFo/vts5M4dWNiLYXLDC6Sgl
 ibPZt8i2mel2Zx1gzkg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_083401_639945_669F14E0 
X-CRM114-Status: GOOD (  10.66  )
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

On Fri, 11 Dec 2026 11:57:46 +0800, Bin Luo wrote:
> Commit 5e12d81874a1 ("nvmet: fix use-after-free in passthru I/O hotpath")
> introduced a percpu_ref and NVMET_PASSTHRU_ENABLED flag to drain in-flight
> passthru I/Os during disable, but left three lifecycle and locking races:
> 
> 1. nvmet_get_passthru_ref() is deferred until req->execute runs in
>    nvmet_passthru_execute_cmd() or nvmet_passthru_set_host_behaviour(),
>    after nvmet_req_init() has already returned. If passthru is disabled
>    and re-enabled while a parsed request is still queued,
>    nvmet_passthru_ctrl_enable() calls percpu_ref_init(&passthru->ref)
>    before initializing passthru->ctrl, nvme_get_ctrl(), __module_get(),
>    or setting NVMET_PASSTHRU_ENABLED. A concurrent percpu_ref_tryget_live()
>    both violates the percpu_ref init/exit contract and can succeed while
>    passthru->ctrl is still NULL, leading to a NULL pointer dereference on
>    ctrl->admin_q.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet: fix passthru reference lifecycle and locking races
      commit: d8a7d3ec4eee4c555bfe1e77802ad3ec6196f6dd
--
Keith Busch <kbusch@kernel.org>



