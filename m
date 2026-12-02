Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E5E606A322
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 17:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zEvvp+m+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jcSfgmWkG52j5SzWsBAm7wxU2wRrkjSvmw+p1W9atVU=; b=zEvvp+m+hTBCmh
	Fo2aROQnpzPlnk3HQ7OPrzXLbIi7Mu/KeG3SafGpBQg66I15qV+7yczq9UEFk0voj7ZtopV58M6kw
	tXXwY7N+Sv8UDABUmr21d9uTFJMav5pzAEmjZuFolP+V65XqrAN1Le/skuCnn3yOi1YbaeFbqAaxA
	CmYIoGjpvJL2/UuO+yXC/9g6RGzhiBGaV4B88ncPqEBf/Dfu6npKAknbSULq8L2Qj6BUB2zwZhwVH
	sP0MZ10zwX1/I77GihOC/8bxEC11MHgLcAay7vEAFy6PmWhMOldU1Q4uFc7ajzexTosNujFdxF8Qs
	vDU32BsXelZFV3HpVjTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm3v-0000000BuVo-0C2T;
	Wed, 02 Dec 2026 15:16:03 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30] helo=mx0a-00082601.pphosted.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm3m-0000000BuSK-0z5m
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 15:15:56 +0000
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQkH53956053
	for <linux-nvme@lists.infradead.org>; Wed, 2 Dec 2026 07:15:53 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0001303.ppops.net (PPS) with ESMTPS id 4j9s4v3e9q-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 07:15:53 -0800 (PST)
Received: from twshared91143.16.frc2.facebook.com (2620:10d:c0a8:1b::8e35) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Wed, 2 Dec 2026 15:15:51 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 30B3C2FE84E77;
	Wed,  2 Dec 2026 07:15:35 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        Luke Macken
	<luke@phorex.org>
CC: <linux-nvme@lists.infradead.org>, <linux-arm-msm@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261130181315.1552287-1-luke@phorex.org>
References: <20261130181315.1552287-1-luke@phorex.org>
Subject: Re: [PATCH v2] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for UMIS
 AM6B0
Message-ID: <179622453519.3405999.1728853102045167883.b4-ty@kernel.org>
Date: Wed, 2 Dec 2026 07:15:35 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-ORIG-GUID: o_QK9kveZwmAF-aSHBPLmNTP1Lnlibck
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX4PgBZH2VXD/5
 Zpiprd1OwDPeG0Wp55vzihkqmA+tSBtgROWT3YW5TuJvEUgAh24WE+QjdbTJ5DOvKY0ZI736m5j
 L43sprTbnSJW/+rSI4qWCAgNW9eFF6o1tlDwWI1garrAfBF+Xz9MgZ89RmpNdOCeSom9Ys9dkU9
 L0FvSmfNg63VZ2v8m+brKhcTxEaNHZjQEUAc6Tce+CaffTTiT8xSlsRQuSj30hov2XBY+g/fXZL
 CCurQA8DXCsw3TIi4NWUhE4kdSctV8ZZVERpf9raMM4dkDejvFlacs8HAH3YoN46Gso48sRhDjU
 kfrVTl7KF7gNNES/Nw90Sif9Kh6hp2LDBscGSJtwtoQmN9OeQftFOwMsIYWdtZ1SCtYS5Nu5hKO
 kpp3GpzoJ2rF5uEalsBD7NhAis+7UET0s7EFEJ69lUkoa6PnSFHu9WvBdFPInr4GFZeuNCNRDua
 FVB6699/JtFDaAN+60g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX+tLQsjRBVirG
 0N+p1z/frzpCYXlCOGHuLyA62cCfytw79U5TvI1+opB6Tz12S5ezy2B7aCu/ubVNEoX4DqOvwny
 6hQGmFR6S8fYPmYbb0RiHsvsUL0HmHU=
X-Authority-Analysis: v=2.4 cv=c+w+0h9l c=1 sm=1 tr=0 ts=6b103629 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=VwQbUJbxAAAA:8 a=a663Vskrfw-mP6g9EhIA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-GUID: o_QK9kveZwmAF-aSHBPLmNTP1Lnlibck
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_071554_439063_11C12AAC 
X-CRM114-Status: UNSURE (   9.82  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.2 (-)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 11:13:15 -0700, Luke Macken wrote:
> The UMIS AM6B0 accesses memory past the end of a PRP list that
> completely fills a 256 byte small pool block. When that block is the
> last one in its dmapool page, the access lands on the next page. If that
> page isn't mapped, no IOMMU fault is logged and my ThinkPad T14s Gen 7
> (arm-smmu-v3) hangs:
> 
>   rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
>   rcu:  2-...0: (1 GPs behind) idle=e86c/1/0x4000000000000000 softirq=36187/36189 fqs=12506
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for UMIS AM6B0
      commit: ddd65481541673361b23ea7efd7981f2f2242cd0
--
Keith Busch <kbusch@kernel.org>


