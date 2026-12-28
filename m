Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBBD606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 06:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kC8OBnw2;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=hADdr+p1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xaL013uZko51gRkD5wimocn2ZnA5QmXSLuMYnIxLLq8=; b=kC8OBnw2AA6Fow
	w8SaEAwHW8HIDX7AtzYJtVPWszQubgJZocJVAF4OwnjHQz1dVKNc5LAioIIPBVn3576Mp2sWiBM4V
	wJ1/tb/LeZkj1i/Y5sJbMQN8LJWRqFLeOotqGlbUV52onaIRcuJX7hjnmGCqWLgBZxHoBOMlqY/U9
	ENOqca/3KoJ52t89O+EyQkCn87fU4ihrokHzARmuX8aeHjdyu1w96GPmgCO3Jj6yet4vcaKgQegpp
	TMnk9tvM8zsnOt+1AeqxCZNf07EzFiUgl3cfZ2cTn92iXs/O30cfpjEzAFJUZzZVT1N2PmUwV7Ncj
	yR6/2+/ZpWe/1zjzz2yA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4eJ-00000001j0m-02Aq;
	Mon, 28 Dec 2026 06:56:03 +0000
Received: from out30-98.freemail.mail.aliyun.com ([115.124.30.98])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4eF-00000001j07-3mqW
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 06:56:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798440957; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=xaL013uZko51gRkD5wimocn2ZnA5QmXSLuMYnIxLLq8=;
	b=hADdr+p11LgF5o1FmHJWBHl3FoVaqCJSzdqoQd7+0e7OqLuTnuJ1DeqiEFPwzlqB7XGuDaG9zn3JvARbqv+7ASOSbhLP5lbpdcKzgCY0PQu/kAIxJrhwkRnWRx3nb2P3ueB2jW/MVqsLLUpzH3DYOIULqW/XqiEI5ohBfUU/HhE=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XIqV5fu_1798440955;
Received: from 30.178.69.107(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XIqV5fu_1798440955 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 14:55:56 +0800
Message-ID: <86453f82-d706-4aff-807d-6bbe88bc76f9@linux.alibaba.com>
Date: Mon, 28 Dec 2026 14:55:55 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6] nvme: multipath: serialize the ANA state update of a
 namespace path
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261228061405.3494058-1-kanie@linux.alibaba.com>
 <sashiko-outbox-290064@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-290064@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_225600_473050_B4861373 
X-CRM114-Status: GOOD (  20.75  )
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



在 2026/12/28 14:30, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] nvme: multipath: race re-caching pending path in
>   head->current_path[]
The window is real, but it is the same one nvme_failover_req() has
today: it also clears the cached path and sets NVME_NS_ANA_PENDING
without holding off concurrent path lookups.

This patch follows that pattern and narrows the case it applies to.

Closing it needs a change to the path selection itself, which I'd
like to keep out of this fix.

Best Regards,
Guixin Liu
> --
>
> commit 6199e4b30dcf36d72524a74a7db74a8e8efea54f
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvme: multipath: serialize the ANA state update of a namespace path
>
> This commit moves the ANA state update in nvme_mpath_add_disk() under
> ctrl->ana_lock so it does not overwrite a state assigned by a concurrent
> ANA log update, preserves NVME_NS_ANA_PENDING when set, and drops the
> path from head->current_path[] while pending.
>
>> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
>> index e2ded689323e4..10bd51fdc4b5f 100644
>> --- a/drivers/nvme/host/multipath.c
>> +++ b/drivers/nvme/host/multipath.c
> [ ... ]
>
>> @@ -1512,34 +1528,68 @@ void nvme_mpath_remove_sysfs_link(struct nvme_ns *ns)
>>  
>>  void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
>>  {
> [ ... ]
>
>> +		/*
>> +		 * The group of the namespace is not in the ANA log, or the log
>> +		 * and Identify name different groups: the namespace has moved
>> +		 * and the state is not known to be current, so re-read the log.
>> +		 */
>> +		if (!desc.state || ns->ana_grpid != le32_to_cpu(anagrpid))
>> +			set_bit(NVME_NS_ANA_PENDING, &ns->flags);
>> +	}
>> +	pending = test_bit(NVME_NS_ANA_PENDING, &ns->flags);
>> +	/*
>> +	 * A log update may have cached the path for a node while its state
>> +	 * still was optimized.  The cached path is used without looking at
>> +	 * the flag, so drop it here, where no log update can cache the path
>> +	 * again in between.
>> +	 */
>> +	if (pending)
>> +		nvme_mpath_clear_current_path(ns);
>> +	ana_state = ns->ana_state;
>> +	mutex_unlock(&ns->ctrl->ana_lock);
> [Severity: Medium]
> Can a concurrent __nvme_find_path() re-cache a pending path in
> head->current_path[] right after nvme_mpath_clear_current_path() clears
> it?
>
> ctrl->ana_lock serializes against ANA log updates, but __nvme_find_path()
> runs under head->srcu without ctrl->ana_lock (for example from
> nvme_numa_path() during I/O submission).  If ns->ana_state is already
> NVME_ANA_OPTIMIZED from an earlier ANA log update whose group differs
> from Identify:
>
> CPU0                              CPU1
> nvme_mpath_add_disk()             __nvme_find_path()  [under head->srcu]
>                                     nvme_path_is_disabled(ns) == false
>                                     found = ns
>   mutex_lock(&ctrl->ana_lock)
>   set_bit(NVME_NS_ANA_PENDING,
>           &ns->flags)
>   nvme_mpath_clear_current_path(ns)
>   mutex_unlock(&ctrl->ana_lock)
>                                     rcu_assign_pointer(
>                                       head->current_path[node], found)
>                                       <-- re-caches pending path
>
> Because nvme_numa_path() only checks nvme_path_is_optimized(ns) without
> testing NVME_NS_ANA_PENDING, subsequent I/O on that node keeps going to
> the pending path until ana_work updates ns->ana_state or I/O fails over
> on an ANA error.
>
> Waiting for synchronize_srcu(&ns->head->srcu) between setting
> NVME_NS_ANA_PENDING and clearing head->current_path[] (outside
> ctrl->ana_lock), or checking NVME_NS_ANA_PENDING in
> nvme_path_is_optimized(), would close this window.
>


