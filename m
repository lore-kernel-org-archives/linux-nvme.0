Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08DF606A322
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 21:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sAUrXFvV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VjgS2XCXVUm83TK6JOHrqJ7ZwIH+n/Z70yh1oBkIKyI=; b=sAUrXFvVnbLpPM
	v0OkGu8Emi9W5txT0Ud/NsLd5cxWr8HvO5sFGNWSXkGX9chzAiLq4JjqPBsabXiI2IW0H0Fy78HxO
	xsbXxferE4+oRQRjVUE7Mtaw0CfCaGgkGw8+AiJTATCSHHXjvIPxcLzNr0Ku6iJ+1adDgAn8fmxvh
	KT9feNm2VdOJUFMLbVzxX5rz7au1zMc/MJYBAk5HzjDmlTF/+VjMbbGPJ3MP0iSRd5Q+agTs4av/r
	qVL0PxvNB1Kso/d//KHG43X7wIvIrQP18YVkQdKl4uY8HJR7RWt2lDbnmZtCbCaMrM3xsAJktJ5Lb
	Mm1cqJ3Mlu78/R1vpP5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEGn-0000000G0Wu-1dBH;
	Thu, 03 Dec 2026 21:23:13 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEGj-0000000G0W0-2HZX
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 21:23:12 +0000
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3LB4OO2216829
	for <linux-nvme@lists.infradead.org>; Thu, 3 Dec 2026 13:23:09 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jbg49g2v1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 03 Dec 2026 13:23:08 -0800 (PST)
Received: from twshared80817.17.frc2.facebook.com (2620:10d:c0a8:1b::2d) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 3 Dec 2026 21:22:52 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id A116D2FFF94FB;
	Thu,  3 Dec 2026 13:22:35 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>, Christoph Hellwig <hch@lst.de>,
        Andrew
 Stellman <bugs@stellman-greene.com>
CC: Jens Axboe <axboe@kernel.dk>, Sagi Grimberg <sagi@grimberg.me>,
        Akinobu
 Mita <akinobu.mita@gmail.com>,
        <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261202164956.49925-1-bugs@stellman-greene.com>
References: <20261202164956.49925-1-bugs@stellman-greene.com>
Subject: Re: [PATCH] nvme-hwmon: clamp threshold input before Kelvin
 conversion
Message-ID: <179633295565.3088524.11416475351935248472.b4-ty@kernel.org>
Date: Thu, 3 Dec 2026 13:22:35 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-GUID: DaTAOLN3x1DY79uoTWRwAi-eum5kt-HU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NSBTYWx0ZWRfX7+MRlRHtAfB4
 eBYEk7Zie7wBuul4UJqiXYed+Ghl8f/cR3ExhezdkCVk00a4O5DzCaKbqhXIWr8pa+GP15SW9G1
 MUDDWmhF2UDTz7ZbeLu5/Q+bDoztgbMZH4iVQpDq/J5f2tzZypEHYGgLd1upEIvjqE4uh/+GSTw
 tn5qv51VQWaGl3uoy6XewTAHQQDxRCRX+jSSMsgRdIDcxyphqEtIntfi450XY33OfdnBFoOajPH
 ALSUy7i524Qq7pW2Go41BnoCZl47zqcSUOaqezL6ynL16Ml0sl3qmyC4hW/9QRgrkb1Dp41jMe+
 uPfbWOzbJC6ttBoXiF+2I0d/BsjP+Dwp0VApnCrhyIJH6FxOz0U+UDze1ONcS9YqnnlXr+55Udv
 etAbP0PrTGwmmBjy1jRUF5rmco9KguOyLILDIv+Ja61km0jzLJPs5zh687GtTaqxlL8sn7jn0dJ
 5UbCZPZadF8zzhh0VNA==
X-Proofpoint-ORIG-GUID: DaTAOLN3x1DY79uoTWRwAi-eum5kt-HU
X-Authority-Analysis: v=2.4 cv=bOCDs/+Z c=1 sm=1 tr=0 ts=6b11ddbd cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=VwQbUJbxAAAA:8 a=G5SU48O5VvNrvjRAtiAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NSBTYWx0ZWRfX3PkUI4qVcqXZ
 tnS+SR+kcx+2W8pm9zcWMHQeThOK114TeTrhzLRq+zxRl0zMkakMikA1UNHOZUebdODUFtIZ532
 Zsk0jZwKzJlFXyToz2kmJxBcN/RpWQY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_132310_763182_CE8D04C5 
X-CRM114-Status: UNSURE (   8.94  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 11:49:56 -0500, Andrew Stellman wrote:
> nvme_set_temp_thresh() calls millicelsius_to_kelvin() before clamping
> the value. From reading the code, an input close to LONG_MAX
> overflows in that conversion, so the clamp then programs 0 K instead
> of the maximum.
> 
> Clamp the millidegree input before converting it.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvme-hwmon: clamp threshold input before Kelvin conversion
      commit: d647c9807cc0b0d3ae6fc4258ee473bb326603a7
--
Keith Busch <kbusch@kernel.org>


