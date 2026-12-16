Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1ACF606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 05:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j9wv62Ql;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=pI6AirKe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=smyK7NkXArfHuuOQEZKwqcyisGiYHEHdiGG/nW3eTKQ=; b=j9wv62QlLYGs0H
	53XcpdDKdGOBnleGwUvKH0+MMYSfFNMNlNpgztZX/tX7oULyfkx+3h2FKyrsvAvFcV0eTPY5gbqkg
	ewQwC7JnBLGQkcABEcoS3YI7ThZzWe1nW2isD9IFp0ai8pQpRuWSuZY71ASVS/RhnOo9Jq/7DEYUC
	rw8Uk7wzPcrB07r3fhM0jMP+imEz8oK6yANp6rbWWstbX5T5uUQefB6umKR+qfngrfml9nDsrBi1W
	fUbq+mA2xnB9DgmgPrphVwgcSaLA2o2IzggAI4gx85SMzVeYRfxJGZxSL3+JR+SyncGD3zOERHEwU
	gE0I3jKFAds4TPEICNwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhzC-0000000CfEV-2Kcs;
	Wed, 16 Dec 2026 05:55:34 +0000
Received: from out30-119.freemail.mail.aliyun.com ([115.124.30.119])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhzA-0000000CfDS-0aMg
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 05:55:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797400529; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=smyK7NkXArfHuuOQEZKwqcyisGiYHEHdiGG/nW3eTKQ=;
	b=pI6AirKesiHkkSn95DSovilRNq2iF20kVmOgnM7wdXvFbgk8IOxA97Xhzh/VJGK7ct5KgGUl7bfoUa3HNDAOzxbum26PtzgHrXTS6FTACKEE9rreoegEQRG25GO8eKGM+NC7XTPK7QCrowNc+DDBNpyxecNw5tmUIILCWiVmQ0E=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XHX3Stp_1797400528;
Received: from 30.178.68.239(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHX3Stp_1797400528 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 13:55:29 +0800
Message-ID: <f1891853-698b-48bd-a529-4d9884a5b5bb@linux.alibaba.com>
Date: Wed, 16 Dec 2026 13:55:27 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/5] nvme: add a tracepoint for path failover
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261216035925.3972285-1-kanie@linux.alibaba.com>
 <20261216035925.3972285-3-kanie@linux.alibaba.com>
 <sashiko-outbox-272051@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-272051@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_215532_515004_9D9DC4BF 
X-CRM114-Status: GOOD (  13.40  )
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
X-Spam-Status: No, score=-21.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/16 12:11, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] nvme: stale NVME_REQ_CMD_SETUP flag across retries skews
>   failover trace
> --
>
> commit d2bba0f0d1a3b1e62e5cf831aa9f4c54a9b13324
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvme: add a tracepoint for path failover
>
> This patch adds an nvme_failover tracepoint emitted from
> nvme_failover_req() and tracks whether a command was initialized using a
> new NVME_REQ_CMD_SETUP flag set in nvme_setup_cmd().
>
>> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
>> index b30b82981804a..a74024b40d759 100644
>> --- a/drivers/nvme/host/core.c
>> +++ b/drivers/nvme/host/core.c
>> @@ -1155,6 +1155,8 @@ blk_status_t nvme_setup_cmd(struct nvme_ns *ns, struct request *req)
>>  	}
>>  
>>  	cmd->common.command_id = nvme_cid(req);
>> +	if (!ret)
>> +		nvme_req(req)->flags |= NVME_REQ_CMD_SETUP;
>>  	trace_nvme_setup_cmd(req, cmd);
>>  	return ret;
>>  }
> [Severity: Low]
> Can NVME_REQ_CMD_SETUP stay stale across retries and skew the failover
> trace?
>
> Once nvme_setup_cmd() sets RQF_DONTPREP and NVME_REQ_CMD_SETUP,
> nvme_retry_req() requeues the request without clearing either flag.  If
> nvme_fail_nonready_command() then fails it over before nvme_setup_cmd()
> runs again, trace_nvme_failover() logs the prior attempt's command_id.
This is not a problem, we record the same command id.
>
> If a requeued REQ_OP_WRITE_ZEROES request hits
> NVME_QUIRK_DEALLOCATE_ZEROES and nvme_setup_discard() returns
> BLK_STS_RESOURCE after cmnd was zeroed, NVME_REQ_CMD_SETUP stays set and
> a later failover logs nvme_cmd_flush.
This is not right, nvme_setup_discard() returns BLK_STS_RESOURCE before cmnd is zeroed.
>
> Clearing NVME_REQ_CMD_SETUP in nvme_retry_req() and when ret is non-zero
> in nvme_setup_cmd() would avoid stale command state in the trace.

>


