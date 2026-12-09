Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853FA606A31D
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 02:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0MDmwnGD;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=m91lfodk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Z9W0njNhFXEqp2nTiyH+4SZNz3tpkcUk8O7NE8bhi44=; b=0MDmwnGDg/laJN
	TY8zYIjUBQjIJ7uAcpsjIQc6jnef4RQ2k9OPNCPQ5Uoi1j3+EBVEPAl5JhOVfu05gejAnxxaLxKA6
	ld5yEOh2KyNtOjgP6YWXvIaxLeyx9TWDbI7CQLOziBO44BJ48z5GA97uWPdrVVswKLGim+1NNgQUr
	iJUIMTz5U2kcgHDxcfQ8H+77a4sNkBs7KnwxlCwZim6enrmW3nzgstYQlelX3swIaOZsfOcs27J5p
	ha75eKDpryfaJxeefcwlfKODGRnS7H4GnWX0MFlxPIrCpyKMa7izgk3lFgEGDjxP9q/vgjR7O8PMC
	ZlGsiaQikROuTmITmtcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7OR-0000000AjJA-113g;
	Wed, 09 Dec 2026 02:26:55 +0000
Received: from out30-100.freemail.mail.aliyun.com ([115.124.30.100])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7OO-0000000AjIU-04EN
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 02:26:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796783209; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=Z9W0njNhFXEqp2nTiyH+4SZNz3tpkcUk8O7NE8bhi44=;
	b=m91lfodkZZ3fWUa5BSl5kSFpeBMwBTlpprxnaQtnTdDzLDEmxLmlyHNaJqgVJ/yi3m5PhYEuBdR8mLIB787V5ki8V2u2sFyjntRx7kcDKYRgHHLvP/sphbKEz/JOSaCDHkhLbeqYCIjNzVLCDQWQ35FvDq+LTVu0UM5nuWSlQ4k=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XGpyu-i_1796783208;
Received: from 30.178.68.142(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XGpyu-i_1796783208 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 10:26:49 +0800
Message-ID: <ca3192d3-f6c9-4453-8180-9316d3fb9b1d@linux.alibaba.com>
Date: Wed, 9 Dec 2026 10:26:48 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] nvme: add a tracepoint for path failover
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261208125053.1211945-1-kanie@linux.alibaba.com>
 <20261208125053.1211945-3-kanie@linux.alibaba.com>
 <sashiko-outbox-256567@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-256567@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_182652_229813_421321E9 
X-CRM114-Status: GOOD (  15.71  )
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



在 2026/12/8 21:04, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] nvme: trace_nvme_failover() reads stale or zeroed cmd on host
>   path errors
> - [Low] nvme: nvme_failover tracepoint defined unconditionally without
>   MULTIPATH
Fixed in v2.

Best Regards,
Guixin Liu
> --
>
> commit 4bb734802d75a0306f6944a834d9c16dbf8a8ad7
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvme: add a tracepoint for path failover
>
> This commit adds the nvme_failover tracepoint and emits it from
> nvme_failover_req() before the request status is cleared.
>
>> diff --git a/drivers/nvme/host/trace.h b/drivers/nvme/host/trace.h
>> index 3679140392c07..e4f2620808a8f 100644
>> --- a/drivers/nvme/host/trace.h
>> +++ b/drivers/nvme/host/trace.h
>> @@ -177,6 +177,40 @@ TRACE_EVENT(nvme_ctrl_state,
>>  
>>  #undef ctrl_state_name
>>  
>> +TRACE_EVENT(nvme_failover,
> [Severity: Low]
> Should this tracepoint be guarded by #ifdef CONFIG_NVME_MULTIPATH?
>
> multipath.o is only built when CONFIG_NVME_MULTIPATH is enabled, while
> core.c always defines CREATE_TRACE_POINTS.  With CONFIG_NVME_MULTIPATH=n
> and CONFIG_TRACING=y, nvme_failover has no callers, triggering a
> WARN_ON_UNUSED_TRACEPOINTS build warning and leaving a dead tracefs event.
>
> [ ... ]
>
>> +		__entry->nsid = le32_to_cpu(nvme_req(req)->cmd->common.nsid);
>> +		__entry->cid = nvme_req(req)->cmd->common.command_id;
>> +		__entry->opcode = nvme_req(req)->cmd->common.opcode;
> [Severity: Medium]
> Can this read zeroed or stale data from nvme_req(req)->cmd when failover
> is triggered by a host path error?
>
> When a controller or queue is not ready, transport ->queue_rq() callbacks
> call nvme_fail_nonready_command() before nvme_setup_cmd() formats cmd.
> For multipath requests, nvme_clear_nvme_request() leaves cmd untouched and
> nvme_host_path_error() -> __nvme_complete_rq() reaches nvme_failover_req().
>
> As noted in commit bddb911d28d4 ("nvme: skip trace completion for host
> path errors"), cmd was never initialized on this path, so nvme_failover
> logs zeros or the nsid, cmdid, and opcode left behind by an earlier
> request on the same tag.
>


