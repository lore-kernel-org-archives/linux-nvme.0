Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D528B606A33A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 05:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h6DbeB1/;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=RvZKy1T+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hN2OluNVj5vASK7hGZCaSnV9TSKQnDhFd0/tPA0KAPw=; b=h6DbeB1/BJkFe+
	+mdMK9Ps8Hu2NpNvlp6gIVbreoS5Hnm1ba5ifHCggmE1FUT4xX9m0tT34zd4rO5HT/eAV37DGaXUB
	dEhjblMp+5B0d+YTmgCySE1RRYn2PVkJWOvuvhqHEPDzXIl1tnbgadCarYHc1iDZHRx7a/0jeLfzr
	YKbsStw4D2cLhK0aOdAagYFR5rfkxSbBgcZubwsryHlzaSztRf5kdsjSLU9Vvrl2HuuilFuDny+YP
	3CRCgSPIxss8hGQdzcO2Oxgvj+fra4EqPHB50yFrmMgPo1Qrh48Qa1mNvGAc/nrvy3KCZPm1J9J5B
	wPCrQWbHOKYV8HUEp53Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYd9f-0000000AJpA-3HKb;
	Wed, 02 Dec 2026 05:45:23 +0000
Received: from out30-130.freemail.mail.aliyun.com ([115.124.30.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYd9b-0000000AJoO-0MHn
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 05:45:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796190316; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=hN2OluNVj5vASK7hGZCaSnV9TSKQnDhFd0/tPA0KAPw=;
	b=RvZKy1T+VN0V2Z4On+3tiCOvRSYcrFWTBOVqY+QvhjIoH/ohcO+2olEmiGLXLLyp4Aav5NmZVvh1eLYMOUwTSj/003fL6ZL6hW/3LWVt6l9bRQe6cam0xYh45lTzlx5yCdtPpDoMV2jRBiAp0tRCfVCt15vlVznq77uPEbbqW2Y=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R211e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=2;SR=0;TI=SMTPD_---0XG6zg.K_1796190315;
Received: from 30.178.67.223(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XG6zg.K_1796190315 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 13:45:15 +0800
Message-ID: <a8369117-975b-496a-834a-5a6e919ebce6@linux.alibaba.com>
Date: Wed, 2 Dec 2026 13:45:14 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] nvmet: snapshot the passthru command before
 completing the request
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
References: <20261202034707.3844378-1-kanie@linux.alibaba.com>
 <20261202034707.3844378-4-kanie@linux.alibaba.com>
 <sashiko-outbox-244819@kernel.org>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-244819@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_214521_639115_6F19F6BD 
X-CRM114-Status: GOOD (  16.58  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/2 11:59, sashiko-bot@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] nvmet: premature nvmet_req_complete() in
>   nvmet_passthru_execute_cmd_work()
> --
>
> commit 188f07fd6a69f723caceb270fb65872dac163f43
> Author: Guixin Liu <kanie@linux.alibaba.com>
>
> nvmet: snapshot the passthru command before completing the request
>
> This commit copies req->cmd onto the stack before nvmet_req_complete() in
> nvmet_passthru_execute_cmd_work() so nvme_passthru_end() does not read
> req->cmd after the target request may have been freed.
>
>> diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
>> index 32ae4b6b59bf0..791540bc8fce0 100644
>> --- a/drivers/nvme/target/passthru.c
>> +++ b/drivers/nvme/target/passthru.c
>> @@ -226,6 +226,7 @@ static void nvmet_passthru_execute_cmd_work(struct work_struct *w)
>>  	struct request *rq = req->p.rq;
>>  	struct nvme_ctrl *ctrl = nvme_req(rq)->ctrl;
>>  	struct nvme_ns *ns = rq->q->queuedata;
>> +	struct nvme_command cmd;
>>  	u32 effects;
>>  	int status;
>>  
>> @@ -247,12 +248,19 @@ static void nvmet_passthru_execute_cmd_work(struct work_struct *w)
>>  	} else if (status < 0)
>>  		status = NVME_SC_INTERNAL;
>>  
>> +	/*
>> +	 * nvmet_req_complete() may free req synchronously (e.g. the loop
>> +	 * transport), so snapshot the command for nvme_passthru_end(),
>> +	 * which must run after completion to avoid deadlocking against a
>> +	 * concurrent reset.
>> +	 */
>> +	cmd = *req->cmd;
>>  	req->cqe->result = nvme_req(rq)->result;
>>  	nvmet_req_complete(req, status);
>>  	blk_mq_free_request(rq);
>>  
>>  	if (effects)
>> -		nvme_passthru_end(ctrl, ns, effects, req->cmd, status);
>> +		nvme_passthru_end(ctrl, ns, effects, &cmd, status);
>>  }
> [Severity: Medium]
> Should nvmet_req_complete(req, status) be moved after
> nvme_passthru_end() instead of copying req->cmd?
>
> Commit bc8fb906b0ff ("nvme: handle effects after freeing the request")
> required nvme_passthru_end() to run after blk_mq_free_request(rq) so the
> host request rq transitions to MQ_RQ_IDLE before flush_work(&ctrl->scan_work)
> waits on a quiesced admin queue during a reset of ctrl.  It did not require
> nvmet_req_complete() to run before nvme_passthru_end().
>
> Calling nvmet_req_complete() early drops passthru->ref via
> __nvmet_req_complete() -> nvmet_put_passthru_ref() while ctrl is still in
> use, and signals completion to the initiator while ctrl is still frozen or
> before ctrl->scan_work has finished updating namespaces:
>
> CPU0 (nvmet_wq)                   CPU1
> nvmet_passthru_execute_cmd_work()
>   nvmet_req_complete(req, status)
>     ...
>       nvmet_put_passthru_ref()
>                                   __nvmet_passthru_ctrl_disable()
>                                     wait_for_completion(&passthru->disable_done)
>                                     ...
>                                     nvme_put_ctrl(passthru->ctrl)
>   blk_mq_free_request(rq)
>                                   /* host ctrl removal frees ctrl */
>   nvme_passthru_end(ctrl, ...)    <-- use-after-free on ctrl
>
> Moving nvmet_req_complete(req, status) after blk_mq_free_request(rq) and
> nvme_passthru_end() avoids the reset deadlock on rq, keeps req->cmd and
> passthru->ref alive across nvme_passthru_end(), and completes the target
> request only after command effects have been applied.
This is better than mine, changed in v2.
>


