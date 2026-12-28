Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696F3606A691
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 13:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IXx7v/B4;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oUcwadqC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/WJDKDIPAmRP4HFT7tfjHKui4CG4uYSQok8eVYadxCg=; b=IXx7v/B4he29lE
	RMyxTZwfllIxdz+POLWRT/U1IjRvd3xpSCum68F5XEWFtrFILNoqVcPXrBhG6zh+Tsdd0A9k2/e0A
	+y3NRP6krArp+wPAjTw2EGqPK8XOMk1h1o9zRFwc9yRUVw+v9MZmsNJNq4IY38IPeMmPkAJUY+h+x
	sNjxsGy4jXXaY8uMoA8tehtowUjev4t5Ggy3pZWrDxVbJSfXCRH3bad99fb9v1eHKty2qqH8DEnqF
	pGHJYQNuJakD8m57PsRhir51JM7mu9BfOxLIi7JgE9lr9e6IqagXJtW0OxB9yFrqTpK1CujI4GrYb
	RcsRKhKIld78NSmYoxHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiARI-00000002Hqd-0zxE;
	Mon, 28 Dec 2026 13:07:00 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiARE-00000002Hpx-2Dif
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 13:06:58 +0000
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSC0NhX3399456;
	Mon, 28 Dec 2026 13:06:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=/WJDKD
	IPAmRP4HFT7tfjHKui4CG4uYSQok8eVYadxCg=; b=oUcwadqCOe7sU2gV2Z37dS
	+6liuoerL7IuWyBS31u3J2CzP3I+in8MyNBXukm9yTG78/PH+42BL2Sl9fVfj2c8
	i3SC/eH4p3sDKnRHJIN7NfO7e1CPzA9jmJnp5divmCayiSS6ik2gKwhrsmm8q1U1
	YuvjlLUCclDEB0FOWVn0OhsbNaciroygXKIhf7dkZr3RfjdBbX+hN7FXqdMHOFQN
	abwnLYyjcF4G62weuH2FeTVv9pssoXil8mRNzB+G6JlMxQ/VXXHCGNfqmj1q6Slp
	YWkhXjWJZ2pt2KoqGuhuGrAJNkL5g+MYB9AUnAzn3aQcdcF1UZaNuiRRRz8g62IA
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt58qxnp1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 13:06:44 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBw7BK2490883;
	Mon, 28 Dec 2026 13:06:43 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtsdgmedd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 13:06:43 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BSD6gHP67043698
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 13:06:43 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8D07658052;
	Mon, 28 Dec 2026 13:06:42 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F0D5258065;
	Mon, 28 Dec 2026 13:06:39 +0000 (GMT)
Received: from [9.61.76.200] (unknown [9.61.76.200])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 28 Dec 2026 13:06:39 +0000 (GMT)
Message-ID: <943cf508-b854-4230-9e5a-253b3dba6174@linux.ibm.com>
Date: Mon, 28 Dec 2026 18:36:33 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nvmet: fix hang when an AER runs during admin queue
 teardown
To: Soumyadip Saha <soumyadipsaha1990@gmail.com>,
        sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org, hch@lst.de, sagi@grimberg.me,
        kch@nvidia.com, kbusch@kernel.org, zhangjiayi1014@gmail.com
References: <20261226055119.18189-1-soumyadipsaha1990@gmail.com>
 <sashiko-outbox-288693@kernel.org>
 <CAF+NdqHd15SswW130LUnnVTTjexj5JVcyi_WqAF2jsZ-HFub2w@mail.gmail.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <CAF+NdqHd15SswW130LUnnVTTjexj5JVcyi_WqAF2jsZ-HFub2w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1MCBTYWx0ZWRfX6h7UiiN33lMj
 ijH4OERGOdPkBLunr4q2igmBPfq2XlH+IcsBDcfmhrNtZalmmISvZGXcNGpyZzXI8SVmTU3LjHr
 rUkadqcnCLSGwuRExyC843/fZO2nEg+KziHvRKo9gZVj+3xEICSU6fMwHr+ac+lJXDHskgIaVE8
 xcGQNn/ZUI2V+RlSxFz6AttRNgtaiVnW5AcemL5r8yNjaBqA/88DLy6pmjlEyMZM//RZUy8nhM4
 EdNJ1nAyvwS6MvNwlsQmYr+Ailco+J1p9Q2x2zWWATcYNtirFr0h6DYlqQFGC/bp9A+Cio22N7H
 D0AeCnZkifXaZLPoCqCGZCXebmkiJEXv+nlG1aB8sahQGvBym9FTwRGRU4GKBqWnXAJL23+sSZ0
 hDet2TIkENVhG6WjOOL1geJp/807RkdBOzbP3Kq0wC9Jn7ECFn3w0Dbzg0+nyG/Clr7qU49wID6
 4BBz6mJsOUHzp6u264g==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b325ee4 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=M_E9z-bmY83IjsA5SPoA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 8AlwG0ctayZDqaubdmhUw_nOvU6ifLXE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1MCBTYWx0ZWRfX8Ug9SCzPG33Z
 kxLtWGYuvqgPMjVpP7AfMxv/Ru/shPqsFTrVDFu/eZ0+q5OeOUnIU7CjH/t+8Q2+5yfADoiNDzF
 MYhwmchz62GCShEq0oGSuob+JbVllRk=
X-Proofpoint-ORIG-GUID: qgSTQzCDZHLrkUif7WoVtCPK0a5O895G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 spamscore=0 impostorscore=0 bulkscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_050656_613973_35A4824F 
X-CRM114-Status: GOOD (  16.71  )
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/26/26 1:12 PM, Soumyadip Saha wrote:
>> Can percpu_ref_is_dying() race on sq->ref.percpu_count_ptr here?
> 
> Yes, it is an unmarked read that can run at the same time as the kill.
> I think it is harmless, because both results are handled:
> 
> - If the AER sees the reference as live, it is added under ctrl->lock.
>    nvmet_sq_kill() calls nvmet_async_events_failall() after the kill, and
>    that takes ctrl->lock as well, so the AER is completed there.
> 
> - If the AER sees the reference as dying, it is completed directly.
> 
> Once nvmet_async_events_failall() has run, a later AER always sees the
> dying reference, because both sides take ctrl->lock. The DEAD bit is not
> cleared while the request holds its reference.
> 
> KCSAN could still report it. If you prefer, I can send a v2 that uses a
> flag in struct nvmet_sq, set and checked under ctrl->lock, instead of
> percpu_ref_is_dying().
> 
Yes, your changes fix the original race. However, I don't think we need
to couple AER processing with the percpu reference state.

I'd suggest adding a flag to struct nvmet_ctrl rather than struct nvmet_sq.
AERs are submitted only through the admin queue, so adding the flag to
struct nvmet_sq would unnecessarily introduce AER-specific state into every
I/O queue. Moreover, all other AER-related state is already maintained in
struct nvmet_ctrl.

Thanks,
--Nilay

