Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14666606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 09:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tfW//Cp5;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PfThKvQj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0UYhUhcWwD/Yj7TiJP2QR0/ovv1Wv7dAYZkZHhmd+y0=; b=tfW//Cp5Q1diwb
	8RhY6j9ToF+nwzv41CC47gizBxuie1EGIwXzVcg6VVYgCGC7o+emgyTFLR2JmHjV9THMWhkiGJkD/
	Uk8rFRszMerFzCxvep4IqOgy7NijdY0qjeMIg5fjeqJLrKpyQLRLjlqcY70JRLfeSZuJwCK3EGDxZ
	ulcOdh5Kf0mAZiz7LT3+I7XMUICKXwbK3vcgqTgeHrYJCgQDalC5F2vIptrvMjNug/ovNiNMdgpLs
	GOkbxY3griai/9SvXQ79Y8XO+Jg0TWJODhzAS2oguyi0d2fvhoxSzTLS8D60X5J374MriRuJOmxNc
	eThFjhyWEFoRebmMYgPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7R2-00000001sjW-2i2z;
	Mon, 28 Dec 2026 09:54:32 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7R0-00000001sj7-1kZI
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 09:54:32 +0000
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS80CRD311357;
	Mon, 28 Dec 2026 09:54:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=0UYhUh
	cWwD/Yj7TiJP2QR0/ovv1Wv7dAYZkZHhmd+y0=; b=PfThKvQjKN7fq/78AP8uqN
	O4akZmtS6PRNQa8dZPoztl+K7JJorlV4OZtj5PtFCbvpBZkgVfHXT0OLYMgAZ7Ql
	mN++WzShQ7mRycJQlufbsQjjK7IepKbKKaQWWMTy5aj1jIuapFa7ZImii2ECuglh
	wQBxha5P1h1/2FgwiJRIlstVwLFF0FNlQJVl6Zq7me1OCv58HGOEw4SE/bIKcbbE
	cDKqISj9GpBpPBMc4F3fEsFsP7vYW+5JH1ajLOEAdh/RP2IjbatUTk9zrYfFySdu
	EGg0L8Rzeyxjcl5XPHDASJw2pskLJxZahWowT8+ID/woyWrwLqYi4aoDfwiMl0bg
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt5a465s7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 09:54:22 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7nbVV400257;
	Mon, 28 Dec 2026 09:54:22 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtr9w44bj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 09:54:21 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BS9sLM840567358
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 09:54:21 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 33ECB58056;
	Mon, 28 Dec 2026 09:54:21 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CB52A58067;
	Mon, 28 Dec 2026 09:54:18 +0000 (GMT)
Received: from [9.61.76.200] (unknown [9.61.76.200])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 28 Dec 2026 09:54:18 +0000 (GMT)
Message-ID: <af426673-90bd-4dc2-b12c-b872432d371c@linux.ibm.com>
Date: Mon, 28 Dec 2026 15:24:17 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] nvmet: protect readers of the discovery NQN
To: Jiayi Zhang <zhangjiayi1014@gmail.com>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
        Soumyadip Saha <soumyadipsaha1990@gmail.com>,
        Rahul Priolkar <rahul.priolkar@asu.edu>,
        linux-nvme@lists.infradead.org
References: <20261226082542.2088952-1-zhangjiayi1014@gmail.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261226082542.2088952-1-zhangjiayi1014@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNiBTYWx0ZWRfX1Aho1gbtB/mr
 c1qBSvdkWb6RPXuA3GwJpe6TSsldke1XvT8SnAE/Yyi3Brn4JacAJpVEFffjHypqYOTMFmhsgWb
 nE42W1jdYI7+4S0VBdEFdHByQQbLQWo2xbH6+XZfnxwg4RfmkeuoEXbHKoWr/wbgz2RPU6/3dEi
 8XDDUztrj5cYxoYdioxsYzp0yt5JwCVKa5HqyFVKvpu2hyTiK0PIQ5QXLtjtW/LOi04hRnxxklX
 HTFPVnTwSpz6xlXHLnOVvc06I9JM6XPNlbF0OvA6xxuTLw30ba9xX4neL2o8T/IGUm1mXZZGQoA
 VkOnSP0eIolAgcsBV7x0zxtSmoirqUtlZvq7v4oYGtOpaTWDaWjX4KABmUurvM84aBJ0JnMMWYh
 uRBjn2xCZOOaUPzNweWST4OqDluFTKF3RYKyl0kzCIIeb7hq+Xy1NFMWmq+JGIwE4mt96W1C048
 igj0cdNWw51kCTPODgw==
X-Proofpoint-GUID: _6IEriJIqVu6tG1xshJ6zjSdAFzZKgEp
X-Authority-Analysis: v=2.4 cv=epNKXYpX c=1 sm=1 tr=0 ts=6b3231cf cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=1XWaLZrsAAAA:8 a=pGLkceISAAAA:8 a=VnNF1IyMAAAA:8 a=0cDj7sK6EOgJ4TqV0IQA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: joc2zhyLPTApwo3LWrDwhr6wN5VFUE3o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNiBTYWx0ZWRfX0vlql4QwXRrL
 eg8C30UT+zcMm0U7PWBbG0/+pZ/uP5/DqaID6ofQTi8Px943Ot2xtRO3agaFOHtXFJp5pzZvpye
 YNqfxrv8JHgaRx1FFC34LoTUTQo7/u4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 clxscore=1011 adultscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280036
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_015430_466584_793CCE3B 
X-CRM114-Status: GOOD (  21.77  )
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/26/26 1:55 PM, Jiayi Zhang wrote:
> nvmet_root_discovery_nqn_store() replaces the subsysnqn string of the
> discovery subsystem under nvmet_config_sem and frees the old one. Other
> subsystems never change theirs, but several readers also run for the
> discovery subsystem and do not take the semaphore. KASAN reports a
> use-after-free when a host connects to the discovery controller during
> such a write:
> 
>    BUG: KASAN: slab-use-after-free in string
>     vsnprintf
>     vprintk_store
>     _printk
>     nvmet_alloc_ctrl
> 
> The show function of discovery_nqn, the discovery Identify command and the
> check for the discovery NQN in nvmet_subsys_make() have the same problem.
> Identify copies the string to the host.
> 
> Take nvmet_config_sem for reading in the show function and in
> nvmet_subsys_make(). Identify must not wait for it, because that can
> deadlock: unlinking the last subsystem of an nvme-loop port flushes
> nvme_delete_wq with the semaphore held for writing. That workqueue may be
> deleting a discovery controller, for example after its keep-alive timer
> expired, and the deletion waits for the pending commands of that
> controller. Replace the string under subsys->lock as well, as the store
> functions of the model and the firmware revision do, and take that lock
> in Identify.
> 
> The message in nvmet_alloc_ctrl() is printed after the semaphore was
> released. Do not take it again for the message, because that is one more
> wait of the same kind. Copy the NQN earlier, where the semaphore is still
> held.
> 
> The PCI endpoint driver prints the NQN as well, and its subsysnqn
> attribute can be set to the discovery NQN. It is a separate module and
> nvmet_config_sem is not exported, so take subsys->lock there.
> 
> Fixes: 4db3d750ac7e ("nvmet: Don't overflow subsysnqn")
> Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
> Reported-by: Rahul Priolkar<rahul.priolkar@asu.edu>
> Link:https://lore.kernel.org/all/6b1199f2.775eecd7.38754.d3de@mx.google.com/
> Tested-by: Soumyadip Saha<soumyadipsaha1990@gmail.com> # except pci-epf.c
> Co-developed-by: Soumyadip Saha<soumyadipsaha1990@gmail.com>
> Signed-off-by: Soumyadip Saha<soumyadipsaha1990@gmail.com>
> Co-developed-by: Kaixuan Li<kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li<kaixuan.li@ntu.edu.sg>
> Signed-off-by: Jiayi Zhang<zhangjiayi1014@gmail.com>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>


