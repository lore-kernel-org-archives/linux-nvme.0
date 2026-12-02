Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA22D606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 14:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aX5LUTv4;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bh8o5Pdt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8eHQm1R0g7R9+DaeM6yeC1TPqfdSf1HZZA1nbg9QEs0=; b=aX5LUTv4uHejaY
	nzZ4NTRndPH4608rA7pBmqRtY2ks8wYCDNrwL8CQay4LCI/g4wW3t/c1qrs8T7WfPZksgl/oOAiOm
	idQTIk8mFa35q5YYypXSzP0TkHPpmazUEGxvlrNtPf3vzPKBvft9CXZ2NeiSMqtXkYolfQ1Kl1uXO
	5hd47rTvhk9WeMdz+v5isy8t0/6vkAK38bwz6rfMUHKLZTjjThP7nGw3If6NddoDyIAgVYp+zCX+A
	6gb77BPEn4dd7WpDIY+tLytUc6B6gdv5a57FD0tsMCeT7wGMCuUyVfVd2fjyZyo3BafMxms493EAh
	TnlIFW5LB1MyRNzFK9xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkz1-0000000BgDv-0j96;
	Wed, 02 Dec 2026 14:06:55 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkyy-0000000BgDa-3BLq
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 14:06:54 +0000
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AM4u5381334;
	Wed, 2 Dec 2026 14:06:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=8eHQm1
	R0g7R9+DaeM6yeC1TPqfdSf1HZZA1nbg9QEs0=; b=bh8o5Pdt9PIr+EQdXahc52
	agvHG8YK9ZyjYk+w2HZ1JIZQZB9TJubaiW0kJfeaidHXAzg9rxgd52bJAKP+Km97
	4s53W/CxokfpOkkI4fgneUIj8oh7fd3pHlGO1AkDg5v1rgaCgJM4kt+WjSMQNKUH
	R0KTyXbftb+El7y79E1NT0UosquGxcMX76LNvvIYGFeCiDQDGyVMfcnTuEBeixMF
	HWjHdFOaPDzBdEAh8Kcx1/dorV6ustVi+CF+1Jz+I4ifOxe7QMkxPlyAVjadO/Oy
	+1ZvSKmhR85rehGg2x/cTCC6UiAO2kkmfvtFhku+Bcou701XyLyea7U/cPn7CGCw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf426fq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:06:37 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BVnW62683054;
	Wed, 2 Dec 2026 14:06:36 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9ujnndb1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:06:36 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2E5hJ230540530
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 14:05:43 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B741E58054;
	Wed,  2 Dec 2026 14:06:35 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 39D6E58055;
	Wed,  2 Dec 2026 14:06:33 +0000 (GMT)
Received: from [9.61.73.68] (unknown [9.61.73.68])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 14:06:32 +0000 (GMT)
Message-ID: <e1655e97-34d2-4c25-9617-39b3df902abd@linux.ibm.com>
Date: Wed, 2 Dec 2026 19:36:31 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] nvme: guard nvme_strlen() against all-space strings
To: Guixin Liu <kanie@linux.alibaba.com>, Keith Busch <kbusch@kernel.org>,
        Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
        Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261201115345.2349875-1-kanie@linux.alibaba.com>
 <20261201115345.2349875-2-kanie@linux.alibaba.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261201115345.2349875-2-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfXzvwJi0WbNpQX
 ciiLRImOwRhDgelTdr/YPJkSLU/EXImYGGr4+iEjAPMg3MFb0sAlWJk7LycAE5SQcG5ACEHcvmi
 zuWySwyAFc1P4Npwi6ysEcnkIaei9s4=
X-Proofpoint-ORIG-GUID: s7iy_t6g2AW7PEAeHDK-x3k6hm8CdWBF
X-Proofpoint-GUID: gPtn9_1ap2MBM-i9CgBMb1RyRfQo9jcS
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b1025ed cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=SRrdq9N9AAAA:8 a=VnNF1IyMAAAA:8 a=eBxizVGtXyC1lNmAJ40A:9 a=QEXdDO2ut3YA:10
 a=zgiPjhLxNE0A:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX87x6pz0TYscW
 aAnB7WAByIaCOG49QGVoq3JzEM+qbMM+Edc0pC7Ymh36M1osckQXIeCt7eE9E8mI2FMY/CHox8b
 CbWYcbhoi871aGe0gr39JBf0XxGYYyw5BhLORGFOw1ucegHu6AVDGzbeRuhMKa8K3wCMv8I/hiG
 NKoYKMaYrgdrXWAIAh6R8sURH+Y4Pxi2rwFAnDNhV7Ifb944Xqn9PGi+3u81J2TaVYR6AVctG3B
 y0OibTHMA96qziA0RlRpJSKW71K0yZXKiIHUf6t9aCzatkbm9z6mfpaGcWVqsv4aBnihNvqCkeo
 8NXzsXeZAFPyfE0o2+t0gLsyyQogdc5MXHdu56CmAV+FZVZNDdM25nq+uO9aEtU6qA9IsNCPwSm
 uRLTKysrfx29ifNmS3diYulbSbE2ye/UKKChU7/ZaAfP/36zN19TQE2ESl419sZqQ+o5IrmkzGj
 iLgegv43WYO6lunLhgg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020056
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_060652_952115_2B8A405F 
X-CRM114-Status: GOOD (  13.61  )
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
> nvme_strlen() strips the space padding from Identify Controller string
> fields without checking the remaining length. A device returning an
> all-space Model Number or Firmware Revision, which the NVMe spec's
> space padding rules allow, drives the index below zero and reads memory
> before the start of the buffer; with an all-space serial number in
> front of the model the walk keeps going into the preceding fields. The
> negative length then reaches dev_err() as a %.*s precision, which the
> kernel clamps to zero, so the field also prints empty.
> 
> Stop the loop at the start of the string, like wwid_show() already
> does.
> 
> Fixes: 2f0dad1719cbb ("nvme: add bug report info for global duplicate id")
> Cc:stable@vger.kernel.org
> Signed-off-by: Guixin Liu<kanie@linux.alibaba.com>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>

