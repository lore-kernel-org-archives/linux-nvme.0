Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D065B606A321
	for <linux-nvme@archiver.kernel.org>; Fri, 25 Dec 2026 07:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=db80ywJq;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Z5VwHlRf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5RLg3JfboddkSwzar7IapzvrekCMshxbEGYN4aX8wn8=; b=db80ywJqwwY3iL
	vMbqQIJFQuBgFJKRbZTHiljqTOSlkQkT0yc2YAkuE5AL42pLAKPyOLqy6CobcP1Y9pkPonvoGD93y
	WY5ASF41pzGjRY2IgNOM27KzWS8l2Qe67R+M7F76bNwaL2q6PpKwF7vHa7jigJ16/7e9881Ut6GVS
	OOgn+wkha8NW/Pq8p2e16xZHsHOD1uUM3BiWc+ueC1ncxQZ4dkUgArU6l+ESjNlNLKSXiUvJzYjpx
	qbbKeGfHkBDsV5ReLmSVv4AJK8lAPmcCcvr4brfW1lWwj6SQmgvXnHbBU9nJRqQvm+4ODB7LVDDEn
	QGzKhJukodN7R34xm8qA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgzLn-0000000G5NW-1ph0;
	Fri, 25 Dec 2026 07:04:27 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgzLk-0000000G5NB-0AC5
	for linux-nvme@lists.infradead.org;
	Fri, 25 Dec 2026 07:04:25 +0000
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP40noc026573;
	Fri, 25 Dec 2026 07:04:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=5RLg3J
	fboddkSwzar7IapzvrekCMshxbEGYN4aX8wn8=; b=Z5VwHlRfg4VoX1B3L5T6lm
	BtrO+gyntB0gaV+ylt6wh84jftRE3TnG4bT5ipdJ0E9wW7EX/qyal/DRaAFftyyI
	/qwPBSmJJy+UygqUkL21eYj9riZdtyPfFsofvciGfeyBi8lzHxT01tNLouHP9svd
	hbEDSyLt/lUgnHKpUoyAb59PAP9DkljXDtbM7iOn2FsG+S+nf0Oun4nM415gUxqk
	XIU0w/cdlfUGelK88RhHaUiluRm5oGyQKgqpUREyLs0zPVV+2ThLO5jgN/uNaPPj
	JjrXRg3Y4vdOfiem5CR+/Mhxz2QZGAxrMDrhwEB8lSWVBva2g0QUbKFFFD1aujQA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkrrxr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 07:04:09 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP44Mru3688813;
	Fri, 25 Dec 2026 07:04:08 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jr40vr3m5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 07:04:08 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BP748KF63832338
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 25 Dec 2026 07:04:08 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 174AE5805F;
	Fri, 25 Dec 2026 07:04:08 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7D58758043;
	Fri, 25 Dec 2026 07:04:05 +0000 (GMT)
Received: from [9.61.19.177] (unknown [9.61.19.177])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 25 Dec 2026 07:04:05 +0000 (GMT)
Message-ID: <f1b9248d-6ed1-4952-aee6-44eace764ab8@linux.ibm.com>
Date: Fri, 25 Dec 2026 12:34:03 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nvmet: fix use-after-free in configfs string show
 callbacks
To: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Cc: hch@lst.de, sagi@grimberg.me, kch@nvidia.com, kbusch@kernel.org,
        rahul.priolkar@asu.edu, linux-nvme@lists.infradead.org,
        zhangjiayi1014@gmail.com
References: <20261222113709.243813-1-soumyadipsaha1990@gmail.com>
 <6117d3af-15ab-43d4-babf-88641e2e8f79@linux.ibm.com>
 <CAF+NdqF-NnWFbd1XprzpUAAgkHdbKuSXrA+vXXZrL0HafbmgwA@mail.gmail.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <CAF+NdqF-NnWFbd1XprzpUAAgkHdbKuSXrA+vXXZrL0HafbmgwA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: MAe1OPDmS7GyfXgjZoECflTI5LWsT4RM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyNyBTYWx0ZWRfX9WAydqypSccG
 btxXnsMZ8RYhPCxZVwcWJW1z8EW85wf3JiWzvi0jKRXGl4ipZFsFEokXrPLBavk5jZZfAujKvXQ
 TG+4XeMsFuYsOda7PfpwvfbAAWdtkDM=
X-Proofpoint-ORIG-GUID: ZhFEE5az8_PxjNg1ogkgCSg53xcWYadv
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2e1569 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=vY0dbqRThic3PCuCnYgA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyNyBTYWx0ZWRfX48UfuTbz54cJ
 BEBdA3mz3xLSeXoJjyVB+E3Z5AtIpQhQ8+EdN+fN+EfTrniEwJbOYQ2PAQRQv8czUcR8FBPF8cu
 7TyMZVPfVz15D6ryuuLKtbiKSo9dQ0ox08MC/jAN+QUlO5xgIWrZZLDtrtY5QzM2tf0s2dU5t8O
 0hxKrkqLrU6TNyv2FQeImZWQYE0RASUS2RPgeQE3EVllQG/oK2a6hD3OXWrSwvBXhL+XEzLcUay
 nTPxQuqh4kv0onUkD79tNs+q0NoqxeE/NiSFSQMOjErGsbfar71IpSLrfvl3rMaWhGvz3YdNM+D
 4O19PstEYjyTjuxbEygpGoc41tyzzuvnyu52IHJUVru/YMD9RiEgwaYIavAZb7Lu3jxJ7o71euK
 TiZtMsCmlzaN3duNZFUynVx3htZhnmh3u6T1V3tLuI2CS7Y5WY4upw1gCfN5XtcHqTFRwaxhXMk
 O7lQfcqg4ZutGLUvYOQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_230424_205250_9382B633 
X-CRM114-Status: GOOD (  16.10  )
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/25/26 8:59 AM, Soumyadip Saha wrote:
>> there are also lockless accesses to nvmet_disc_subsys->subsysnqn in
>> nvmet_subsys_make() and nvmet_execute_disc_identify(). These accesses are
>> not safe either, so I think they should be addressed as part of this fix,
>> along with nvmet_root_discovery_nqn_show().
> Thanks for the review.
> 
> Agreed, those need fixing too. Jiayi Zhang has posted a series that covers
> both of them, and also the su_mutex problem in
> nvmet_root_discovery_nqn_store() [1]. You were not on Cc there, so you may
> have missed it. It leaves the show callbacks to this patch.
> 
> Would you prefer to keep the split as it is, or should I send a v2 with
> only the model and firmware fixes, so that all the discovery NQN changes
> can go through Jiayi's series?

Yes I think you should split this patch and include only model and firmware fixes.
And then you should merge your discovery NQN change into the Jiayi's series.

Thanks,
--Nilay

