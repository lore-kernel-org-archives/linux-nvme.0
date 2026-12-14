Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E23A606A327
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 09:42:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pk7FXl4p;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EmMHV/4o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eeotu/pjbuZVx2DmoQNGLkzarB6Hp3F9Q2Ic+S2MqZs=; b=pk7FXl4psJJtW7
	GqXLjoO4xL4e6Lm6y4FjhZTjNRq/iMd+lkBX6BZ+Hqs9IMLcQa7KruJj4WxaXhKE4CAvvA+XpSpvL
	ZzE7d1csaeURUU35U9Gv+PoY1O95n2GR4HUkkqFgKtnm3bpSFjl2tkpgfa0qCEfcJDRJeezgJgey8
	AQTxTR3LZb4AK4quKNghZt6N1lWojqwo4QkWbP/pC6lwXVwjVHKoQKdqCtahQoLp0cGeUpK4XGkDK
	+I6/OLJ7BV5I/gyyFgUNecpBU/c69FAmkqlxU5xIFzrnDnixsgYZqfxdv/IrFZ3tgjAnwtbOBFfjE
	3lgClHxT07gjNsCgtrqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2Zx-000000070NO-0CR4;
	Mon, 14 Dec 2026 09:42:45 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2Zu-000000070Lv-3xfr
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 09:42:44 +0000
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UQ7j900745;
	Mon, 14 Dec 2026 09:42:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=eeotu/
	pjbuZVx2DmoQNGLkzarB6Hp3F9Q2Ic+S2MqZs=; b=EmMHV/4ofALmNSEWL7YyXi
	rl7hqcAgdxPYa8VVeLzausp2z+XcErjVBL5GiXwDW30oZ7sQMxeRMD+HuIphX8pe
	ZPJ3VuYqly9gZkGz05wPEXD3jXiGzCkb4iZ0+rXUrkj0HzR3uzfHbmbCNEpaop26
	zoMVZ3VugMHhUn0yskIcvtrvbjtpAcJO0+tz7L6OqEZftUzVby2PnycJ6F2nmBrq
	a6R9uBNO6uu80dw6MeMEJXF199lHkg64h/k2rrP+YSg/soDeGaxM1kxxjqAyv2z2
	oxf+h2YRyG9iEVmGl5743RZtXKPiKbu4+0G/JGn0MoiH65y8thBmn0uWcHPSmSpQ
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw0fx8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 09:42:27 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YH0J4031193;
	Mon, 14 Dec 2026 09:42:26 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvcdu5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 09:42:26 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE9fW7J66847124
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 09:41:32 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F1E5558067;
	Mon, 14 Dec 2026 09:42:25 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F25E15805E;
	Mon, 14 Dec 2026 09:42:22 +0000 (GMT)
Received: from [9.123.7.57] (unknown [9.123.7.57])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 09:42:22 +0000 (GMT)
Message-ID: <274cd728-a3be-468e-81bb-943cdebf4898@linux.ibm.com>
Date: Mon, 14 Dec 2026 15:12:21 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] nvme: log ignored AWUPF once per controller
To: Christoph Hellwig <hch@lst.de>, John Garry <john.garry@linux.dev>
Cc: Chung-Wei Lan <zwwe1f@gmail.com>, linux-nvme@lists.infradead.org,
        Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Sagi Grimberg <sagi@grimberg.me>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Daniel Gomez <da.gomez@kernel.org>
References: <20261214-nvme-awupf-v2-1-cef9745f09f1@gmail.com>
 <12f7f014-4999-49ac-8669-71bd9b601854@linux.dev>
 <20261214082700.GJ8589@lst.de>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261214082700.GJ8589@lst.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b1fba04 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=PJMpC5U4GFH9XK6KOV0A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: h40SyOajeb98cjyo0fYxMnPY6Vefhtrh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX4mKkAugcFiI/
 a1q3xz1Jm2o06GvsSCNsr+0WM73Ay8ClrcxVmISPSfP/s+90yxrvFCWLmDJ/qDRFsu1tOEmCG88
 2KoWMqZ32bB51qxOjz0E/Bs4bDKEAEU=
X-Proofpoint-GUID: 1GtkYJ3XUod0ajkHIgv-kAMk2TRis7fm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX/pHN4qbZ16L6
 90q/CqMBTTorfjCKEeuerMPx/r8IqKZ+GaFOK//rpVnS1oyCXMT3uqInK+9HEa+FS4CryL7MN8B
 KzrsbFgXozQr8sFGUpDDC/pk1648iAkv62D5LZcyrS1nMm7UFFaMosa6pCl4irAVNTHhaM8qpws
 yd2VfgY70t5hH1xaZ8TAM2dEcDU15pqidsfSjz6tjuFSXhigHgCDM7sYwuksCjgpdEbLhXoYBwa
 6YxHJgMhG+MwiEWRRFkK3ykXNIz4srXBFKa/crmBRkNmaBvity/wVsOEs+/rfy5bijThaZBbB/x
 7H04mnSNDtasIMciwdOnE/md4yASLsF8TgnfoqXRpJQQ7xrYEbp4HBJeBcc8XO21QYRauZV6W+c
 iY11DipSJ374PpSlD2hUm9C4AZCYEcisyBI0hOeudAaU9wNOVNiwPZkUlnjzY9DwbkO2pxt7re+
 wRxL9BW0mD8flY7WH6Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_014243_021935_E0941E2F 
X-CRM114-Status: GOOD (  15.64  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 1:57 PM, Christoph Hellwig wrote:
> On Mon, Dec 14, 2026 at 08:16:13AM +0000, John Garry wrote:
>> There may be other bools in this structure which this could be placed
>> besides to improve packing. pahole could help prove it.
> 
> If we go down that route we could just use an unsigned long flags and
> use atomic bitops.  Maybe as a follow on.
> 

struct nvme_ctrl already has 6 bytes of trailing padding due to its
8-byte alignment. Adding the bool at the end should consume one byte
of this existing padding without increasing the overall structure size.
So IMO, this change should be fine from a structure-size perspective.

Thanks,
--Nilay




