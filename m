Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E96606A6AA
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 15:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x9x6Lhb3;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=BtAY0ID6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3EvWFcDeypqc2hNlrE5MmMDjjamlTekfPGpWE43QuSs=; b=x9x6Lhb3p7o7qO
	yC64TcaBfB9TXHKr2s/h2t7ISeGhtADmshlPibj0qy9OXGB+BJa3V5ftsYyFcHFtNAm5UJkVET8MR
	VBI/LKzUtGsQTHuY3UNZ5EFlyOuuaN4rHoYvTyAWG27pcDUbenPJ8Z+v+Y7jvY+z6V3Y8N0Xxeqox
	LyBPE43nFtgmMhuv7iB4gi7JIi3idUuRK+vncvqLun1mnToxfUUDVmEgKU7+5PwoeOtKTsKpyX7tc
	YL0V46TbwRIa6JVqUFV0TMUwBA4aPd2nhKrmLE/9+vQbEUfdhGmVlhUzmA0RNGXDPtMWkquZnFxUl
	9pMwjy4cc3okXvl3b0Uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgFc-0000000FnH8-001z;
	Thu, 10 Dec 2026 15:40:08 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30] helo=mx0a-00082601.pphosted.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgFY-0000000FnFb-1WcN
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 15:40:05 +0000
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BA473K61691935
	for <linux-nvme@lists.infradead.org>; Thu, 10 Dec 2026 07:40:01 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=3EvWFcDeypqc2hNlrE5MmMDjjamlTekfPGpWE
	43QuSs=; b=BtAY0ID6f10fENje0U280BeqE7RSdFc5xAyWTqfWuMuZoNBJ+k1py
	Pjl4qv9/qKtiZaj0aQTOrsW+wQmsnp1zbWG70E9qbe/Vld5I2w5YmgzbmTyBKWF/
	al+XkflGglkm7HCUC8r+dRbB7uiMZRHcHssNHZXGOxaWq533FA8XumRHcSyr+kne
	1LjSXfyOLjkwnJrZbqCPlcNxwhmuefca6bp7SO0/CY8K3TKYy5iqr9DzKzBZgBd9
	HoGGZ7QeIhl8pmPKXT7Ag4ERWp2SElCfFAP2oxRww8J7E4ExS23vjjMRkZKl5lXD
	sKuTZJMXXA+MOWcF0/mVe12eZ2XltOX3Q==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jfgjevh2r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 10 Dec 2026 07:40:00 -0800 (PST)
Received: from twshared20028.01.snb2.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 15:40:00 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id CCAEB3078B592;
	Thu, 10 Dec 2026 07:39:57 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        Li Youhong <dayou5941@163.com>
CC: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
        Li
 Youhong <liyouhong@kylinos.cn>
In-Reply-To: <20261207094206.3060084-1-dayou5941@163.com>
References: <20261207094206.3060084-1-dayou5941@163.com>
Subject: Re: [PATCH v2] nvme: round physical block size down to a power of
 two
Message-ID: <179691719783.2441095.1093033024903587008.b4-ty@meta.com>
Date: Thu, 10 Dec 2026 07:39:57 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-GUID: VXszn8aH1jpHVEci6_F-vqRj5cxav_wv
X-Proofpoint-ORIG-GUID: VXszn8aH1jpHVEci6_F-vqRj5cxav_wv
X-Authority-Analysis: v=2.4 cv=YcsodARf c=1 sm=1 tr=0 ts=6b1ac7d1 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=2ASepObq-0otufXe:21 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=VwQbUJbxAAAA:8 a=ITt0sXajbyq42NLgGFYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX3FvZjTwUuVFi
 Zle5M6CnTp6Rb0mNHKLtjpzrl7oaamBxHNGBde0mHY5sLqO0lNkU3xTHWwZc5OVXRo8PfcHxUpv
 nE+Wz82a4Uly55rBr13z42i6CeC4K9g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX+qwxM3Zqbup/
 L6qvQVgw/0eIJkh5fhtPjWv86iWjvlAFAJc8npgUfDDc2xyYWaojbIn/JyW1cYZI8J6jT+jWbNb
 L/mDP1pKZ1/BeAjL7+4JbzA4PD9MB/I4ktxLeK6yAp0LLnY+FoIr+QYBiR/4bY4AOHniGbG9j2p
 RXs5XU0oXEWKxDlaIRfBThganS9JtkKbEF/0BQZlQUNiSi/M97OpIf4NLIUJESbfxdnkx0SmasR
 JGjPYYv04dopxwjjij4+vtLH/xV+HTBZ26Ll+59rGRq+UtatjVpSQFAzghKAePbKvwnVCJDJpQc
 w6rgdJsI2QugkYDdv+SeZpc1AZB+NK1t2UQveEohdr0fVE8bVfH11tE9LOyqmWJ0Eia6a+vAUyG
 jGE4th59O7DCZpb7xWqa+xts5ZekV2T4+KIYJUxdn6/MRVsHLk2ERqpvkFHYM6AzsyOj4KEReqw
 1mRIT+94iZgUc3aVGhg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_074004_563181_CFCA50AA 
X-CRM114-Status: UNSURE (   8.48  )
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

On Mon, 7 Dec 2026 17:42:06 +0800, Li Youhong wrote:
> NPWG is a preferred write granularity and is not required to produce a
> power-of-two byte size. Combined with Atomic Write Unit Power Fail,
> nvme_update_disk_info() can therefore set physical_block_size to a
> non-power-of-two value such as 1536 when LBA size is 512, NPWG is 2
> (3 LBAs) and the atomic unit is larger.
> 
> The block layer assumes physical_block_size is a power of two: stacking
> checks use bitmask arithmetic, and blk_validate_limits() rejects other
> values since commit 1da67b5b1754 ("block: Enforce power-of-2 physical
> block size").
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme: round physical block size down to a power of two
      commit: 23d20e47c809c0cdacee1f7950edb6f2cbc1591b
--
Keith Busch <kbusch@kernel.org>



