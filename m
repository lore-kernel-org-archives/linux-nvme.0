Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD08606A337
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 09:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nEvwBgxF;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ZsT1rcQb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=87gBBJFSMsk+vv6GchT8b8xnRHosr6QBLVbMccHPGew=; b=nEvwBgxFDvEvQO
	2wb6TjAlHFzo23WI5z8DnqYfLOY1F4lRZceSmhyP8Fco8aEO1MteQqtsnPq+w660YPD+RGtilB2Of
	YVJBBLSYFal054w03EjLlt9mb++JtObH/eSuCOJjkUZJEfBafo+kQHE3qjOcQSBeFgoYnylzzcdYw
	BdFhvLRodDgmB+dd3LijOYViVWoOtQHuz8rM7W2pEx46hFHlzuL8Vb0YseyJRXnLsg6ge29X9sed0
	UrVFtAVYgrhiQ8jI9MvXCr+czY8FNxzSHcTrhTTyLdJBs8mo70YkANBLz8sGw4BSkQVYttpoCdZ+h
	o+/ESqMVFMk1mcn1rqdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZdh-00000007bFN-1rre;
	Mon, 21 Dec 2026 09:25:05 +0000
Received: from out30-111.freemail.mail.aliyun.com ([115.124.30.111])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZde-00000007bEL-0kc6
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 09:25:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797845096; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=87gBBJFSMsk+vv6GchT8b8xnRHosr6QBLVbMccHPGew=;
	b=ZsT1rcQbJJnUh0bFJZrTb9I4MKct75eq6JSVtibHIHd7wAYz+HYWIzvf5zE++wjfsv4GPQPWZmuhZgmTG1YN9JfZTdPR7TazbKm2+4Xe1tTxpHSFtoaeQWYFxlPh5b6DeKSQTee5oH33gcGm3CiKA4Nfn9z0Rvw4gPLHADk4rWc=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R841e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHqBi5k_1797845094;
Received: from 30.178.69.141(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHqBi5k_1797845094 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 17:24:55 +0800
Message-ID: <acc9e9ae-f1a5-473a-b544-e510242cc1d3@linux.alibaba.com>
Date: Mon, 21 Dec 2026 17:24:54 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] nvme: multipath: serialize the ANA state update of a
 namespace path
To: Nilay Shroff <nilay@linux.ibm.com>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
 Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261218100034.1682986-1-kanie@linux.alibaba.com>
 <7f6fb3bd-2d19-4e20-b116-e9f5054f3fb2@linux.ibm.com>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <7f6fb3bd-2d19-4e20-b116-e9f5054f3fb2@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_012502_557712_E7B0E873 
X-CRM114-Status: GOOD (  20.64  )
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/21 14:55, Nilay Shroff 写道:
> On 12/18/26 3:30 PM, Guixin Liu wrote:
>> The ANA state of a namespace path is written from two places: by the
>> ANA log update, which runs with ctrl->ana_lock held, and by
>> nvme_mpath_add_disk(), which looks the state up under the lock but
>> applies it after releasing the lock.  A namespace is linked into its
>> controller before nvme_mpath_add_disk() is reached, so an ANA log
>> update can assign the state of the new path in between.
>> nvme_mpath_add_disk() then overwrites that state with the one from its
>> earlier lookup, which also relies on the group id from Identify and is
>> stale once the namespace has moved to another group.  And it clears
>> NVME_NS_ANA_PENDING, which nvme_failover_req() may have set in the
>> meantime for I/O that already failed on the path.
>>
>> Until the next ANA log update I/O is sent to the path although it is
>> inaccessible, and every command fails with an ANA status and has to be
>> retried on another path.
>>
>> Store the state under ctrl->ana_lock in nvme_mpath_add_disk() as well,
>> and only if the path has no state yet.  A state assigned by the log
>> update is kept together with the pending flag, which only the log
>> update clears.  The part that can issue I/O to the path stays outside
>> the lock: calling nvme_mpath_set_live() with ctrl->ana_lock held
>> deadlocks scan_work against the ANA log update.
>
> Shouldn't this patch be based on the following patch?
> https://lore.kernel.org/all/20261204070041.3602839-1-kanie@linux.alibaba.com/
>
> It looks like the changes introduced by that patch may affect this fix, so
> you may want to rebase or update this patch on top of it. I see currently
> the above patch is applied to nvme-7.5-staging branch.
Yes, in v2, I will base on nvme-7.5-staging branch.
>
> Moreover, as I suggested earlier, I think we should add __guarded_by(&ana_lock) 
> annotations to the relevant ANA fields in struct nvme_ctrl and struct nvme_ns to
> make the locking requirements explicit. No worries, though. I'll send a separate
> patch to add these annotations once this patch is merged upstream.
I think it's better to send a separate patch for __guarded_by(&ana_lock) annotations,
it would be great if you cloud do that.

Best Regards,
Guixin Liu
>
> Thanks,
> --Nilay


