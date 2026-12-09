Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC20606A32D
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 17:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RkGQu+f8;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ij0rp0sC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ATnBfz1hBOOAz9ZzbAbCLP+ZFThEymXF4mSbG/2LJCM=; b=RkGQu+f8OLWyB5
	PI4KQpbfXleYW54sOEc5+cMJdK3g9LrAOJJx5WSyOWGslXDMjcy4iKQf+0fksR0Eo1X2iKemTSxIj
	pIjHff0oTyEimjg41QKe457EvpUTA5tjiylpPgq+2+4HitMSkAtWrORBmInnxCC4fgNOtaAKYl3Tl
	abvvy1HLJ9XVD4uNWRZgVnqmilK3GpFSxVvmDqlJ69S8E4zIDAFBMHf+qqcYGSBXH4tmbPx+I9RbD
	k00U86FUj8wCxP/CsyRKaB/rP+6TED1M66YpP5pnJnh9fE3LOcMvHB7K+Qz+lVW10EpRZoaCEVx7D
	P1CEF9W7OqnDA1c5bHRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLUj-0000000Cqcc-3Mu5;
	Wed, 09 Dec 2026 17:30:21 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLUg-0000000Cqbm-1s2p
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 17:30:19 +0000
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FmPMD2577390
	for <linux-nvme@lists.infradead.org>; Wed, 9 Dec 2026 09:30:17 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=ATnBfz1hBOOAz9ZzbAbCLP+ZFThEymXF4mSbG
	/2LJCM=; b=ij0rp0sCsEtz/xAXQYM2yzIBLnHwiSbSRhSOalXXN3GBUW6UeIZKW
	HlhUXV9GYkmWJ0oy7fvom2tVQwtUn8vehfjcVDIrwtYOVXVnAfPg0FPjlT3n2wJN
	tCb/2RfIQXhDInQFQUrAvi8Fy0ajnFbterKqTg9133BpwCZcHfhxCNGNsEP2zbCb
	Ef3A60L1jC0icnbF3/10n8j98WC+4/6ks13md1SwN7o5c6tMagSNj04rzH9XcdNL
	0qCj0QLHe9AMhibxSEaBJqZhlQXcAouOjHU1eIyvB8xb5OMMjqxng9X8L7BYKFAB
	VqyzmqbCzWCBnYLTaqt3k5/B8PfQWFaqQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jevp4cxhn-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 09 Dec 2026 09:30:16 -0800 (PST)
Received: from twshared18108.01.snb2.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 9 Dec 2026 17:30:15 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 107C2306C806D;
	Wed,  9 Dec 2026 09:30:11 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>, Chengyuan He <channing1ne@gmail.com>
CC: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261105134526.95382-1-channing1ne@gmail.com>
References: <20261105134526.95382-1-channing1ne@gmail.com>
Subject: Re: [PATCH] nvme-pci: add NO_NS_DESC_LIST quirk for SSSTC CL1 SSDs
Message-ID: <179683741105.2800798.17273015005820772068.b4-ty@meta.com>
Date: Wed, 9 Dec 2026 09:30:11 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-ORIG-GUID: VGUxfG7VBvGqwZWUtpF-dPPZGA2y1KVO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NSBTYWx0ZWRfX+zdE3KIEJdww
 Wnf4BvNcKyISd33L1AT4QkQ1oJjTYn6oqjlyEG2xFPFTDF+tHadcVrjACN6Ha20ZkJuIFrczXHc
 17Qmja08raP0yvYVRcaG9f4Vh21f3cY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NSBTYWx0ZWRfX3M114OM9xzmK
 UlictSbWu1eN4qPKm0OPxiy4qj6OC8yxz7FoLsyGTRRsWPnrMvl9HGuDws1++JPvUolspQWZIpU
 QcsY5LmGQhkFhkseI1Y7eB5xfwpRgad1OkY13TYMk6ZkEbE8MO2Lx/QI654XI5M3aCr/L+WRCkp
 r9If1jdAX2qPOq3eKvLZ/t/n1EBSy1Bldat44ObqG46WmeXU075BDIsTGfTIJBolNk+1qKVhegT
 ji8q4H/drgaa3dzVEbltfQlTR4fd3wuDfHyyLffocuxiTBp6yHMw6eLsubGxqaj4oZak5DRIfT0
 SsOLBFBeBtCFOCTScpGZGAeEiPTBFHPXG1/QdQ17LLGTjxv2GNGHSRmd0aViqE/c1RegfsttKOr
 5SpfkeT1Ld0M95WtMFsfb0zZG0AJKF/lJQlGHEq2+t0mYNlPZ/eb/ct6Vv/GFLWAlWtD6GPlc3Y
 cBgCNK5Vn/Drd9nJGRg==
X-Proofpoint-GUID: VGUxfG7VBvGqwZWUtpF-dPPZGA2y1KVO
X-Authority-Analysis: v=2.4 cv=aaj0Dhot c=1 sm=1 tr=0 ts=6b199028 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=VwQbUJbxAAAA:8 a=mHUUxlKURI-1Mq9GRicA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_093018_551749_ED61492E 
X-CRM114-Status: UNSURE (   8.70  )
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

On Thu, 5 Nov 2026 22:45:26 +0900, Chengyuan He wrote:
> The SSSTC CL1 series (PCI ID 1e95:9100, e.g. CL1-3D128-Q11, a Silicon
> Motion SM2263XT based OEM drive shipped in Dell laptops) reports NVMe
> version 1.3 but fails the Namespace Identification Descriptor list
> (CNS 03h) with Invalid Field in Command:
> 
>   nvme nvme1: Identify Descriptors failed (nsid=1, status=0x2)
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme-pci: add NO_NS_DESC_LIST quirk for SSSTC CL1 SSDs
      commit: dd4735120375a9720c07313d5f7f0b60ee2831e8
--
Keith Busch <kbusch@kernel.org>



