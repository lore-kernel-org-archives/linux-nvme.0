Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBEA2606A31C
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 15:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e4D3yiJD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dp0Qp7HhgJHhL/Ix8lzRGBEFS2phQMzU8IrfWORe9Go=; b=e4D3yiJDh21n8B
	lt3wlhyA8NdaSQKHcmKnI5hIozCgS9kmEAn+nSfu1NxM7wbtUg7yHNgRCPx8JCuXHULzk1P2Zn7Sk
	t6CYZyQ+EkCiHjEfhsYpDzCqazoIyRELANPUQ1XtbMG6yTLY2cMNj7aCbI4P+vvqC02zCbgzS9rym
	p2rBz1ALljEud9bR4m/E4ApjkKmfbd04PtWRg7oy7ZGkSUeu1mE97d9Sk6sKqS3pNG4KoTtiW2cJn
	HNaBexsPg5yo3m5FrNY04sUslByjsrjlptGr2OX0XNcv0mVqbj+fMGiIagE0yv50I7uhqkTRlD5Z9
	HxTU0nRbJFx7cLxNpEgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3lQ-000000058Lu-2HCR;
	Mon, 30 Nov 2026 15:58:01 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3ke-000000056wd-2DsS
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 15:57:18 +0000
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjrLw2530009
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 07:57:09 -0800
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7wh498f4-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 07:57:08 -0800 (PST)
Received: from twshared9679.03.snb1.facebook.com (2620:10d:c085:108::4) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Mon, 30 Nov 2026 15:57:07 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id C9B4B2FCE29D3;
	Mon, 30 Nov 2026 07:56:52 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Bean Huo <beanhuo@iokpp.de>
CC: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>, <linux-nvme@lists.infradead.org>,
        Bean Huo
	<beanhuo@micron.com>, Gaurav Sinha <gsinha@micron.com>
In-Reply-To: <20261127133538.3032289-1-beanhuo@iokpp.de>
References: <20261127133538.3032289-1-beanhuo@iokpp.de>
Subject: Re: [PATCH] nvme-pci: add NVME_QUIRK_APST_BUF_512 for Micron
 2100AI/AT
Message-ID: <179605421282.2842583.9148680526871753965.b4-ty@kernel.org>
Date: Mon, 30 Nov 2026 07:56:52 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Authority-Analysis: v=2.4 cv=L9iI0OT8 c=1 sm=1 tr=0 ts=6b0d9cd4 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=VwQbUJbxAAAA:8 a=io404EnzP1z8E2iD328A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 9Q5rK8jcbpJQVT9psb0mEnBuEH_qX9fg
X-Proofpoint-ORIG-GUID: 9Q5rK8jcbpJQVT9psb0mEnBuEH_qX9fg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfXyh4AY7KR0d/B
 AvTk1GC67xoRZmL43MSnmUh5FM6/YHJW4mbgBWZT+enGdHRgNOMbkNXHCZvcDHTcZhItYaX9CHH
 rtdzYn3ArJ3y2y4tyGdv0heRN98qBRvCvrkGy/qMhe/42Q6e23B8SYRy5A+PF6ic9bBndtxl3z+
 0AJ5k0fY8uzjfVHXL2e13bm4O/l4qUdUECyyC0AuXpOVxAwfzoMQoH1LgRwIUqC/WGMnEepu+TA
 25noy5rDXnU6uPxUJF1IfV3DzrfthTPkM/ltCPSVr1iEN/CXMn0qz3UPm7bo9yTss1ouyEp7E1M
 9JlKpBELpqh1dAOVBek5q8jz0kFskeyRS4N9HDsEBHC8t6Hf0AxIkxp3eS5cNKtoumOr2e9rYa4
 lpNS/yuYW1CeWUgh+VmsoE4eQSWhY17Ftqy/6yhItaj4sYVAzS2HzZxDulv+Nv9+BH0ICnrST62
 H5UzlAESqrD9wc07dGQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfXyFIBdbrofCLm
 DzOYfnMuqfGyRBnM3/xkzrfWCQb/g7STBmSssrQTo4zErHYDuIyKA4cRXIrjF/MdJTCErlSQUJp
 ZtffV7enGxy0fQULcNHMEIiw5yQUPJQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075712_613977_0D573E14 
X-CRM114-Status: GOOD (  12.44  )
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

On Fri, 27 Nov 2026 14:35:38 +0100, Bean Huo wrote:
> The APST table is 256 bytes and nvme_configure_apst() allocates exactly
> that much, so the table can be the last 256 bytes of a page.
> 
> The Micron 2100AI/AT (PCI 1344:6001) reads the data for this command
> in one 512 byte unit. When the table ends a page, the read reaches into
> the next page, and with an IOMMU enabled this can be reported as a
> fault. The command itself still completes.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvme-pci: add NVME_QUIRK_APST_BUF_512 for Micron 2100AI/AT
      commit: 0a2aa9e35308577f38dda20e123592a6354b0eb8
--
Keith Busch <kbusch@kernel.org>


