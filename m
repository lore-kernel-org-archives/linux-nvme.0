Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8430606A33A
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 16:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PnvN1mNj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7SG5LuiwwQBK05J8pAyqoVAHtzsF2n9fqCIdhyyvUXk=; b=PnvN1mNjWOTCyM
	IMRx5a+q5nicUYnPBtJLifPYYfxZL78Yu799iOAb7EWxtGq+kUN0v/Ht/1K1fsJNAH5QF/KOI3dx0
	CdrwGAYKVFUuRUC/h8TkwqIGp1i8CT8NEJ54y0ElTd4Vhn07uoO+Q6xvcTTZv+vMC407DMgf3Z3Ov
	zQ7A83a0OXo87IdfDP5g9GOICdZx/dMbcceNF4ZcXsRIl/xneHbx89XY8rFgggK4AnfGqFGVK7FKz
	y+t22Xsq/5FydLx4fUT5Kn6PmE5D9zy/1xTpydGw2uj/Xk3Wx71paRTzu6Y5R9BF2tuY6wA4s4B1d
	moOHkoNNg0QFFqbL8D6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxpn-00000009YDn-1QNB;
	Tue, 08 Dec 2026 16:14:31 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxph-00000009YAD-40wX
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 16:14:27 +0000
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EjoGB3039955
	for <linux-nvme@lists.infradead.org>; Tue, 8 Dec 2026 08:14:25 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jch0fjn3t-6
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Tue, 08 Dec 2026 08:14:24 -0800 (PST)
Received: from twshared31921.34.frc3.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 8 Dec 2026 16:14:22 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 95629305D68A8;
	Tue,  8 Dec 2026 08:14:18 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: <axboe@kernel.dk>, <hch@lst.de>, <asml.silence@gmail.com>,
        Anuj Gupta
	<anuj1072538@gmail.com>
CC: <linux-nvme@lists.infradead.org>, <anuj20.g@samsung.com>
In-Reply-To: <20261030120300.4161174-1-anuj1072538@gmail.com>
References: <20261030120300.4161174-1-anuj1072538@gmail.com>
Subject: Re: [PATCH] nvme: return -EOPNOTSUPP for unsupported dma-buf I/O
Message-ID: <179674645860.1809732.11413379825246334983.b4-ty@kernel.org>
Date: Tue, 8 Dec 2026 08:14:18 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=MtjHeGae c=1 sm=1 tr=0 ts=6b182ce1 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22
 a=VwQbUJbxAAAA:8 a=Z8ojv4F_jOQjIAqlwuwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NyBTYWx0ZWRfX45jTJqbmH2S/
 vR6qenbc8+OVT1nDtN63cBaYq4ilae4wFJbzpxrhLKpeCwmg6lM5DDuy4uyjMP0roxr8C2rwOp6
 o7PhP2BI8069LW6SgsDLlNp11vULBEBOcHMINC6G+PpEZG2s8FpJcV49pwbGTQu5bEO8JLd+ati
 9MWpUpiTZi01ehj69yZRRYFE5o/+c0qp6I7y5CNrKBmVF4GaxaFiXIYJbtXLqqrHfze58OxOyR3
 G9A6Obio40is3Zd1OvELWnfKsYeyQrKeQsjEFUusW+Q1UDMWXShzbkcO2jT9YE85QVi6R1TCQe2
 +qtlY67nK5I6bAoaHC9+9V6RlNCpEBL8Ut5ZtNQK0VWTB/YmwfcqAp7n6g6rTTXfzUcneNH53Cw
 2h3xFxiqNcyfz0HCycsVOnfJTJ8mruTQwHYQ57BI5DVeJY7E1BUeI+ZxufGkxk5z9USiqU87GQT
 XEhe0gYwsim7XW+4frg==
X-Proofpoint-GUID: 4ZguHQJjR8EcJ3DNY_fywjPjbaY9sgXY
X-Proofpoint-ORIG-GUID: 4ZguHQJjR8EcJ3DNY_fywjPjbaY9sgXY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NyBTYWx0ZWRfX+rrsqVOAztp1
 FvHD/jh2yWxSXMnIf/S7wrLgXH2iBaW1xl/Fthnwh6uTMonlJbatfyN5rzy8b6hujJiXGd3etgi
 rbOY9jb3uoFwAaA6hCB6lTwCcV/xFTk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_081426_054536_CAA37FBE 
X-CRM114-Status: UNSURE (   6.55  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 30 Oct 2026 17:33:00 +0530, Anuj Gupta wrote:
> dma_buf_io_ctx_create() uses -EOPNOTSUPP when a file cannot create a
> dma-buf I/O context. NVMe currently returns -EINVAL when the namespace's
> transport does not implement ->init_dma_buf_io_ctx, making fabrics
> namespaces report an invalid argument for an unsupported operation.
> 
> Return -EOPNOTSUPP instead.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme: return -EOPNOTSUPP for unsupported dma-buf I/O
      commit: ebf85677b191cfb56ea886758c8c788a36f54c87
--
Keith Busch <kbusch@kernel.org>



