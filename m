Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE2F606A331
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 15:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vgeVkKB8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VbRegQrXhppjhMrZSNYKi6KNc2uES7pK/2dbfGqCHZU=; b=vgeVkKB8riFQkb
	8f2QXwsz9t6C/VDXY3ahJijBJPsnydafMVqmMS3dgsx3bbvfusD3OGLhrwxSZdEqJ5efzwch1S8VI
	NxDRaEPirK01inALweU/IMJ/WdkSLI7NiOrhDEsaBGFEclYCBmiYMef4JVrj1MF65qRFXiMUFLtJf
	rrz3VYXvZlo7LO5ZXRTe07O1Q7PPePBWJxHV9h4ArWJbcLAh2ji6ArOGRLtF9lfBVJMG0cC9TMX3V
	J6D1udCIBJGX/jvABh0bRhQj6HWAiOBrX3RyJo+OMnaCw46U02xb2TD3G2uZMKbiRxML7D/HvI+E8
	KGczbmFAAY19SPoub5Zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm42-0000000BubY-37gS;
	Wed, 02 Dec 2026 15:16:10 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm3w-0000000BuXA-47fZ
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 15:16:09 +0000
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ERNEt2517283
	for <linux-nvme@lists.infradead.org>; Wed, 2 Dec 2026 07:16:04 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja1vkypc6-20
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 07:16:04 -0800 (PST)
Received: from twshared36151.31.frc3.facebook.com (2620:10d:c0a8:1c::11) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Wed, 2 Dec 2026 15:15:53 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 71D202FE84E89;
	Wed,  2 Dec 2026 07:15:36 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Lin Tzu Yang <rongh7426@gmail.com>
CC: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261201110448.893469-1-rongh7426@gmail.com>
References: <20261201110448.893469-1-rongh7426@gmail.com>
Subject: Re: [PATCH] nvmet: use scnprintf() in the passthru device_path
 show
Message-ID: <179622453646.3405999.15440461734450498295.b4-ty@kernel.org>
Date: Wed, 2 Dec 2026 07:15:36 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX1UMgH3CVLn0S
 edKci/QyuNvokeyVilboZvZTeZS7YayBTGdUH9JxivNqSmUb72++y3V28BAKwxQWPV+w2XPr59q
 wZj6YlWYproiuHKiUBVA5S6Z9q1jj8M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfXzDiCsTCfdDGX
 Rv+mUSp2uLGWpKLh2LS57FKWXfGGmTYvhU0L5CRifEABGVIDUY+Z2BrH50WXsMoR3i7TGQLmRLv
 NXzYkEMNgc//i/JOizIQtvR/CKWIE3nUCwohB8CzzQsoSaMXDeiQLzX0F1zZEsgX+EFjTGS6mX0
 Cy4HuPoLG4ygil0Rxguybl7Th1tB60U6hqSStGz0TrioM5929Y6rPtIOCNkfsM2MNyy5xZ293/6
 sFLiOty6cduk1yMU85CDwQmk/2reXGPpZ6VuJcxz6YljJpk/H8IPMTm6JpiUOFBLMi0cRFeLQpl
 5twsn/uw4Sc/qvPLijAPQEjkRcuxfVvMOMeCIAioPrNBV7v9OAyKE7HUEAN2Q7dHuq/vrGI0Cdw
 XHDF9axtDBGGo68pvySMY+yZlkiRK3yDpg4VTtCZJfnxD9zQgd4FAdebBoJ8jgOcTnppYwklFWb
 YvACpLY5L7C6o8ifPsg==
X-Proofpoint-GUID: UDqnryfPQ4ARBHNSh4VgKOfgs8mE6Mq8
X-Authority-Analysis: v=2.4 cv=N8O8hG9B c=1 sm=1 tr=0 ts=6b103634 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=VwQbUJbxAAAA:8 a=lSuaH4r9i0iyJ3yqY1wA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: UDqnryfPQ4ARBHNSh4VgKOfgs8mE6Mq8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_071605_055822_1E967743 
X-CRM114-Status: GOOD (  11.79  )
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

On Tue, 1 Dec 2026 19:04:48 +0800, Lin Tzu Yang wrote:
> nvmet_passthru_device_path_show() returns the value of snprintf(),
> which is the length the output would have had. device_path keeps up
> to 4095 bytes, and for such a path the string plus newline does not
> fit: snprintf() stores 4095 characters and the NUL, and returns 4096.
> configfs then hands all 4096 bytes to userspace, so the read ends
> with a NUL byte instead of the last character of the path.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvmet: use scnprintf() in the passthru device_path show
      commit: 24ceb59772a29ae70b5f0f23c4835f00310d1b41
--
Keith Busch <kbusch@kernel.org>


