Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC7F606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 06:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZMzXtr1h;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=POWcxu8C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=urE54YKC88SyO2ks89A8g41ZY+p97L346Z0CR7nIrec=; b=ZMzXtr1hPWGqY4
	DUGwUPvo0BuuY9PGP7451eFaieVtHTCvhN5XxRNCJghz/AU5ffmKnC4KTkDwoEKlEOiv0EWo3Hk4r
	6TOrRPfugU5bzpt2jvv0R29m9itUH0bjzcb2ZO4oAdbNxBwFYr62Ff/QTupjy7E7Ds9FM1AfyWIJV
	i/FoUUFjZwwX3feZz9CtDw6EjUG0NC6iZ9C3Bxd6LeoHu2+Z6NmGB+KT2U6t+HNTJbV309gAkk6ST
	SgncCaK6tSbuJUcRhIfj8wOwhikyuDfz8QARrcuM4jln0dDuCMHCK8X3i8K8lH7WVPtPJ0Ekys/fK
	kjqkwr1ZkD+PvR/frH7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3t7-00000001foj-21FO;
	Mon, 28 Dec 2026 06:07:17 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3t5-00000001foD-2Lft
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 06:07:17 +0000
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS40NUO4078523;
	Mon, 28 Dec 2026 06:07:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=urE54Y
	KC88SyO2ks89A8g41ZY+p97L346Z0CR7nIrec=; b=POWcxu8Cmf0G8eHclwW9Nl
	CHIdIbr6yTCgXY41yEKVvNf09c9DqIBsY5yTfE/QXQddPBGdbnbZlQjFy2Yeu0eM
	f+6dLd6irfMM/eCaApiBk89rZd29N7II6w4kHbGDDGmhc8FAwWgOtHJ2+mjl7BZ8
	QJAcfHQjk1gF6VseFAYyhSQZkXkUNBB1pMFqw44ehfYgj7vmbY1M1vYVAzZyaafw
	sEyA/OEdbnFnKbh1fZUP8O1fZAH1DPsnipnv2b2zhFXW09YOOJ23u/FCzL8vCiHV
	VwsoQK4GfAHswuPF7ysUCbvqkB2bjcAI/WbSLrqVymqLz5/SWXzBYWAkl2gPRAZQ
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt57unfnk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 06:07:06 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3nm1F1976429;
	Mon, 28 Dec 2026 06:07:06 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtsdgkdqf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 06:07:06 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BS675Lb19857994
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 06:07:06 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 522515806B;
	Mon, 28 Dec 2026 06:07:05 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 190C55805D;
	Mon, 28 Dec 2026 06:07:03 +0000 (GMT)
Received: from [9.61.76.200] (unknown [9.61.76.200])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 28 Dec 2026 06:07:02 +0000 (GMT)
Message-ID: <e8e0fefd-e017-44a5-9c65-7e8369b8d424@linux.ibm.com>
Date: Mon, 28 Dec 2026 11:37:01 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] nvmet: fix use-after-free in model and firmware show
 callbacks
To: Soumyadip Saha <soumyadipsaha1990@gmail.com>, hch@lst.de, sagi@grimberg.me,
        kch@nvidia.com
Cc: kbusch@kernel.org, rahul.priolkar@asu.edu, zhangjiayi1014@gmail.com,
        linux-nvme@lists.infradead.org
References: <20261226042702.6583-1-soumyadipsaha1990@gmail.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261226042702.6583-1-soumyadipsaha1990@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: 0nPSKiP3Qn1qEbP5wNqIK2ngvjEc51Ps
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMiBTYWx0ZWRfX07vPSLRyKMw2
 BxfSz5mlVDKqPHXpnErzMSLu0y8ljZPjo1Sph5OptYkyqtf98jZiSxWv5H61lVewgLCPNm5Lzht
 NFr5qW5dbw/W7D8PSGUaFk9e171yySA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMiBTYWx0ZWRfX6mGbQ2f8bxGr
 7dAjVGT0CN2zWfbYFddvOWhImFaExZTT69kSWTDcc3gWdOKcQ9LfzlbvfMlUcIDmdkCJJ+tesc6
 ah8vqwo5dRSeOuKrsly+1t5nEbrIOvMxZxbZsEBWGkeIYtnVsFt0rjwl56H4iwJ6CM7dK8C97Hb
 DgHPZslHz3cjekYN+OVlj8+8oHcgUDMbc7Ad1glJTnMIz5p5SQ7KIfafaN5/FUo2pizHhDQDCs2
 uzey9UHBAp0Rg2cdvMRkd+0Ql300eJDuXBlLvqEbvm/EyT7+/bgtFqLtQwLpyG3QUnu4MDFGWTM
 QQo1g51mPf4EP/zKpcS7L3f+znhgy2+fY4tKav9xWDqSdVc2xl59ZJKAMJEdjj5YVkxveHSSFHb
 P54Pq6O+n9ixL9L4/kjXwDdiDsq9sFXd4ks5ifoJ2Wtl7EurJ9Ul0SqD/plHcTHIwKFevPCUWI7
 4sgukDP6gmyNw2l139A==
X-Authority-Analysis: v=2.4 cv=bvTZl0ai c=1 sm=1 tr=0 ts=6b31fc8a cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=1XWaLZrsAAAA:8 a=pGLkceISAAAA:8 a=VnNF1IyMAAAA:8 a=LX_AOtu8zOZoUCd20ngA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 2mhcCIj_9eFB4hUHgimJtwUvKTqzJK9V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 impostorscore=0
 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280022
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_220715_745715_C3F6D8ED 
X-CRM114-Status: GOOD (  13.48  )
X-Spam-Score: -3.6 (---)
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/26/26 9:57 AM, Soumyadip Saha wrote:
> The show callbacks for attr_model and attr_firmware print the string
> without holding a lock. The matching store callbacks replace the string
> and free the old one, so a concurrent read can access freed memory:
> 
>    BUG: KASAN: slab-use-after-free in string+0x476/0x570
>    Read of size 1 at addr ffff8880088a2e40 by task bash/226
> 
> Take subsys->lock in both show callbacks, as the store callbacks do. The
> model number callback did take it until commit 0d148efdf0f0 ("nvmet:
> allow mn change if subsys not discovered").
> 
> Reading each attribute from three tasks while a fourth rewrote it for
> 20 seconds gave 3212 and 3152 KASAN reports. With this change there are
> none.
> 
> Fixes: becc4cac309d ("nvmet: fix memory leak in nvmet_subsys_attr_model_store_locked")
> Fixes: 68c5444c3172 ("nvmet: expose firmware revision to configfs")
> Reported-by: Rahul Priolkar<rahul.priolkar@asu.edu>
> Link:https://lore.kernel.org/linux-nvme/6b1199f2.775eecd7.38754.d3de@mx.google.com/
> Signed-off-by: Soumyadip Saha<soumyadipsaha1990@gmail.com>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>

