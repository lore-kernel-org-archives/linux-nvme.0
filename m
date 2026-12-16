Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA4A1606A326
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 02:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B7cYopi8;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=rv0nxDSO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TGHjYpibi1TAu9ZX/QPWmdQwkg+9TiB/3DKq/4Jq3ow=; b=B7cYopi8lkfBjl
	93TrRogj3Zy65dc6Ti3FLCk3caKyAnU/1ZwYE2V6XR0K28nxM2U0mKrB8ZFUAnGT+R7NAYPu80ejd
	Rj7fPVLQKevNiy6fq9pqaqL2tuP8/l6j2hBvMXYaXY64Mh5ht8uIde0JX2sPM++RjktJde+qjZ9um
	3O0VqVlnnp9y2pfKj1Gfwoq00OFI9bRBDsZOv6jakoaAoYSHJ5pRh5xnA/gvmHKyQQQWtIpOnXKk/
	2vMuS592WuqEdj0AnMw4z+3h8fbt9ZXSzihXgoezJdJb8DDxDDSPvcZEf4d6t34K107Dqvq9zzb6T
	gcKHB4aRkIwhflq34HJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdeXp-0000000C5Q8-1c1W;
	Wed, 16 Dec 2026 02:15:05 +0000
Received: from out30-130.freemail.mail.aliyun.com ([115.124.30.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdeXm-0000000C5PH-1Qfj
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 02:15:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797387300; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=TGHjYpibi1TAu9ZX/QPWmdQwkg+9TiB/3DKq/4Jq3ow=;
	b=rv0nxDSOPekMTY2uvVkpj6uHRpu2317vCFTMXTmsBzgdEjudWYnT3+1kE1rx8I4gn9aahI8rjW1H87DF6VwA2qm5fLhH+aFwJBpBnybY8wes95ifGTerBwjo43544zcZKJQHnHQD9dtNpkkG0M/U8LZikwRp+Xwc6akF7oqE8ik=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHVwbcL_1797387298;
Received: from 30.178.68.239(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHVwbcL_1797387298 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 10:14:59 +0800
Message-ID: <9312cea7-7aef-4235-ae3b-61cef161aedc@linux.alibaba.com>
Date: Wed, 16 Dec 2026 10:14:58 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] nvme: trace controller state changes and multipath
 events
To: Nilay Shroff <nilay@linux.ibm.com>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
 Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261215022517.1518639-1-kanie@linux.alibaba.com>
 <d08f6e3e-150d-4d79-a32e-8d09c781d370@linux.ibm.com>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <d08f6e3e-150d-4d79-a32e-8d09c781d370@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_181502_568404_509CF0B9 
X-CRM114-Status: GOOD (  16.01  )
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
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/15 15:57, Nilay Shroff 写道:
> On 12/15/26 7:55 AM, Guixin Liu wrote:
>> The existing nvme tracepoints follow a command from submission to
>> completion.  They do not record controller state changes, and neither
>> the ANA state of a path nor a failover to another path is visible in
>> the trace.  When I/O stalls or is requeued, a reset, a reconnect, a
>> path going inaccessible or a failover has to be found in the kernel
>> log and matched up with the completion events by hand.
>>
>> Patch 1 adds a nvme_ctrl_state event, emitted by nvme_change_ctrl_state()
>> for every successful transition.  Patch 2 adds a nvme_failover event,
>> emitted by nvme_failover_req() with the status that triggered the
>> failover, the failing path and the command.  Patch 3 adds an
>> nvme_ana_state event, emitted whenever the ANA state of a namespace
>> path changes.
>>
>
> I think adding trace events for state changes listed above look good.
> However when you are at it, can we also have a trace event added for
> the case when either there's no _usable_ path left and hence we requeue
> the bio or we force fail bio when no paths are available in
> nvme_ns_head_submit_bio()? Of course, no worries if you don't have the
> bandwidth to take this on. However, if this sounds reasonable to everyone,
> I can send a separate patch for this.
OK, I will add a patch to do this.

Best Regards,
Guixin Liu
>
> Thanks,
> --Nilay


