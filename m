Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFF7606A329
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 16:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ty2iLn4F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2xUonZlVuqsx4LV/ja6DGD2FjeT6y1V72hanWxh27+I=; b=Ty2iLn4F6KGjxp
	r8pVkU3zyZpB4YLV3yMg3iQiioqWkW3aVCf+NldP4HtK+95R3J412pZcgBtIsAY0BZ0wDgJRTS1pp
	nx1BYBADpJTwILCsIcjGNDwiw8RK94W/ZjYl2bZE6k10EX4uB52VVa8N9mUsxVYC0ILm23qdvIl1+
	ggb57YrVvc1Nq8mKVZn/X8JoyEY4S1B6qvR6j5POD1yTsqF0LW+ZwYkU3l9zBO2uRCx9eazh/PB78
	7xkrCDL/xDurnkj9hWfd4Sp+e2vMFoPexeakBecTmi0mFRenNTd2z8IEI1D8K0ZkYHA9WRDe9WPAL
	CrYvJJGG6frriQj9iaYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4F0-00000005GFD-1zeN;
	Mon, 30 Nov 2026 16:28:34 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4Eq-00000005GA0-1twd
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 16:28:25 +0000
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUG1YGJ587027
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 08:28:23 -0800
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7wbg245m-6
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 08:28:23 -0800 (PST)
Received: from twshared36151.31.frc3.facebook.com (2620:10d:c085:108::4) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Mon, 30 Nov 2026 16:28:10 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 106BF2FCE6224;
	Mon, 30 Nov 2026 08:27:55 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>,
        Moritz Hiller <m.hiller@pc-heini.de>
CC: Bjorn Helgaas <bhelgaas@google.com>,
        "Rafael J. Wysocki"
	<rafael@kernel.org>,
        <linux-nvme@lists.infradead.org>, <linux-pci@vger.kernel.org>,
        <linux-pm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261127104637.219891-1-m.hiller@pc-heini.de>
References: <598ee2b4-32aa-4ad3-99c7-db7f9a7e7736@pc-heini.de>
 <20261120180814.GB1810@lst.de>
 <20261127104637.219891-1-m.hiller@pc-heini.de>
Subject: Re: [PATCH] nvme-pci: wait for MMIO to come back after resume from
 suspend
Message-ID: <179605607505.3037597.13015411363566738180.b4-ty@kernel.org>
Date: Mon, 30 Nov 2026 08:27:55 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX9ZVXBeV8orR8
 lHeti8T1UnaLhGP+mawtH1i6ByDxwwt/sGyg/UpweScQYNpgu1YPclf69KKTzT96chmgKa88hS7
 78XZr17+2ffX7fEtOWjYu5RN2ugXZ2iE3DO1cEToQ48v3J7KeZgmU+ie8zdyPs9ZN+gVXIRD2It
 nQdhw7FSxTdK8LBTMtVI0y4UmVomwT6pJYWd5pGlmuvhiIC1JL1IBHastb4MtlOBs8VRgj6R4SK
 25zi/WFYEGkkZivDhtNgte+H1BfXUTZ9g7IelOIbZ1gV9xVFATF8BS4iHjbBwwaQEyM8I/PswSp
 cUVKPa9fU91ARs56INVXJT25gIlXHOOpCdZfWyej02IVm5GHZfZOihbMcpAwHI7iSnUouPzGAOa
 FdbGXzwteNZidjcfDr1kb7gQd3uhLgWrwyGSFYH61pWjHaiR/Y6ntjDjbpRKxFYGdhPOlCXYAk2
 ceD3IOvPKgpj8oAwEUw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX1FbDWsxoaz9i
 UaliZ9ITJ7hlHAVK3h5O497wacI770N6yMit8ATK1b0VqhnZMa1h7yM3PFMYPYKnr7EQdg1JaE4
 FCqmG9e3W62lBOqsDVDtUrremBoeWPE=
X-Proofpoint-GUID: mhrihKnXNnumZ2z1C2oRzrHlF_g0c8rb
X-Proofpoint-ORIG-GUID: mhrihKnXNnumZ2z1C2oRzrHlF_g0c8rb
X-Authority-Analysis: v=2.4 cv=Z595j3RA c=1 sm=1 tr=0 ts=6b0da427 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=zTyVSQpn9glcjovb:21 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22
 a=VwQbUJbxAAAA:8 a=4XjnheqNxR2ywbiGcb0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_082824_619723_B96772B7 
X-CRM114-Status: GOOD (  13.84  )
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

On Fri, 27 Nov 2026 11:46:21 +0100, Moritz Hiller wrote:
> On an ASUS ROG STRIX X570-F GAMING (BIOS 5044) with a Samsung 9100 PRO
> attached directly to a CPU root port, the root NVMe drive sporadically
> does not come back after resume from S3 (roughly 5-10% of resumes):
> 
>   nvme nvme0: Disabling device after reset failure: -19
> 
> The single readl() of CSTS in nvme_pci_enable() returns all-ones about
> 200 ms after resume. At that point config space answers, the link is
> up, the device is in D0 and there are no AER errors. The controller is
> not dead, it just needs a few hundred milliseconds longer before its
> MMIO space responds.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvme-pci: wait for MMIO to come back after resume from suspend
      commit: b2e0423d643818158371825a998401cfd257c74d
--
Keith Busch <kbusch@kernel.org>


