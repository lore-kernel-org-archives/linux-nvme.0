Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDAB606A32C
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 02:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dACrn8F2;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qOdQs2rW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e79Qist5lLRXcfB5JoOsnYB6RFSDwW35N88JgwnbAUQ=; b=dACrn8F2wCvewN
	0/1cOnUMEHdXmz0L5a0wV0xrKAP7bYil5RWFl0IgiMMsac+BrSim0en4ZobYSPquWuAH8/dkjCqFo
	DYmbUqywcLW/cIcx+bbvxGVzv4E46YWFDxZTRrAMF5o6fLe+I6ICyasGCF7drgCymaJYhpemz1is2
	uB5juD8mqMjiJXxIxDHcBTfN8baQ8QFYOI7+3D3PWX5Y57uHkOvRXwPlv5SUjiOvBgDzDpYmSCXRd
	30La1WVepVWw3uUVPd8VAbywn3Jr7GFAquPXinrhpsdP9r/+VBmOK+LmIAPmo+BgOoicXVoHg9hZk
	suumbX8o6FqZoXwU62Ww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNjw-000000011Tx-0U70;
	Fri, 18 Dec 2026 02:30:36 +0000
Received: from out30-133.freemail.mail.aliyun.com ([115.124.30.133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNjs-000000011SY-0sf3
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 02:30:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797561030; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=e79Qist5lLRXcfB5JoOsnYB6RFSDwW35N88JgwnbAUQ=;
	b=qOdQs2rWoDYvgfBjvuk7DysjqEoXprXDb97A2e0ykbfJFBT47KO4PLGONj7YQ0mguCU9A02Mefq6dnfVaxg/qOn59u0YAaP74iYg9oTVA6chmmmEo6rFyHJVns2TKeDFhTbw3zbNC5IEPeuDXRhQPfiAR5NsXKEl8Y9cMaxTbpI=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R631e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XHd.Y24_1797561027;
Received: from 30.178.69.18(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHd.Y24_1797561027 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 10:30:28 +0800
Message-ID: <da5e711c-de1b-4f83-b7b7-462b04a712ba@linux.alibaba.com>
Date: Fri, 18 Dec 2026 10:30:27 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/5] nvme: multipath: serialize the ANA state update of
 a namespace path
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261217094709.2815517-1-kanie@linux.alibaba.com>
 <20261217094709.2815517-4-kanie@linux.alibaba.com>
 <sashiko-outbox-274950@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-274950@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_183033_060020_C18F25DF 
X-CRM114-Status: GOOD (  23.91  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/17 18:02, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] nvme: context analysis lock mismatch in
>   nvme_update_ana_state()
> - [Medium] nvme: nvme_mpath_add_disk() still clobbers ANA state and
>   pending flag
Emmm, fixed in v5.
> --
>
> commit badd1c479260b769824d405de5c228aeee1d3466
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvme: multipath: serialize the ANA state update of a namespace path
>
> This patch splits nvme_update_ns_ana_state() into nvme_set_ns_ana_state()
> and nvme_finish_ns_ana_state(), moving the ANA state write and
> NVME_NS_ANA_PENDING clear under ctrl->ana_lock in nvme_mpath_add_disk()
> while keeping path activation outside the lock.
>
>> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
>> index cab93fbb903d6..685363243d002 100644
>> --- a/drivers/nvme/host/multipath.c
>> +++ b/drivers/nvme/host/multipath.c
>> @@ -905,12 +905,23 @@ static int nvme_parse_ana_log(struct nvme_ctrl *ctrl, void *data,
>>  	return 0;
>>  }
>>  
>> -static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
>> +/*
>> + * Must be called with ctrl->ana_lock held, so that the state and the pending
>> + * flag are changed together and not interleaved with the ANA log update.
>> + */
>> +static void nvme_set_ns_ana_state(struct nvme_ana_group_desc *desc,
>>  		struct nvme_ns *ns)
>> +		__must_hold(&ns->ctrl->ana_lock)
>>  {
>> +	lockdep_assert_held(&ns->ctrl->ana_lock);
>> +
>>  	ns->ana_grpid = le32_to_cpu(desc->grpid);
>>  	ns->ana_state = desc->state;
>>  	clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
>> +}
>> +
>> +static void nvme_finish_ns_ana_state(struct nvme_ns *ns)
>> +{
>>  	/*
>>  	 * nvme_mpath_set_live() will trigger I/O to the multipath path device
>>  	 * and in turn to this path device.  However we cannot accept this I/O
>> @@ -948,12 +959,15 @@ static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
>>  
>>  static int nvme_update_ana_state(struct nvme_ctrl *ctrl,
>>  		struct nvme_ana_group_desc *desc, void *data)
>> +		__must_hold(&ctrl->ana_lock)
>>  {
>>  	u32 nr_nsids = le32_to_cpu(desc->nnsids), n = 0;
>>  	unsigned *nr_change_groups = data;
>>  	struct nvme_ns *ns;
>>  	int srcu_idx;
>>  
>> +	lockdep_assert_held(&ctrl->ana_lock);
>> +
>>  	dev_dbg(ctrl->device, "ANA group %d: %s.\n",
>>  			le32_to_cpu(desc->grpid),
>>  			nvme_ana_state_names[desc->state]);
>> @@ -972,8 +986,10 @@ static int nvme_update_ana_state(struct nvme_ctrl *ctrl,
>>  		nsid = le32_to_cpu(desc->nsids[n]);
>>  		if (ns->head->ns_id < nsid)
>>  			continue;
>> -		if (ns->head->ns_id == nsid)
>> -			nvme_update_ns_ana_state(desc, ns);
>> +		if (ns->head->ns_id == nsid) {
>> +			nvme_set_ns_ana_state(desc, ns);
>> +			nvme_finish_ns_ana_state(ns);
>> +		}
>>  		if (++n == nr_nsids)
>>  			break;
>>  		if (ns->head->ns_id > nsid)
> [Severity: Medium]
> Does calling nvme_set_ns_ana_state(desc, ns) here trigger a
> -Wthread-safety-analysis warning with Clang context analysis?
>
> drivers/nvme/host/Makefile sets CONTEXT_ANALYSIS := y, which enables
> -Wthread-safety on Clang >= 23 builds where CONFIG_WARN_CONTEXT_ANALYSIS
> defaults to y, breaking the build under CONFIG_WERROR=y.
>
> nvme_update_ana_state() holds &ctrl->ana_lock while nvme_set_ns_ana_state()
> requires &ns->ctrl->ana_lock, and Clang cannot statically prove that
> ns->ctrl == ctrl across list_for_each_entry_srcu().
>
> Passing struct nvme_ctrl *ctrl explicitly to nvme_set_ns_ana_state() with
> __must_hold(&ctrl->ana_lock) would align both callers.
>
>> @@ -1484,10 +1500,12 @@ void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
>>  		mutex_lock(&ns->ctrl->ana_lock);
>>  		ns->ana_grpid = le32_to_cpu(anagrpid);
>>  		nvme_parse_ana_log(ns->ctrl, &desc, nvme_lookup_ana_group_desc);
>> +		/* found the group desc: update */
>> +		if (desc.state)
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
> Can nvme_mpath_add_disk() still clear NVME_NS_ANA_PENDING prematurely and
> revert ns->ana_grpid and ns->ana_state to stale cached values?
>
> nvme_alloc_ns() links ns onto ctrl->namespaces and sleeps in
> synchronize_srcu() and device_add_disk() before calling
> nvme_mpath_add_disk().  During that window, nvme_ana_work() can update ns
> and bring it live, and nvme_failover_req() sets NVME_NS_ANA_PENDING without
> holding ctrl->ana_lock:
>
> CPU0                              CPU1
> nvme_alloc_ns()
>   nvme_ns_add_to_ctrl_list(ns)
>   device_add_disk(...)
>                                   nvme_ana_work() -> nvme_read_ana_log()
>                                     nvme_update_ana_state()
>                                       ns->ana_state = NVME_ANA_OPTIMIZED
>                                       nvme_mpath_set_live(ns)
>                                   nvme_failover_req()  /* no ana_lock */
>                                     set_bit(NVME_NS_ANA_PENDING, ...)
>                                     queue_work(..., &ctrl->ana_work)
>   nvme_mpath_add_disk()
>     mutex_lock(&ctrl->ana_lock)
>     nvme_set_ns_ana_state()
>       clear_bit(NVME_NS_ANA_PENDING, ...)  <-- clears before ana_work runs
>
> Even inside nvme_set_ns_ana_state(), ns->ana_state is written before
> clear_bit(NVME_NS_ANA_PENDING, &ns->flags), so on an already-live head disk
> nvme_failover_req() can still set NVME_NS_ANA_PENDING right before it is
> cleared.  This also contradicts the commit message's claim that holding
> ctrl->ana_lock prevents clearing a pending flag set by nvme_failover_req().
>
> Separately, if ns moved to a different ANA group before nvme_mpath_add_disk()
> acquires ctrl->ana_lock, nvme_mpath_add_disk() overwrites ns->ana_grpid with
> the stale Identify anagrpid and looks up that old group via
> nvme_lookup_ana_group_desc(), reverting ns->ana_state until the next update.
>
> Checking whether ns->ana_state is still 0 under ctrl->ana_lock in
> nvme_mpath_add_disk() and clearing NVME_NS_ANA_PENDING only in
> nvme_update_ana_state() avoids both races.
>


