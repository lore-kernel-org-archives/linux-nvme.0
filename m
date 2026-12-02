Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2346A606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 16:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gue3AJRA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bSFMc1TZrmMO8HVUSsOzhJxhDBbWv2Orwa55Csuupqg=; b=gue3AJRAuFZhFT
	2AEBZQcJzVcJg0FJyhx/2YZNkD7oSEezAuYRTXbo42/AQmholLEnddZzjNBFF9MACFAivnK8jr3JN
	qFIgupGtRrhcxqmxU9xD+9XT7tqPd/V7+SdIxsAoaQgPsKpbbEOvj0dK0x9lERGSh+TxBkypszaBk
	/mawcgJA+0IzZz292C1QNbKCYVnyXaCs69M0MeO6GDdqqmU/g8U9gGcDGRVEZ7tVxLn3LrC9JmKN9
	9pQRIbnz8e66Iuiv3xciLHWyNbpQawLI9uQ3FXog2bH7b6hrcqOlOLCAQ13SgMO12ykIrnvZU0Ybh
	sJfMNOHI8mfxG+Mj/ezw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm3w-0000000BuX2-2Zmy;
	Wed, 02 Dec 2026 15:16:04 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm3u-0000000BuVP-2GaK
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 15:16:03 +0000
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ERNEo2517283
	for <linux-nvme@lists.infradead.org>; Wed, 2 Dec 2026 07:16:02 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja1vkypc6-16
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 07:16:02 -0800 (PST)
Received: from twshared36151.31.frc3.facebook.com (2620:10d:c0a8:1b::30) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Wed, 2 Dec 2026 15:15:53 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 45E6E2FE84E86;
	Wed,  2 Dec 2026 07:15:36 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: <linux-nvme@lists.infradead.org>, Artem Novak <artem122novak@gmail.com>
CC: <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261201090812.23236-1-artem122novak@gmail.com>
References: <20261201090812.23236-1-artem122novak@gmail.com>
Subject: Re: [PATCH] nvme-pci: add missing newline to pci-dmabuf.h
Message-ID: <179622453628.3405999.7374032602685160164.b4-ty@kernel.org>
Date: Wed, 2 Dec 2026 07:15:36 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX9glp+DNB1gS6
 KpOb6gvzScd/f4RPg8i7jl/gAxWq399XohsWELqQVPosA2u7tlbWilkhOHahvfTjNOR2MURbAWX
 kowLaBxxhtdYALxL8ojABD+F1KDBWwQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX5Sd5BfND6fae
 BDUA/jiis/zHpk2jctEFcM67Y7m24NSKxEMU/WQ29vOCifvAPigrAa2E8tXd271w5+DQo5j9LIU
 EiuyldAjiM3Ee3Hku54yCSOBf2rSEBsYQx4UcjaWOymcBJFAl3/o5IYoWM0tC6XYsuQX4k4RieJ
 GXdQkZTyXhhRXXILfDBSvmi9GW+YxVPgOLDnt4C0yvFWlTurlLrIMqrxSDG6OBPNociKMfg4S+B
 PCv6vXbQ0xSVaE4+NY/Q9yMfBgs+jZcfPGrhtTY8OKybSRfkzZ610PMEV7VNRpL14BoLnZK3c2U
 phnUHE0NB0rz3d2IA1qJ6d6dF1yUns9OQCPLXrldIw2219QR1zEM836kwPr3IF6nRuFRNCECifn
 vKGDcpi0amPFI1yFc6JEG/LppBXOuQkx/mDE1jlhG4dJzcSdYHCw5JPvxIKahScXKS2wkpf8uHw
 0k/8Qrjl27opA5w7k7Q==
X-Proofpoint-GUID: DpYE-thA_NosHo_QD5p_zmPCipkzTHuq
X-Authority-Analysis: v=2.4 cv=N8O8hG9B c=1 sm=1 tr=0 ts=6b103632 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=VwQbUJbxAAAA:8 a=FDji5kylWK5x1L_wP0YA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: DpYE-thA_NosHo_QD5p_zmPCipkzTHuq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_071602_821147_62217944 
X-CRM114-Status: UNSURE (   8.34  )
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

On Tue, 1 Dec 2026 03:08:12 -0600, Artem Novak wrote:
> Ensure the header file ends with a newline, as required by
> the kernel's source code formatting conventions.
> 
> 

Thanks, applied to nvme-7.4.

[1/1] nvme-pci: add missing newline to pci-dmabuf.h
      commit: 1e59cd871761d0ae3fe2356a59a9bac75984bb5c
--
Keith Busch <kbusch@kernel.org>


