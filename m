Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68271606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 15:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uzeSRPFj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DDuDvdQDsscUtNGUaRN3IagBEzJSdsb1d/bOvM+i2LA=; b=uzeSRPFjOis87V
	k4NVAsV+OyQxidYqJbrXcDQXKPfTINYU0/dL44i1m5Vua+M89v/r/9Eu4sJBtXTYwjL8XPcmUtsjA
	km4ZuEa3TaA6iGiDGrLgvHvv1AKSuMO6oYxcfoxlmbjgMhdb35+EdhIZwAwWo688QovPrZn5ZckPp
	VaoJn6I0RN6/ZHJGC9uZQSkcvR+Yz6+bpQcp/z6DkhAlQRBFYdGCIwWpe6tMFeaDYnIN581JS9edX
	3QrJlNx+CgjeW4ltS8SpN2vdDY6GICotdiiJ0qpx5T5KbwgH8rqHprFExfOQ0YLbAtxVRomhEtQVa
	ZvSCVmonecPiA/GI9zQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm4n-0000000Bv5x-2mvP;
	Wed, 02 Dec 2026 15:16:57 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm4j-0000000Bv3r-3X5p
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 15:16:54 +0000
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQaq92464436
	for <linux-nvme@lists.infradead.org>; Wed, 2 Dec 2026 07:16:53 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja530dujq-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 07:16:53 -0800 (PST)
Received: from twshared16802.02.snb1.facebook.com (2620:10d:c0a8:1c::1b) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Wed, 2 Dec 2026 15:16:50 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 9C2562FE850D3;
	Wed,  2 Dec 2026 07:16:35 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        "open list:NVM EXPRESS TARGET DRIVER"
	<linux-nvme@lists.infradead.org>,
        <Frank.Li@oss.nxp.com>
CC: <imx@lists.linux.dev>, <cassel@kernel.org>, Frank Li <Frank.Li@nxp.com>
In-Reply-To: <20261130165401.1970311-1-Frank.Li@oss.nxp.com>
References: <20261130165401.1970311-1-Frank.Li@oss.nxp.com>
Subject: Re: [PATCH v2 1/1] nvmet: replace chan->device->dev with
 dmaengine_get_provider_device()
Message-ID: <179622459563.3412479.17996508513694023633.b4-ty@kernel.org>
Date: Wed, 2 Dec 2026 07:16:35 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfXwL1vbxSfs2NU
 GiI6j2q+5xgpUKHJ61+a+Z4ZAW7XwQctPMjLxomwyF+qIWp6/XVlxEvSvVtB08MFHf38+2QTECf
 CHRst3Bkq4ZbZqZHQHTxPbE4GxHcihMEAPTttqE/YlbBvhxiMUi1YFEqzr46H6uJy43ntrqiLLP
 O+5zG0vCsCU8YyXxgSR/6rNcH+NPqvUX7BVglhG2IPr7tydashXPRKjDdv7S1+prY6e6SDgnHN6
 n+F986AW2NV2IhK0omNZi4uCVmvaibZ/lr9ATyE0Tig1kSyZS3RQokr9AkVqMhnndnBXXyKq8tl
 RtMimmc0EjLNhDdzmNUUIz42iR9nPSGOutGzsEuhx66nSSf0qula8ewjr0SJ+iHDtpOeVV6YWgM
 KnjgNqH1dnWF9lU9Z3i7A9Wsz5diYXpBrrkG+1ai0pQbnVjqmS/wW49VM+qJNLuer+hFwfWhEwn
 X6BNl1e+yZ/sqkQ+jcQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX3kmEcm40oFRo
 8UfxGwNwj97ogt0SYIGttxlokjTYpgGF1HrI+meooke/nweSenOWhS90NU4Harvk8uEIdAJC9kn
 486HXZkipE2ZrWUrAf4GSlyfYGTFDmg=
X-Authority-Analysis: v=2.4 cv=YMwKWhGx c=1 sm=1 tr=0 ts=6b103665 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=U_y8lYiYyhHBU5rMqhb2:22
 a=8AirrxEcAAAA:8 a=VwQbUJbxAAAA:8 a=yY2HjzA6-kn8M4t0azYA:9 a=QEXdDO2ut3YA:10
 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-GUID: UHnW-4wnPSCVGlwTVER0qrRCNwX8cudA
X-Proofpoint-ORIG-GUID: UHnW-4wnPSCVGlwTVER0qrRCNwX8cudA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_071653_895667_4508E9E3 
X-CRM114-Status: UNSURE (   9.05  )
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

On Mon, 30 Nov 2026 11:54:01 -0500, Frank.Li@oss.nxp.com wrote:
> Use the dmaengine_get_provider_device() API instead of directly
> accessing chan->device->dev to get the DMA provider device.
> 
> No functional change intended. Prepare to make struct dma_device private
> to the DMA engine.
> 
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet: replace chan->device->dev with dmaengine_get_provider_device()
      commit: 0e6b3974404416c245142586c3e94de0306f59fd
--
Keith Busch <kbusch@kernel.org>


