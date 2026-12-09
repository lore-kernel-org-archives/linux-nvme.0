Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB9E606A320
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 02:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qTHcSj35;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=aOCXfRMH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jFWJO7mr/TqDKDfe5dfzWndxGnQyFIWsmKAbbV+PN9Y=; b=qTHcSj35WiawLs
	JWWJHStUckx4RW2hK+2dxvK6CmkiPqrBc78A/t3jAEo/S2EsPHKtDGGD5dgfKz/hvpeG4T+b4LLdT
	+42onW3ek3yt5ovk+9d3j4Uev8TUoafvqdJYDTFCIHoVYCvNjMoXf516g4uvH/UR3UQ/rx+lkr4Zj
	PccjnBql4pFjiSe40JJ9MFB21sZ/K+hdXL5PmsONADbEhenKztwotSKuHMwoiR7/rxk++drIxxqPX
	xf7Etfus5w4hgcstJXEqAlKKFPbb1vYDkewr47/4ecytDxgJAWC5ccnnMei3DTJKhZ9CjfcYBgNNB
	jMAuy575UOeWLUVsPXHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7O1-0000000AjCe-09bF;
	Wed, 09 Dec 2026 02:26:29 +0000
Received: from out30-118.freemail.mail.aliyun.com ([115.124.30.118])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7Ny-0000000AjBv-3dlg
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 02:26:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796783184; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=jFWJO7mr/TqDKDfe5dfzWndxGnQyFIWsmKAbbV+PN9Y=;
	b=aOCXfRMH3i9I3RX4LlIlxi+DbvDwDQTBY3JmWIXgoMcKsVZTiL0MYIMS3lt0dtZPHG8qJRIFsxe1/ZjNi20gBVCka/pgP6Oyri4p5oGjbd1n0ErsiShwVboHt+dg9ai4w/WfhHT/8LJKhllzFT5dzk2Nc3DzcOR3wLFU18Vist8=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XGq6JvB_1796783183;
Received: from 30.178.68.142(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XGq6JvB_1796783183 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 10:26:24 +0800
Message-ID: <561602d0-e738-4e36-acad-4555714be1d4@linux.alibaba.com>
Date: Wed, 9 Dec 2026 10:26:23 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] nvme: add a tracepoint for ANA state changes
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261208125053.1211945-1-kanie@linux.alibaba.com>
 <20261208125053.1211945-4-kanie@linux.alibaba.com>
 <sashiko-outbox-256565@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-256565@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_182627_059515_7F72E104 
X-CRM114-Status: GOOD (  15.03  )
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



在 2026/12/8 21:03, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] nvme: build failure in nvme_ana_state tracepoint when
>   CONFIG_NVME_MULTIPATH=n
That right.
> - [Medium] nvme: missing TRACE_DEFINE_ENUM() for enum nvme_ana_state in
>   trace.h
Fixed in v2.

Best Regards,

Guixin Liu
> --
>
> commit 84c22af268673254424140f9421c3f02f196f2bb
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvme: add a tracepoint for ANA state changes
>
> This commit adds a nvme_ana_state tracepoint and emits it from
> nvme_update_ns_ana_state() whenever a namespace path changes its ANA state.
>
>> diff --git a/drivers/nvme/host/trace.h b/drivers/nvme/host/trace.h
>> index e4f2620808a8f..bd3d2bd2b799d 100644
>> --- a/drivers/nvme/host/trace.h
>> +++ b/drivers/nvme/host/trace.h
>> @@ -211,6 +211,47 @@ TRACE_EVENT(nvme_failover,
>>  		__entry->retries, __entry->flags, __entry->status)
>>  );
>>  
>> +#define ana_state_name(state) { state, #state }
>> +
>> +TRACE_EVENT(nvme_ana_state,
>> +	TP_PROTO(struct nvme_ns *ns, enum nvme_ana_state old_state,
>> +		 enum nvme_ana_state new_state),
>> +	TP_ARGS(ns, old_state, new_state),
>> +	TP_STRUCT__entry(
>> +		__array(char, disk, DISK_NAME_LEN)
>> +		__field(int, ctrl_id)
>> +		__field(u32, nsid)
>> +		__field(u32, grpid)
>> +		__field(enum nvme_ana_state, old_state)
>> +		__field(enum nvme_ana_state, new_state)
>> +	),
>> +	TP_fast_assign(
>> +		__entry->ctrl_id = ns->ctrl->instance;
>> +		__entry->nsid = ns->head->ns_id;
>> +		__entry->grpid = ns->ana_grpid;
> [Severity: High]
> Does this break the build when CONFIG_NVME_MULTIPATH is disabled?
>
> struct nvme_ns only defines ana_grpid under CONFIG_NVME_MULTIPATH, while
> drivers/nvme/host/core.c defines CREATE_TRACE_POINTS and includes trace.h
> unconditionally.  With CONFIG_TRACEPOINTS=y and CONFIG_NVME_MULTIPATH=n,
> expanding TP_fast_assign fails to compile.
>
> Guarding this tracepoint with CONFIG_NVME_MULTIPATH would fix the build
> and avoid registering an unused event.
>
> [ ... ]
>
>> +	TP_printk("nvme%d: %snsid=%u, grpid=%u, %s -> %s",
>> +		__entry->ctrl_id, __print_disk_name(__entry->disk),
>> +		__entry->nsid, __entry->grpid,
>> +		__print_symbolic(__entry->old_state,
>> +				 ana_state_name(NVME_ANA_OPTIMIZED),
>> +				 ana_state_name(NVME_ANA_NONOPTIMIZED),
>> +				 ana_state_name(NVME_ANA_INACCESSIBLE),
>> +				 ana_state_name(NVME_ANA_PERSISTENT_LOSS),
>> +				 ana_state_name(NVME_ANA_CHANGE)),
>> +		__print_symbolic(__entry->new_state,
>> +				 ana_state_name(NVME_ANA_OPTIMIZED),
>> +				 ana_state_name(NVME_ANA_NONOPTIMIZED),
>> +				 ana_state_name(NVME_ANA_INACCESSIBLE),
>> +				 ana_state_name(NVME_ANA_PERSISTENT_LOSS),
>> +				 ana_state_name(NVME_ANA_CHANGE)))
>> +);
> [Severity: Medium]
> Should the enum nvme_ana_state values be registered with
> TRACE_DEFINE_ENUM()?
>
> Because NVME_ANA_* are C enumerators rather than preprocessor macros, the
> event format file keeps the raw enum names instead of their numeric values.
> Userspace tools such as perf and trace-cmd then cannot decode old_state and
> new_state into symbolic names.
>


