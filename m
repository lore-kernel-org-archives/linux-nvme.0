Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DCB606A31D
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 07:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HRe+/Wog;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=a4LmBObd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c+WDz5cRKTYMh8hkLY/HU6N2z8QVBF7bz8ty3fQ0jM8=; b=HRe+/WogjvJtyl
	RsKosMrLtcirY4DsMfNknwWRKGnl0bS9cW/TvzD4LA6kV7QWvFur3Vz7+OylEF2n5M5VluLOkYsUF
	ZuEvziLwOQbZ2xyWPGWm/L9ep1fxsFBK7aCZ3OBXuh9g0QORwdVDGWrZlbCFrxLP+ZmCWduwACLQL
	SaJ9WEBdKUBFpN81oMxTfgnVsSEcFvehW5rtb1CcgCA4Z32uU588YloPAyflD3ufUBE0EFfaVmjjL
	tW5X5TbxroUmNpI5tCh09nAQx8SBZk254eQvTif8S8euBy+N8EsrjWSptSSf94y/Haoc+P4IYMRds
	QzWOqnIhgUSk4y+YctvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNPv-00000009qAS-1P9X;
	Tue, 15 Dec 2026 07:57:47 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNPs-00000009qA8-1t4Y
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 07:57:45 +0000
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3UBQx3482990;
	Tue, 15 Dec 2026 07:57:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=c+WDz5
	cRKTYMh8hkLY/HU6N2z8QVBF7bz8ty3fQ0jM8=; b=a4LmBObd4zDDxkeihQPmsU
	Ogr2C5NQp63McRQVRQ6e5TIwuy3b5vbfAfCiCwNA20fI7suefkLM90LgnAycpOMZ
	x7wM9+w1+tUJC2uJ2k3qt0hoVPHIs7TAJZwQmWp/b743DHiP3qUcmrM6hh5ZxEvD
	02k6kSWhvCFV/2HjomsRql9JMV+gjoX4XREDUQjFqHLWZk4BlwLK0wouCjN9Sya4
	Jy9l6B91F0caNLOabfcNaK7F/stGVs8MRzCj6ae3cv/YKigZE5QggLC3P/gbH8um
	7dAQKnEMAK1TI+vbQhTXhgC5qqmIr4h10v4icoT1k3592rQe/nlS5o+WtlpFz11w
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw659a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 07:57:38 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3JONX740348;
	Tue, 15 Dec 2026 07:57:37 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtgg9vp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 07:57:37 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BF7vaKY33686248
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 07:57:37 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B452F5803F;
	Tue, 15 Dec 2026 07:57:36 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7D59658068;
	Tue, 15 Dec 2026 07:57:34 +0000 (GMT)
Received: from [9.61.107.98] (unknown [9.61.107.98])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 07:57:34 +0000 (GMT)
Message-ID: <d08f6e3e-150d-4d79-a32e-8d09c781d370@linux.ibm.com>
Date: Tue, 15 Dec 2026 13:27:33 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] nvme: trace controller state changes and multipath
 events
To: Guixin Liu <kanie@linux.alibaba.com>, Keith Busch <kbusch@kernel.org>,
        Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
        Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261215022517.1518639-1-kanie@linux.alibaba.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261215022517.1518639-1-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b20f2f3 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=AgI_Gi9QXTmjBcANkqoA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: nlH3YQy0uGWAcAdm9J5z9W2J_3Wy4vwT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOSBTYWx0ZWRfX2cD92CvdM6s8
 +XFEsQpkaL6BAUwfn8w/xde4obgeOdtMA3ZyGf4R5Z9HNHbeUas6mAIU7MVHvGho9OPWr9HO/yo
 opXedItp05uAMWAbmtj3K3XnZ/jGhrg=
X-Proofpoint-GUID: IOiV8PUISF-yBabtOxeX3T0ZFdAoXewV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOSBTYWx0ZWRfX90lZkR+5o+zB
 MaCQQzke2W5U8jOb70lDZouglVlSa6Iai5QftAjJVBhqPxahY7EvAwLEmiynq5s89Vok1k+Sm4W
 AB+IFEu5raxERUQz9rzZ7MbBzGOMPFJY7xe6c5CjInU/3LNmsWKf3Zjv8Ik7g2e4RJZCkFklWLn
 YSuD83E9M83JHgdkRWS+E0DgIXeT/9qzWc/Mssc8T1O4WcwqTQZ3FYvhlc6u0FgDAyTG/9ZBelz
 5rtKZfIWhWNhGwcEAMfkhVcHU/5ZK9tdzb25RHsNGh+58hx0sHMFSf3ti0RDj8VebSnkS4JVMEC
 0jrfBm3gzlhxxvMFT7qVIoBI1METD6al88Y6k63jbKYoZnVOWWiYZaR2DYnvLcEQKnPA5CpCfYT
 IYKuOlzuhhGvaynozmYo5b70/gb8jR3a1/KkMEuegytw9bQkGJLJmB3jm3q1oSbz9HYKABlmbyT
 XiIl/2IHfu+3B+g+R4A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150029
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_235744_519418_41062280 
X-CRM114-Status: GOOD (  19.30  )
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 7:55 AM, Guixin Liu wrote:
> The existing nvme tracepoints follow a command from submission to
> completion.  They do not record controller state changes, and neither
> the ANA state of a path nor a failover to another path is visible in
> the trace.  When I/O stalls or is requeued, a reset, a reconnect, a
> path going inaccessible or a failover has to be found in the kernel
> log and matched up with the completion events by hand.
> 
> Patch 1 adds a nvme_ctrl_state event, emitted by nvme_change_ctrl_state()
> for every successful transition.  Patch 2 adds a nvme_failover event,
> emitted by nvme_failover_req() with the status that triggered the
> failover, the failing path and the command.  Patch 3 adds an
> nvme_ana_state event, emitted whenever the ANA state of a namespace
> path changes.
> 

I think adding trace events for state changes listed above look good.
However when you are at it, can we also have a trace event added for
the case when either there's no _usable_ path left and hence we requeue
the bio or we force fail bio when no paths are available in
nvme_ns_head_submit_bio()? Of course, no worries if you don't have the
bandwidth to take this on. However, if this sounds reasonable to everyone,
I can send a separate patch for this.

Thanks,
--Nilay

