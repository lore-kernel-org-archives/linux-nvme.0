Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B46B606A681
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 16:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rIw5o9Y7;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=EdPWvImE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tMo2iyzxrrJZeqsMbAm1XcgTN+JP+OIE0p1GPonfw4E=; b=rIw5o9Y7ZFJBs8
	qPkG3czurr1SOavSd/OZXcC9LsXTB8fkLaOJDcy6cN3zMfu501CtNy8zdTLWlJUsx2FJK2iWkDd+G
	AxNj2Ed6u8J+bzpnDGhBFjMoL/ZTm731C0OZAKafKrosuJ7zEnwzQd1qAphfpnMNs3iZJSka6DjrL
	Ct+g7j5At8ShzLcUCW08l6F4uAWIVgjIgrAqf1RpcmkWOwmK3tjrcyKM6a8Nh9Ei6tpOj6qs5OO3t
	ASBB4ZIZBqga+i11RGnkyjsHpjFfktp6AzB0+gqmsmJ4e+ZSWUYgyfcE69xIxNShXFB6EZsmEwLjl
	A6LyFlrcVABhdhd35NuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd903-00000008CXw-0XH3;
	Mon, 14 Dec 2026 16:34:07 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30] helo=mx0a-00082601.pphosted.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd900-00000008CUD-0NDW
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 16:34:05 +0000
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BEGA9lS938896
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:34:03 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=tMo2iyzxrrJZeqsMbAm1XcgTN+JP+OIE0p1GP
	onfw4E=; b=EdPWvImEpMXq83tx6W+eOU/q8tVX5m1vNVTmTZWXbyCEf+xv6i9aV
	EZzVpGSHmDh/9syVl9XIscZ9Ix0QHZdl9tSo2wS7a5vImRh0QC6l7ZUhIZuUT5n+
	q6umIVw8alFt7/E0ByyQup8jhlbghyFMsnsZVMyQmqmNokPQ7CchlD9snCwcqGzE
	2BIPBOpx+A2L6dW8/AJsv42BGoiwUg3wnuebfSkK51qQ90IE2v2OSDUZT+DEfCnv
	mDp0ripDf1BkzO3wPFNCK/Ln1OLxilFkLcAHMAkRdgXReby3pXYIeCGFfWATirI3
	V2Fsl59zaeXyXRhUSdVqTmd05jUfxv8ew==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jjd3ajndh-7
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 08:34:03 -0800 (PST)
Received: from twshared116698.16.frc2.facebook.com (2620:10d:c0a8:1b::2d) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:34:00 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 3EE0730AA4AAC;
	Mon, 14 Dec 2026 08:33:48 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Hannes Reinecke <hare@suse.de>, Christoph Hellwig <hch@lst.de>,
        Sagi
 Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
        Andrew
 Stellman <bugs@stellman-greene.com>
CC: Keith Busch <kbusch@kernel.org>, <linux-nvme@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261212032430.8917-1-bugs@stellman-greene.com>
References: <20261212032430.8917-1-bugs@stellman-greene.com>
Subject: Re: [PATCH] nvmet-auth: reject a reply whose C2 equals C1
Message-ID: <179726602825.2108814.6822583615669096391.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:48 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfXwsQRVq1VFdPZ
 1QQ0M1zDRSVLKrqddBbHLgkiJVpWXSYtyyzKjwPD65j97AQv1S+vJzVWCP321RoQMFHlpEgMzW2
 /9HfU07Bj4xxMFLcy9/gOoB7H615XHPjG1T9cPISmgGaYhL2yV6LLOphX3dpR0Gp3Od7ViRdqqt
 UEbbsbN5EjwkcTpL9gGnBUQA/Hci9TzTyFSjQqkqgr6cIH4lQskhpV/3PijHZEX3+hm0b2OzA1h
 0MtGeLHrCI8GeBV15nNmbKKMVFjd8/FdG4kx3rB8ue9855fdsgHuPTBt7lXk5DO996ZTP1r2uXO
 jrTM81vHMA0cahJp8Ce++RPLGBlZqfl7S6/Qr2kbkh3MLppq7FW+MPYNi3tceCcA5S+gXzYagRH
 FzPIJG2D40Y1w/biSG4rsc0l6pFTZkKNq+d6bQZrPrB/VYqaHDuKsr3RkfTe6FRq7WEwlPScl97
 LHPaC6fFO/90DamJeLg==
X-Authority-Analysis: v=2.4 cv=DL8acCNb c=1 sm=1 tr=0 ts=6b201a7b cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=h3i8oSdMHau7j_2bn5QA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: vNKnGp5j_1Zu7ly7LHUYEOSB7EGngVnb
X-Proofpoint-ORIG-GUID: vNKnGp5j_1Zu7ly7LHUYEOSB7EGngVnb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX18WKY5H9SH0s
 88c4aes8TuEOF8rO8F8akc+dDbx03xCwRv437qsx/7vc29szocuy2nyYSc7ihi7xIax4oRoR1ZI
 8/13E1tyhEjfKCOw4dh5XHwyegmCqRg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_083404_259302_A1E65C39 
X-CRM114-Status: GOOD (  10.46  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 22:24:30 -0500, Andrew Stellman wrote:
> The DH-HMAC-CHAP spec requires the controller to fail authentication if
> the host sends back the same challenge it received from the controller.
> nvmet_auth_reply() doesn't check for this. Compare C2 with C1 and return
> NVME_AUTH_DHCHAP_FAILURE_FAILED if they match.
> 
> The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
> Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet-auth: reject a reply whose C2 equals C1
      commit: fdf85c584c0a67b670b81d7c1ee98bfa36309def
--
Keith Busch <kbusch@kernel.org>



