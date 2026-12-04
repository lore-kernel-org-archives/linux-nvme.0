Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99095606A32F
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 09:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xPpVkr50;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WWJrJtVN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UvMXIVQM6CDSEgt+4wzlhppudVa4KIB9kVZxYa2ilhQ=; b=xPpVkr50E2W9JB
	fqNWPihIbAgYsxkRIfsjWPglXx79Ow4UQVQNhHOfMhss/TthNq6yhQq+g692HLPQkO2CINS8hXtq1
	U6BZ/0Nv6wzH87qaK883M8tPssM5kj1td1RyUN71Q9xkA7paZ8oHFB8fTIupzbYS9SEoxSscdCFVH
	jCcnMrBho1M/ARGjEZxL2OAFXQUmdaawZQmBFRzUx424rXo9tA8ub8RWIAXSTrqsjWQLCd4NT8Bj/
	uooxgrMRYWDYWyOtreQX2AR4qIRl1n7/FG39gt6402O+muArsnvzFQ0KlAmPpJiztuLE6bBsVevPL
	V9ARpd5L5rAFVx3vJetw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPwj-0000000HQOb-2bts;
	Fri, 04 Dec 2026 09:51:17 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPwc-0000000HQMO-4296
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 09:51:15 +0000
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45ZOAq3834639;
	Fri, 4 Dec 2026 09:50:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=UvMXIV
	QM6CDSEgt+4wzlhppudVa4KIB9kVZxYa2ilhQ=; b=WWJrJtVNaUeBXhCYhuFH+t
	nLLvWEfl8jmoeqqgArAdW3j1KbUJ0ZkR6T9iHpPz1Cy1CUwGeHU9koiEh4BESp/E
	IQXNzZH+Ym1RaoUmopzU0VUmGvQXfPFQt/P7AjSOD1zp/2ZsntXWrJ+K10CkBn7e
	GDACip6l3yvD+Xt1HegETlHdf3eDGPB/v9wFpGU5oNCWBuAqeyw21kkLDbrdClKS
	6OwY9fW4/XQIsLoousOy3jzh3XbEXKikZ4/ehIrRSKwcTGsDF1PV+UYY1uQsWcX6
	SxI9ScY33SCSwGQtmqD3R/MZ4XFeW6wFLet6h1LVbNucyOalZCrYT52TqLxFMcqA
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgcrtg6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 09:50:56 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B48SH5d2589353;
	Fri, 4 Dec 2026 09:50:55 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jbnggh3ku-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 09:50:55 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B49otgv31457910
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 09:50:55 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1CEFD58054;
	Fri,  4 Dec 2026 09:50:55 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 838EE5804E;
	Fri,  4 Dec 2026 09:50:52 +0000 (GMT)
Received: from [9.61.147.78] (unknown [9.61.147.78])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 09:50:52 +0000 (GMT)
Message-ID: <884262d4-14cf-46bf-9e77-97d78c19b5f9@linux.ibm.com>
Date: Fri, 4 Dec 2026 15:20:50 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nvme: document the per-path multipath sysfs attributes
To: Guixin Liu <kanie@linux.alibaba.com>, Keith Busch <kbusch@kernel.org>,
        Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
        Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261204062530.3499466-1-kanie@linux.alibaba.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261204062530.3499466-1-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: BmQsEu2YmwnRqDY6zZr5ufFPR-5FFfv7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzOCBTYWx0ZWRfXzA95SYa5S+A3
 nlvQ4u96le2GMpAFmOtLptFpIIDaeYINS76zJh9T2pLv4deaXXqJolK4nDJVnbkcwXhDVkHTQ4S
 bV8huTIbbGmBZdD0i5EvMtut2U+vuXfl/5sAokh+i5UqmdVpTgl3zU3R4z0UIjg0KPC2+ty1+Mc
 CSkuYmqj7OwNlQ8OgWdXKyiuGdmw1moLGJxF7V4gs/a7QSP3g0KarJ/M+VnXxdwnfWgmTmCbVq6
 1bbxorPXtxnjtA9hV2VEOx1iCE16Oam5NJ90MIGwwHYBZoWsm3LF9cLOIpJltqzdb2rw7s9/i40
 ugOsGXNFbRUTjcx+nlAPkgKX6lc6fm3qJfagbH8Xm9Y+JIU2CW2Y/9W9GI9Cq6XSzjRACqewosh
 zUOJ0ha73KcafiKlbtiPWCgRpRXHo25L+nFFWS4FCeHFCBgbXESmzTCcihyz1M0C7kpPDFtNF2Q
 wa2kEXpMsViEFsIoyRA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzOCBTYWx0ZWRfXzDPJz1QZcabu
 ZH+kVYzCHRvYOkQ0kb8OGLAioXFLlQ8ew/7OK18jK1ZXqdYmR5L0Z/cwMB5FjGB5/L+/AtcwDih
 NRdFLeNeVWmEf+ysLW6/CIVYdzatf+0=
X-Authority-Analysis: v=2.4 cv=AdkkjHXG c=1 sm=1 tr=0 ts=6b128d00 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=SRrdq9N9AAAA:8
 a=VnNF1IyMAAAA:8 a=jVPWyKEvDs-zv_3neGAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 991m2UxaKpZx30LHZPO697GgGJ6VhkkC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 suspectscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_015113_105576_03B9FEC8 
X-CRM114-Status: GOOD (  13.12  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 11:55 AM, Guixin Liu wrote:
> nvme-multipath.rst documents how to set the iopolicy but does not
> mention the per-path sysfs attributes that observe the result of the
> path selection: numa_nodes for the numa policy, queue_depth for the
> queue-depth policy, and path_state, which is available regardless of
> the configured policy. Document all three, following the same style
> used for the per-path attributes of the queue-depth policy in
> Documentation/ABI/stable/sysfs-nvme.
> 
> Signed-off-by: Guixin Liu<kanie@linux.alibaba.com>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>

