Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE01606A680
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 15:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d/l6y0zi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=beP/clEVoofOtzW3TZ9Q9q0ttBWsrlG7AV8Q3wfMusE=; b=d/l6y0ziA/OVkD
	rVdMYA4Xr7dtHZ0k5S2a4VOHtPS/PdJ4a6HtWb1ukszc9D17ykDnN+RA1KLhGoMOC0evXDtykoR5U
	QXUARY++jaxhOQdwhwLMxr0zSOIxK2JJJrDghjNZe6If6DalGxoiGQ6y2zE9rvcofgNYkC9xWrKt0
	EAlm2ScY8hlQiaO1ZSbsWlV1JiNo9XGzj6PWbtPQd6Aqj5SIWTzHRB49LvyZ3VUz1pZP1Vr6Jr96u
	CITqRHJwu6H/xNmNAXdW3h9zGViv3F8I4IVzuy5P7rx+FrWQgj6os90b086LhcpAdMxn7VlGVb5zx
	6hDqo9v6s2l914/BaLxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm3u-0000000BuUL-39Mh;
	Wed, 02 Dec 2026 15:16:02 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30] helo=mx0a-00082601.pphosted.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYm3m-0000000BuS3-02lk
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 15:15:55 +0000
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQrLI352866
	for <linux-nvme@lists.infradead.org>; Wed, 2 Dec 2026 07:15:52 -0800
Received: from mail.thefacebook.com ([163.114.134.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4ja13wrj68-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 07:15:52 -0800 (PST)
Received: from twshared4928.04.snb2.facebook.com (2620:10d:c085:108::150d) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 2 Dec 2026 15:15:50 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id CA2F92FE84E74;
	Wed,  2 Dec 2026 07:15:34 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
        Paul Ely
	<paul.ely@broadcom.com>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg
	<sagi@grimberg.me>,
        Andrew Stellman <bugs@stellman-greene.com>
CC: Jens Axboe <axboe@kernel.dk>, <linux-nvme@lists.infradead.org>
In-Reply-To: <20261130130734.23789-1-bugs@stellman-greene.com>
References: <20261129135253.80729-1-bugs@stellman-greene.com>
 <20261130130734.23789-1-bugs@stellman-greene.com>
Subject: Re: [PATCH v2] nvme-fc: initialize result on transport failure
Message-ID: <179622453481.3405999.4931239843325890003.b4-ty@kernel.org>
Date: Wed, 2 Dec 2026 07:15:34 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX0ySwIhGIs+Lx
 1B/I2SV2UBi6nv9dqHne5ff5Cr0PO0pT42vlihWP97SySGjYcxuP8zVL12dZl4m64ReDx0s7qdd
 nTPEhQa9D2fgT1ZezRJSOUG9bBCe2Am8mpaiiQwbYg5l6OP8OL0stb6yfiG0rU/hckTOXfJviOA
 jv/Kklo7uOy2S3n4nubn91I0WZ2e2x5i0q83VkmNVDKweQWvGDRFOacb5rAG6tMnAEMHrFAz7v6
 tYW/Dxwns1JOhaKAQeb/Wa9b5rZsJJmP3Cha6ObegL+BYAw0P9k5uzcVmfy1Nm04POd4uNIsngp
 iu3LVU7djT4wjLub76/Nyc4vqsgKXrf0qZLA6qBFK6zoJTCS9m8BL83yB91Rlk1rjwIlaH6FDVe
 YPr+Rd/DZKd27ziFykN6XyVDN9pHh7ioiZfPYi74KEQw375AT1LofBmZOVvEAJm7zvMUYsijgds
 0aWuc8Q5559udQZrlaQ==
X-Proofpoint-GUID: a3TUdzGvOMYDygqge9p-tHfGM98syuLd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX6agq8rmKtntY
 gpVdFpWxm5WdBFFjmyAZ831EpKSe7MhbSR91aKFyahgVuHOGdtXN2YZZ+hxDd5wMmne9f+nkRPP
 GBg80rLPcCE7rX6h7IfjALj1cdrKe30=
X-Authority-Analysis: v=2.4 cv=N9K8hG9B c=1 sm=1 tr=0 ts=6b103628 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=VwQbUJbxAAAA:8 a=dnf8yKWf96CZGIG4M2EA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: a3TUdzGvOMYDygqge9p-tHfGM98syuLd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_071554_173347_8885EE54 
X-CRM114-Status: UNSURE (   9.39  )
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

On Mon, 30 Nov 2026 08:07:34 -0500, Andrew Stellman wrote:
> nvme_fc_fcpio_done() declares result without an initializer. When a
> command is aborted, it jumps to done without setting result and passes
> it to nvme_try_complete_req(). For a passthrough command, the ioctl
> then copies that uninitialized value to user space along with the host
> aborted status.
> 
> Initialize result to zero.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvme-fc: initialize result on transport failure
      commit: d6beb0073327394bce5777bcb6c7583f9e91714c
--
Keith Busch <kbusch@kernel.org>


