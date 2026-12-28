Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7D0606A335
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 16:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jtkrovaT;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=bzWxUfEZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8A0q4IiK3V/5VlEEBqdllkj+rdmS0oaD14NtX/OOWEI=; b=jtkrovaTHomI7Y
	lcYt0M402prOs8cS9txweZ4apPZ1ljuEzd1DvxpnLjQaIDJ7ZnJdH6ql62B0HTZDhuEjCxPxOHbyb
	1TiaS/be8ZvSMzwutW5+Jz5N0RBWJZojNzPZ1lDaZRyw+d9KExXpDcSq3K/waiAg+ASZ/aMhbv1ra
	nDZl8R/vcHUAEwstnEefJfURiGYBBtcbaHfL083TOOniDkWuULBstlXNxi+/v9+nX2O1xLmaWbAPE
	PyxysoBlM/IkvIiKCmj8LiKlpseplL8pYFi/URXVFg03GM7831TLCf+2z/86qgldrXJXLWxApZcdr
	iwOG6FWt7aC2uj1Bs1iQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDYp-00000002Zeb-1HAr;
	Mon, 28 Dec 2026 16:26:59 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDYn-00000002Zdc-0GNd
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 16:26:58 +0000
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFmda72667112
	for <linux-nvme@lists.infradead.org>; Mon, 28 Dec 2026 08:26:55 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=8A0q4IiK3V/5VlEEBqdllkj+rdmS0oaD14NtX
	/OOWEI=; b=bzWxUfEZfNyE9BN/j4NBHwHggcoW2TuJJ1GvdgTt8xXZHrFYGGu0A
	ZC3k9I8C8lfFVc54yfHFOr6m7LjNqBo16P7WmxPkjzu5Uz1KaYf+CSnMt5CutNcT
	4uVof0ANYztuSOaMuc8OcXuZ5upFDuKNB6YcmbrbNK9ut50++c4wwG33hKwD7Kvu
	4MoIJTKfrnxdmX0cW544bkD4xRsqQZFdNPXAs2o76gj8fIbizEBleMq6sz6kHNNx
	/FDtBP5gR6BKGGEwz1bubczgN76DlkRHhMCFMEZ4krnrxlW4yWkZA4J3/N/zycr7
	SIr1E4AJlgikyvHhgYFm8gj710wTi44TQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jtc9a13xx-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 28 Dec 2026 08:26:54 -0800 (PST)
Received: from twshared39890.34.frc3.facebook.com (2620:10d:c08b:7f::3696) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Mon, 28 Dec 2026 16:26:53 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 564F431636CB5;
	Mon, 28 Dec 2026 08:26:48 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>, Dmitry Bakhmatov <desmitry@gmail.com>
CC: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>
In-Reply-To: <CAB6ZMDzz8V1Jw0v9z8eVYz=cScD+GyXrX07ggjerMOtDGuv65g@mail.gmail.com>
References: <CAB6ZMDzz8V1Jw0v9z8eVYz=cScD+GyXrX07ggjerMOtDGuv65g@mail.gmail.com>
Subject: Re: [PATCH] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for UMIS
 RPJYJ1T24MML1AWY
Message-ID: <179847520834.2224196.1106241926239269399.b4-ty@meta.com>
Date: Mon, 28 Dec 2026 08:26:48 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=HsrjiETS c=1 sm=1 tr=0 ts=6b328dce cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=wpfVPzegXHpEFt3DAXn9:22
 a=VwQbUJbxAAAA:8 a=7PWMEdt59gkaBBEEAL4A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: gyHlwZJCOCObe3wWGtGykesw0HbyxRWC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA2NCBTYWx0ZWRfXyiT/XLbEEPhe
 QgqLcRREyYyFbC2L929bXA9J4lp+UAYsjBhd6egKg+Sf/caHHxjMmz7Ce+4Vn5W666jSL/LM7kv
 qxFihJDmT1K5c6HCudR06KvsBXzjcxE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA2NCBTYWx0ZWRfX1flA10xg6X1u
 eLXjhDPKCi1s3N5bLEYFC8k8UwMeyYJlNE5pnWXu1u5C0lEqNhKqssgMRXge+2mZEYySW5j3xdS
 m73mTKns7cLAohbGDYEeQViP3ElUabo7zkxCZH2thxGbR6z2/IlrdWKbeflkJCi/Gpc48sxvi4I
 y3jSz4Q2ewf6RDDSRii7Qkskn2Jz9n8+BVh1YEuKpj5I2cNofekddFiEPBwTUZ898VRkezKX1Ai
 yUQEkevbfsWDrhJFOoNVcDxXU5/BJ1yjDdkK2xyzAZP4e6+HG4JJk53PKu4f4nMzfSDFZ8xkRfE
 bMGqJQWeMKf2z1PgGoCK/eFo9NBjFlDX2sxtJ31VrvUrnpA41Ywzvasf05rMvwHuHdB+t13eFmX
 muhkZjmeL/ZPvwctGuerowomkrHtZE7bit4GOjH6rM7V/FhrjxJgCgZvJJNbD+M9eGBGZfCMoFY
 ZzkqsgFQOHKl1W3BS2g==
X-Proofpoint-GUID: gyHlwZJCOCObe3wWGtGykesw0HbyxRWC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_082657_337174_C90C597B 
X-CRM114-Status: UNSURE (   8.05  )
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 26 Dec 2026 10:53:09 -0600, Dmitry Bakhmatov wrote:
> The UMIS RPJYJ1T24MML1AWY (1cc4:6c14, firmware 1.0L06C1) accesses memory
> past the end of a PRP list that completely fills a 256 byte small pool
> block. When that block is the last one in its dmapool page, the access
> lands on the next page and the IOMMU faults it:
> 
>   nvme 0000:bf:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT domain=0x0010
> address=0xebe3f000 flags=0x0000]
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for UMIS RPJYJ1T24MML1AWY
      commit: 48765ab2422befd6eb055da1dd8e26538bbf649f
--
Keith Busch <kbusch@kernel.org>



