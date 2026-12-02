Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC50606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 14:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g4nToasN;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ocY6xqx+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O5+4QM7ojpeBpuI/N5XM0XjBJtoLxt8HtglHpQRNKpc=; b=g4nToasNj6b5l2
	//DTTjSLywPK2ffRH6ZNZ1TvOAsIHgBhCw+cHD8SIcXyyTYssqmMDpO1ijdPfQ8bS/MRWbqLSfP/u
	bcSdW+l/Ktkvc5SwrSvKiVZmT+qEK8ZhCp8fYG1i+dJQg9ErH0q6ZtZ85iORc5BcF1UMmeEONNWvt
	s4GYu/Wa6q9wuCYYUWB3R+mo2R+1u2V1lhXU9iw+rjNjs/W9o12eNceFCd4jQO0TIMQOboUGdNUfW
	X3ju2C4bD9oW2rsRp+CyhG+hNYkUG3NvgtNi+x55LIbruJu0cHvlGBZgkajN5b5lirEx8g6LlD1Y9
	yZQrruL0fes4n+P2Jdng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYl3F-0000000BgvZ-16AH;
	Wed, 02 Dec 2026 14:11:17 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYl3B-0000000BgvD-3Rvg
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 14:11:15 +0000
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AMxDF199276;
	Wed, 2 Dec 2026 14:11:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=O5+4QM
	7ojpeBpuI/N5XM0XjBJtoLxt8HtglHpQRNKpc=; b=ocY6xqx+5iniM1x3qtTuzJ
	5Owpft6JsGofF+4yHbviULOOEIfl76SZzkxRLNrHYQ5juyvOcCz1MggTze8LOd8F
	KJJoEQzoJZfwagTD7d+xkRV9H+hu4fm/GbF5dam1v+kkdWyRYhHotYsZM2VcCZis
	I5agrXrUeBMFOEalZhTHG490YhjlAQ/ijXOk65sT1X0oGAEsuhE+rx0XSWBYYmW7
	qWknkFxGCXdvaSTXerwI2/lN2K6KZ0hO0sEH0PBV1cumWtM9j3b0+r1lYNSnclHR
	UrpceWd1n8Vrb6rSZHY53ThCCXD9Ddan4YShRKAdAMWg0THejFX7ACsmT+qurG7w
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mckj9ek-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:11:06 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Bawll2799596;
	Wed, 2 Dec 2026 14:11:05 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9v5w5a4p-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:11:05 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2EB5Pm9503246
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 14:11:05 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2444F58054;
	Wed,  2 Dec 2026 14:11:05 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9E77A58055;
	Wed,  2 Dec 2026 14:11:02 +0000 (GMT)
Received: from [9.61.73.68] (unknown [9.61.73.68])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 14:11:02 +0000 (GMT)
Message-ID: <147eaa91-c9c2-439e-a931-f2ccb054ad49@linux.ibm.com>
Date: Wed, 2 Dec 2026 19:41:01 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nvmet: bound zone append to BIO_MAX_VECS segments
To: Guixin Liu <kanie@linux.alibaba.com>, Keith Busch <kbusch@kernel.org>,
        Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
        Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261201083456.1221724-1-kanie@linux.alibaba.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261201083456.1221724-1-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfXyuHZ6aeJBn2z
 uRfLvDAfRU2X5Bug0c4uqE3JFAmf7fBPgQTCMrC4NpFkwkLEkhc4C1xvvEuNCzTkzMpFwfvLi9r
 h377yxQKeHj5HGbSy+XbQbfc4kOw5gE=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b1026fb cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=SRrdq9N9AAAA:8 a=VnNF1IyMAAAA:8 a=3E0lrErVjWUU9mbCPV0A:9 a=QEXdDO2ut3YA:10
 a=ZXulRonScM0A:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX1JWAIiENXGrz
 azcJ0b05UKBjyYlVHXH6hpcuViL86ZsV0yA0IlgoX7uA8Dkfky4XzHUhDF1i7fiYMXoqCbkRHZF
 n7V1M4yePj4rWDYtY4b3uasvwSgk8T+LTtWUlbTuzLwjeVHF7ZbBixg1d04x+FQ9xmN9ZjkfHAJ
 BS1l2fl3rGxg0QTXNEUOyTDXc+jLFA1BwNAesAd8ktk8gAAb52dedXCk7B+hNx8GJjJtCfby+hd
 g83Wv35C6LO/hxhxeqRefz6hMgaoph8CspZ4KZ6Tg0EEenZ7G2SJUOdzQcvRl0AL+lcfZ6sLC5j
 V275PkiNPVzKW8dUviymc79NxkJT4IpxuTUzREdtIfYdi+VWVNMig0CiUMW62X5dPnV8G3Q2zM2
 S/t0g1lLjEled1S99DGeLaFOr5aKopOy2ila0mCtoGvQaTDUpemBLTtuzFk4HDuuwqhn9tNL2ww
 44xblytAeAHkrc/Glag==
X-Proofpoint-GUID: 53yqEB9FLVft1cWWXmHC5Qm3oq8qo9Du
X-Proofpoint-ORIG-GUID: BY_VX9A70bDoYXjH_V40s1vj_LfFc7_0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020056
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_061113_987593_CD97F609 
X-CRM114-Status: GOOD (  14.58  )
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

On 12/1/26 2:04 PM, Guixin Liu wrote:
> nvmet_bdev_execute_zone_append() builds a single bio with req->sg_cnt
> entries. A fabric host can submit a zone append whose data length
> exceeds BIO_MAX_VECS pages, and bio_alloc() then hits the BUG() in
> biovec_slab(), killing the target. Unlike the read/write path, zone
> append cannot be split into multiple bios.
> 
> The ZASL advertised to the host is derived from the backend device
> limit without accounting for this, so even a host that respects the
> advertised limit can trigger the BUG.
> 
> Cap the advertised ZASL at BIO_MAX_VECS pages, mirroring the passthru
> mdts cap, and reject commands with more segments than a single bio
> can hold with Invalid Field.
> 
> Fixes: aaf2e048af27 ("nvmet: add ZBD over ZNS backend support")
> Cc:stable@vger.kernel.org
> Signed-off-by: Guixin Liu<kanie@linux.alibaba.com>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>

