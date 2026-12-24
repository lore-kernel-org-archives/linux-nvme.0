Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F3C606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 12:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nL7OXW+O;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=pnePK1mK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xND60E8IYgt7EKvd0pUttFu7TP7EAfZA7lgsfgT+m3I=; b=nL7OXW+OdV5mSP
	PpyC1lEHwSihQfeklyvt/V856kMlOPaxLUW6UDRO3/OT1HjzOVC2Z9WpramN8J0IyfVKmLU/xlA+l
	h2vta/5WcIKA6m1M7f+FTlk2ZE0Ewxm6QZ66orQYmoD6GapXNalGVIVHg6ZW9VzHYUnRhrtyGqo1g
	OIJT07hdk2eoxXLeYOFMrqc3T6PRFvVg41yPOTKB7GiyV9jtkgUw9gy7ekkvWsr10Bs0ZV0kSXhUW
	kfY+4eAuJTe+1qYJvwIbI58bR0ba4rE/QUjuF391VXVuh9Grb3xkb56TGRAf09/aqhKfRoU9Qx3lN
	4OSFYRJqyDIVvInpxOQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiAv-0000000F6ue-1Uok;
	Thu, 24 Dec 2026 12:44:05 +0000
Received: from out30-130.freemail.mail.aliyun.com ([115.124.30.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiAr-0000000F6pw-07VO
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 12:44:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798116237; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=xND60E8IYgt7EKvd0pUttFu7TP7EAfZA7lgsfgT+m3I=;
	b=pnePK1mKqQvSApxY6ILe+UhmJo3tseTwpEFAgD57oL1nV2JpU9Mcu/2du8hHgnTNTM5VY76k48mnYiPFYwQQ/quPdkKc1To4gusmqSnOFWIOTpG2BYQjqLycyVGdC1/CbBV7wxC029hTwyratJhUo4Zdblx/lvWXQaY3EGPsD70=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R741e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XISGSdh_1798116236;
Received: from 30.178.68.101(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XISGSdh_1798116236 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 20:43:56 +0800
Message-ID: <369f4bd2-81c7-4274-b90f-c5d001d19d70@linux.alibaba.com>
Date: Thu, 24 Dec 2026 20:43:55 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] nvme: multipath: serialize the ANA state update of a
 namespace path
To: Nilay Shroff <nilay@linux.ibm.com>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
 Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261223024717.2059863-1-kanie@linux.alibaba.com>
 <ea2d5112-808e-4c7c-9fd3-bdc4454850e1@linux.ibm.com>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <ea2d5112-808e-4c7c-9fd3-bdc4454850e1@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_044401_455070_062A781F 
X-CRM114-Status: GOOD (  42.73  )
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
X-Spam-Status: No, score=-21.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/24 15:49, Nilay Shroff 写道:
> On 12/23/26 8:17 AM, Guixin Liu wrote:
>> @@ -1518,24 +1533,43 @@ void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
>>               .state = 0,
>>           };
>>           int ret;
>> +        bool assigned, pending;
>>             mutex_lock(&ns->ctrl->ana_lock);
>> -        ns->ana_grpid = le32_to_cpu(anagrpid);
>>           ret = nvme_parse_ana_log(ns->ctrl, &desc,
>>                        nvme_lookup_ana_group_desc);
>> -        mutex_unlock(&ns->ctrl->ana_lock);
>>           if (ret == -ENOENT) {
>>               /* ANA log buffer gone: fall back to non-ANA */
>> -            clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
>> +            ns->ana_grpid = le32_to_cpu(anagrpid);
>>               ns->ana_state = NVME_ANA_OPTIMIZED;
>> -            nvme_mpath_set_live(ns);
>> -        } else if (desc.state) {
>> -            /* found the group desc: update */
>> -            nvme_update_ns_ana_state(&desc, ns);
>> -        } else {
>> +            clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
>> +        } else if (!ns->ana_state) {
>> +            /*
>> +             * The path is linked into the controller before we get
>> +             * here, so an ANA log update may have assigned its state
>> +             * already, from a log newer than anagrpid.  Keep that
>> +             * state and the NVME_NS_ANA_PENDING flag; only the log
>> +             * update clears it.
>> +             */
>> +            ns->ana_grpid = le32_to_cpu(anagrpid);
>> +            if (desc.state)
>> +                nvme_set_ns_ana_state(ns->ctrl, &desc, ns);
>> +        }
>> +        assigned = ns->ana_state != 0;
>> +        if (ret != -ENOENT && !desc.state) {
>>               /* group desc not found: trigger a re-read */
>>               set_bit(NVME_NS_ANA_PENDING, &ns->flags);
>> +        }
>> +        pending = test_bit(NVME_NS_ANA_PENDING, &ns->flags);
>> +        mutex_unlock(&ns->ctrl->ana_lock);
>> +        if (ret == -ENOENT) {
>> +            nvme_mpath_set_live(ns);
>> +        } else if (pending) {
>> +            /* the log update clears the flag and sets up the path */
>>               queue_work(nvme_wq, &ns->ctrl->ana_work);
>> +        } else if (assigned) {
>> +            /* state assigned: finish setting up the path */
>> +            nvme_finish_ns_ana_state(ns);
>>           }
>>       } else {
>>           ns->ana_state = NVME_ANA_OPTIMIZED;
>
> The changes are good but I think nvme_mpath_add_disk() has become overly complex.
> So I'd reformat it a bit to make it easier to read and reason about.
>
> I'd also updated nvme_set_ns_ana_state() and retain
> clear_bit(NVME_NS_ANA_PENDING, &ns->flags) so that from the two call sites from
> where it is called, we don't need to explicitly clear NVME_NS_ANA_PENDING.
>
> And at last, I'd update nvme_finish_ns_ana_state() to accept ana_state as an
> additional argument because calling it from path where ->ana_lock is not held,
> it's not safe to directly access ns->ana_state. So instead we'd take a
> snapshot of ana_state while running under ->ana_lock and then pass that snapshot
> to nvme_finish_ns_ana_state() (when invoked from  nvme_mpath_add_disk()).
>
> Find below a sample code demonstrating above changes:
>
> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
> index e2ded689323e..b3f3cfc3d162 100644
> --- a/drivers/nvme/host/multipath.c
> +++ b/drivers/nvme/host/multipath.c
> @@ -927,12 +927,25 @@ static int nvme_parse_ana_log(struct nvme_ctrl *ctrl, void *data,
>      return 0;
>  }
>
> -static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
> -        struct nvme_ns *ns)
> +/*
> + * Called with ctrl->ana_lock held: nvme_mpath_add_disk() takes the same
> + * lock to decide whether the state of the path has been assigned.
> + */
> +static void nvme_set_ns_ana_state(struct nvme_ctrl *ctrl,
> +                  struct nvme_ana_group_desc *desc,
> +                  struct nvme_ns *ns)
> +    __must_hold(&ctrl->ana_lock)
>  {
> +    lockdep_assert_held(&ctrl->ana_lock);
> +
>      ns->ana_grpid = le32_to_cpu(desc->grpid);
>      ns->ana_state = desc->state;
>      clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
> +}
> +
> +static void nvme_finish_ns_ana_state(struct nvme_ns *ns,
> +        enum nvme_ana_state ana_state)
> +{
>      /*
>       * nvme_mpath_set_live() will trigger I/O to the multipath path device
>       * and in turn to this path device.  However we cannot accept this I/O
> @@ -942,7 +955,7 @@ static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
>       * will reprocess the ANA log page in nvme_mpath_update() once the
>       * controller is ready.
>       */
> -    if (nvme_state_is_live(ns->ana_state) &&
> +    if (nvme_state_is_live(ana_state) &&
>          nvme_ctrl_state(ns->ctrl) == NVME_CTRL_LIVE)
>          nvme_mpath_set_live(ns);
>      else {
> @@ -970,6 +983,7 @@ static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
>
>  static int nvme_update_ana_state(struct nvme_ctrl *ctrl,
>          struct nvme_ana_group_desc *desc, void *data)
> +    __must_hold(&ctrl->ana_lock)
>  {
>      u32 nr_nsids = le32_to_cpu(desc->nnsids), n = 0;
>      unsigned *nr_change_groups = data;
> @@ -994,8 +1008,10 @@ static int nvme_update_ana_state(struct nvme_ctrl *ctrl,
>          nsid = le32_to_cpu(desc->nsids[n]);
>          if (ns->head->ns_id < nsid)
>              continue;
> -        if (ns->head->ns_id == nsid)
> -            nvme_update_ns_ana_state(desc, ns);
> +        if (ns->head->ns_id == nsid) {
> +            nvme_set_ns_ana_state(ctrl, desc, ns);
> +            nvme_finish_ns_ana_state(ns, ns->ana_state);
> +        }
>          if (++n == nr_nsids)
>              break;
>          if (ns->head->ns_id > nsid)
> @@ -1512,35 +1528,51 @@ void nvme_mpath_remove_sysfs_link(struct nvme_ns *ns)
>
>  void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
>  {
> -    if (nvme_ctrl_use_ana(ns->ctrl)) {
> -        struct nvme_ana_group_desc desc = {
> -            .grpid = anagrpid,
> -            .state = 0,
> -        };
> -        int ret;
> +    struct nvme_ana_group_desc desc = {
> +        .grpid = anagrpid,
> +        .state = 0,
> +    };
> +    int ret = 0;
> +
> +    if (!nvme_ctrl_use_ana(ns->ctrl)) {
> +        ns->ana_state = NVME_ANA_OPTIMIZED;
> +        nvme_mpath_set_live(ns);
> +        return;
> +    }
>
> -        mutex_lock(&ns->ctrl->ana_lock);
> +    mutex_lock(&ns->ctrl->ana_lock);
> +    if (ns->ana_state) {
> +        /*
> +         * The path is linked into the controller before we get here,
> +         * so an ANA log update may have set it up already, from a log
> +         * newer than anagrpid. Leave it alone.
> +         */
> +        desc.state = ns->ana_state;
> +    } else {
>          ns->ana_grpid = le32_to_cpu(anagrpid);
>          ret = nvme_parse_ana_log(ns->ctrl, &desc,
> -                     nvme_lookup_ana_group_desc);
> -        mutex_unlock(&ns->ctrl->ana_lock);
> +                nvme_lookup_ana_group_desc);
>          if (ret == -ENOENT) {
>              /* ANA log buffer gone: fall back to non-ANA */
> -            clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
>              ns->ana_state = NVME_ANA_OPTIMIZED;
> -            nvme_mpath_set_live(ns);
> +            clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
>          } else if (desc.state) {
>              /* found the group desc: update */
> -            nvme_update_ns_ana_state(&desc, ns);
> +            nvme_set_ns_ana_state(ns->ctrl, &desc, ns);
>          } else {
>              /* group desc not found: trigger a re-read */
>              set_bit(NVME_NS_ANA_PENDING, &ns->flags);
> -            queue_work(nvme_wq, &ns->ctrl->ana_work);
>          }
> -    } else {
> -        ns->ana_state = NVME_ANA_OPTIMIZED;
> -        nvme_mpath_set_live(ns);
>      }
> +    mutex_unlock(&ns->ctrl->ana_lock);
> +
> +    /* anything that can issue I/O must run without ana_lock */
> +    if (ret == -ENOENT)
> +        nvme_mpath_set_live(ns);
> +    else if (desc.state)
> +        nvme_finish_ns_ana_state(ns, desc.state);
> +    else
> +        queue_work(nvme_wq, &ns->ctrl->ana_work);
>  }
>
>  void nvme_mpath_remove_disk(struct nvme_ns_head *head)
>
>
> Thanks,
> --Nilay
Hi Nilay, Thanks for the reviewing.

I'll restructure nvme_mpath_add_disk() as you suggest, with the early
return for controllers that don't use ANA, and I'll pass the snapshot
of ana_state to nvme_finish_ns_ana_state() instead of reading
ns->ana_state without ana_lock.
 
Two things I'd like to keep from v4, though:
 
- The group lookup runs for a path that already has a state as well.
  If it is skipped, a lookup that returns -ENOENT because the ANA log
  buffer is gone is not seen any more, and a path whose group id from
  Identify is not in the log is used without queueing a log re-read.
 
- nvme_set_ns_ana_state() does not clear NVME_NS_ANA_PENDING when it
  is called from nvme_mpath_add_disk().  A path is linked into its
  controller before nvme_mpath_add_disk() is reached, so I/O may have
  failed on it with an ANA status already, which makes
  nvme_failover_req() set the pending flag.  Clearing the flag there
  enables the path again with the state from the old log buffer, and
  the next commands on it fail once more before the flag is set
  again.  This is the second case in the changelog below.  So the flag
  is left for the log update to clear, and nvme_mpath_add_disk()
  queues ana_work when it keeps the flag set.
 
I'll send a v5 with nvme_mpath_add_disk() restructured this way.

Best Regards,
Guixin Liu



