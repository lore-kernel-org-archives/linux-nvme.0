Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 067E7606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 14:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I07MuXRX;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XoZpd1y1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v/wVenB+ma9cIHjNouSKOyUSvq5abL4Btc4wGNSZWhw=; b=I07MuXRXgtYibz
	MewF7bHqk2opflVpPn4R0EiwCRiVO+l9dFuxiRKtgUtOS1reFLvy63YNx1sfGEV/Rn1On38lTUr8y
	tMUJ3NK8LnYS6vxW9BpDUCSU96X5B3rQxiIp7wWUCYCikPA0PnVaEJUIobYuaj9WBrlZdtqz00qFu
	bhgalzRYxgRjkZ5qgz78Ya7ai2v0IMFmIrFfbqPchEddWVc5Vd8nAfTh1Bw5bsNwM7xSfKHNZQltV
	OjnAooMOkocLjbRc5IesM+0PbYqSmU7TUuAFaUrm3WnGXzKfpWgpXMyR3rg+wNUa0dA+bWNTWknt4
	zvgD/z96LOTjx/VqjoqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcNrA-000000039hS-3av4;
	Sat, 12 Dec 2026 14:13:48 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcNr7-000000039h7-3nk2
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 14:13:47 +0000
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC4j0613328030;
	Sat, 12 Dec 2026 14:13:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=v/wVen
	B+ma9cIHjNouSKOyUSvq5abL4Btc4wGNSZWhw=; b=XoZpd1y1KkmXvtI3hJy8dG
	WM+EYD8orH2Iz6JVZJmOxwvH8y7/7lcCNRwa9WliawSOXlrubajlDjuvDxmvytDs
	zMK1ES+OdTs/93OQ7hS1hN+rgp6BpLZNxIaI3EYo1xUe3bTLGGOMrqaWT6m8Icn8
	OYUJ7V6oD7/JMESL2QN1Jn2ZUywUNtJJyB4idnih1jHS8txSgttYxMhb/eJvtCSv
	V8Bcf/9pANH/T+vKu+m+WmYvH0bG1rj+X+vHVyo381t2wCVIzo+EKxmFQxVFjMcL
	4lvNbmdP154SGHNa/ymytyJNH4P4eYnGBI1y/wWNtM1hfW9YwgTCwtSwL2hOHd6A
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygm1kjq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 14:13:26 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCAOlg6426997;
	Sat, 12 Dec 2026 14:13:25 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jgym91q41-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 12 Dec 2026 14:13:25 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com [10.241.53.105])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BCEDOl157213390
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 12 Dec 2026 14:13:24 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 859CF5805D;
	Sat, 12 Dec 2026 14:13:24 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B8EED58043;
	Sat, 12 Dec 2026 14:13:20 +0000 (GMT)
Received: from [9.61.177.59] (unknown [9.61.177.59])
	by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sat, 12 Dec 2026 14:13:20 +0000 (GMT)
Message-ID: <df2e27a9-b720-4461-a9a1-13e32ee8bc9e@linux.ibm.com>
Date: Sat, 12 Dec 2026 19:43:19 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nvme: log ignored AWUPF once per controller
To: Chung-Wei Lan <zwwe1f@gmail.com>, linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        John Garry <john.garry@linux.dev>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Daniel Gomez <da.gomez@kernel.org>, linux-kernel@vger.kernel.org
References: <20261212121003.325290-1-zwwe1f@gmail.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261212121003.325290-1-zwwe1f@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b1d5686 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=pGLkceISAAAA:8
 a=VnNF1IyMAAAA:8 a=8Ldq0EhYzkhZFH4VQ18A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: ZFCuvEgW191zXg0WAnZkpEhY4ebwCl_4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA1NSBTYWx0ZWRfX97f0dCsncsBM
 tZcDm9MWS+A7vMLtrOpzIJHckHhjCJ4d2LsPhX9xqUdtR3uB/EezyAdZ2jSMXro+3wigr8m5Ugg
 d9NnSqCuwf7MM42aPJ/TcD2yVa7tES4=
X-Proofpoint-GUID: yLChOjn14AxQ6PF4imJr-QzrotZtua8r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA1NSBTYWx0ZWRfXwqswAx2iFN8m
 vo9dp7xHqJ0PF72CWWaACpUus3WJhRLmgNRtF4f5IO96j4+QFJareHxOuIN6iRWCAToU03MjaPC
 q6tyVjtl1iy633JLekjhILAz81KUYx0MnGl5vyAHWBXQLBwHolotz3+/REstZGLYvyVq6pE8RA9
 JX/G5BZZZY/hOCaEwNcqjJXs8jBVHnR5liILnx4xc1008MD6P/YAR7tEMl72Zemx6T1xdBn1GUj
 TUdOB9AOycPzUh9RTP8yM8S+EyAS6cTwDBi3Qyr1lo07rkr3UmRDu72P+dmjk/NgqBx3hr85/g+
 XIoYSu05CWDjujlRtG7RSGI8yXUa4pJXcHGdkAS4iRwfcBR92Lp8tNb0KPvwViuk879gf4YIC8N
 PDEk8eAJ4oesal1fSVY1jF59Vb3njfTOLupXnpTmXPksyiASauZcooO5K7FQdLkj0fNG/xCUaP8
 ai6upatDT685YVGXiWg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120055
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_061346_100083_DD4AC4B7 
X-CRM114-Status: GOOD (  17.57  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 5:40 PM, Chung-Wei Lan wrote:
> Commit ac30cd304347 ("nvme: stop using AWUPF") stopped using the
> controller AWUPF, and said it would "log an info message per NS" to
> help users. The message uses dev_info_once(), so it is printed once
> per boot, for whichever controller is probed first.
> 
> On a host with several AWUPF-only controllers, only one of them shows
> up in the log. Under QEMU, with two such controllers, the message
> named nvme1. nvme0 had the same 4 KiB atomic write limit and left no
> trace.
> 
> Print the message once per controller instead. A new bit in
> ctrl->flags records that it was printed, so more namespaces, rescans
> and controller resets do not repeat it. Once per namespace would
> repeat for every namespace on every rescan, and AWUPF is a controller
> field.
> 
> Tested under QEMU 10.2.1 and virtme-ng on arm64, with three
> controllers: two report only AWUPF (one of them has two namespaces),
> one reports NAWUPF.
> 
>    Before: one message, for nvme1.
>    After:  one message each for nvme0 and nvme1, none for nvme2.
>            A reset and a rescan of nvme0 print nothing new.
> 
> Not tested on real drives.
> 
> Claude Code (Claude Opus 5.5, an AI coding assistant) found the
> mismatch between the commit message and the code, and wrote this
> change, this changelog and the QEMU test. I reviewed the change, ran
> the test and checked the results.
> 
> Fixes: ac30cd304347 ("nvme: stop using AWUPF")
> Signed-off-by: Chung-Wei Lan<zwwe1f@gmail.com>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>

