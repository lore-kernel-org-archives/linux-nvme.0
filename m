Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2E7606A688
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 07:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NFIDkuGY;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=s/H7xZYO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v3tMPjnXifMK2uWNGOTdpzEJVDpWtyJVoIM3D2nQAHE=; b=NFIDkuGYyuu3tI
	XOEvf8rAM7jfXkiQTe2FO/AdMqIxfhyU/qxhuXZDg/Hn0gQR6LAZF6hwo57zcI5YDmgOSfulnQx+u
	ZxkGFUbsYmBvuqAuaNw1OqfZZctTrDrp2Kg6difas3IrGfTQAb2HKDm+lYPlgC0KGZPPl5GBI8zh0
	9/Yu9GOXOtNKCoV2ji+8sxxVsyKuaBEdxK706Nm0K244xFcHqsX+TnvM/Dt9mrT74IJvpORdD2QjN
	NZ55wyc4xZTlKiIIN6tMGiwiF+5eNQMmsntzj/KCTwWVtOqGnnC2WjYVnU9lMZ0SZ/j1WiX3D0ejD
	d+9b2WhrzlPSXOVNHckw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfuDJ-00000009wNW-0M1X;
	Tue, 22 Dec 2026 07:23:13 +0000
Received: from out30-110.freemail.mail.aliyun.com ([115.124.30.110])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfuDG-00000009wMh-3B8i
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 07:23:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797924188; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=v3tMPjnXifMK2uWNGOTdpzEJVDpWtyJVoIM3D2nQAHE=;
	b=s/H7xZYOEV/cgP+HWsk6EGSmXQg3xNHHSGpU8A91pHuc1d6OsrvkKUWLfudRK8feb4PJa2eW0tm+WA7c+3Ze5xJonhlrS2todUrY0zfHJVXH/WLwf8ZkqrEC/8U2VVkv8px1nXI3qWi2CrniEg71Vf4DWuBkQ3Im6UF0US3QclY=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R611e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XI2t.8y_1797924186;
Received: from 30.178.69.119(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XI2t.8y_1797924186 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 15:23:07 +0800
Message-ID: <b124285f-6bc7-4dbd-b9f1-fc970d8f5668@linux.alibaba.com>
Date: Tue, 22 Dec 2026 15:23:04 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] nvme: multipath: serialize the ANA state update of a
 namespace path
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261222055026.2888214-1-kanie@linux.alibaba.com>
 <sashiko-outbox-283824@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-283824@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_232311_151798_759525D4 
X-CRM114-Status: GOOD (  21.42  )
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/22 14:05, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] nvme: nvme_mpath_add_disk() skips non-ANA fallback when
>   ana_state is set
> - [Medium] nvme: nvme_mpath_add_disk() skips nvme_mpath_set_live() on
>   -ENOENT fallback
Fixed in v3...
> --
>
> commit ed2e279c876c11fb02b6177f56f3fd2366be7dbb
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvme: multipath: serialize the ANA state update of a namespace path
>
> This commit splits nvme_update_ns_ana_state() so that nvme_mpath_add_disk()
> stores the path's ANA state under ctrl->ana_lock only when no state has been
> assigned yet, while keeping nvme_mpath_set_live() outside the lock.
>
>> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
>> index e2ded689323e4..db57ba35b586a 100644
>> --- a/drivers/nvme/host/multipath.c
>> +++ b/drivers/nvme/host/multipath.c
> [ ... ]
>> @@ -1517,24 +1532,38 @@ void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
>>  			.grpid = anagrpid,
>>  			.state = 0,
>>  		};
>> -		int ret;
>> +		int ret = 0;
>> +		bool assigned;
>>  
>>  		mutex_lock(&ns->ctrl->ana_lock);
>> -		ns->ana_grpid = le32_to_cpu(anagrpid);
>> -		ret = nvme_parse_ana_log(ns->ctrl, &desc,
>> -					 nvme_lookup_ana_group_desc);
>> -		mutex_unlock(&ns->ctrl->ana_lock);
>> +		/*
>> +		 * The path is linked into the controller before we get here,
>> +		 * so an ANA log update may have assigned its state already,
>> +		 * from a log newer than anagrpid.  Keep that state and the
>> +		 * NVME_NS_ANA_PENDING flag; only the log update clears it.
>> +		 */
>> +		if (!ns->ana_state) {
>> +			ns->ana_grpid = le32_to_cpu(anagrpid);
>> +			ret = nvme_parse_ana_log(ns->ctrl, &desc,
>> +						 nvme_lookup_ana_group_desc);
>> +			if (desc.state)
>> +				nvme_set_ns_ana_state(ns->ctrl, &desc, ns);
>> +		}
>>  		if (ret == -ENOENT) {
>>  			/* ANA log buffer gone: fall back to non-ANA */
>>  			clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
>>  			ns->ana_state = NVME_ANA_OPTIMIZED;
>> -			nvme_mpath_set_live(ns);
>> -		} else if (desc.state) {
>> -			/* found the group desc: update */
>> -			nvme_update_ns_ana_state(&desc, ns);
>> -		} else {
>> +		}
> [Severity: Medium]
> Can this skip the non-ANA fallback when ctrl->ana_log_buf is cleared while
> ns->ana_state is already non-zero?
>
> Because nvme_parse_ana_log() is only called when !ns->ana_state, ret stays 0
> if an earlier ANA log update already assigned a non-live state before a
> concurrent reset disables ANA in nvme_mpath_init_identify() (when
> ana_log_size exceeds max_transfer_size):
>
> CPU0 (scan_work)                  CPU1 (reset)
> nvme_mpath_add_disk()
>   nvme_ctrl_use_ana() -> true
>   [earlier ANA update set
>    ns->ana_state = NVME_ANA_INACCESSIBLE]
>                                   nvme_mpath_init_identify()
>                                     nvme_mpath_uninit()
>                                       ctrl->ana_log_buf = NULL
>   mutex_lock(&ctrl->ana_lock)
>   if (!ns->ana_state)  <-- skipped, ret stays 0
>   if (ret == -ENOENT)  <-- fallback bypassed
>
> Once ctrl->ana_log_buf is NULL, nvme_mpath_update() and nvme_read_ana_log()
> return immediately, leaving the path permanently unusable.  Checking
> !ns->ctrl->ana_log_buf under ctrl->ana_lock before checking !ns->ana_state
> avoids bypassing the fallback.
>
>> +		assigned = ns->ana_state != 0;
>> +		if (!assigned) {
>>  			/* group desc not found: trigger a re-read */
>>  			set_bit(NVME_NS_ANA_PENDING, &ns->flags);
>> +		}
>> +		mutex_unlock(&ns->ctrl->ana_lock);
>> +		if (assigned) {
>> +			/* state assigned: finish setting up the path */
>> +			nvme_finish_ns_ana_state(ns);
> [Severity: Medium]
> Does routing the -ENOENT fallback through nvme_finish_ns_ana_state() skip
> nvme_mpath_set_live() during controller reconnect?
>
> The -ENOENT fallback is hit when nvme_mpath_init_identify() disables ANA
> during reset/reconnect while ctrl->state is NVME_CTRL_CONNECTING.  Unlike
> the non-ANA else branch, nvme_finish_ns_ana_state() skips
> nvme_mpath_set_live() unless ctrl->state is NVME_CTRL_LIVE.
>
> When the controller later reaches NVME_CTRL_LIVE in nvme_start_ctrl(),
> nvme_mpath_update() returns immediately because ctrl->ana_log_buf is NULL,
> and nvme_queue_scan() only validates the already-linked ns.  A new namespace
> head is never registered and stays invisible.
>
> Calling nvme_mpath_set_live() directly after releasing ctrl->ana_lock on the
> -ENOENT fallback avoids this regression.
>


