Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF1C606A323
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 17:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uTvx4s8g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xFJWjmv2BdBsnVr2KnOJKH6vdvjUcQR+nEcBOyNBGo8=; b=uTvx4s8gGBcU4d
	5iMOnTA5HkREnM7rTU3s77PfQZLDRBCbnxoepySDg9EgXRkSc3cmOKKW5w3WAmjSVi4xNSW05tuDo
	y2lvAbrU0Rfo3tBFogMEquMlIx+vOHCvLLMOJUvoZZNxwdrM5KzQwSie0MRLnnaoOp5o4t8JReg0T
	HiH8UHEdADOr6fcpSDs+Gx5o81RPP2Om4uXQxrhXJdXKFjLGJHUFtsgvfjlRaVQVAawl/qdI5EuuM
	rR2xu+w3bWK2ponL1bio6JO6Ux1av1NYS0dzi9OOFqu9c2ywtrLqrTpznFClf4yYgqawRCq7iKBy6
	rgiFWcamCVlgJfUBeyRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm3v-0000000BuWJ-2BmF;
	Wed, 02 Dec 2026 15:16:03 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm3s-0000000BuUc-2w7f
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 15:16:01 +0000
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ERNEl2517283
	for <linux-nvme@lists.infradead.org>; Wed, 2 Dec 2026 07:16:00 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja1vkypc6-13
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 07:16:00 -0800 (PST)
Received: from twshared36151.31.frc3.facebook.com (2620:10d:c0a8:1c::11) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Wed, 2 Dec 2026 15:15:53 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 7B8C52FE84E79;
	Wed,  2 Dec 2026 07:15:35 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>,
        Pavel Begunkov <asml.silence@gmail.com>,
        Bilal
 Hashim <AeeSec@126.com>
CC: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <179610715173.42980.4278125034253504647@126.com>
References: <179610715173.42980.4278125034253504647@126.com>
Subject: Re: [PATCH] nvme-pci: validate dmabuf size and sg_table bounds in
 nvme_dma_buf_io_map()
Message-ID: <179622453550.3405999.12281382687707830304.b4-ty@kernel.org>
Date: Wed, 2 Dec 2026 07:15:35 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX5TTOG6EzYocB
 45O8z89d+fiDqmxNQPWhxtBRQfDyYVMimNLCo954Ux2MogygeF3DnYL2QrH3CmNJT50Hd5ghhee
 V7ffSMTU2F17m3lvoNh2rRWt41Q2oSI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX5XQQ4f9lv1c+
 EpAut6eQyYplCQaLnt/51vUeYCAmHIsMy8uTiP6vLnQMZNTXy6KbsB2koTjfIw+zZYfXqnx0hSj
 f3SPht3uII2LAVJyVaFeI3O5nNviQT35UV1/f9pO5UaXUNsaYN5GcfGv09/JSmLJO6Xl42d4Us3
 t6EkAPPi7sdv5C57/4YiaEu0DbWzeRdCR4OKho3/kNlvLlXLSjN/x/GIpqEJDbipoYIeyM9+oH9
 xic18UNfmluHJnfZszfHU+2t1U0KpVnRKGGxz4O6DBD2tBVXaI0N+7IlWFTgYsryEikUgQ6IhjA
 7g1YS1FOCmaQ7VINDSAph3bGkfgZvh8RxEHeqIg5YG2I5PY8DV8/Fg7uPdEDnf9YuNkkwfWafrg
 Zu15UgYSV18kuu09/UxgSx9s33ob3zi/biVT7D3yK5evkTG+4aNNMBwAlHtHJ6j/rICR6pbEUye
 V2hXBTwFZXL1DKENx2g==
X-Proofpoint-GUID: cv253Xyjslxofmf8oQ9A9eRpgWtYKj5_
X-Authority-Analysis: v=2.4 cv=N8O8hG9B c=1 sm=1 tr=0 ts=6b103630 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=VwQbUJbxAAAA:8 a=TouHSowBs2959zuVbusA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: cv253Xyjslxofmf8oQ9A9eRpgWtYKj5_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_071600_746571_542B91BD 
X-CRM114-Status: GOOD (  11.69  )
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

On Tue, 01 Dec 2026 14:39:11 +0800, Bilal Hashim wrote:
> In nvme_dma_buf_io_map():
> 
> 1. ctx->dmabuf->size (size_t) is divided by NVME_CTRL_PAGE_SIZE and
>    stored into a 32-bit unsigned nr_entries without checking for zero or
>    overflow, and nvme_rq_setup_dmabuf_map() indexes the buffer via the
>    32-bit bio->bi_iter.bi_offset. Reject empty dma-bufs or dma-bufs
>    larger than UINT_MAX.
> 2. When populating map->dma_list[] from the scatter-gather table, there
>    is no bounds check against nr_entries. If the sg_table total DMA
>    length exceeds nr_entries * NVME_CTRL_PAGE_SIZE, map->dma_list[i++]
>    overflows the allocated buffer. Conversely, if the sg_table total DMA
>    length is smaller than nr_entries * NVME_CTRL_PAGE_SIZE, trailing
>    entries in map->dma_list[] remain uninitialized (kvmalloc_flex() does
>    not zero-initialize) and could be programmed as arbitrary NVMe DMA
>    addresses.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvme-pci: validate dmabuf size and sg_table bounds in nvme_dma_buf_io_map()
      commit: 1ff946ecf80bcbc929ba5f80812b1f4646cf19c7
--
Keith Busch <kbusch@kernel.org>


