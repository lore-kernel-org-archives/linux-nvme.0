Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E92606A32F
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 16:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BOCAJYy4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lR/uiTkMe+JcZX9s+OAUZav9XbT0tJkKwq4hdgd5mJI=; b=BOCAJYy4Dk20zG
	DsaaKe8k6b6t6U5xPtgnWRSjl9ZJO5k47NhBK1PeiCaGIIKKJnIEzKj3QuGQaRRwuzVYrXsQJtM1Y
	pY1Cp/VapD9/s2aGHDDK+dJ38mx/9AcIX/BOZQYu/VFwdE5LfA7JRhyi5HURawLjMFBVfNqf5Fi5I
	dn5moqXHO3DRLeZJYrWMlw+Uc3Us5PL5iNJbWukw8VIWEwbvimiTTwjXigQpRKOnBb4nEdVWFYmEh
	el2e4LJAWsGGYcEMItYd63ps/CKKNllqVbcYacOVIkMxzP818kQXDKhgOLDyYH4TMWsnle1YyOQsA
	rW3AaT5CX7SBUJLA2MRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxpj-00000009YBE-3iAC;
	Tue, 08 Dec 2026 16:14:27 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxph-00000009Y9o-0Bra
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 16:14:26 +0000
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Ejxhp520305
	for <linux-nvme@lists.infradead.org>; Tue, 8 Dec 2026 08:14:24 -0800
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jej9818hf-6
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Tue, 08 Dec 2026 08:14:24 -0800 (PST)
Received: from twshared98031.17.frc2.facebook.com (2620:10d:c085:108::150d) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 8 Dec 2026 16:14:23 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id B97D8305D68BF;
	Tue,  8 Dec 2026 08:14:20 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: <linux-nvme@lists.infradead.org>, Omar Alzand <omaribrahimfadel@gmail.com>
CC: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>, Bean Huo <beanhuo@micron.com>
In-Reply-To: <20261121204652.16374-1-omaribrahimfadel@gmail.com>
References: <CALJMncxA-=OFc05Ht74hWnia8-sCd5yLn5hK+KfnoHMO_sbzSQ@mail.gmail.com>
 <20261121204652.16374-1-omaribrahimfadel@gmail.com>
Subject: Re: [PATCH RESEND] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for
 Micron 2200
Message-ID: <179674646075.1810555.1505757399437695108.b4-ty@kernel.org>
Date: Tue, 8 Dec 2026 08:14:20 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NyBTYWx0ZWRfXzw4+OaTL7GmY
 ArD3fxXQup+mV4Y3hWAxwj2DfYOspwnvbQonpaF9JCB/LjN2l22B0WaZEDwZBhrhLMFTZExbSR9
 Iq0g2cPXIhHJ1jfxObdHQT6+4r1GCwE=
X-Proofpoint-ORIG-GUID: hzsZsvXBYzbnsGIm6xn7mJ7N68RrX1Xd
X-Proofpoint-GUID: hzsZsvXBYzbnsGIm6xn7mJ7N68RrX1Xd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NyBTYWx0ZWRfX+IK2auUySW3M
 sYZRr7a321YTsqnvvTJlH7vMIsXn7VtUhNqiw95P8PnaQg8ScE1Dzya3Ij71HF/W46FEu4uPOEf
 CgUQ+Xx9L6yVsovTYvOjkL1CsJ6eXw439ag1yOTe/4/bTOkDvVDxWcZmUx6MD6FFUngVW472nU9
 xOs77479sSaRyXDlsrgB+/Emil5Far94E2RT2EAV7PrgaXG4BeyZTMlBEFYVGuH6nHry/HdlY0B
 A03aShLX8qO4EUHWkArup/a/IW2+z4GmEV0PZvJeOVCGqt7lvw5qr/zVuxOoTczQhV7hMzMC578
 T5ShQJg8whEOJW8LdRqePemUUfRJue0kLvuPwBPMbZ020n4AoxFC/GdiOx8Vo5LaU7whTyEtM2v
 fbB8N1vq4leOBh/TljgHP1k7lZxZAkGBK/tDbtR3KACzOgtBOJyr6tWzSoRRi9a+xACfV11xh0F
 jH2gK7msFK++2mQJWbQ==
X-Authority-Analysis: v=2.4 cv=fZo4WEQF c=1 sm=1 tr=0 ts=6b182ce0 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22
 a=VwQbUJbxAAAA:8 a=lCkICbdy-G-qkJIEna4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_081425_095538_2A054F00 
X-CRM114-Status: UNSURE (   9.77  )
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

On Sat, 21 Nov 2026 23:46:52 +0300, Omar Alzand wrote:
> The Micron 2200 (1344:5410) corrupts the last page of reads of exactly
> 33 pages (132 KiB).  Such a read uses a 32-entry PRP list, which exactly
> fills a 256-byte small-pool descriptor, and the final page is dropped
> while the read still returns success.  On btrfs this appears as
> intermittent "csum failed" read errors that succeed on retry.
> 
> A raw-device test (eight O_DIRECT readers of N pages into a 0xAA-filled
> buffer, plus mixed-size background load) isolates it to 33-page reads:
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Micron 2200
      commit: d16ba89a3bb808cb50952c159957a509053634d6
--
Keith Busch <kbusch@kernel.org>



