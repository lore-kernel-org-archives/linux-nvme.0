Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE35A606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 11:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XJZQj7TV;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fI82BHC/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=473c6Q/NePmhGJgNa8PRhLl46hgcQriNFuvLIe4rNWA=; b=XJZQj7TVwYRQFt
	H1GQsZ0Eha6srP7fBP6NFUjRGQKscTVBJpGrf7YdNhgnF4/NbmTVFDq/FCNTSB+QJYHXj31xvfjL8
	i8erHbUDbIjt/hLX91ZzvUAJ3MMSweM062SwOSGgmjgQOA9Q1JFniwSa/blFl1Z3dZwNl2cxLYKem
	7yT93hdxSFtOn2m6QfMEzskaeyrrhoER1BP5Ibhms4uD289O1MX0hqzMcvCknW+ts5n5YTRyO5lIt
	KIdg5oJd40iYgY814tzTjKqjqJbwoXbJEArakrjiD3vhuRC1TXXxKSPCNXykm60MC/e8V9/yysq+w
	42DMELRibGrp+kdTbTzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9je-0000000GaMG-3P74;
	Thu, 17 Dec 2026 11:33:22 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9jZ-0000000GaLB-0a3G
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 11:33:21 +0000
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBULil1095189;
	Thu, 17 Dec 2026 11:33:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=473c6Q
	/NePmhGJgNa8PRhLl46hgcQriNFuvLIe4rNWA=; b=fI82BHC/eYPXpsJSAaOcMa
	fXq5TgIVBv02bdIXNGIVXDXLz/JGOJMp+y2leKBxlpdz8THEgG20Ps8OfY6JeTzu
	IpXv5OKh7tjyR391DMdQgQKGRSFFhbVrIVv6TTcxUBUYsRTceBNDEB8Tb/Gia2gl
	NDhj/OJ8fWVqlgbmVt8iIm2TFI5Le9vXHBTExIFNJAVVXLM4qOAWjt2KhwCOcC67
	3qNxvdboLgpQqPezOdwGsGqB7oEEKcB0uO2pHxtAS0TDdRYVlmMtQq9uqtxGhYXp
	YqZcECMsZN/FckJCPr9CtzspbxUg/h4R4ZKm8wZ17o1wBuXoQvgWqX1A+KwCbSeA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygg1xnw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 11:33:02 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBJP70262579;
	Thu, 17 Dec 2026 11:33:02 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jkdcbf0rr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 11:33:02 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BHBX1fR10486558
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 11:33:01 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 09CE458060;
	Thu, 17 Dec 2026 11:33:01 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3ACDF5805A;
	Thu, 17 Dec 2026 11:32:58 +0000 (GMT)
Received: from [9.123.7.57] (unknown [9.123.7.57])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 17 Dec 2026 11:32:57 +0000 (GMT)
Message-ID: <3bc70cef-e7bd-41aa-848d-2817abe38754@linux.ibm.com>
Date: Thu, 17 Dec 2026 17:02:57 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 5/5] nvme: add a tracepoint for I/O without a usable
 path
To: Guixin Liu <kanie@linux.alibaba.com>, Keith Busch <kbusch@kernel.org>,
        Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
        Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261217094709.2815517-1-kanie@linux.alibaba.com>
 <20261217094709.2815517-6-kanie@linux.alibaba.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261217094709.2815517-6-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: fIdim738VLIA2-1WRcfF1n0aWY2vxbQF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfXySQ7ubRNdiAX
 54HtN1bOi5PSJCgvLmkWuMEHYvnYcOUC4xHYVi50zQdoVhO4i/JD6RSdKVqk964NWoB15w3sSvd
 ZXqWJSfhGYmP9dAidLz9A/NVHRlFXZc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfX4UkxFwa+ajqR
 is4Jnf3o6PRWn0OxASE+Vpr1jS7kCT46ZM1SOCya4neAOisYMl7aYaMrTxajjOrDC2Ub0hqo/mE
 IizppXq9Dbr3ayjoCAwPzGUsdGSDwtpEX5eesnhwBND0VslqXvtemMm8JYAZ4L1lGjP/yzPKR7n
 cRbW1XbvjHfOMn3KIgL8xia0IcxHmTTcU2WLi4fxfYo9NhJrzI825prD+a7IJstBV28eBvQQ7SZ
 ZtrPgaxudW7X+nfslJ0dy+0jn9Ps6vcsrWCaAcnamIh/HZ65MAWPcoX+bTAESBApuHEuM1EmeFf
 Lutoxf4CPNo46CEoCY26RaxO3ztSCNoF0Yq83NjINGVZ8ESzGYBSORxyfYcpYfVQpHi4mdi4Bzu
 oYOGWMvy5Lc3EFHwVDSGvADGVzU8PMhRiygrF+c8sMzRnKR0+OQZu4AHp4wlSdDSVOwxgMi27I9
 kuXr0Ff4/iJLf9Ht3Tg==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b23c86f cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=q8FS2WuydOIGLz5rzQIA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: u_jy03fp4rddWAC5bUNeoTcOIEDXSAXY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_033317_298538_D73D39B9 
X-CRM114-Status: GOOD (  18.06  )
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

On 12/17/26 3:17 PM, Guixin Liu wrote:
> When none of the paths of a namespace can take I/O,
> nvme_ns_head_submit_bio() either requeues the bio until a path is usable
> again or, if no path is available at all, fails it.  Both cases are
> reported with a ratelimited warning, so a burst of requeued or failed
> I/O leaves only a few lines in the kernel log, and the trace does not
> show that the I/O was held back at all.
> 
> Emit a nvme_no_path event for each such bio with the action taken on
> it, the sector and the number of sectors.
> 
> Example output:
> 
>    nvme_no_path: disk=nvme0n1, requeue, sector=1234, nr_sectors=128

This looks good. Could we also include the namespace ID, bio operation,
and the corresponding I/O counter in the event?

For example:

nvme_no_path: disk=%s, nsid=%u, reason=%s, count=%lu, op=%s

Where:
disk = disk-name
nsid = head->nsid
op = bio_op(bio)
reason = requeue or fail
count = head->io_requeue_no_usable_path_count when the reason is requeue,
         or head->io_fail_no_available_path_count when the reason is fail.

Including the counter would make it easier to understand the frequency of
these events without having to rely on the rate-limited kernel messages.

IMO, sectors/nr_sectors may not be that useful and so could be dropped from
the tracing output.

Thanks,
--Nilay

