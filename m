Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFECE606A322
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 15:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ibcpspfU;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VSXFa+av
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nE0gglvZbUG1bvZDo9UuH9JLLalflbMZnjUqYQYjg3s=; b=ibcpspfUq2bvYN
	WwFeQHskF1TA5IvVMA5+fCAWiDt70ndzThJRCnUns49vWk8GsXFRC05ZP68oYG5UJSFCAWoRFq1sH
	ZaUIaZYsam4f+PTfd3LBcxvqrLULk8jNmhL0nyU33l+O+QgnFX+UW9Mcv+v0wxfRwek/90ZJ6jS/E
	HLzcj2whTFF9w8bjxuHTgNjfCqw5ByByv793tbp+19aaa318tMBeq1/8ic1Igu0PM5Af7se3zP0SK
	6X6YkuUL6oDZ8YIrrRsbtgQaB+37rRHk9SMjtfCrCM7TLx3Z0H1WmdJvagLutGDk2AaBuD7JznvT7
	/mIJImLNN0TrsdIc0+wQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8hX-0000000F7fD-2tbF;
	Thu, 03 Dec 2026 15:26:27 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8hP-0000000F7eQ-3WXH
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 15:26:22 +0000
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3F4XH72082574;
	Thu, 3 Dec 2026 15:26:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=nE0ggl
	vZbUG1bvZDo9UuH9JLLalflbMZnjUqYQYjg3s=; b=VSXFa+avwBq0bIM7Fkwnke
	/i9Y6uGUzJEhNOefwHIt0nMKmqLWwgVQDn4yzT/iPf58SNFC3gRyxSGszKsF2rfB
	qNi/sI7fGeLBLo3dDQBulPPQnoQtQFeJkaoMVsj4xzfo7EHZZ3mKb01owO+FJYlQ
	NrW3oEqFGiEjvebQJAvDYSKu/yfrnEc3JxjdM9rpS1InGL+VAyr5AKQImHhFFeDD
	nsgQDWxLDPouf8G5tltcIT+crGISyauBE4d20Pm3pYK063h8IGqSxjH8HnTReD4O
	LzlMWbMo4sNI2A84Jh5sKsr/W1bQ8kTJvUZpdnu5VbR6n0AIqH3kjPz+FhN1OtdQ
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmtfmcr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 15:26:06 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3F4SO1720960;
	Thu, 3 Dec 2026 15:26:05 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb7h98sth-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 15:26:05 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3FPCvG26542622
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 15:25:12 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4E9A758051;
	Thu,  3 Dec 2026 15:26:04 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D8D2A5805C;
	Thu,  3 Dec 2026 15:26:01 +0000 (GMT)
Received: from [9.61.163.177] (unknown [9.61.163.177])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 15:26:01 +0000 (GMT)
Message-ID: <ff3830f4-44fd-4e7a-b5d3-3cf9ed65e956@linux.ibm.com>
Date: Thu, 3 Dec 2026 20:56:00 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/5] nvme: mask the status before checking for Host
 Identifier Inconsistent
To: Guixin Liu <kanie@linux.alibaba.com>, Keith Busch <kbusch@kernel.org>,
        Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
        Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261202115856.2235187-1-kanie@linux.alibaba.com>
 <20261202115856.2235187-2-kanie@linux.alibaba.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261202115856.2235187-2-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: 08kJZm7wr1FICjmxwLFZiU1f2A34z0G_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MCBTYWx0ZWRfX+UMILjbDJUWy
 HMOM7e47HIrcPRImfH4oVe5IA9Iz9mljgGUQrZS8Nlrx3Z8+Rb4deHcy0pIum/s2PpSo3HERFRn
 TZ7HFlbKJuwhQWehQ23wI1mc3rQFYsqi6wXiZMk/j+aWvXdyKnMa4p/6frPbSt5Gd6M1F4qUu64
 QEIGa2/AMyOV/du1qGFEK9uhvuPriHYQ6xyonmcr1SSy9I79csnQqdAFdWQ57Yj+qAPElwqDW7W
 jfiIEKXCT5L9avS2LYiXNjZ6JILj5oqFtFWoMrcaIPXxaTRBO4Igp+ye26TwSL5rtjaPdirKHIe
 6HB54xpw3FEOtPPv7N3odtZKOTtEqjn3BxyP4xiPJJPOANT9YB1I8kXN0n5RdJUnbz0Lmu9EPRd
 qEJvYZLwBxAjEtZUNKabwclemPm3OXwdZjyvDdBMSFOLKk76k0Av3kLt1+fqNqWJSG0QtzdQfos
 yAqzqvnbX4B7ldS8uyw==
X-Proofpoint-GUID: m2NzkvZTJQfYgjpkwtJmS1e_5Pdjn0cY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MCBTYWx0ZWRfXxBufg9uU1t8w
 PWNDvDMsF/RPc1La51hyKqnYp9k5WGqgXa3fPBZJELnjEZiCvSA40jAQ6dX2acVXAA9n3md8zF9
 +PzVefF2ayFYrOctIsf5JewbvjpnuUY=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b118a0e cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=SRrdq9N9AAAA:8 a=VnNF1IyMAAAA:8 a=PldXJKzo1nkBdhhEnEoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_072619_883679_421169C6 
X-CRM114-Status: GOOD (  14.34  )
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
> nvme_pr_resv_report() retries with the legacy data structure when the
> controller returns Host Identifier Inconsistent, but compares the raw
> status returned by nvme_execute_rq(). A controller that sets the DNR
> bit on that status never matches, so the fallback never happens and
> the reservation report fails against such controllers.
> 
> Mask the status with NVME_SCT_SC_MASK, like nvme_status_to_pr_err()
> already does.
> 
> Fixes: 5fd96a4e15de8 ("nvme: Add pr_ops read_keys support")
> Cc:stable@vger.kernel.org
> Signed-off-by: Guixin Liu<kanie@linux.alibaba.com>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>

