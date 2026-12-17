Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E416C606A329
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 11:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZQ+YdBMF;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EpuOqlYO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cimWSFynxu/5o4gNNqHheNLqSmvMB+3dWFk1s5KVvJE=; b=ZQ+YdBMFkqCVX/
	3oiL0paZ3p/HiY2UNRN66QMYPQUuAPX6OUQFQagF1o3iXY+hpV3rJcH42mOLMCLkUgQC4hzZ7gpJV
	KNrbpY1i5SL0ujX1WQQoQhDJHBkI7jeFIxCX/+LMdtLHwGtjFXSfyfNJK+0fLCoEKNk0MQPw7ubEA
	A9WtebmgcJT5GbxBa9A4OUPKj63kkIURD6BREKUFHToLQewLeMnjKoCfbP4JZqG9jkbJsc6+EcGRJ
	Wcl/ceSgv9DxjY+0zhJNE3HX85lfd+U2S6QnAFBZZAdNc4+s8hbNBGzrvX42Umiu7zgimsQkY/1XL
	3N0W7OAD9M5asrWoezIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9RC-0000000GWbp-1MDt;
	Thu, 17 Dec 2026 11:14:18 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9RA-0000000GWaG-0Zp6
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 11:14:17 +0000
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH80GmG1916116;
	Thu, 17 Dec 2026 11:14:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=cimWSF
	ynxu/5o4gNNqHheNLqSmvMB+3dWFk1s5KVvJE=; b=EpuOqlYOoI+SRfhnTrj0Bf
	NQ4elbImyCdxDwQ9Gb2b6P4YZ0rVWC4no6In+lszotoET32vflpVnf7q5fwoTdFp
	FULaM3oXbImAVGadNQ3A+md6Ove3lnWfnZ5+eMljnxJj0irCEER+JXjKTdSmdacj
	NpMDp/11yMAKAgmhtJIZ2x8RCEPpv2YT0RKF2RrLVOqsC4fpvEbGDSpviTZ9FK3K
	56PTKYYFEMfTC5mSlHjltfOjZsU5unlA0bQ+26ffFuaHKEpWSWLiga8ZFnI7+H7J
	OuQTYJbh9ovqOzkMYcGhuZiommdNOKL18aICEHaSwrOGC+OWyqVKssyBjZCiNw/w
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbt0qq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 11:14:02 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7nWgg1156837;
	Thu, 17 Dec 2026 11:14:01 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk7260vgf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 11:14:01 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BHBE1ta27787994
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 11:14:01 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4108C58060;
	Thu, 17 Dec 2026 11:14:01 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7875A5803F;
	Thu, 17 Dec 2026 11:13:58 +0000 (GMT)
Received: from [9.123.7.57] (unknown [9.123.7.57])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 17 Dec 2026 11:13:58 +0000 (GMT)
Message-ID: <5cc645a7-2033-4860-80aa-e85b2bc50bc9@linux.ibm.com>
Date: Thu, 17 Dec 2026 16:43:57 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/5] nvme: multipath: serialize the ANA state update of
 a namespace path
To: Guixin Liu <kanie@linux.alibaba.com>, Keith Busch <kbusch@kernel.org>,
        Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
        Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261217094709.2815517-1-kanie@linux.alibaba.com>
 <20261217094709.2815517-4-kanie@linux.alibaba.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261217094709.2815517-4-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: VimDEFttif8F_bQQx9GSnIi_Y16rtR0U
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b23c3fa cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=SRrdq9N9AAAA:8 a=A1rG0aPSfbEr6mFhxyoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MyBTYWx0ZWRfX/KlDPC895R2l
 KMoYx13P4zCJE+K/fllhK9UzpEsr+Tu+LIJfc3Y2JQ1SAJRk2y1Eq6jBQN+nLg7IKS1tAO3+0PI
 K1vpOMV5Rw5+XmTZdfEF2f5geWhX2RuPSBnaAIjjb0yjKgFfmzFUXlYq2IY6Zp6HFb8cIpRRiCA
 Mtu2jG9g+mvprESsKn7VYSEO9AS/5QKOhnxtpnh16JYxUNM+X5wtLl6YU2ImC7fjj8WaOHRm5US
 ZrS58HM/HXohTyh+YIHqtni49dwRXVeeuhQabkdLwxK+6ylGcdBrovzIU2R8KPmJO/JOO9/kZRl
 6EKlRjEJOZ699OT0iz6tBBH+PYXhqCu15CCYo5J0xORvLzkHrfx/fYjpBbVETGClwDJMxwveEkq
 OSeD5QQ1/ttTWmiXLGTF5abp1P771QR5U7RtD/a/nQz17HfBGFzSt5RylHr7Ch5qgFAwOloKuTb
 ZW+HyYlXPr1D41+1WCQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MyBTYWx0ZWRfX09hqM03wip2p
 Veq2U237ou4l2oyxbfeXXAnyvjCEUGLPA3rYelWwMUYNzk+Ly6ll6qh1MnliE7Eu2tb3yv6PvfB
 TU2/zTF2Ttgh5ItmzpBZaw0ZO8Hm6dQ=
X-Proofpoint-GUID: KPvhhgohYlXC7zSUb5O24wX59uadYS8d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_031416_300248_6204A8AD 
X-CRM114-Status: GOOD (  38.63  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 3:17 PM, Guixin Liu wrote:
> The ANA state of a namespace path is written from two places: by the
> ANA log update, which runs with ctrl->ana_lock held, and by
> nvme_mpath_add_disk(), which looks the state up under the lock but
> applies it after releasing the lock.  When a namespace is added while
> an ANA log update is in flight, nvme_mpath_add_disk() can overwrite
> the newer state with the one from its earlier lookup.  It also clears
> the pending flag of the path after the state is visible, so that a
> flag set by nvme_failover_req() for I/O that failed on the new state
> is cleared again before the ANA log is read.
> 
> Write the state and clear the pending flag under ctrl->ana_lock in
> nvme_mpath_add_disk() as well.  Only these two are written there:
> nvme_mpath_set_live() can issue I/O to the namespace, and holding the
> lock across that I/O deadlocks scan_work against the ANA log update,
> so the path is activated for the new state after the lock is
> released.
> 
> Fixes: 489dd102a2c7 ("nvme-multipath: fix deadlock between ana_work and scan_work")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
> ---
> Found by code inspection and reported by Sashiko AI review.  The
> window between the lookup and the update in nvme_mpath_add_disk() is
> too short to hit without help, so the reproduction below adds a
> test-only 500 ms sleep right after the lookup.
> 
> Reproduced in a QEMU guest against an nvmet-tcp target with one
> subsystem exported on two TCP ports and connected twice.  A namespace
> was added to the subsystem, rescan was triggered on both controllers,
> and 200 ms later the ANA state of one port was switched to
> inaccessible.  Without this patch the ANA log update set the new path
> to NVME_ANA_INACCESSIBLE while nvme_mpath_add_disk() slept, and
> nvme_mpath_add_disk() then overwrote it with the NVME_ANA_OPTIMIZED
> state of its earlier lookup.  The nvme_ana_state event recorded the
> overwrite as
> 
>    nvme0: disk=nvme0c0n3, nsid=3, grpid=1,
>      NVME_ANA_INACCESSIBLE -> NVME_ANA_OPTIMIZED
> 
> and the path stayed optimized until the next ANA log update.  With
> this patch and the same sleep, placed after the state update, the
> event recorded only
> 
>    nvme0: disk=nvme0c0n3, nsid=3, grpid=1,
>      NVME_ANA_OPTIMIZED -> NVME_ANA_INACCESSIBLE
> 
> Both results were the same in two runs.
> 
> Tested in a QEMU guest against an nvmet-tcp target with one subsystem
> exported on two TCP ports and connected twice.  fio wrote to the
> multipath device while a namespace was added to the subsystem and the
> ANA state of a port was switched, and while a controller was reset and
> deleted.  A namespace added while one port was in the change state
> came up once its path on the other port was live and passed reads and
> writes, and I/O continued on the other path while a controller was
> reset.
> ---
>   drivers/nvme/host/multipath.c | 28 +++++++++++++++++++++++-----
>   1 file changed, 23 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
> index cab93fbb903d6..685363243d002 100644
> --- a/drivers/nvme/host/multipath.c
> +++ b/drivers/nvme/host/multipath.c
> @@ -905,12 +905,23 @@ static int nvme_parse_ana_log(struct nvme_ctrl *ctrl, void *data,
>   	return 0;
>   }
>   
> -static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
> +/*
> + * Must be called with ctrl->ana_lock held, so that the state and the pending
> + * flag are changed together and not interleaved with the ANA log update.
> + */
> +static void nvme_set_ns_ana_state(struct nvme_ana_group_desc *desc,
>   		struct nvme_ns *ns)
> +		__must_hold(&ns->ctrl->ana_lock)

Adding a context annotation to the function is certainly useful. However, I believe
we should also annotate the ANA-related fields in struct nvme_ctrl and struct nvme_ns
with __guarded_by(&ctrl->ana_lock). This would allow the Clang context analyzer to
validate the locking requirements when these fields are accessed or modified.

Additionally, when I compiled this change with Clang, I encountered the following error:

drivers/nvme/host/multipath.c:998:4: error: calling function 'nvme_set_ns_ana_state' requires holding mutex 'ns->ctrl->ana_lock' exclusively [-Werror,-Wthread-safety-precise]
   998 |                         nvme_set_ns_ana_state(desc, ns);
       |                         ^
drivers/nvme/host/multipath.c:998:4: note: found near match 'ctrl->ana_lock'

This error occurs because the context analyzer cannot correlate locks accessed through
different nested pointers. Specifically, nvme_update_ana_state() is annotated with
__must_hold(&ctrl->ana_lock), whereas nvme_set_ns_ana_state() is annotated with
__must_hold(&ns->ctrl->ana_lock).

Although ctrl->ana_lock and ns->ctrl->ana_lock refer to the same lock in this call
path, the analyzer cannot establish that relationship and treats them as distinct
locks. So to fix this you may consider adding an additional struct nvme_ctrl * parameter
to nvme_set_ns_ana_state() and then annotate nvme_set_ns_ana_state() with
__must_hold(&ctrl->ana_lock) instead of __must_hold(&ns->ctrl->ana_lock).

Moreover, as this series is supposed to add various tracing events, I am not
sure whether this change should rather be considered in a separate patch.
Thanks,
--Nilay


