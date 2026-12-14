Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A61606A68B
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 09:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HiGtjv5Q;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YeniwhGP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1Yzk06wPAYOfhhymmZlNOzFmoXGwMswEdDPwPlbbNDM=; b=HiGtjv5Q6HkPQp
	aSolGL9ubZqAAIVM3dSQojBCAOTus4fj2Vre3XXrVRsZ6nCzLW7KNrfhDSxdJ0opN3Hkq1yCtQBgl
	JN7WjGkvp90Vi6EaUGNh8kxxFAxZilkVSpCYarK41y9OMxjgCeAVYfqAQdCGzryHfGwrTLCRWMMCw
	OQCRinr4CE5BDoTcPxf0BLfctR5TAY/KnBRNpumPD+ZbxhBR9FpiTV4pmAokCDCEJCKUSDjLsj3AU
	9GtZAURIkbW/rs6l2KbhMfo1UbgMmE41Z06JcpoBDQgPA+wLY9YeEltp3ufVdYz6rCQD6dvh74P1Q
	zlvdqaQGZgv7PhbEaU2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2aM-000000070VK-1VL7;
	Mon, 14 Dec 2026 09:43:10 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2aJ-000000070U7-3uC0
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 09:43:09 +0000
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V25c3428867;
	Mon, 14 Dec 2026 09:42:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=1Yzk06
	wPAYOfhhymmZlNOzFmoXGwMswEdDPwPlbbNDM=; b=YeniwhGP1KPgvPssdCyHaN
	3oGzTBcrUCXIeKMp+XlrKkInbaED+kQKXyhyEriKPo+Z3N+Gop6tJLkKdGYoHGeo
	OJSiVA0RSa5KZ0HNCPoxOjXjFCCAlEVV0JuK2vJESrCbj1/FN828r+KzUQ3HEIsh
	Mbb9UZmP/MbccGfsynJk/8sTfuG71JmV17/vcyYzWdcGV9aLqc6BMT7uWpRLxl9W
	Kn2NTdHZ9T1lcxcIRZR7LUgrrJib8gAPIiq34AEwZlFsTUYEBJR33KQ/JYKc/fRB
	j0jqEbFizGVgZFt/0FLR7cZXRbGW6rDov8Jp6B6NEONd7XDhzri7RKINboKgjnGA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyem8gfq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 09:42:59 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YH6P2009344;
	Mon, 14 Dec 2026 09:42:58 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjmbp8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 09:42:58 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE9gvrt30540472
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 09:42:57 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7FF1B5805E;
	Mon, 14 Dec 2026 09:42:57 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 908745805A;
	Mon, 14 Dec 2026 09:42:54 +0000 (GMT)
Received: from [9.123.7.57] (unknown [9.123.7.57])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 09:42:54 +0000 (GMT)
Message-ID: <7be153a7-70fc-44e4-bfdc-a71602f2f543@linux.ibm.com>
Date: Mon, 14 Dec 2026 15:12:53 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] nvme: log ignored AWUPF once per controller
To: Chung-Wei Lan <zwwe1f@gmail.com>, linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        John Garry <john.garry@linux.dev>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Daniel Gomez <da.gomez@kernel.org>
References: <20261214-nvme-awupf-v2-1-cef9745f09f1@gmail.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261214-nvme-awupf-v2-1-cef9745f09f1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfXzn5KPg4AqnIq
 XAZmLGR3bhmcyfcWFefp6DKEp4v8ezUi1W9mJBnl1zH0HdhK1Qrey4b1ivh+JgJAODshxE5Gu8w
 p64IBCrl24fcmCIk1izF/vD3DLg9qr8=
X-Proofpoint-GUID: TKjUFCHKgR-geHFMiuT_HUq_gsBhI44A
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b1fba23 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=pGLkceISAAAA:8
 a=VnNF1IyMAAAA:8 a=-GbHnXhopB2UqSyUHw0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: sBhf4ezeD1l5vQ0UmrmJz6PRoKKzIy1q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX+IHbFos6UsqQ
 Y0tcgs7FHUvwHM+sSXIlABPw6FwNWtZA5Ye5qFV+GMxJHewUiRk+9WWQN4MvNUvVDR+1r00i7hd
 qWm+Tnpr7P45btBE97YNdJ15DqED3pb34v9T1v00WftJvkoaORw4jNo9bVJ76cPGil5QPAbKZdU
 UoU0op4AhujYyQO/Z87qGuNY260KxD9DvqzZu44JaLbLPF8PTcm6jYar4TpUeN02iL6jtsFPqES
 52ScuSzhR2cVwAPSrfYouZXkfFsKmY/jpetv659u3zrFZUhltCo/m4dnDv/oDCXdRsp5q13CRH6
 VftrcP/GlqfpbMrPnAjW5V5yKlB4hfHLIZcSbfROE9v95RsPIhQEyCRgMgJbcubaOHX3JEpl907
 /pOqO3VR+BxHw72ct9Da2MYuNUF+e+eofJ5nUucn7nCRXLmKBKn+lu0Rn/jVpXIoh7pqUJ/MJpR
 brZrw/6cLCkl5oibqwg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_014307_980055_ADF5F6B7 
X-CRM114-Status: GOOD (  14.69  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 3:06 AM, Chung-Wei Lan wrote:
> Commit ac30cd304347 ("nvme: stop using AWUPF") added an info message so
> that users know AWUPF is ignored. It uses dev_info_once(), so only the
> first controller that ignores AWUPF gets the message. Other controllers
> that report AWUPF but not NAWUPF get none.
> 
> Since AWUPF is a controller field, print the message once per
> controller. Add a bool to struct nvme_ctrl and set it with cmpxchg(),
> so that other namespaces, rescans and resets of the same controller do
> not print it again.
> 
> Fixes: ac30cd304347 ("nvme: stop using AWUPF")
> Signed-off-by: Chung-Wei Lan<zwwe1f@gmail.com>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>

