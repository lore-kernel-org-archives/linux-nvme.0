Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 009FE606A329
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 16:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sVp1Fleb;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Au3/M6ij
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c8RRVq+Nr9+Plreck0TNLKHLz01+bvjukfpKUB0kEj4=; b=sVp1FlebMjs0JT
	oamCj0YH30EH/EVn/M01xPnF5fJ2wyhLN6sm0raLMu212GtEUbXqUcdvzQ7M7qPlZRb9S151doEoe
	MUl6YVS1zkMKgvPvSU3iFwMu660h17+08/lSctb20pp0vnhBDAFVYIqdypObAqbMjsyeIyn7WrE1o
	48+vOFaj9Jpx7+U1yx0tZz1dBpdG8Wzo+TEXK221IttGAkz+0pjQVJagbU8VZM2d9UOAZabwsiP2h
	kS64gK6iZPNC0c7LZYN8CnxIib6HdJsqWTo0VScpLP88zHb8WnGfyx8eg+pd9tjTxDVe2pUCQWqbN
	YEz4pkMKXEVAXYxeXcUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd902-00000008CWm-2t5J;
	Mon, 14 Dec 2026 16:34:06 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30] helo=mx0a-00082601.pphosted.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8zy-00000008CSd-07CO
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 16:34:03 +0000
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAu8D2028026
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:34:01 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=c8RRVq+Nr9+Plreck0TNLKHLz01+bvjukfpKU
	B0kEj4=; b=Au3/M6ij2NWlv//9GYLRhHFKBqBG5Az4sf4hOdr9hCD2/ZLXMUKL+
	ddEpu1+8nZjNdGevLWz40VSgHLLIULXyR1CNYjhSX4FlSM1HiE7b4hg9DXs7sfKX
	xkQ5qNiiMS1VESGMJs86SMsmnrJFAAAVy/vXwn5VouTPYeLoLjZz+zKv7v57YRxN
	AOqgEehHfSrq1KdWQJdA7snSE11VkMh5nXfn79SKqvP5lUp7mCx7iU6npAF6i6e5
	ojqQuBerjeOd4Y4ds2A1tJ+Bgpq+ZqNT7/l0ikk7YtAoF2awN+dqVmn4LlsHpec1
	BbEGF6wWZHv4+G3Ii187y391bVaJPw5Ug==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jh2msa8fc-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:34:01 -0800 (PST)
Received: from twshared98031.17.frc2.facebook.com (2620:10d:c0a8:1b::2d) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:34:00 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 4345330AA4AA9;
	Mon, 14 Dec 2026 08:33:47 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Andrew Stellman
	<bugs@stellman-greene.com>
CC: Keith Busch <kbusch@kernel.org>, Damien Le Moal <dlemoal@kernel.org>,
        <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261211184454.74089-1-bugs@stellman-greene.com>
References: <20261211184454.74089-1-bugs@stellman-greene.com>
Subject: Re: [PATCH] nvmet: pci-epf: cap queue IDs to the allocated queues
Message-ID: <179726602727.2108814.6251388066781646322.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:47 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=GuPXaU1C c=1 sm=1 tr=0 ts=6b201a79 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=VwQbUJbxAAAA:8 a=B0U2yt9DQcSyU_zVC2AA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: voLHgYdAR_gD7Z9jDYsecZrGfNTcuDHm
X-Proofpoint-ORIG-GUID: voLHgYdAR_gD7Z9jDYsecZrGfNTcuDHm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfXzscPKoPEExUf
 kXv4YsaghbGmWnP09qkNl+a6AJVcoq+ArcIUqqrhTKtmvHOLZ0/D+aVW2Efpxqc2e9VFujDRCaP
 hPU7Vo85fnyAy1hWyw+6+cN++RGnWhY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX/WkVm6n0mArd
 3sRrXG4dwHSAbpyCjaiGoIe56q95vR5YIP6OUfNQNOgKRacOt1ti4zpWq4OZBd2E/QLSNQDmcv2
 PFRYZx/qnT5C8pAGhbNCZnzA3goIIzrVF5DDUa9wls/fCYByse+qlli2zBwLNCIuXhXuUlXx+h5
 sUaZmT7UAbPirSfR9NTg5UixH6qFIl7B56qRX1yJopDFBJKsmzl0NipYFKdn24FfrZs6Qg7XX8e
 HLjGCqFA0FRgYYk1P7fs/fSlIPFdGuP49bdEEMj8j5QmEoDDIwiqgUrePflG0gOTMPyUx1RXwpE
 3AwXmHL73nZTxiULbfFDIqzR7GJmbPefESE6KNOT3XB0HyUQJrowk+qAZi+BZuVCfcjvt8Lj6S0
 EyMr5wk2shEe2mOUtaVX1QhFf+1GWrGSZ8PKW/PTslIaHW9sj65B7Hl03BiQfoMEktQi0Il4xNX
 tNcDG+SFzwwzMOXsScw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_083402_202027_E5FC7A65 
X-CRM114-Status: UNSURE (   9.47  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 13:44:54 -0500, Andrew Stellman wrote:
> nvmet_pci_epf_create_ctrl() allocates min(max_qid + 1, max_nr_queues)
> queues, but nvmet_check_sqid() and nvmet_check_io_cqid() accept IDs up
> to max_qid. A host can then send a Create I/O SQ or CQ command that
> indexes past ctrl->sq or ctrl->cq. Set max_qid to nr_queues - 1, which
> also lowers the Number of Queues reported to the host to the number of
> I/O queues allocated.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet: pci-epf: cap queue IDs to the allocated queues
      commit: 3e77599ab27830de8254ae9cb5ef6baea7553e88
--
Keith Busch <kbusch@kernel.org>



