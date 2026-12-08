Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C65606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 08:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lT2WY4+q;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XSMZws/j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C6kxwrtU00w04jVh54d81fngNeAFR2gMprekZj82al8=; b=lT2WY4+qs5TYyT
	nmFnmMOWCFhY8Lh6IQwFtbMaka67E3Wi2BnBrD1uQWGk6KIjy3cEYtqVnUqskkJLC4c0StZdfy8Xh
	xFpAOB+nhZ/h2QPD1Ac1PXXTg+ca0EFFVTEsl2KTCT6UwUfBSND3adeMfcloecGh5laZuPgSFl2rL
	Cu3um6Jw04AFfgoGHCf4aW5oRjfu52GDQbeCgJUURcF+/rQsljm9iFQem/YUeSnXxwcXcxk/SArpz
	b5rgOir4nKTah+OyGVrpv/suxACDX8e4S3Ef7MwHPk4ZkDyH8XrC7YUCSyNM4b9O59mp6LM1A+FN7
	/S62ygMqGI4gpMcWLzNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqvw-00000008Yfj-2W9B;
	Tue, 08 Dec 2026 08:52:24 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqvt-00000008YfH-05UH
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 08:52:23 +0000
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B80Ksfw3603142;
	Tue, 8 Dec 2026 08:47:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=C6kxwr
	tU00w04jVh54d81fngNeAFR2gMprekZj82al8=; b=XSMZws/jSrVKWKBZIaQA+y
	Mn1qAcPmRjyXEsw6mIwVJyOGmscueMSZIpJk7xCG6qaXFl2+4VDLPjb2+v31WAUq
	1JJhW5xU0/FSSmMOBsObz+sdf9G2XR5ZUppSNcIwoN6gLomdp960Nm84UGshZZVe
	Vic4NhVRJJbJsd7gLm5g65B45NZU6oxnrMV+XQ4FD7r4agOb2G/mk2gvGweVZotS
	LmsSNEBrvYPdKXsEmHEjI/v37nCGPOTe6whpDMYwcJAifr/X4AEdNdgxkwAj5Xkj
	YlUUAfN+Y8snfGdJRO7/e64hzwUECm+AeQ5jIJMN/sm0rFJPazFG4j5VJUJ5zUng
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78u9jjh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 08:47:03 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88XgGn3029581;
	Tue, 8 Dec 2026 08:47:02 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxscs0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 08:47:02 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B88l1jd19726964
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 08:47:02 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B2E115804E;
	Tue,  8 Dec 2026 08:47:01 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E2BFF5803F;
	Tue,  8 Dec 2026 08:46:58 +0000 (GMT)
Received: from [9.61.22.61] (unknown [9.61.22.61])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 08:46:58 +0000 (GMT)
Message-ID: <63eb09e1-5d54-4799-b400-b424f960518d@linux.ibm.com>
Date: Tue, 8 Dec 2026 14:16:57 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/10] nvmet-passthru: Free request and run effects before
 completing
To: Lee Jones <lee@kernel.org>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
        Logan Gunthorpe <logang@deltatee.com>, Keith Busch <kbusch@kernel.org>,
        linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261207145416.3697979-1-lee@kernel.org>
 <20261207145416.3697979-8-lee@kernel.org>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261207145416.3697979-8-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX/ZOFgFKFXyK/
 MxVizp/GggVqyKnJkQxC+YsMTvxtFgIp5xraaTAIx26ONObgkZLFycDE9EZgnBEjUCc6Zhoq4CG
 +gNmS/m6WKJB54UH/MeLM6uVs51ywZCgVMkag5YMs/cSTpS/F4g+BM89fjW3RchU5fljyyZKErC
 hTgYa7h93fjL7QhmSQDCm1kFkIjo5XBA5sFbSVPSMXafdHz07bhp4flySNkXlDxNhnbM7QIog3b
 9N8spWZKhlWtGQOadU/PLSKcKxWz0x5gM6Wv5kCjqZxgTKi+1BjnRvirIzuwRoCgp7Oif+ph4dh
 57AeySJdwEeAlIdkPTzZ6GqiL2kox4dgd566WVQ8nMTrwHY5V6+hDOspfVMTfM6xbH02O0SYcp+
 BOhVNLmpLpQurhKsyBs1Z8LylaoGOVzXJ5nriEflCADaPBUuljglMvwyLDLT/cao+f1vbSA7sPD
 zSFoW4zxEOoS7IMoBDA==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b17c407 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=tKYvRqGwUUr5DXaLHCkA:9 a=QEXdDO2ut3YA:10
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: LxX0Hs9czvWhUSUnD06q_9o7_CvXDMtL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX0tmrvmIGpX4q
 JEfuLPRM+wnXMclY5AziSlZz3Pg8w3z3opMVs7MfanOiX+0MzVXC2KoRJwAVw5NcF1c0WgilguA
 o5hu0JXrqAL87LB8iEOmLDaP3BilLLA=
X-Proofpoint-ORIG-GUID: LxX0Hs9czvWhUSUnD06q_9o7_CvXDMtL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1011
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080029
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_005221_183833_EC1E8F49 
X-CRM114-Status: GOOD (  10.52  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 8:23 PM, Lee Jones wrote:
> nvmet_passthru_execute_cmd_work() calls nvmet_req_complete() before
> blk_mq_free_request() and nvme_passthru_end(), and
> nvmet_passthru_req_done() calls nvmet_req_complete() before
> blk_mq_free_request().  Once nvmet_req_complete() runs, the transport
> can immediately free or reuse req (and req->cmd) and drop passthru->ref,
> causing use-after-free in nvme_passthru_end() and blk_mq_free_request().
> 
> Free rq and run nvme_passthru_end() before calling nvmet_req_complete().
> 
> Fixes: c1fef73f793b ("nvmet: add passthru code to process commands")
> Closes:https://sashiko.dev/#/bug/linux-edfb937b-2137-43a5-8064-6ec6c3085e5a
> Cc:stable@vger.kernel.org
> Signed-off-by: Lee Jones<lee@kernel.org>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>

