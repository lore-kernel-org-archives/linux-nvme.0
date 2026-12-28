Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0982606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 02:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=krg2pV7y;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=LOoj904J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WAr3Xl45bgy8HfaH00DjKXt4jT9ltx5FJPS1lySNTHQ=; b=krg2pV7yy1l+e+
	Dqk0PRIVNfwbsKbdlCsT2u4KcJ4nx9/azJ7uRUd1LPqsmQH6j3nwCVf+0lvHJbL2awJqWudVvSL1z
	ItuXcqO/6pzrNgQzxmpMIfnyy+9nXrE6V9wkdNISC0yRIASqlyvf694vcsaLwBx2aAYfMXUmpEOgr
	r3a9RDYZWVyxPXKD6QdbmtUiv9JwzYKhS+QXIiFlacVvpkS5L57IMMdF3nM9IbEFQmLfTMRxvxa1T
	/wpoe4NYQX1C4EtC/proBp6o0YNFLl+m9MaLKa2v+Cd2y9S1domk50FKwO79eHaAU37SQtEGhDYA4
	z/j27ankEsfjA8cW1XUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi083-00000001RlY-3kBu;
	Mon, 28 Dec 2026 02:06:27 +0000
Received: from out30-101.freemail.mail.aliyun.com ([115.124.30.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi080-00000001Rky-1VNA
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 02:06:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798423576; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=WAr3Xl45bgy8HfaH00DjKXt4jT9ltx5FJPS1lySNTHQ=;
	b=LOoj904J2KqI6HJ9s7bFvroXz2CmK5fj4foFgT5NYazv76ZRccEhdiFiXmBzhjlcxNHWT0JLgwL2/mYaWIfcHHsr3Jpi/HvjOSOrArIy3yh943AeHpESpQC9jI/msa9TTlbrM28nY9ANpeAmd/c3gi4YFb+1vt57fwPncSd5kZ8=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R381e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XIoAGqH_1798423574;
Received: from 30.178.69.107(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XIoAGqH_1798423574 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 10:06:15 +0800
Message-ID: <1e87fb7b-a069-47ea-a339-eedb6d888235@linux.alibaba.com>
Date: Mon, 28 Dec 2026 10:06:12 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5] nvme: multipath: serialize the ANA state update of a
 namespace path
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261225082807.1413615-1-kanie@linux.alibaba.com>
 <sashiko-outbox-288080@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-288080@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_180625_156422_2B28BFBB 
X-CRM114-Status: GOOD (  20.37  )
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



在 2026/12/25 16:44, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] nvme: nvme_mpath_add_disk() sets ANA_PENDING without clearing
>   current_path
Fixed in v6.
> --
>
> commit d66bd17b9ee896c3a4f11e931a1a36c535d52e99
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvme: multipath: serialize the ANA state update of a namespace path
>
> This patch updates nvme_mpath_add_disk() to store the namespace ANA state
> under ctrl->ana_lock when it has not been set yet, preserving any state
> and NVME_NS_ANA_PENDING flag set by a concurrent ANA log update while
> keeping nvme_finish_ns_ana_state() outside the lock.
>
>> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
>> index e2ded689323e4..2f7ba0b04f5d9 100644
>> --- a/drivers/nvme/host/multipath.c
>> +++ b/drivers/nvme/host/multipath.c
> [ ... ]
>
>> @@ -1512,34 +1528,60 @@ void nvme_mpath_remove_sysfs_link(struct nvme_ns *ns)
>>  
>>  void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
>>  {
> [ ... ]
>
>> +	} else {
>> +		if (!ns->ana_state) {
>> +			/*
>> +			 * The path is linked into the controller before we get
>> +			 * here, so an ANA log update may have assigned its state
>> +			 * already.  Keep that state and the NVME_NS_ANA_PENDING
>> +			 * flag; only the log update clears it.
>> +			 */
>> +			ns->ana_grpid = le32_to_cpu(anagrpid);
>> +			if (desc.state)
>> +				nvme_set_ns_ana_state(ns->ctrl, &desc, ns);
>> +		}
>> +		/*
>> +		 * The group of the namespace is not in the ANA log, or the log
>> +		 * and Identify name different groups: the namespace has moved
>> +		 * and the state is not known to be current, so re-read the log.
>> +		 */
>> +		if (!desc.state || ns->ana_grpid != le32_to_cpu(anagrpid))
>> +			set_bit(NVME_NS_ANA_PENDING, &ns->flags);
>> +	}
>> +	ana_state = ns->ana_state;
>> +	pending = test_bit(NVME_NS_ANA_PENDING, &ns->flags);
>> +	mutex_unlock(&ns->ctrl->ana_lock);
>> +
>> +	/* anything that can issue I/O must run without ana_lock */
>> +	if (ret == -ENOENT) {
>>  		nvme_mpath_set_live(ns);
>> +	} else if (pending) {
>> +		/* the log update clears the flag and sets up the path */
>> +		queue_work(nvme_wq, &ns->ctrl->ana_work);
>> +	} else if (ana_state) {
>> +		nvme_finish_ns_ana_state(ns, ana_state);
>>  	}
>>  }
> [Severity: Medium]
> Should this also call nvme_mpath_clear_current_path(ns) when setting
> NVME_NS_ANA_PENDING?
>
> Because nvme_alloc_ns() links ns into ctrl->namespaces before calling
> nvme_mpath_add_disk(), a concurrent ANA log update can set ns->ana_state
> to NVME_ANA_OPTIMIZED and cache ns in head->current_path[node] via
> nvme_mpath_set_live() before nvme_mpath_add_disk() acquires ana_lock:
>
> CPU0                                CPU1
> nvme_alloc_ns()
>   nvme_ns_add_to_ctrl_list(ns)
>                                     nvme_update_ana_state()
>                                       nvme_set_ns_ana_state(..., ns)
>                                       nvme_mpath_set_live(ns)
>                                         __nvme_find_path()
>                                         /* caches ns in current_path */
>   nvme_mpath_add_disk(ns, anagrpid)
>     set_bit(NVME_NS_ANA_PENDING, ...)
>                                     nvme_numa_path()
>                                       nvme_path_is_optimized(ns) -> true
>                                       /* still routes I/O to ns */
>
> When nvme_mpath_add_disk() then sees a missing descriptor or group
> mismatch, it keeps NVME_ANA_OPTIMIZED and sets NVME_NS_ANA_PENDING.
> Under the default NUMA iopolicy, nvme_numa_path() returns the cached
> current_path whenever nvme_path_is_optimized(ns) holds, ignoring the flag.
>
> I/O then keeps going to the stale path, causing avoidable ANA command
> failures and failovers until an I/O fails or ana_work re-reads the log.
> Calling nvme_mpath_clear_current_path(ns) evicts the cached path so
> nvme_numa_path() falls back to __nvme_find_path().
>


