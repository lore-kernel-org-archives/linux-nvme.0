Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA94606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 02:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UZ27Tafr;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Hslz9BqQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Tr9ZKREHaQ6o6DIRn0WZNweUCBcTcwhBJchORj+u9mk=; b=UZ27TafrYEHJ5o
	qWPcELIkrS3c/7sAo9I/EcPcjJSawFG9EWzoWISoaGykHCkmDapJldP5Z3wRGe+c39r8+/KhRDVRv
	q1Uji2NUMxKXHYRWrSQUKTX6FbZHyve7pws/V+8ZospZIH85LKal8k7GL0WQZSaijS7rvunNdxCDO
	2e9i66vpny1srJ0u5JsBcLhHcQX1ymGJJ69mZVkrh3U4VnVgWBSHR7TeG5gG58p1SNGYiOwiV+AzH
	eGfQcJdw7XEZdZ/5Dnqc7gLAxNCL2HQTkk6zZW2DnP41jkf/aXjs0P9ADyKBSzystp2XfBSFEg8Vr
	mOzymnfBewrZL4GZSCwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdeWr-0000000C5LZ-3LLD;
	Wed, 16 Dec 2026 02:14:05 +0000
Received: from out30-100.freemail.mail.aliyun.com ([115.124.30.100])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdeWn-0000000C5LA-45Zo
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 02:14:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797387238; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=Tr9ZKREHaQ6o6DIRn0WZNweUCBcTcwhBJchORj+u9mk=;
	b=Hslz9BqQhUA3mdJ+rLdYH69B1C1XUQuAXPjasq/D6s+UWHbLji0OGeCtti/mJ7iyxMIi4pE3kDiRktpV6CuyAcjX8F0nfw17lK3GBo8YuYadyI63FvjHvNycHo6kwI99R9kT9SwM0BnMN4mfhURbfYE651h46zzNKo1lQGM4Ggw=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R591e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHVhvzl_1797387235;
Received: from 30.178.68.239(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHVhvzl_1797387235 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 10:13:56 +0800
Message-ID: <d59b5e1b-3058-40ea-88e2-4e5968f58192@linux.alibaba.com>
Date: Wed, 16 Dec 2026 10:13:55 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] nvme: add a tracepoint for path failover
To: Nilay Shroff <nilay@linux.ibm.com>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
 Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261215022517.1518639-1-kanie@linux.alibaba.com>
 <20261215022517.1518639-3-kanie@linux.alibaba.com>
 <6375f34a-b221-4f53-b9f5-db3ee917906b@linux.ibm.com>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <6375f34a-b221-4f53-b9f5-db3ee917906b@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_181402_709953_00B71E90 
X-CRM114-Status: GOOD (  20.55  )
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



在 2026/12/15 15:39, Nilay Shroff 写道:
> On 12/15/26 7:55 AM, Guixin Liu wrote:
>> When a command fails, nvme_decide_disposition() picks what happens to
>> the request next: complete it with an error, retry it on the same
>> controller, or requeue it on another path.  The nvme_complete_rq event
>> records the status of the failed command, but not which of these was
>> chosen.  A failover therefore looks the same as a retry in the trace,
>> and the controller and path that gave up have to be looked up
>> elsewhere.
>>
>> Add a nvme_failover event to nvme_failover_req().  It is emitted before
>> the request status is cleared, so it records the status that triggered
>> the failover along with the failing path, the namespace id and the
>> command.
>>
>> A request can also fail over before its command was set up, for
>> example while its controller is being deleted.  The event is still
>> emitted for those and then carries whatever command fields the request
>> holds from an earlier submission.  The nvme_setup_cmd event shows
>> whether the command was set up.
>>
>> Example output:
>>
>>    nvme_failover: nvme0: disk=nvme0c0n1, qid=26, cmdid=4212, nsid=1,
>>      cmd=nvme_cmd_write, retries=0, flags=0x4, status=0x2303
>>
>> Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
>> ---
>>   drivers/nvme/host/multipath.c |  3 +++
>>   drivers/nvme/host/trace.h     | 43 +++++++++++++++++++++++++++++++++++
>>   2 files changed, 46 insertions(+)
>>
>> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
>> index ae8059366b57d..cab93fbb903d6 100644
>> --- a/drivers/nvme/host/multipath.c
>> +++ b/drivers/nvme/host/multipath.c
>> @@ -8,6 +8,7 @@
>>   #include <linux/vmalloc.h>
>>   #include <trace/events/block.h>
>>   #include "nvme.h"
>> +#include "trace.h"
>>     bool multipath = true;
>>   static bool multipath_always_on;
>> @@ -151,6 +152,8 @@ void nvme_failover_req(struct request *req)
>>       unsigned long flags;
>>       struct bio *bio;
>>   +    trace_nvme_failover(req);
>> +
>>       nvme_mpath_clear_current_path(ns);
>>       atomic_long_inc(&ns->failover);
>>   diff --git a/drivers/nvme/host/trace.h b/drivers/nvme/host/trace.h
>> index 51914956185a0..25ebcad36c8a1 100644
>> --- a/drivers/nvme/host/trace.h
>> +++ b/drivers/nvme/host/trace.h
>> @@ -177,6 +177,49 @@ TRACE_EVENT(nvme_ctrl_state,
>>           show_ctrl_state(__entry->new_state))
>>   );
>>   +#ifdef CONFIG_NVME_MULTIPATH
>> +TRACE_EVENT(nvme_failover,
>> +    TP_PROTO(struct request *req),
>> +    TP_ARGS(req),
>> +    TP_STRUCT__entry(
>> +        __array(char, disk, DISK_NAME_LEN)
>> +        __field(int, ctrl_id)
>> +        __field(int, qid)
>> +        __field(u32, nsid)
>> +        __field(u16, cid)
>> +        __field(u8, opcode)
>> +        __field(u8, flags)
>> +        __field(u8, retries)
>> +        __field(u16, status)
>> +    ),
>> +    TP_fast_assign(
>> +        struct nvme_ctrl *ctrl = nvme_req(req)->ctrl;
>> +
>> +        __entry->ctrl_id = ctrl->instance;
>> +        __entry->qid = nvme_req_qid(req);
>> +        __entry->nsid = le32_to_cpu(nvme_req(req)->cmd->common.nsid);
>> +        __entry->cid = nvme_req(req)->cmd->common.command_id;
>> +        __entry->opcode = nvme_req(req)->cmd->common.opcode;
>> +        __entry->flags = nvme_req(req)->flags;
>> +        __entry->retries = nvme_req(req)->retries;
>> +        __entry->status = nvme_req(req)->status;
>> +        __assign_disk_name(__entry->disk, req->q->disk);
>> +    ),
>> +    TP_printk("nvme%d: %sqid=%d, cmdid=%u, nsid=%u, cmd=%s, retries=%u, flags=0x%x, status=%#x",
>> +        __entry->ctrl_id, __print_disk_name(__entry->disk),
>> +        __entry->qid, __entry->cid, __entry->nsid,
>> +        show_opcode_name(__entry->qid, __entry->opcode, 0),
>
> trace_nvme_setup_cmd() passes "fctype" (last argument) to show_opcode_name().
> But I think using 0 here for "fctype" in show_opcode_name() above is intentional
> because this trace entry should never be reached for fabrics command. If that's
> the case then can we document it either in commit or code?
Sure, added it in code in next version, thanks.
>
>> +        __entry->retries, __entry->flags, __entry->status)
>> +);
>> +
>> +TRACE_DEFINE_ENUM(NVME_ANA_OPTIMIZED);
>> +TRACE_DEFINE_ENUM(NVME_ANA_NONOPTIMIZED);
>> +TRACE_DEFINE_ENUM(NVME_ANA_INACCESSIBLE);
>> +TRACE_DEFINE_ENUM(NVME_ANA_PERSISTENT_LOSS);
>> +TRACE_DEFINE_ENUM(NVME_ANA_CHANGE);
>> +
>
> I think above enums should belong to the next patch 3/3 in the series.
Yes, this is my fault, and Sashiko report this too.

Best Regards,
Guixin Liu
>
> Thanks,
> --Nilay


