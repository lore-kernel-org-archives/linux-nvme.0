Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF83606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 05:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3HJ8XYu7;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=GGiyQyZE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wNpWbLim65ynZP5m24kMIewBcR/DS6OG1Nr8yjNC16I=; b=3HJ8XYu7SVb4BR
	lR3XqmFf6IQ5xatIdcAPGp8I9z+gqqc36D/AMPx8jT4lmzinhIldGXhVwFPOn9Zg4GJTsn0geWdrW
	X5GVtU14fCqD6mju+p1W22PzaLOt+5WU/tpy+XFJOzz2Ms69sYEFoWg2WqlwDCyoe59B3D2lnZ+Yn
	4a5H2XjZ5XD73vvdYGzZOgNZZEczl12auFEEmG5EgPSXi2rxLqa9YwK0mZzPgSIY2Unoon/yaGS+U
	cDicthyUbWiphuTsEHHaPZJ5qI2nby6UFvh+3aBEXnsLHzM9VMD+H4yjmcL4G3fe/4qDTyk2RHVs5
	DjXH1x4ACz1mi8UPuBsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdi2a-0000000CfkM-40kN;
	Wed, 16 Dec 2026 05:59:04 +0000
Received: from out30-99.freemail.mail.aliyun.com ([115.124.30.99])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdi2Y-0000000Cfjy-0WmC
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 05:59:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797400739; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=wNpWbLim65ynZP5m24kMIewBcR/DS6OG1Nr8yjNC16I=;
	b=GGiyQyZEJ/ag0Cf9dKgr4fKXwA8AMJgJ7I2SNW12T3WTNH12he2+zV5e7/OkiBpCKzTOU2Vjij7jIhXY7kPbo4gF8P/5uhjR99CGthWvcYZsxggCDzh3PZ5SbpR7sujTLh3MXs443qFCdTQeLqCVcts7z5TqL6LSjzrPcdlbUWw=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XHWudw6_1797400733;
Received: from 30.178.68.239(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHWudw6_1797400733 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 13:58:55 +0800
Message-ID: <74870af1-825d-42f1-bcc5-2c9a3645034f@linux.alibaba.com>
Date: Wed, 16 Dec 2026 13:58:52 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/5] nvme: multipath: update the ANA state of a
 namespace path under ana_lock
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261216035925.3972285-1-kanie@linux.alibaba.com>
 <20261216035925.3972285-5-kanie@linux.alibaba.com>
 <sashiko-outbox-272053@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-272053@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_215902_508382_4468BB1C 
X-CRM114-Status: GOOD (  25.88  )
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
X-Spam-Status: No, score=-26.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/16 12:11, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] nvme: unlocked clear_bit(NVME_NS_ANA_PENDING) in
>   nvme_finish_ns_ana_state()
Fixed in v4.
> - [Low] nvme: Fixes tag cites 0d0b660f214d instead of 489dd102a2c7
Changed in v4.
> - [Low] nvme: Cc stable fix ordered after and dependent on tracepoint
>   commit
I will change this patch to unmber 3 in v4.
> --
>
> commit 8b9b6289ba33bde74a55d1a3e61d5855ae90dca2
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
>> nvme: multipath: update the ANA state of a namespace path under ana_lock
>>
>> The ANA state of a namespace path is written from two places: by the
>> ANA log update, which runs with ctrl->ana_lock held, and by
>> nvme_mpath_add_disk(), which looks the state up under the lock but
>> applies it after releasing the lock.  When a namespace is added while
>> an ANA log update is in flight, nvme_mpath_add_disk() can overwrite
>> the newer state with the one from its earlier lookup, and the
>> nvme_ana_state event then reports the state from before that update as
>> the old state.
>>
>> Apply the state under ctrl->ana_lock in nvme_mpath_add_disk() too.
>> Only the state itself is written there: nvme_mpath_set_live() can
>> issue I/O to the namespace, so the path is activated for the new state
>> after the lock is released.
>>
>> Fixes: 0d0b660f214d ("nvme: add ANA support")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
> [Severity: Low]
> In 0d0b660f214d ("nvme: add ANA support"), nvme_mpath_add_disk() still
> updated the ANA state while holding ctrl->ana_lock.  The unlocked update
> was introduced later when nvme_lookup_ana_group_desc() was split out.
> Should this trailer instead be:
>
>   Fixes: 489dd102a2c7 ("nvme-multipath: fix deadlock between ana_work and scan_work")
>
>> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
>> index 29b659177c251..a907036610b3c 100644
>> --- a/drivers/nvme/host/multipath.c
>> +++ b/drivers/nvme/host/multipath.c
>> @@ -905,7 +905,11 @@ static int nvme_parse_ana_log(struct nvme_ctrl *ctrl, void *data,
>>  	return 0;
>>  }
>>  
>> -static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
>> +/*
>> + * Must be called with ctrl->ana_lock held: the old state read here has to be
>> + * the one this update replaces, even when another ANA log update is in flight.
>> + */
>> +static void nvme_set_ns_ana_state(struct nvme_ana_group_desc *desc,
>>  		struct nvme_ns *ns)
>>  {
>>  	enum nvme_ana_state old_state = ns->ana_state;
>> @@ -916,6 +920,10 @@ static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
>>  	ns->ana_state = new_state;
>>  	if (old_state && old_state != new_state)
>>  		trace_nvme_ana_state(ns, grpid, old_state, new_state);
>> +}
> [Severity: Low]
> This patch carries Cc: stable@vger.kernel.org, but this hunk depends on
> the trace_nvme_ana_state() and old_state context added by commit
> "nvme: add a tracepoint for ANA state changes" earlier in the series,
> which is not marked for stable.  Ordering this fix before the tracepoint
> patches would let it backport cleanly without conflicts on stable trees.
>
>> +
>> +static void nvme_finish_ns_ana_state(struct nvme_ns *ns)
>> +{
>>  	clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
> [ ... ]
>
>> @@ -1490,10 +1500,12 @@ void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
>>  		mutex_lock(&ns->ctrl->ana_lock);
>>  		ns->ana_grpid = le32_to_cpu(anagrpid);
>>  		nvme_parse_ana_log(ns->ctrl, &desc, nvme_lookup_ana_group_desc);
>> +		if (desc.state)
>> +			/* found the group desc: update */
>> +			nvme_set_ns_ana_state(&desc, ns);
>>  		mutex_unlock(&ns->ctrl->ana_lock);
>>  		if (desc.state) {
>> -			/* found the group desc: update */
>> -			nvme_update_ns_ana_state(&desc, ns);
>> +			nvme_finish_ns_ana_state(ns);
>>  		} else {
>>  			/* group desc not found: trigger a re-read */
>>  			set_bit(NVME_NS_ANA_PENDING, &ns->flags);
> [Severity: Medium]
> Can nvme_finish_ns_ana_state() clear a NVME_NS_ANA_PENDING flag set by
> nvme_failover_req() before ana_work has fetched a fresh ANA log?
>
> By the time nvme_alloc_ns() calls nvme_mpath_add_disk(), ns is already on
> head->list and has NVME_NS_READY set.  Publishing a live ns->ana_state
> before dropping ctrl->ana_lock makes ns selectable for multipath I/O on an
> already-live head->disk right away:
>
> CPU0                                CPU1
> nvme_mpath_add_disk()
>   mutex_lock(&ctrl->ana_lock)
>   nvme_set_ns_ana_state(&desc, ns)
>     ns->ana_state = OPTIMIZED
>   mutex_unlock(&ctrl->ana_lock)
>                                     nvme_ns_head_submit_bio()
>                                       selects ns, I/O gets ANA error
>                                     nvme_failover_req()
>                                       set_bit(NVME_NS_ANA_PENDING, ...)
>                                       queue_work(nvme_wq, &ctrl->ana_work)
>   nvme_finish_ns_ana_state(ns)
>     clear_bit(NVME_NS_ANA_PENDING)  <-- clears pending refresh
>     nvme_mpath_set_live(ns)         <-- re-enables failing path
>
> Clearing NVME_NS_ANA_PENDING and calling nvme_mpath_set_live() with the
> stale live state re-selects the failing path and dispatches requeued I/O
> back onto it until ana_work completes.  Since nvme_mpath_add_disk() only
> reads the cached ctrl->ana_log_buf, should clear_bit(NVME_NS_ANA_PENDING,
> &ns->flags) stay in nvme_update_ana_state() under ctrl->ana_lock instead?
>


