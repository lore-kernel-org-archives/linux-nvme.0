Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F80C606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 07:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IjOiznmc;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=vCmY68lo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9DfJS0ZCiJ6pyDUnVxR4rSfoIlS30EHVcCFSfcoz/p8=; b=IjOiznmcmH3yuU
	r05qibs+ejqpbXqQUF99VDEqIvZ8oqYgSvLzMXPPHz+IOPvnl+sLixsSAnojfG1q+Gmb8Iz38KDR5
	eIJpDxe6xjUAvPHdR+kElPZJVhVnf2j3cCdw4dgwMC+bo3PUIPN2qqb46YONvw68I1p/So6UDTuho
	XahrsOrPDZHr8dxcOfCg1qRO88FKcDBDPPHO0tmeZbX26N8Kmm96kElbnOcaS3RPc4VYpXcX51SgB
	s8wrFDy1KAPVwViYLYbNskzSL1uWU7EPu7r7wZ3Y4Ume/Ap2aavKPqL4NVxbvaEf5cIzOxO/O4kYv
	KVwHeucG1eh6NINoAe/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4nj-00000001kCe-3K1X;
	Mon, 28 Dec 2026 07:05:47 +0000
Received: from out30-124.freemail.mail.aliyun.com ([115.124.30.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4nX-00000001k3O-3bAJ
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 07:05:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798441532; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=9DfJS0ZCiJ6pyDUnVxR4rSfoIlS30EHVcCFSfcoz/p8=;
	b=vCmY68loYYmxgs2hzvdMNOVLRObm9I5WuZhTA5zm7jNcBduGK6LbOXJehAUdsxX/3JoCH/U+ZVGZnsHa3krBcEhv00K8P8dfVPreOS0fkr2eHjek36C01toaV9T1WdFgVmdddaoR+ww1cns5sKSJbfdgLkkBHzeDv1+51j93x7c=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XIqJp.h_1798441530;
Received: from 30.178.69.107(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XIqJp.h_1798441530 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 15:05:30 +0800
Message-ID: <4a83f3ff-7a0d-4eac-b979-3279bfa59a53@linux.alibaba.com>
Date: Mon, 28 Dec 2026 15:05:29 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] nvme: include CQE Dword 1 in the NVME_AEN uevent
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261228055114.3422885-1-kanie@linux.alibaba.com>
 <20261228055114.3422885-3-kanie@linux.alibaba.com>
 <sashiko-outbox-290032@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-290032@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_230539_070156_15E282E9 
X-CRM114-Status: GOOD (  18.55  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/28 14:01, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] nvme: variable-width %#08x format for 32-bit NVME_AEN_DW1 in
>   nvme_aen_uevent()
Fixed in v2.
> - [Medium] nvme: unsynchronized aen_result and aen_dw1 accesses allow
>   torn AEN uevents
Put aen_result and and_dw1 into ctrl->lock, changed in v2.
> - [Low] nvme: unchecked kasprintf() failure drops NVME_AEN_DW1 in
>   nvme_aen_uevent()
Fixed in v2.

Best Regards,
Guixin Liu
> --
>
> commit 17b10d9c48dbad063addce1ce47098111fb8fd07
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvme: include CQE Dword 1 in the NVME_AEN uevent
>
> This commit adds an NVME_AEN_DW1 environment variable to the NVME_AEN
> uevent to pass CQE Dword 1 for sanitize and vendor specific asynchronous
> events.
>
>> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
>> index cb27737733981..854d61e020e36 100644
>> --- a/drivers/nvme/host/core.c
>> +++ b/drivers/nvme/host/core.c
>> @@ -4894,17 +4894,21 @@ static void nvme_change_uevent(struct nvme_ctrl *ctrl, char *envdata)
>>  
>>  static void nvme_aen_uevent(struct nvme_ctrl *ctrl)
>>  {
>> -	char *envp[2] = { NULL, NULL };
>> +	char *envp[3] = { NULL, NULL, NULL };
>>  	u32 aen_result = ctrl->aen_result;
>> +	u32 aen_dw1 = ctrl->aen_dw1;
>>  
>>  	ctrl->aen_result = 0;
>> +	ctrl->aen_dw1 = 0;
> [Severity: Medium]
> Can concurrent updates from nvme_complete_async_event() produce torn
> NVME_AEN and NVME_AEN_DW1 pairs here?
>
> ctrl->aen_result and ctrl->aen_dw1 are written with two separate unlocked
> stores in nvme_complete_async_event() and read and cleared separately here.
> During a PCIe reset, nvme_dev_disable() reaps admin CQEs (which can queue
> ctrl->async_event_work), and neither nvme_dev_disable() nor
> nvme_reset_work() flushes async_event_work before marking the controller
> NVME_CTRL_LIVE and calling nvme_start_ctrl() -> nvme_enable_aen().  The
> earlier work item can submit an AER after the LIVE transition while
> nvme_enable_aen() queues async_event_work again, letting that AER complete
> concurrently with nvme_aen_uevent():
>
> CPU0 (kworker)                    CPU1 (<hardirq>)
> nvme_aen_uevent()                 nvme_complete_async_event()
>                                     ctrl->aen_result = result;
>   aen_result = ctrl->aen_result;
>   aen_dw1 = ctrl->aen_dw1;        <-- reads stale 0
>   ctrl->aen_result = 0;
>   ctrl->aen_dw1 = 0;
>                                     ctrl->aen_dw1 = dw1;
>
> Userspace then gets a sanitize completion uevent with NVME_AEN_DW1=0
> instead of the target NSID, leaving a stale dw1 behind.  If a second AEN
> arrives between reading aen_result and clearing both fields, this can also
> pair one event's DW0 with another's DW1 and drop the second event.
>
> Protecting both fields under ctrl->lock with spin_lock_irqsave(), or
> packing them into a single atomic64_t consumed with atomic64_xchg(), would
> prevent tearing and lost updates.
>
>>  	if (!aen_result)
>>  		return;
>>  
>>  	envp[0] = kasprintf(GFP_KERNEL, "NVME_AEN=%#08x", aen_result);
>>  	if (!envp[0])
>>  		return;
>> +	envp[1] = kasprintf(GFP_KERNEL, "NVME_AEN_DW1=%#08x", aen_dw1);
> [Severity: Medium]
> Should NVME_AEN_DW1 use %#010x (or 0x%08x) instead of %#08x?
>
> In lib/vsprintf.c:number(), the # flag counts the 0x prefix against the
> 8-character field width, leaving only 6 hex digits of zero padding.
> Unlike CQE Dword 0 (where bits 31:24 are reserved 0), CQE Dword 1 carries
> a full 32-bit value such as a namespace ID (including NVME_NSID_ALL,
> 0xffffffff), so %#08x emits variable-width 6-, 7-, or 8-hex-digit strings
> across the 32-bit range and breaks fixed-width matching in udev rules.
>
>>  	kobject_uevent_env(&ctrl->device->kobj, KOBJ_CHANGE, envp);
> [Severity: Low]
> Can a failed kasprintf() for envp[1] silently drop NVME_AEN_DW1 from the
> uevent?
>
> Unlike envp[0], envp[1] is not checked for NULL before calling
> kobject_uevent_env(), which stops scanning envp_ext at the first NULL
> entry.  Because ctrl->aen_result and ctrl->aen_dw1 are already cleared, a
> failed allocation broadcasts NVME_AEN without NVME_AEN_DW1 and loses the
> sanitize target NSID.  Checking envp[1] (and freeing envp[0] on failure),
> or formatting both short strings into stack buffers with snprintf(), would
> avoid emitting a partial uevent.
>


