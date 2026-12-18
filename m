Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45AEE606A33E
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 02:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HHSe9HsG;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Tex5BV5t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/YxDP1E7dN1hBph4B72gkqez2FkT0NvSP48W8/TyLt8=; b=HHSe9HsGaGxIRr
	dgOqFxTA+l/pHHesZd24NVq5RqA8/Ql+314JqQ6hG4dRVo0b0H3w11OxZlNXENKbpUd7jvz/GOq7O
	jBTUQ7v5eropQ5j9ohdjhC/lOezdIi9Bxb3284fk/gSJt8FxoEh6aiUquhTjjdZZm/yn8aRL+mLg2
	JUWkqN6mY9+Vn1LFSXzFsAlAXadd3qW2pGWBZTcjS08Ya3hOcNq+fKibYva4eEaMETVxpjJZwbeJp
	N1k23ySy9vSnGT8c1WU3DQL8XBRj5FM3pOXF3hILw2BtWLK+nObLwwBmvDS/8cklW01/QuFqJrVnT
	dBvEUWStsAmCNbuAMhYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNld-000000011kc-3uxG;
	Fri, 18 Dec 2026 02:32:21 +0000
Received: from out30-110.freemail.mail.aliyun.com ([115.124.30.110])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNlZ-000000011jb-0zwB
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 02:32:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797561134; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=/YxDP1E7dN1hBph4B72gkqez2FkT0NvSP48W8/TyLt8=;
	b=Tex5BV5tgjYeOeJvhqbF60GBTO0TsrYhacTnnqABi356U27cEn7r1yXJ54BETK9DSVwFlX6HtvD/g5/8wS/0lNufxOiqCUrmIlW9eHXvCyQuTrAqrtD3HgXaajK7JIjMtnHqPrSOJWi392M/FGDB2pmZrsC41NgYJpReqGANEZs=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R671e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHd2qh4_1797561132;
Received: from 30.178.69.18(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHd2qh4_1797561132 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 10:32:13 +0800
Message-ID: <d7135701-3ab2-40d9-acc7-2abada780f90@linux.alibaba.com>
Date: Fri, 18 Dec 2026 10:32:12 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/5] nvme: multipath: serialize the ANA state update of
 a namespace path
To: Nilay Shroff <nilay@linux.ibm.com>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
 Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261217094709.2815517-1-kanie@linux.alibaba.com>
 <20261217094709.2815517-4-kanie@linux.alibaba.com>
 <5cc645a7-2033-4860-80aa-e85b2bc50bc9@linux.ibm.com>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <5cc645a7-2033-4860-80aa-e85b2bc50bc9@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_183219_316203_D53D2C41 
X-CRM114-Status: GOOD (  30.70  )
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
X-Spam-Status: No, score=-26.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/17 19:13, Nilay Shroff 写道:
> On 12/17/26 3:17 PM, Guixin Liu wrote:
>> The ANA state of a namespace path is written from two places: by the
>> ANA log update, which runs with ctrl->ana_lock held, and by
>> nvme_mpath_add_disk(), which looks the state up under the lock but
>> applies it after releasing the lock.  When a namespace is added while
>> an ANA log update is in flight, nvme_mpath_add_disk() can overwrite
>> the newer state with the one from its earlier lookup.  It also clears
>> the pending flag of the path after the state is visible, so that a
>> flag set by nvme_failover_req() for I/O that failed on the new state
>> is cleared again before the ANA log is read.
>>
>> Write the state and clear the pending flag under ctrl->ana_lock in
>> nvme_mpath_add_disk() as well.  Only these two are written there:
>> nvme_mpath_set_live() can issue I/O to the namespace, and holding the
>> lock across that I/O deadlocks scan_work against the ANA log update,
>> so the path is activated for the new state after the lock is
>> released.
>>
>> Fixes: 489dd102a2c7 ("nvme-multipath: fix deadlock between ana_work and scan_work")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
>> ---
>> Found by code inspection and reported by Sashiko AI review.  The
>> window between the lookup and the update in nvme_mpath_add_disk() is
>> too short to hit without help, so the reproduction below adds a
>> test-only 500 ms sleep right after the lookup.
>>
>> Reproduced in a QEMU guest against an nvmet-tcp target with one
>> subsystem exported on two TCP ports and connected twice.  A namespace
>> was added to the subsystem, rescan was triggered on both controllers,
>> and 200 ms later the ANA state of one port was switched to
>> inaccessible.  Without this patch the ANA log update set the new path
>> to NVME_ANA_INACCESSIBLE while nvme_mpath_add_disk() slept, and
>> nvme_mpath_add_disk() then overwrote it with the NVME_ANA_OPTIMIZED
>> state of its earlier lookup.  The nvme_ana_state event recorded the
>> overwrite as
>>
>>    nvme0: disk=nvme0c0n3, nsid=3, grpid=1,
>>      NVME_ANA_INACCESSIBLE -> NVME_ANA_OPTIMIZED
>>
>> and the path stayed optimized until the next ANA log update.  With
>> this patch and the same sleep, placed after the state update, the
>> event recorded only
>>
>>    nvme0: disk=nvme0c0n3, nsid=3, grpid=1,
>>      NVME_ANA_OPTIMIZED -> NVME_ANA_INACCESSIBLE
>>
>> Both results were the same in two runs.
>>
>> Tested in a QEMU guest against an nvmet-tcp target with one subsystem
>> exported on two TCP ports and connected twice.  fio wrote to the
>> multipath device while a namespace was added to the subsystem and the
>> ANA state of a port was switched, and while a controller was reset and
>> deleted.  A namespace added while one port was in the change state
>> came up once its path on the other port was live and passed reads and
>> writes, and I/O continued on the other path while a controller was
>> reset.
>> ---
>>   drivers/nvme/host/multipath.c | 28 +++++++++++++++++++++++-----
>>   1 file changed, 23 insertions(+), 5 deletions(-)
>>
>> diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
>> index cab93fbb903d6..685363243d002 100644
>> --- a/drivers/nvme/host/multipath.c
>> +++ b/drivers/nvme/host/multipath.c
>> @@ -905,12 +905,23 @@ static int nvme_parse_ana_log(struct nvme_ctrl *ctrl, void *data,
>>       return 0;
>>   }
>>   -static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
>> +/*
>> + * Must be called with ctrl->ana_lock held, so that the state and the pending
>> + * flag are changed together and not interleaved with the ANA log update.
>> + */
>> +static void nvme_set_ns_ana_state(struct nvme_ana_group_desc *desc,
>>           struct nvme_ns *ns)
>> +        __must_hold(&ns->ctrl->ana_lock)
>
> Adding a context annotation to the function is certainly useful. However, I believe
> we should also annotate the ANA-related fields in struct nvme_ctrl and struct nvme_ns
> with __guarded_by(&ctrl->ana_lock). This would allow the Clang context analyzer to
> validate the locking requirements when these fields are accessed or modified.
>
> Additionally, when I compiled this change with Clang, I encountered the following error:
>
> drivers/nvme/host/multipath.c:998:4: error: calling function 'nvme_set_ns_ana_state' requires holding mutex 'ns->ctrl->ana_lock' exclusively [-Werror,-Wthread-safety-precise]
>   998 |                         nvme_set_ns_ana_state(desc, ns);
>       |                         ^
> drivers/nvme/host/multipath.c:998:4: note: found near match 'ctrl->ana_lock'
>
> This error occurs because the context analyzer cannot correlate locks accessed through
> different nested pointers. Specifically, nvme_update_ana_state() is annotated with
> __must_hold(&ctrl->ana_lock), whereas nvme_set_ns_ana_state() is annotated with
> __must_hold(&ns->ctrl->ana_lock).
>
> Although ctrl->ana_lock and ns->ctrl->ana_lock refer to the same lock in this call
> path, the analyzer cannot establish that relationship and treats them as distinct
> locks. So to fix this you may consider adding an additional struct nvme_ctrl * parameter
> to nvme_set_ns_ana_state() and then annotate nvme_set_ns_ana_state() with
> __must_hold(&ctrl->ana_lock) instead of __must_hold(&ns->ctrl->ana_lock).
Right, I will fix this in v5, thanks.
>
> Moreover, as this series is supposed to add various tracing events, I am not
> sure whether this change should rather be considered in a separate patch.
I think so, I will separate this in v5.

Best Regards,
Guixin Liu
> Thanks,
> --Nilay


