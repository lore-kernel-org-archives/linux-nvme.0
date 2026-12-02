Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50BC606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 15:25:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r38BiO3R;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CZZHKFER
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Xe08c4UaaRAb1NJRfeauOJ2JvsFqXvH6k4YWhKbEyCQ=; b=r38BiO3R/xXLln
	Au+F0iSldNzW9drFDNnJxEEix1RGesxg2TCfvSH7pGadlCwsqr1fPK3EQa9llWW3zDoMjFUvM+Z6Y
	gDhd1K3kRsKgo1bfjVEeqHRRLFixPlxJDL2jpcaTuTHAaRgjx45oWnypeHeY/kyCecskaTqnbqKAj
	24oMzO3fHx4F4/cXrikTq54gqH9PykGfbgpECjxnDbukGGsy44tHPOcwhlTT/1Fy9Op+OMRnI/sNT
	ZkiV7Fm/x/agzt5tumFjKTmfS/PIG8k46qT56AOcGkCUG++VTlQVGOuMilSGQ+diiKx7UII/JYJQR
	h19GhJCc1WRHvVcqvV1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmCZ-0000000BxJO-48bx;
	Wed, 02 Dec 2026 15:24:59 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmCY-0000000BxIk-0Egf
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 15:24:59 +0000
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EYefc891881;
	Wed, 2 Dec 2026 15:24:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Xe08c4
	UaaRAb1NJRfeauOJ2JvsFqXvH6k4YWhKbEyCQ=; b=CZZHKFERCruTqc8CAuBsXJ
	2WR12jhYw4LgNNDD4Tk+r5rq44zkLCGvUfL+cH1WvIZMsy8NwFUENtNCCD49UsxH
	gARc7mfkRN+SE+lEh1PevoIyY+Y6NOojjYjLQoL6muT6rED9AB1AAnzgZnzcSXTd
	AV98JAwOKjelHmJZ0VuGuKwOM18+xHTEvMgUfvEVEmdweNX9vdxyMzs3zEVklo5A
	LPeqMAOS+GXdPGBvYE6lHB8p6F7nfRqAck8nfTLo5Pxa1GN+tvtPJarMG3ZESiZD
	X/c6O/0hKJeufeZfE/1+IE1vfrOnTBPcHHqQvplYKlyXTEY4xrevt1J9WEkwYDyg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf42hm0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 15:24:46 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EYGV33310942;
	Wed, 2 Dec 2026 15:24:45 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9v5w5hnn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 15:24:45 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2FOjhg21561942
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 15:24:45 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0CAAD58054;
	Wed,  2 Dec 2026 15:24:45 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 975265803F;
	Wed,  2 Dec 2026 15:24:42 +0000 (GMT)
Received: from [9.61.160.13] (unknown [9.61.160.13])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 15:24:42 +0000 (GMT)
Message-ID: <3d7fe94a-7b7c-4f0f-b336-d702922e9fbc@linux.ibm.com>
Date: Wed, 2 Dec 2026 20:54:41 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] nvme-multipath: serialize ana_log_buf lifecycle with
 ana_lock
To: Guixin Liu <kanie@linux.alibaba.com>, Keith Busch <kbusch@kernel.org>,
        Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
        Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261202085124.1252825-1-kanie@linux.alibaba.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261202085124.1252825-1-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX6f6GNMzll431
 dY8zOzwAHhvTaYnqaA4JySISKfN9WTi3B9KFPlZI1IGLpZYDwhWf8gRDSwS+w/ZsRVKe1jiFztD
 cnp/bjPO+jOAJl+MDspdG6mPkXQI4kk=
X-Proofpoint-ORIG-GUID: L025mZN95TCjiiBAbaOS3mTz4FFRwKez
X-Proofpoint-GUID: su16xIf1IggH90ZFU3o_K63tCdQ978Lq
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b10383f cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=-FIA1F42UHU8bJ-nFAgA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfXzTzw+p0ePnQ1
 PW6vsxiX7tNfOG8vTpafVnO6TCYiimF93n5yaXFgusfaeWpZWcakTyvsTfG+p2eDHc2ckiK0Ahf
 Dis2cqca9MtNbFujFOZI/VA65IUw6TI+2waIM3ju8jcIBzeUQM/dR6YGaqvg78Tl49kXeYOHOCK
 QwZcIPzxZvK7wHfpHIwicglJMb/jf1iBxN9iVpSvwwu0kL30u0uS75uC9AubgyeLLFwARw6eH9r
 UOAuctVkPE2llSxAfzcyLxC27c0GQC0AJr79McHtNZ1hTMd81LlHovGZX2EKH873/fyM8YyMh/G
 R8Gge49xg0N3VhDsW/W7ZbMnbhDZJOGvCRbKvWOOQR/v5Y9KmnEEu0katRT+JBzBLJ0kpvs1o8W
 FnymbZx1AWmD/a35wl5KER1SFhAnjrmI6dRkX5ZIcFB7uCycrryunmmiQazRURQpA232dSh/bp5
 0ek3pgRuHz8Je3hN6JQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_072458_109698_A2615099 
X-CRM114-Status: GOOD (  15.15  )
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

On 12/2/26 2:21 PM, Guixin Liu wrote:
>   void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
>   {
> -	if (nvme_ctrl_use_ana(ns->ctrl)) {
> -		struct nvme_ana_group_desc desc = {
> -			.grpid = anagrpid,
> -			.state = 0,
> -		};
> +	struct nvme_ana_group_desc desc = {
> +		.grpid = anagrpid,
> +		.state = 0,
> +	};
> +	bool use_ana;
>   
> -		mutex_lock(&ns->ctrl->ana_lock);
> +	mutex_lock(&ns->ctrl->ana_lock);
> +	use_ana = nvme_ctrl_use_ana(ns->ctrl);

I think the existing lockless nvme_ctrl_use_ana() check is intentional.
It is essentially a feature-selection test: for a controller that does
not support ANA, ana_log_buf is never initialized, whereas for an
ANA-capable controller, it is initialized before namespace scanning
begins.

In any case, even if nvme_mpath_uninit() runs concurrently with
nvme_mpath_add_disk() and the latter proceeds to nvme_parse_ana_log(),
the nvme_mpath_add_disk() rechecks ctrl->ana_log_buf, so we should be
safe.

Ideally, nvme_parse_ana_log() should return an error code that
distinguishes between ctrl->ana_log_buf being NULL and other errors.
This would then allow nvme_mpath_add_disk() to make the appropriate
decision based on the actual failure.

So IMO, moving nvme_ctrl_use_ana() under ctrl->ana_lock may
not br optimal.

Thanks,
--Nilay

