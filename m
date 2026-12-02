Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F23606A322
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 14:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yZ0FrJ1v;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JlGVHgu4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=twzkPeGBGgT0Ri37hQo/oIlr81R8KLKR7NGipIrfQsM=; b=yZ0FrJ1v4uk3mj
	Kz+q5Gy5LJC4se18DE7yjLFJy3um2NYVWmKFJWYs5sdomr4gwVQu5MWot7VwNspdei73PGavtyjqR
	rkG0wWU2RzYYJbtuBXArhmiHQMB+WpXht34CdHcFTv5jlVC1n4LwNn15u43KmpBdtng462EqJwJFU
	FoobfOqqPwPb57YUgodgZwgOv96OaM76d2PAyzQoAOkS9DLV7C9/zT7dvNHkN2TndO+gkJumhtIsP
	HRelXt8/4CAuHJb3ZR3Qf1UCpmWXn5lPIN8TW073fvE4gObJ+2i5Jhl5TYsFhimvEipujbMvygcmr
	g7MpZHbXHLwg82JgD6MA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkzt-0000000BgMP-1yM0;
	Wed, 02 Dec 2026 14:07:49 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkzr-0000000BgLk-103g
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 14:07:48 +0000
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AM3HE381312;
	Wed, 2 Dec 2026 14:07:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=twzkPe
	GBGgT0Ri37hQo/oIlr81R8KLKR7NGipIrfQsM=; b=JlGVHgu4lBoeszYXIkB1Jm
	xMJLqrGo9l4kHDLc9VuV3gO+Vp/1pF8DCyuOTFAiw7Fyj/mLadiQHYTCyde39dmN
	ByimAHEALi9vNjann5MKQdwdU81hfNv/AWB8pQebmdWr9i3Bvok0iEmWQGN0k7OA
	OJ9SCJKy8196vqNu612ckf4dUOvjORCKpQUvc2ViGDUN7ZXyoGs2dHinYeSaJmEU
	gyjq1UpcMwJ1aHRb2YYsVPsofRx+chtK5C20/vQ1DOUfyEiNxXXECsR4wWaHohEt
	WVoDPgd/QaOW/6WVAnF992qEQWmmDEJ56BkV+Ls6Q8UTyKWUbLk5gqpGLIP6DPVQ
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf426mc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:07:38 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BZ9mD1627073;
	Wed, 2 Dec 2026 14:07:38 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq49pd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:07:38 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2E7bGS22151752
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 14:07:37 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 652D158055;
	Wed,  2 Dec 2026 14:07:37 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B0CAD5803F;
	Wed,  2 Dec 2026 14:07:34 +0000 (GMT)
Received: from [9.61.73.68] (unknown [9.61.73.68])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 14:07:34 +0000 (GMT)
Message-ID: <aa6c5769-307a-4613-bdd7-133faeb769d5@linux.ibm.com>
Date: Wed, 2 Dec 2026 19:37:33 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] nvme: trace the Set Features Save bit from the right
 position
To: Guixin Liu <kanie@linux.alibaba.com>, Keith Busch <kbusch@kernel.org>,
        Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
        Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261201115345.2349875-1-kanie@linux.alibaba.com>
 <20261201115345.2349875-3-kanie@linux.alibaba.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261201115345.2349875-3-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX774sB0pNHCv5
 +Q0BFITE39V8TP30Io0P/9gFnEBpvPyX/Oa2ApldCQYVrsG3Dw6L8UOWkDRJP6RXnL6Gzg2/BP1
 SMTj167wztGgqEAPBqNbjCyToYduvpc=
X-Proofpoint-ORIG-GUID: vEUBcxZ0OahI3Hrd7DogUtDLvFLgRDTW
X-Proofpoint-GUID: aj32q5BFb-w2invDRwkIQFoPEJFnbxWQ
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b10262b cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=SRrdq9N9AAAA:8 a=VnNF1IyMAAAA:8 a=AWxaBCNmMo4Vh9Lzoh0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX6+NEZ8Ecz8YT
 MHBpCRZwn1586rc7pyLzcynKJ1uwZcayvGtEmpXa03a1zDPPfn871GFqZBqipvr3oC/a68W57mz
 gHCbqV6bqO5e8JIfIVIDhTxPsTuHV6C3QqhfgRwU3C3V1fxQ2ziNW80RwCENC5AFWp50JwRd2K9
 Rxc7mpHPt9cCdPRS0le4xZpCWpgTj60FnNFpxqRvuOBR9dH1o6DdVmp302SHZ1VlhVOHBzqgFet
 2cY7Dw8zTKiW567mxEaeXWTgry39wAKOt6nLei8IHuTNHDLaZOM1BlgIeCQ7XDryfUVpvIMe/3a
 GULcexUY3maC4XAdNefHu8CBjsSdiuSRM4cvz3+oxxkJCBz4pivn6YpRARFJn75qL1aFPG25yO1
 dUBXua82jOtc2YR3KloZvwIEcfI/6eD0HF5DUITlXRf4MQOsc+U1i0GCQRr38s61lZ/sEJWMY3u
 q4hIqsgtBZFAb1S6uGw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020056
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_060747_282554_9E5E3598 
X-CRM114-Status: GOOD (  14.51  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 5:23 PM, Guixin Liu wrote:
> The Save (SV) bit of Set Features is CDW10 bit 31. The trace parser
> masks byte 3 of CDW10 with 0x8, which selects the reserved bit 27
> instead, so the trace shows sv=0 for commands that save the feature
> and a nonzero sv when a reserved bit is set.
> 
> Mask with 0x80 instead.
> 
> Fixes: a7b5e8d864b3 ("nvme: add set feature tracing support")
> Cc:stable@vger.kernel.org
> Signed-off-by: Guixin Liu<kanie@linux.alibaba.com>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>

