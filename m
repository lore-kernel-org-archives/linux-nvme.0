Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B766606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 13:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x/Owqxu/;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SoQexXIY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7BnBeblz8Nmih9ve6BSCpNv9W3ivhjI5/0MeUxj3KqY=; b=x/Owqxu/06/S9v
	qF086P/kXBvH3TV5q/YmTon8L8mZIFic7o6WjzbL42uwn6txhNsOaEnNZZ6AxWQ8pSjJdaVTTOMNc
	ktr7WOU8W0Aiq6LkdBmYJefOffzPJTfrMChiwBeA2Xgot+axa+VvQikB7KBJIMlTEJjzxfMxQOsbo
	aVt0WdOCdX19oWBkQp1t1Fx5CQ/n5hpGC/xBbytpTucATw+Sg9Rq6jClnAkuCxMSts2Kd53r21QH8
	ufWO7gx9r6X2z4C0ljNbTI//FH+99H1W7sebzGCnwjFnRkMpxRHGt6d+GWdG/DbBdwhU2yqvpe+E/
	0odR4FbBTzhh2eXD9urg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYklC-0000000BegL-0KAs;
	Wed, 02 Dec 2026 13:52:38 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkl9-0000000Befo-27tC
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 13:52:36 +0000
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AMImK198105;
	Wed, 2 Dec 2026 13:52:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=7BnBeb
	lz8Nmih9ve6BSCpNv9W3ivhjI5/0MeUxj3KqY=; b=SoQexXIYB9y4P5zr3vjB4c
	oobMgBe/uSHM4sUEDgeSiV+OMOlO/Iq2ksuHjuNzMOEaHSmkWeXK2OqNW3mt0Fz2
	a+2UcqHwvc08N+7ULCsIo1svZHHxckiG7ojAkd3j9j57kJ+NUZG4xiQ2IYGrxmXl
	GTRuVklRxC2AsoevrXwMeTNgCBlzDiBIrS85S/nj4/tcRq/WQH+HteZ2QgpKf4mw
	n1+GUFbgGmAFWmvLelYsrutM0x+rqMfNS57Brv96vV9NVLr78mbW4JV2H8LUQyjk
	Znye3dmF1oAM9cH6pSqJASQ8I1oyZSYGooFEpWujtbzzWcZ9rUQeIab6DkUOh1ZQ
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mckj702-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 13:52:31 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Be1F84173534;
	Wed, 2 Dec 2026 13:52:31 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j9u5fwf08-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 13:52:31 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2DpcHw26739454
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 13:51:38 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9975B5804E;
	Wed,  2 Dec 2026 13:52:30 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E1C0F5803F;
	Wed,  2 Dec 2026 13:52:27 +0000 (GMT)
Received: from [9.61.73.68] (unknown [9.61.73.68])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 13:52:27 +0000 (GMT)
Message-ID: <5b031912-7825-4fde-8af2-5934fc7e4905@linux.ibm.com>
Date: Wed, 2 Dec 2026 19:22:26 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/1] nvme-tcp: expose per-queue socket addresses via
 sysfs
To: Christoph Hellwig <hch@lst.de>
Cc: kbusch@kernel.org, dwagner@suse.de, hare@suse.de, sagi@grimberg.me,
        chaitanyak@nvidia.com, gjoyce@linux.ibm.com,
        linux-nvme@lists.infradead.org
References: <20261201095146.510810-3-nilay@linux.ibm.com>
 <20261201095146.510810-4-nilay@linux.ibm.com> <20261202063753.GC3336@lst.de>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261202063753.GC3336@lst.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NCBTYWx0ZWRfX7Q1qLlZWP3vh
 ehJs1f1IWkX9VvbQAxNEBPQmsAHb6CDD3lCR4BAP52B8bgNiNbse5mp7FPIwzG7t+ouGTp9+03P
 ncBpBNQKto0h01+3pCizKz2dQwaJyBY=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b10229f cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=49uKnFuke4zHPMhuIncA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NCBTYWx0ZWRfXzrSc/njvznrw
 H+Mx5CxsLUCpKnwYh7dTR7tTZ8NM5Pjx3JY9KJu4sEfGR9o5piduNWekBl1BkaLjdBHpJi/U6Lf
 /0BlgAz6G4VzX5X3RjI/6/4yhcWMkjhIsJTKm3+900CpMhjqkD3AWFUU4Wle/9mfZcG1yqO+Ro5
 xiOAmUmEnWYLku9tmUk8LMrB0mv02yzME7DrRmtJqP6uTM3OAjOjOzvx/tC/dhqTyLAJo4MXNdL
 EMJAenAT3xIETQIZ+BanhQi1RsJrJEKm9TvO8xjqK23MwQ8fZhNyK5/KSlIxNXmpYmwW8Qyevxf
 QKYEukzj5DSqx3s9pwi9KvRndZ2jLUE9/hEYU9uclbe9czlIM6NYuOxARrSjaX2L1XUwRURaskY
 rNbN+tlefbOtjC1cqyEaUUHVs/v4d/HJlVXxGXomdoCY+vHEz0edv7ROsrFR+XXfO2fkHgLuXDz
 dHHHAlClk9OyfU6ltzg==
X-Proofpoint-GUID: tfq1m44A6P0f-l1V03vrF4b0E2RUiji-
X-Proofpoint-ORIG-GUID: tfq1m44A6P0f-l1V03vrF4b0E2RUiji-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020054
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_055235_662183_451AC4A8 
X-CRM114-Status: GOOD (  17.28  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 12:07 PM, Christoph Hellwig wrote:
> I think the Sashiko nit on the output format has merit, but it's not
> really my area of expertise.  Can you look into that?
> 
Yes I just responded to that comment from sashiko add all the reviewers
in Cc. I think we shall discuss or comment on the issue raised by Sashiko
in that email thread.

>> +	if (src.ss_family == AF_INET) {
>> +		struct sockaddr_in *sip = (struct sockaddr_in *)&src;
>> +		struct sockaddr_in *dip = (struct sockaddr_in *)&dst;
>> +
>> +		ret = sysfs_emit(buf, "sip=%pI4,sport=%hu,dip=%pI4,dport=%hu\n",
>> +				 &sip->sin_addr.s_addr, ntohs(sip->sin_port),
>> +				 &dip->sin_addr.s_addr, ntohs(dip->sin_port));
>> +	} else if (src.ss_family == AF_INET6) {
>> +		struct sockaddr_in6 *sip6 = (struct sockaddr_in6 *)&src;
>> +		struct sockaddr_in6 *dip6 = (struct sockaddr_in6 *)&dst;
> 
> And another cosmetic nit, what about doing a switch on src.ss_family
> and then having a helper for each address family to give this a bit
> more structure?
> 
Sure, makes sense. I will reformat the code in the next revision.

Thanks,
--Nilay

