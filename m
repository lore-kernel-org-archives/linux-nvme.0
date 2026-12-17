Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E05C606A329
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 15:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sJ7zdZNE;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VPk9H+JB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yB6Lmz6wf+P6JXGk1to6mFxpnb9KF0THeowPyZshYLw=; b=sJ7zdZNEaAjPI9
	RC/J0lxteS46Zb9R9StVNhfbqrQsB7MIEOVJ8Ww2wxyIi1BHILdDBHq/u/ijy4+jgCN1rAVEQSfk7
	EIfRYs284NtGJTP5/E2tfRbrad0MgwWCvDQhut3ZgdwSK8CUl2ZYNJ+np9wyj5Nt9ew7tBng5+oFp
	oTqyovm18saYnQuFbahlXrTafMj3LKMe1llSIjls54liaCkJvwCGMZzcthPj1Qy9FknLfUU0+bA9Q
	xpGceBk5udepKWpIWBQP4gP3ZFuadTm/07oF6DCGhB33+CpzuBcqPDb41EXlbiu+ccgywqv7WMbMF
	JzmX+ehn7VwlZMPQ/3vQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDkz-0000000HFTC-1tAh;
	Thu, 17 Dec 2026 15:51:01 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDkq-0000000HFRR-0F2K
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 15:50:58 +0000
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHF9NXw3676527
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 07:50:50 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=yB6Lmz6wf+P6JXGk1to6mFxpnb9KF0THeowPy
	ZshYLw=; b=VPk9H+JBn1LHwlnbqVC5svKLWU6NF7LJ20ljRi5uHVCGp0Ha+Cboq
	oHQ2g04VKMT86LzIEv4Vv5heSn75S5aJMcntmMSzqtiT828Qqb24Jv6sWEdS3EGc
	1XgAldI+y5Y7Dj9iL5yjC/QVTQ3JSh/XGUUoclN78XzP1ZmkmqZpUU4lK4RdR36l
	N4zbxioQTxvG4ITLNGXIlbjXeQ9C4/G1EicAI1SXIk0+S7zr5aZzeEDDlrs1Qnr9
	QV3KuPc4N7XQvRMqezg4NPAOHUE+EUxSxpRCM1llJ7EEKeqvMOaywryGq9wRWGLt
	2NqjrjbC6cO4U8VvVh6sAlheFWVQR3qFQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jmcnca1gd-6
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 07:50:50 -0800 (PST)
Received: from twshared116698.16.frc2.facebook.com (2620:10d:c08b:7f::4fac) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 15:50:47 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 8C8DA30D6EDD4;
	Thu, 17 Dec 2026 07:50:44 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Moncef Mechri
	<moncef.mechri@gmail.com>
CC: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
        Mario
 Limonciello <mario.limonciello@amd.com>,
        <linux-pci@vger.kernel.org>
In-Reply-To: <20261130-nvme-xps13-7390-quirk-v2-1-fe966855ee42@gmail.com>
References: <20261130-nvme-xps13-7390-quirk-v2-1-fe966855ee42@gmail.com>
Subject: Re: [PATCH v2] nvme-pci: Ignore StorageD3Enable on Dell XPS 13
 7390
Message-ID: <179752264457.3006236.872028993778927472.b4-ty@meta.com>
Date: Thu, 17 Dec 2026 07:50:44 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MiBTYWx0ZWRfX2d4j4MuVYnRp
 ESyPylho7Pw4+/Qpdcdj53kjtC5QucBz6bDPZERgUk2gUPY16qXAhQZeeXBrTz9+tPk2pMQg66n
 NTeqcLoXwfX32/rY/lab2aG1GZ5Sm5TqDTgRkr59zEEnwNG7SyhurZOa8/kjlkyvKRH7MIhjsqN
 xeVcMqTgjR6CtdsxGzJX7AYU1dIxUj07XvKkMptH4bmYeV9Klc5BHNtND58xm6MxnPidVXrQiJI
 wCisT92Vr97GIUIRj6ZhkmOKb8uKm6mZhlZpO52hEFlX/s/YbOQLnkhGaO0d+yTq8hy1Oy95X5S
 8Bvq/BRu/1CbSTPa64YJiyubnQmqglqB1+QbZedDujuGATXia8ENUyWXohjKe3ss3wN+XW1J/QF
 PbJWkHznjAkJLXzddujc7wl9jR5aIF50SZHSyKLZUNAT9C0CLZb7QmWJnlconIOBTYPsv7/qqSY
 Fig7hoanFN2HdSK8obA==
X-Proofpoint-GUID: xuQVAihrP0V2a6crqbo39ktK2tIgOlTq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MiBTYWx0ZWRfX14tajQwkt2NV
 +Lm+M8aZFXG8karKP3Ko0CaQfLofQtUGEGbKp7qw1kGGudwPMEeexHBxsP5qWxwyQ27FrXEopKG
 T1MygcYhWX5qAlWvIcotSKSI6cITdGM=
X-Proofpoint-ORIG-GUID: xuQVAihrP0V2a6crqbo39ktK2tIgOlTq
X-Authority-Analysis: v=2.4 cv=GfaCDgXL c=1 sm=1 tr=0 ts=6b2404da cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22
 a=VwQbUJbxAAAA:8 a=OZUzch_xAECqYjzicYIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_075052_215995_8D3BD316 
X-CRM114-Status: GOOD (  10.32  )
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

On Mon, 30 Nov 2026 11:21:03 -0300, Moncef Mechri wrote:
> The Dell XPS 13 7390 firmware sets StorageD3Enable for the internal
> NVMe slot. With an Intel 760p in that slot, honoring the hint selects
> simple suspend and puts the controller in D3hot during s2idle. The
> CPU package reaches C10, but the PCH SLP_S0 residency counter does
> not move. The laptop draws roughly 0.8 W in this state.
> 
> Booting with nvme.noacpi=1 restores 556.8 s of S0ix residency over a
> 596.7 s suspend. An Intel 760p-specific override measured 556.5 s of
> S0ix over a 596.5 s suspend and roughly 0.2 W over a 5.8 h suspend.
> These measurements are from a 7390 with BIOS 1.29.0 and an Intel
> SSDPEMKF512G8 (firmware 7002) on Linux 7.3.6.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme-pci: Ignore StorageD3Enable on Dell XPS 13 7390
      commit: b7c9c2391afe3e971840ce8adba1b0bbe8a34b40
--
Keith Busch <kbusch@kernel.org>



