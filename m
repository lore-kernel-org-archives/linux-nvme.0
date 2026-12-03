Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BB2606A322
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 15:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lqZ6qjO4;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fWVY+bOd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zpulHw6/H2/EbD/CyzjoXKxaJNtWSStU8ejSJnep8wM=; b=lqZ6qjO4dOO7JI
	8A1NLZo2ReMwhKydfgAbYM61++55DDhecSNAo6WA2mLTtqQfhBld+g8fxsPI8ksSa73sg+1UQlrvL
	kErqYS10zJ07F0WzYZ1rLBoVQYwBKRfweEWxqYbJuKLdmRyLJHJ2LLVFafhDMi0Ck5C06A8q+8V7j
	zoshDMCTdltR7mTTQsVOLzIY64DAdem6eEm6t/Fd3axBdG70pqr+yTXT9PSiqW9dz93WXuMU3ccqt
	keCdb6SpX4fRLrz7qG+8FVFv1s2BO/mvLCUPVwk6HsbUYId4rPw3o46K9diMEYv55KjEupJ1Iuee9
	0gAuJDsTrz0SyLjq2zGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8hp-0000000F7l5-0Jil;
	Thu, 03 Dec 2026 15:26:45 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8hm-0000000F7k5-01cc
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 15:26:43 +0000
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3F4eVr3722247;
	Thu, 3 Dec 2026 15:26:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=zpulHw
	6/H2/EbD/CyzjoXKxaJNtWSStU8ejSJnep8wM=; b=fWVY+bOdXii/PSSGMNCEz6
	DdO0jIgddRSetnfMV/SEneeC50cXlWDkF7G56DwjGhh9OUnsHf9Hd/X0K/b7cziu
	SAj/FnqTcBl5kYc0rheGuQaRu19e/LZMCgae2HdL5D4zu1IU1+mooglN7B+4LFkA
	gCtpXaKI0ya87SAYVbPGcyhWhp5ooDSkfOTW4hXM9BzvYEr+VVBs1j6OcrWa5ItQ
	2KvUqkQvKcd0w3gKQ6Xdkyv+iPVXsBnXp1lljkTKJQBokbZ7P5B6gnDbwpIpyyHH
	/9ZFo/u0ivVtfABJjgendJo+X/zawzOuIgnxmZ+Aadzu8P0PMPihpQlcDl8yu/Kg
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp67m1y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 15:26:25 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3F4UDe1785171;
	Thu, 3 Dec 2026 15:26:24 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv8em1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 15:26:24 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3FQNwu17367738
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 15:26:24 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D51C85805C;
	Thu,  3 Dec 2026 15:26:23 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 328CE5805A;
	Thu,  3 Dec 2026 15:26:21 +0000 (GMT)
Received: from [9.61.163.177] (unknown [9.61.163.177])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 15:26:20 +0000 (GMT)
Message-ID: <8cce51f0-0654-45a3-98a5-e10b82fe7ff5@linux.ibm.com>
Date: Thu, 3 Dec 2026 20:56:19 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/5] nvmet: read CRTO from the capability register
To: Guixin Liu <kanie@linux.alibaba.com>, Keith Busch <kbusch@kernel.org>,
        Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
        Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261202115856.2235187-1-kanie@linux.alibaba.com>
 <20261202115856.2235187-3-kanie@linux.alibaba.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261202115856.2235187-3-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: MOn2Y0wD4MH87LxoUnSYSDegMDy30Ytq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MCBTYWx0ZWRfX7jF/2lLa1/6P
 a2rSO1bGnA+9/Dn5C9/XLx3yxGB/cOxm65SkhpaHvP2qfoTxhFguMsHWz0NV08dimoCTwbEghvJ
 iONWkGl8lXeV12Jo+FNNbEy10kLvhIQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MCBTYWx0ZWRfXzbRBbVuak5hO
 Gn3Eq4FVmgbRfzSOJkqtPD/fr8N3CoMs/h4cQH6hTi8guoagCxkmSvcoh1djmtLVGe2KBI0oIbD
 YYEsUtD0bD1ztNvnKkgkiWORfkR3d/BRfkC7nVDt6wXgn/ODTNK6/wKvledyVaptFIGhrV3zlai
 zimX8cKR/yyjGxI5BRKARWe5u5oY2s529h3nAi/u5H1HYfX30ApK0mGVT9UtOmSjh+337HmoaAw
 5oeeI0LUi9+DQdx0vQtuCA/JuICuxJ3jbiQVAb96lNWl3NXUcLl0yTVdfCYjj9zCeN3M9fsX047
 TajHYjeIHxfWswKXtu6FWR0rpsA3Y+kNgyiEPX91cJ6BlFxyvCRQi1ubbOcQf3EC/LXkapcH1AG
 +vKep+Y4xTOURa00VfxjTXYsHyujp69VXsHYmIj3SLXwLppk6g5YZLWSyC26jq+kmOLQ1R6K6UV
 8RjUO/tVmAiWIA5eqAg==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b118a22 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=SRrdq9N9AAAA:8 a=VnNF1IyMAAAA:8 a=3zhJd5HQxchjHDINZAYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: FqDi7n2H-xGeJVu7OKTPrNBjeOuRZ5rI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_072642_055554_46361C34 
X-CRM114-Status: GOOD (  13.22  )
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

On 12/2/26 5:28 PM, Guixin Liu wrote:
> The CRTO property reports the controller ready timeout, which lives in
> the CAP register. nvmet_execute_prop_get() extracts it from CSTS
> instead, where only the low bits are defined, so the property always
> reads zero. Any host or tool that reads CRTO directly then gets 0
> rather than the advertised CAP.TO.
> 
> Read NVME_CAP_TIMEOUT() from ctrl->cap.
> 
> Fixes: 1e058089d28f5 ("nvmet: implement crto property")
> Cc:stable@vger.kernel.org
> Signed-off-by: Guixin Liu<kanie@linux.alibaba.com>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>

