Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E16F9606A31D
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 02:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SplJF4lJ;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=np6U9Bz9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8PlNU2fjAyowpkbevTK0UzxKKFY2A0nbeL2X7+uQ+lo=; b=SplJF4lJdeHu/X
	BRaDrWKp3ftCL0gZ01FkGSiDKgCmmXf4S6t4gqMhWfi9i2qA22HQaAu6NwhOSnI0RIOa7jiBCnxnU
	phU9JwuuRw08RhszCADOSE86LKUDmzl3UckSAnCb6BPTnDsSoSVaNxm1boDzjDTaOZhL5RD0Onr98
	QxlFcBqggfAmmXkjjBTtg1/YCQ4gw3GOLKTt1rOW8wnMQpRSAWlAtvclj9AShj5pFyvbs+oQddK8Z
	o1XDyZkNoYE3I/ThSuMgf7wx5mcR0ORlYmyMQ5tQFPtnFZGW4vSXgw/kx3NOt4I8SCc1NWQe6CikA
	nitDD7L22csAPJV/i8jQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7Na-0000000Aj9X-3ptG;
	Wed, 09 Dec 2026 02:26:02 +0000
Received: from out30-110.freemail.mail.aliyun.com ([115.124.30.110])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7NW-0000000Aj9A-3TDr
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 02:26:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796783156; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=8PlNU2fjAyowpkbevTK0UzxKKFY2A0nbeL2X7+uQ+lo=;
	b=np6U9Bz9UbOQBTgp0kFJJ8sAkmsIEts/Gv9dUaOgU/42YNvzzhGfalmL2aR8elQuBOxCFpkenhMvEjy0eK201Pe3YWNN++/otYQe98IIYLHWE8MrXqyvhi3l9dufa+/hnwp2EMV545tUvbFMaK+D2lyCNQsTjW4XmFofUhSsfcs=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R211e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XGpytcY_1796783153;
Received: from 30.178.68.142(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XGpytcY_1796783153 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 10:25:54 +0800
Message-ID: <274ef82c-3abd-4329-a110-fa16c1c8ce7f@linux.alibaba.com>
Date: Wed, 9 Dec 2026 10:25:52 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] nvme: add a tracepoint for controller state changes
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261208125053.1211945-1-kanie@linux.alibaba.com>
 <20261208125053.1211945-2-kanie@linux.alibaba.com>
 <sashiko-outbox-256563@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-256563@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_182559_702907_3FBDF2DF 
X-CRM114-Status: GOOD (  15.54  )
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/8 21:02, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] nvme: missing TRACE_DEFINE_ENUM() for enum nvme_ctrl_state in
>   tracepoint
> - [Medium] nvme: trace_nvme_ctrl_state() outside ctrl->lock allows
>   out-of-order traces
> - [Low] nvme: duplicated ctrl_state_name() table in nvme_ctrl_state
>   TP_printk()
Changed in v2, thanks.

Best Regards,
Guixin Liu
> --
>
> commit dac1b2d090ea15abea1c865815e00f15cd907e22
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvme: add a tracepoint for controller state changes
>
> This commit adds the nvme_ctrl_state tracepoint and emits it from
> nvme_change_ctrl_state() on every successful controller state transition.
>
>> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
>> index 436e87ba41d6c..b0b2b87b4e2c9 100644
>> --- a/drivers/nvme/host/core.c
>> +++ b/drivers/nvme/host/core.c
>> @@ -660,6 +660,8 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
>>  	if (!changed)
>>  		return false;
>>  
>> +	trace_nvme_ctrl_state(ctrl, old_state, new_state);
> [Severity: Medium]
> Can calling trace_nvme_ctrl_state() after releasing ctrl->lock record
> controller state transitions out of order?
>
> nvme_change_ctrl_state() updates ctrl->state and calls
> wake_up_all(&ctrl->state_wq) before dropping ctrl->lock.  A woken waiter
> such as nvme_wait_reset() on another CPU can acquire ctrl->lock, perform
> the next transition, and trace it before the first CPU emits its event:
>
> CPU0                               CPU1
> nvme_change_ctrl_state(..., LIVE)
>   WRITE_ONCE(ctrl->state, LIVE)
>   wake_up_all(&ctrl->state_wq)
>   spin_unlock_irqrestore(...)
>                                    nvme_wait_reset()
>                                      nvme_change_ctrl_state(..., RESETTING)
>                                        trace_nvme_ctrl_state()
>   trace_nvme_ctrl_state()  <-- recorded after LIVE -> RESETTING
>
> Moving trace_nvme_ctrl_state() into the if (changed) block before
> wake_up_all(&ctrl->state_wq) while ctrl->lock is held would keep the
> trace records in transition order.
>
>> diff --git a/drivers/nvme/host/trace.h b/drivers/nvme/host/trace.h
>> index 4fb5922ffdac5..3679140392c07 100644
>> --- a/drivers/nvme/host/trace.h
>> +++ b/drivers/nvme/host/trace.h
>> @@ -138,6 +138,45 @@ TRACE_EVENT(nvme_async_event,
>>  
>>  #undef aer_name
>>  
>> +#define ctrl_state_name(state) { state, #state }
>> +
>> +TRACE_EVENT(nvme_ctrl_state,
>> +	TP_PROTO(struct nvme_ctrl *ctrl, enum nvme_ctrl_state old_state,
>> +		 enum nvme_ctrl_state new_state),
>> +	TP_ARGS(ctrl, old_state, new_state),
>> +	TP_STRUCT__entry(
>> +		__field(int, ctrl_id)
>> +		__field(enum nvme_ctrl_state, old_state)
>> +		__field(enum nvme_ctrl_state, new_state)
>> +	),
>> +	TP_fast_assign(
>> +		__entry->ctrl_id = ctrl->instance;
>> +		__entry->old_state = old_state;
>> +		__entry->new_state = new_state;
>> +	),
>> +	TP_printk("nvme%d: %s -> %s",
>> +		__entry->ctrl_id,
>> +		__print_symbolic(__entry->old_state,
>> +				 ctrl_state_name(NVME_CTRL_NEW),
>> +				 ctrl_state_name(NVME_CTRL_LIVE),
>> +				 ctrl_state_name(NVME_CTRL_RESETTING),
>> +				 ctrl_state_name(NVME_CTRL_CONNECTING),
>> +				 ctrl_state_name(NVME_CTRL_DELETING),
>> +				 ctrl_state_name(NVME_CTRL_DELETING_NOIO),
>> +				 ctrl_state_name(NVME_CTRL_DEAD)),
> [Severity: Medium]
> Does nvme_ctrl_state need TRACE_DEFINE_ENUM() declarations for the enum
> nvme_ctrl_state values?
>
> Because NVME_CTRL_NEW through NVME_CTRL_DEAD are C enum constants rather
> than preprocessor macros, TP_printk() stringifies their names verbatim
> into the tracefs format file.  Without TRACE_DEFINE_ENUM(), userspace
> parsers such as trace-cmd and perf cannot resolve those names and fail to
> decode old_state and new_state.
>
>> +		__print_symbolic(__entry->new_state,
>> +				 ctrl_state_name(NVME_CTRL_NEW),
>> +				 ctrl_state_name(NVME_CTRL_LIVE),
>> +				 ctrl_state_name(NVME_CTRL_RESETTING),
>> +				 ctrl_state_name(NVME_CTRL_CONNECTING),
>> +				 ctrl_state_name(NVME_CTRL_DELETING),
>> +				 ctrl_state_name(NVME_CTRL_DELETING_NOIO),
>> +				 ctrl_state_name(NVME_CTRL_DEAD))
> [Severity: Low]
> This repeats the same seven-entry ctrl_state_name() table for both
> old_state and new_state.  Factoring the state list into a single macro
> (which can also drive the TRACE_DEFINE_ENUM() declarations) would avoid
> duplicating it and keep both tables in sync if new states are added.
>


