Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0923606A31F
	for <linux-nvme@archiver.kernel.org>; Sun,  6 Dec 2026 18:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZHRJsyFS;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TQ68BKZi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Qi+lQmBQoWhWTFSni7OiHKsHmUv9yRcjpfBdYQ+nXTw=; b=ZHRJsyFSzpYbHr
	psYRjfklJzmFIJ99Sb+YgXNytNdzGNIt9BLlg2BXkCnnMtRPUiZxkbeJCjWkKBlucmaeLj/yGz3Mp
	Vtwe1IgoP+K5paR5s/WDLnxnj7dLCf7GYH47AvD+tjU1GciJ+ES0o+xs0b7NUNHGSNnf0/BjyGf4o
	kWHhsjsWyXRknChDD+SDKUScCBIAGDRrW3/n88Cz0zu9xW5IhRNMoEIb731bKqEArSz437SQnCko/
	qQKZJdlgWLKQJ8sgvBXickI97enouulg0lVA0t41sUMSjPAnh/tnEwvIzaOlixLVFrqSVftY7F+po
	/GrOBFeKgglsmiUP8LdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGl5-00000003v6o-0O0q;
	Sun, 06 Dec 2026 18:14:47 +0000
Received: from out-55.mta1.migadu.com ([2001:41d0:203:375::37] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGl2-00000003v6Q-0dcF
	for linux-nvme@lists.infradead.org;
	Sun, 06 Dec 2026 18:14:45 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=RPwds26Sk9t9N363HxjdWfF819jT5XNXV1lwPpb7Hos=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796580882; v=1; x=1797185682;
 b=TQ68BKZi0o9Om/j2JV+zCKd54nmJX9VwazeZDohoO4MAGUbaguYnDdVTEmJP3xWOYi77vX6j
 cApSkp/BXllxcEaxRYkwZCT6GNbynYnTO8GdhvOqO3+3H7+eM3GaQMZ8QTn07Jz0/vtGBcAydYw
 M+r4mW7jXF8jqadltL7dLmO8=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by mta11.migadu.com with ESMTPS id 384c1ca17fe80ed7;
	Sun, 06 Dec 2026 18:14:41 +0000
X-Mizu-Trace-ID: 384c1ca17fe80ed7
X-Migadu-Flow: FLOW_OUT
Message-ID: <92a9f57b-55a6-4f15-844d-e9f60c5d5fae@linux.dev>
Date: Sun, 6 Dec 2026 18:14:40 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 17/29] scsi-multipath: clear path when device is
 blocked
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-18-john.garry@linux.dev>
 <sashiko-outbox-204054@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204054@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_101444_432773_C3984D0A 
X-CRM114-Status: GOOD (  22.91  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/8/26 21:06, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] scsi: multipath: UAF and NULL deref in scsi_device_block() on
>    removal race
> - [High] scsi: multipath: NULL deref and UAF in scsi_device_block()
>    during LUN scan
> --
> 
> commit 6f23ec119648804e57ce4572c175483a5109ea7a
> Author: John Garry <john.garry@linux.dev>
> 
> scsi-multipath: clear path when device is blocked
> 
> This commit introduces scsi_mpath_dev_clear_path() and calls it from
> scsi_device_block() to clear the active multipath device path when a SCSI
> device is blocked.
> 
>> diff --git a/drivers/scsi/scsi_lib.c b/drivers/scsi/scsi_lib.c
>> index 36bc995e4e250..1950034f580f4 100644
>> --- a/drivers/scsi/scsi_lib.c
>> +++ b/drivers/scsi/scsi_lib.c
> [ ... ]
>> @@ -3037,6 +3038,8 @@ static void scsi_device_block(struct scsi_device *sdev, void *data)
>>   		scsi_stop_queue(sdev);
>>   
>>   	mutex_unlock(&sdev->state_mutex);
>> +	if ((err == 0) && sdev->scsi_mpath_dev)
>> +		scsi_mpath_dev_clear_path(sdev->scsi_mpath_dev);
>>   
>>   	WARN_ONCE(err, "%s: failed to block %s in state %d\n",
>>   		  __func__, dev_name(&sdev->sdev_gendev), state);
> 
> [Severity: High]
> Can calling scsi_mpath_dev_clear_path() after dropping sdev->state_mutex
> race with __scsi_remove_device() and cause a use-after-free or NULL
> pointer dereference on the multipath head?
> 
> scsi_block_targets() iterates target devices via starget_for_each_device()
> without holding shost->scan_mutex.  Once scsi_device_block() unlocks
> sdev->state_mutex, __scsi_remove_device() can transition sdev->sdev_state
> from SDEV_BLOCK to SDEV_DEL and tear down the multipath head while
> starget_for_each_device() still holds a reference to sdev:
> 
> CPU0                                  CPU1
> scsi_device_block()
>    mutex_lock(&sdev->state_mutex)
>    __scsi_internal_device_block_nowait()
>    mutex_unlock(&sdev->state_mutex)
>                                        __scsi_remove_device()
>                                          mutex_lock(&sdev->state_mutex)
>                                          sdev->sdev_state = SDEV_DEL
>                                          mutex_unlock(&sdev->state_mutex)
>                                          ...
>                                          scsi_mpath_remove_device()
>                                            scsi_mpath_remove_head()
>                                              scsi_mpath_put_head()
>                                              scsi_mpath_dev->scsi_mpath_head = NULL
>    scsi_mpath_dev_clear_path()
>      mpath_clear_current_path()        <-- use-after-free on mpath_head
>      mpath_synchronize(mpath_head)     <-- NULL deref or use-after-free

I don't think that it is really viable that __scsi_remove_device() will 
be called when the device is blocked. This is the job of the LLDD not to 
do. However maybe we can be more robust here. See below.

> 
> Because scsi_mpath_remove_head() drops the reference on scsi_mpath_head
> and sets scsi_mpath_dev->scsi_mpath_head to NULL while leaving
> mpath_device.mpath_head dangling, mpath_clear_current_path() reads the
> freed mpath_device->mpath_head and mpath_synchronize() dereferences a NULL
> or freed mpath_head.
> 
>> diff --git a/drivers/scsi/scsi_multipath.c b/drivers/scsi/scsi_multipath.c
>> index 8e229357e62c5..67e9010d54782 100644
>> --- a/drivers/scsi/scsi_multipath.c
>> +++ b/drivers/scsi/scsi_multipath.c
>> @@ -240,6 +240,16 @@ static int scsi_multipath_sdev_init(struct scsi_device *sdev)
>>   	return 0;
>>   }
>>   
>> +void scsi_mpath_dev_clear_path(struct scsi_mpath_device *scsi_mpath_dev)
>> +{
>> +       struct mpath_device *mpath_device = &scsi_mpath_dev->mpath_device;
>> +       struct scsi_mpath_head *scsi_mpath_head = scsi_mpath_dev->scsi_mpath_head;
>> +       struct mpath_head *mpath_head = &scsi_mpath_head->mpath_head;
>> +
>> +       if (mpath_clear_current_path(mpath_device))
>> +               mpath_synchronize(mpath_head);
>> +}
>> +
>>   static void scsi_mpath_clone_end_io(struct bio *clone)
>>   {
>>   	struct bio *master_bio = clone->bi_private;
> 
> [Severity: High]
> What prevents scsi_device_block() from calling scsi_mpath_dev_clear_path()
> while scsi_mpath_dev_alloc() is still initializing or freeing
> sdev->scsi_mpath_dev during LUN scanning?

Again, I don't think that this is a viable scenario. I need to see if 
scsi_device_block() can avoid the mpath_clear_current_path() call to 
just keep sashiko quiet now and in future.

> 
> sdev is already linked onto starget->devices and set to SDEV_RUNNING in
> scsi_add_lun() before scsi_mpath_dev_alloc() runs.  Inside
> scsi_mpath_dev_alloc(), scsi_multipath_sdev_init() publishes
> sdev->scsi_mpath_dev before scsi_mpath_head and mpath_device.mpath_head
> are populated, and the error path in scsi_multipath_sdev_uninit() frees
> sdev->scsi_mpath_dev before clearing the pointer:
> 
> CPU0                                  CPU1
> scsi_add_lun()
>    scsi_mpath_dev_alloc()
>      scsi_multipath_sdev_init()
>        sdev->scsi_mpath_dev = ...
>                                        scsi_block_targets()
>                                          ...
>                                          scsi_device_block()
>                                            scsi_mpath_dev_clear_path()
>                                              mpath_clear_current_path()
>                                                mpath_head->current_path[node]
>                                                <-- NULL pointer dereference
>      ...
>      sdev->scsi_mpath_dev->mpath_device.mpath_head = ...
> 
> If scsi_mpath_dev_alloc() fails (for example when a LUN has no VPD page 83
> device ID) and calls scsi_multipath_sdev_uninit(), a concurrent
> scsi_device_block() also risks a use-after-free on sdev->scsi_mpath_dev.
> 


