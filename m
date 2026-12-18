Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DF8606A31D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 02:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cmqVX2Nr;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=TV/yKpTw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AkFgicONU0rg4BWPNC/moKfrcU9Qk+hcWyTr5G9vZBw=; b=cmqVX2NrrBn67d
	5rt8jtEiGCmz9QRWbiUWX2m4kKhagcvXP5WPy/hJ6jd0VT7hh41lh8fWwY6XZXECA/YkelTvsA/yv
	tDEsZk3QhoGIN+0ApzdhaV5HiqrRcE9baU6zOjYGQJNniZw1ceLGMSPar7b1ZcEeXGX65zA3k7b5I
	hJxoaI3SLw36TAog918heJ5IlCgBg0Wz/HoWx8waJJq09JxCKROGK2RdjJ0NmrQuIknoYR490UgkI
	DyUDra00VPhUsc+mGKYc/yJT6hbcUOfUclTg/RzEJPM3Gn+b6GtURkwlYTuER6qRXJ/EiEYiCeNmW
	MIKzyawU54uRKAteGQjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNit-000000011KU-3iJG;
	Fri, 18 Dec 2026 02:29:31 +0000
Received: from out30-133.freemail.mail.aliyun.com ([115.124.30.133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNiq-000000011Je-1a6R
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 02:29:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797560964; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=AkFgicONU0rg4BWPNC/moKfrcU9Qk+hcWyTr5G9vZBw=;
	b=TV/yKpTwRy14gefAuBigpUIL7T7aV5t5GZVzVJ4048oSSi0zw7t1Ytb8dl6RHmRodb9VkEQIn4npHjjRpiSAzm4uq0PMK4c1lDlDq/TurJ2cEiifiPVxiRj4A+kuYNdwUUxwzt0N53HNFlQhSFOlHWeS2j9+3bA06j4mi0E6+9o=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XHd2pPM_1797560962;
Received: from 30.178.69.18(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHd2pPM_1797560962 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 10:29:23 +0800
Message-ID: <d5de89d8-a5b6-48e0-bb38-8b825f1a82dc@linux.alibaba.com>
Date: Fri, 18 Dec 2026 10:29:21 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/5] nvme: add a tracepoint for path failover
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261217094709.2815517-1-kanie@linux.alibaba.com>
 <20261217094709.2815517-3-kanie@linux.alibaba.com>
 <sashiko-outbox-274945@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-274945@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_182929_106748_A03420A5 
X-CRM114-Status: GOOD (  13.46  )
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



在 2026/12/17 17:57, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] nvme: commit message example shows impossible flags=0x15
> - [Low] nvme: stale cmd_setup across retries skews failover trace
Alright, fixed in v5.
> --
>
> commit 02950b11694e622e38e3f57db5bc363d485cc6ce
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvme: add a tracepoint for path failover
>
> This commit adds the nvme_failover tracepoint to nvme_failover_req() and
> tracks whether a request carries a prepared command via a cmd_setup flag
> in struct nvme_request.
>
>> Example output:
>>
>>   nvme_failover: nvme0: disk=nvme0c0n1, qid=7, cmdid=4161, nsid=2,
>>     cmd=nvme_cmd_write, retries=0, flags=0x15, status=0x371
> [Severity: Low]
> Can the example output actually produce flags=0x15?  struct nvme_request
> only defines four bits in flags (NVME_REQ_CANCELLED through
> NVME_MPATH_CNT_ACTIVE, max 0x0f), and cmd_setup is stored in a separate
> bool field.
>
>> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
>> index b30b82981804a..7a18db91875f9 100644
>> --- a/drivers/nvme/host/core.c
>> +++ b/drivers/nvme/host/core.c
> [ ... ]
>
>> @@ -1155,6 +1157,8 @@ blk_status_t nvme_setup_cmd(struct nvme_ns *ns, struct request *req)
>>  	}
>>  
>>  	cmd->common.command_id = nvme_cid(req);
>> +	if (!ret)
>> +		nvme_req(req)->cmd_setup = true;
>>  	trace_nvme_setup_cmd(req, cmd);
>>  	return ret;
>>  }
> [Severity: Low]
> Can a stale cmd_setup = true survive across retries and skew the
> nvme_failover trace?
>
> On a requeued request, blk-mq keeps RQF_DONTPREP, so nvme_setup_cmd()
> skips nvme_clear_nvme_request() and cmd_setup stays true.  If
> nvme_setup_write_zeroes() zeroes the command buffer and
> nvme_setup_discard() fails, a later failover logs cmd=nvme_cmd_flush.
>
> Similarly, nvme_retry_req() requeues a request with cmd_setup still true
> after genctr was incremented, so failing over before nvme_setup_cmd()
> runs again logs the previous attempt's command_id.
>
> Setting nvme_req(req)->cmd_setup = !ret here and clearing cmd_setup in
> nvme_retry_req() would avoid both cases.
>


