Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD994606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 25 Dec 2026 01:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d7T1xlVF;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oHbr98wR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fNr6IXIhsoXvIDNrRv3UmcO8MpKMXkmHXkevAlyxd5c=; b=d7T1xlVF7B9Rfl
	kvFY86gLaqy9R3zr8KuiCiNs0K5Meq3dc1phGZLS4rhXy2ycRVOtDUtRn3VxvGiGwl+8XbuZEoe/I
	mFX+9w+rxVAcqrsBzX3qphcOUIZLP96RlDtlY+aeJ3pHqwEiwHMAMph6LWhBCrnrbqVxBrsTE4fjT
	nRALd61/mMnj+JaIYSOGOHx1g1NQVgCDzPiMc4Xy02emva9EUOQ+mB4XVWgVExjzIK/wvTKVFsr6q
	xgsG+eyzPq0Krs5xyvcm6po9nfLt1P9YJyReuYRXxxS+9XO1ojpJh8za4OrADIP6LXKENxiu/AS35
	BwFY5qMiwoL4K5wjUMIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xguXR-0000000FtU3-2ffl;
	Fri, 25 Dec 2026 01:56:09 +0000
Received: from out30-112.freemail.mail.aliyun.com ([115.124.30.112])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xguXM-0000000FtTf-1is4
	for linux-nvme@lists.infradead.org;
	Fri, 25 Dec 2026 01:56:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798163758; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=fNr6IXIhsoXvIDNrRv3UmcO8MpKMXkmHXkevAlyxd5c=;
	b=oHbr98wR57JBqFzrUhDc5JPm5DqjC/SBJwQmDPug54H17QNzMPiTBgfGlYixeKsLeLWMqqsqEaSKQVHYgiZvzKVBTnaJo4G3y+WZqmC5FvIUISC2MiZS4YkDgDPgAhBt6j9r+BjufOUiQx2dGrOHtq974m/CnRwqg/ScWLEWts8=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068066194;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XIYhYXl_1798163756;
Received: from 30.178.68.118(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XIYhYXl_1798163756 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 25 Dec 2026 09:55:57 +0800
Message-ID: <98908b51-62b4-4291-9953-53f641439225@linux.alibaba.com>
Date: Fri, 25 Dec 2026 09:55:54 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] nvme: handle sanitize asynchronous events
To: Keith Busch <kbusch@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Nilay Shroff <nilay@linux.ibm.com>,
 Daniel Wagner <dwagner@suse.de>, Hannes Reinecke <hare@suse.de>,
 linux-nvme@lists.infradead.org
References: <20261224094732.2312887-1-kanie@linux.alibaba.com>
 <ay1MlBQ7Uw832RbV@kbusch-mbp>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <ay1MlBQ7Uw832RbV@kbusch-mbp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_175605_658663_76360FD5 
X-CRM114-Status: GOOD (  13.28  )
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



在 2026/12/25 00:47, Keith Busch 写道:
> On Thu, Dec 24, 2026 at 05:47:30PM +0800, Guixin Liu wrote:
>> More and more NVMe drives and storage devices support the sanitize
>> operation and need the host to handle the sanitize asynchronous events.
>> Sanitize completion is reported as an I/O Command Specific Status event
>> (AET 6), with the sanitization target NSID in CQE Dword 1.  The driver
>> currently treats CSS events as opaque and never reads the Sanitize
>> Status log, so the event stays pending and the controller keeps that
>> event type masked.
>>
>> Add the event and log page definitions, then read the Sanitize Status
>> log page with RAE cleared from a dedicated work item and report the
>> result.  The completion path runs in interrupt context, so it only
>> stores the NSID and queues the work while the controller is live.  The
>> work is cancelled in nvme_stop_ctrl() before the transport tears down
>> the admin queue.
> The driver already re-arms the AER and forwards CSS events to userspace
> as an NVME_AEN uevent. Reading the Sanitize Status log and clearing the
> event belongs to whoever issued the sanitize, so a udev rule or libnvme,
> not the kernel. If the event stays masked, the fix is a userspace
> handler. I'm not planning to take this.
OK, I will move this to userspace. 

One thing to confirm is that the current NVME_AEN uevent only carries CQE Dword 0;
the sanitization target NSID in Dword 1 is dropped by nvme_aen_uevent().
Would adding the event-specific parameter to the uevent environment be acceptable
as a small kernel-side enabler, so a udev/libnvme handler can read the right
namespace's Sanitize Status log?

Best Regards,
Guixin Liu


