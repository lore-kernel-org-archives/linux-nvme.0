Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7E1606A682
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 16:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y1mZ6qu+;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=JVzOGmh5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ma6Ck/2HjytVr2VwfxhFnW8ySpldaN5X9H1t7cqnd7Q=; b=Y1mZ6qu+6A2xIX
	7e7X8HMfzRe2ewO31EDhUVf2EtWJP+vJft4MbL0mhBCgl1vN23i+Os+dfDJC8dW4UAqn0tDVIYMre
	27wF9QlVKil9NKtf4mZfmpb9H9vkRVQ0Z6wcb2fVLR/O3q/LW0wxnQ/AffM2NbL7JAKJ5MQ++rCkr
	MXXACJoOGKEBuX9YQeu1pEtVsUHHFmjJHsT85Tyh1rlc2rqGpd218Yl7pXdrmmq0p8WsKjTOIqXXU
	ZlAX7Sd5TGC/RiZdok/a/D0bxApEYuln7c6wgkkNnF53hFSgfle159Bv6fw6czpr+8o32cSyFX/N9
	M9XME13OuMoMKcCfG6Pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDYp-00000002Zel-1nAo;
	Mon, 28 Dec 2026 16:26:59 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDYn-00000002Zdn-329h
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 16:26:58 +0000
Received: from pps.filterd (m0528004.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFnemr2747223
	for <linux-nvme@lists.infradead.org>; Mon, 28 Dec 2026 08:26:56 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=ma6Ck/2HjytVr2VwfxhFnW8ySpldaN5X9H1t7
	cqnd7Q=; b=JVzOGmh5KNjSlKU/PVcGc3Xugnx+xX8krphXX9XqJaUL5eqMT6VK7
	YaBAlvw6m+lKjH+JeUcQnIxKbE5erhGEVRYGCZ1Sc96oUbb31OxcEGsK2p/bEAUX
	T6/NcVilaQCk6GZT28XkSY3CLdh7BT34wGBhmuWWqYWMOmokh3RzHN+6ZPCstsbC
	2kon8+ij2NCala3imykrLO4XU9v6RPtV1a1Dw6CVm6JxL1wEKDLLSf6lkAw1r2u1
	FzT0MIByGqM+Tv6nVjzKmlo6vc83TWYKqpq4mA13I+a1A17OiNrtmoEzhzAJYc7t
	GJQEEO5MiL9nH3zxtGHbkdTmXDL9nZqog==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ju03hngeb-5
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 28 Dec 2026 08:26:56 -0800 (PST)
Received: from twshared77365.15.frc2.facebook.com (2620:10d:c08b:7f::4fac) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Mon, 28 Dec 2026 16:26:54 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 5AAC931636CB6;
	Mon, 28 Dec 2026 08:26:48 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Qingxiang Yuan
	<yuanqingxiang233@163.com>
CC: <linux-nvme@lists.infradead.org>
In-Reply-To: <20261226123500.10-1-yuanqingxiang233@163.com>
References: <20261226123500.10-1-yuanqingxiang233@163.com>
Subject: Re: [PATCH 1/2] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for
 Kingston OM8SEP4
Message-ID: <179847520836.2224196.15646306993625656804.b4-ty@meta.com>
Date: Mon, 28 Dec 2026 08:26:48 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-ORIG-GUID: WHxMIBYF93GmbGGwe-4dUGmFEdKc4x01
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA2NCBTYWx0ZWRfXxFini0MFdWJU
 pMO8NEw4caFsH7urXbOtkmDVtHh3JyY1CNw2Nef3ZYzAP5OIWB1WePiNsNVZ1bMLnlQAsnuTG1q
 rZC/AuzWBpgKCZA/wn8PYzme9AyzygA=
X-Proofpoint-GUID: WHxMIBYF93GmbGGwe-4dUGmFEdKc4x01
X-Authority-Analysis: v=2.4 cv=QbDzLcbv c=1 sm=1 tr=0 ts=6b328dd0 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=GbPsI2Ihf5RTnMjR_gZv:22
 a=VwQbUJbxAAAA:8 a=qCDfXyt5Ia2Gpyuu85oA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA2NCBTYWx0ZWRfX2M9qLUzTJjGv
 6mYLOXWpqPYVn5a0frlV7xQw634Hq9Mwv9rXefVY/XBdFicIwOJMYpi3pB3eUHttGQGCheFZ1jB
 +Q9pTxP6WLjmUSTZwG8fZcuGujdYa0K2tFOWeEBuRR3g+bTXXSNoAzDwj8JvqLO6JxfeJhQ0DFG
 KUlqZgiIKShWdKSiCnHUs8bMZgy9gvQPsAmunw2OHmlrsLulgYfVuj34XyT226ybjFWDqhAvi4f
 LPHV4XWDYeU0hng94Wbxw+X9MCJH92yXQGC/C3Gg64ZVZfelX3Qirn+D6n1tCxod+y6jfJskiRn
 nWzbIhxj9X+TY8xU5dt+4VW5Mo/aEuqeJ0n9C60QbjaT6N5djLuwQ7UB+IiPUT7GXlmiUbE3poW
 ygLN3VxBPJVfz522tZzbvHjFuPytGOyEaezGbb5fUCzxBi2+xFOeUFwyvM/e4sp1IGN+5YS9OZf
 JRtF4QIbY8plDboRD3A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_082657_891193_B9AA9D3E 
X-CRM114-Status: UNSURE (   9.42  )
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

On Sat, 26 Dec 2026 20:34:59 +0800, Qingxiang Yuan wrote:
> The Kingston OM8SEP4 (2646:5014) firmware prefetches past the end of a
> PRP list that completely fills a 256 byte small pool block.  When that
> block is the last one in its dmapool page, the prefetch lands on the
> next page, which the device doesn't have permission to read, and the
> IOMMU faults it:
> 
>   nvme 0000:03:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT domain=0x0011 address=0xe8760000 flags=0x0050]
>   nvme 0000:03:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT domain=0x0011 address=0xe8260000 flags=0x0050]
>   nvme 0000:03:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT domain=0x0011 address=0xe8060000 flags=0x0050]
> 
> [...]

Thanks, applied to nvme-7.5.

[1/2] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston OM8SEP4
      commit: 5b40712d12d00ed764ace0dc8181fd51296b0aa5
[2/2] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Great Wall P300
      commit: 5be86e0ccddfae5793507d2b49f61f9b37c075bf
--
Keith Busch <kbusch@kernel.org>



