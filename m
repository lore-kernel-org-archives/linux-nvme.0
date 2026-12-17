Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B12606A329
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 17:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tPNzPXuY;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=TiyvWL42
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qf4MvSEfJ4qqo143WDmjhs6xBSDlA3IcDyz/a0FAiro=; b=tPNzPXuYlFxJWd
	3q+bFnrx76EyTg7EhlIsmOiyPQX6WiusjLB6J4+eu8Knxq2t93bt8JtsQEmZ76bM//nAPAshFD1EM
	q0wohbPZWU6P/21Cba6hgEkNnYYt5JTPZWigc8YeKKfZOw9nSw2uFLJPlyHX9JAcHIah0S5+L+Lm2
	H7eKr9ZbEiYuQxZsyh0Jpvo6Cv/9XQCwcogOtZWKvT275nDHn5+sfvA4861tWgziTx798P4Ut6zds
	cjQr4dJLGcg/96kfFGzAzYLwu/U6gQdM7/mHvsvxhbTHiN03y7s7jrqv1B3DXIcZhe0S6K4tSvdtA
	bKLVRi2qSiSnFVMsSOKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeF8k-0000000HXND-3tk6;
	Thu, 17 Dec 2026 17:19:38 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30] helo=mx0a-00082601.pphosted.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeF8i-0000000HXMO-1prL
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 17:19:38 +0000
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BHH4Mnm4096635
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 09:19:35 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=qf4MvSEfJ4qqo143WDmjhs6xBSDlA3IcDyz/a
	0FAiro=; b=TiyvWL425va+zqpBr/ynwsbew+gZtRD1wJfnDZTvIaQRRDRJOq/zC
	LHe7a32qydHpxSipK+/PpVpzePZEWU8Di8EAtZR7Su5xwWk24Z0mk5lgNsjQ9mSM
	XxgDp7riBO4ZqrtPUDoF1xa8B9sCIT7g6c1hpvQ97d9/wDHz7KOODAZS+YTQmzW5
	U+eQtpBY9xvIotNVy4xix1LJwGnegGUnc8p3PqoJQgDD4xOYpK7/F5Wcrl0m+tsQ
	eChevq1dl7o00AiZVt7CGKrY2NsZxiSddODlFaIj0zRPwKXkaARUrqycvGrDGfqL
	aj/YMv92W8FAOMaYYdD9m6pqDmzX853NA==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jkpxd36se-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 09:19:35 -0800 (PST)
Received: from twshared26732.04.snb2.facebook.com (2620:10d:c0a9:76::238a) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 17:19:34 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 0021430D7C009;
	Thu, 17 Dec 2026 09:19:28 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Keith Busch <kbusch@kernel.org>,
        Hang Zhengyang
	<hang.zhengyang1010@gmail.com>
CC: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>,
        Pavel Begunkov <asml.silence@gmail.com>,
        Chris
 Mason <mason@kernel.org>, <linux-nvme@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261207005219.2228793-1-hang.zhengyang1010@gmail.com>
References: <20261207005219.2228793-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH] nvme-pci: charge dma-buf map memory to memcg
Message-ID: <179752796898.3691346.17050211524756261289.b4-ty@meta.com>
Date: Thu, 17 Dec 2026 09:19:28 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NyBTYWx0ZWRfX5RjmprgU/OCQ
 7ENZ2wHRufdYKuFYyhwN7RcECqHq0CJQx2gcdZ+kttVAGDsRb9Ek2qf10u0EYjgNMZvY0petlZV
 uMlcHu27Sw9eHlMfgo+Tpm6QrhDMTNjcs4sPqOeagRy0+3q31H/Kk3k8Vy7wEvxVpRaxSGwLACR
 PjqYcZ81dX0VJgQwrGXdoJlF8V3OETUX6F8Z3m63F/Zr22pBJepvxo6xC+cbW4g86GyVl34ph3z
 woqu4kv8I1OmSjKvXLNE//e1neXodskNQhfaFbTL8XoCbX8TTpf9SmsxlFlBaTh53BpQZM/20Jh
 y93eqMPQS3ZEGnb/de/+iOQlO7zt1YSOvys+Axi/wxTo4/24ar4i0JOAvo2jiFMzf+S/CD5eIcj
 6CudXurSG98RDbo4Wx3aSjaqw/8aWRi0xaqPU7HGgE68jDs84aQRIxnx+mSLFNXfbnYAipjsaET
 osAJrzdn8NL8bon04WQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NyBTYWx0ZWRfX7AIVGsF+SaPE
 DdqwAcPB1UXrT+iZX5MWnzmBO40F90iISinB/uVjBd0muDsa2PImWqrKoCHM2rV8i5ji3J322NC
 LaOszjVCKqG27xpqsQ7xQzpVhvJBsto=
X-Authority-Analysis: v=2.4 cv=a9+lZkSF c=1 sm=1 tr=0 ts=6b2419a7 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=VwQbUJbxAAAA:8 a=6xqKMgoj_1s5vwRuh5QA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: HtOwSHaQLENO7fDPDSpSaUbDXHIJmf-U
X-Proofpoint-ORIG-GUID: HtOwSHaQLENO7fDPDSpSaUbDXHIJmf-U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_091936_594268_D7EF99AD 
X-CRM114-Status: GOOD (  10.91  )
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

On Mon, 7 Dec 2026 00:52:19 +0000, Hang Zhengyang wrote:
> nvme_dma_buf_io_map() allocates the map, an 8 byte entry for every 4K
> of the dma-buf, with GFP_KERNEL. Each dma-buf I/O context creates its
> own map on its first I/O, and io_uring creates a context for every
> registered buffer slot, so a dma-buf registered in many slots gets as
> many maps, none of them charged to the memcg. For a 256MiB dma-buf, the
> map takes 1MiB with the struct header. Registering one in 2000 slots
> and reading once through each took almost 2GiB, while the cgroup, with
> a 64MiB memory.max, was charged only 5.7MiB.
> 
> [...]

Thanks, applied to nvme-7.5-staging.

[1/1] nvme-pci: charge dma-buf map memory to memcg
      commit: 51eeae9c13d686c90cde96159302b5c8b959b523
--
Keith Busch <kbusch@kernel.org>



