Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE12606A31F
	for <linux-nvme@archiver.kernel.org>; Sun,  6 Dec 2026 18:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pqwYU/s0;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VMt+ec3r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=H3Stwdfd4WJnU0Jbs3OHRZgaIHAxUjCSC2BKf+IuRSI=; b=pqwYU/s0Pg2LBP
	xoL8Ho10COnPh852+5Z/YHgHMf43lTzq0DU+0FYTIP7gt8zG+8ha3eHXAEEfhkw0yIyE6T5Ya+TV6
	6RzkUcGkaxNYeoQxz1xUKnSVsCksasHGYC+rb3mXr+yUqas0W8vdK5YNQ3izzLxs2riHIviEdRCGd
	ioHVQfgqsiQcf5dLYkTCutKgOSd7MFEoTIfSic2rPVFQ7TLZQahNAd/Pgu/G2w7MpjSJE8vNG6/aM
	VXLSatIhOILU6G7nH4PuPbDs7npdeJP+VnT5EoUQPsmRXjopCyXDyxmUR1Q6kZVJro5C8IJWW1yZu
	W0+lE8/YiUZJxpaW7t4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGwn-00000003wUP-2H4m;
	Sun, 06 Dec 2026 18:26:53 +0000
Received: from out-55.mta0.migadu.com ([2001:41d0:1004:224b::37] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGwk-00000003wTz-3u2Z
	for linux-nvme@lists.infradead.org;
	Sun, 06 Dec 2026 18:26:52 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=AKu7GEkYyVFXOtCt9nYam+AXDKg0qXiUQ6KZUjjtrF4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796581608; v=1; x=1797186408;
 b=VMt+ec3rAPWdGiZG2VbEX9hUDLlEpQyjZHrOfe3i5YsL+2WrLxSlpDfN2kL72EcurYPsD5en
 Q5DRC/CfqtOzF3Fgii6+Udu/A6dt9Ad6gp5tC1fSFQqbTBRyO8BOMPQK/9HhZ44/bNpP2+BHbhX
 DOa025TMj+9IdL1Eaw/bkfI4=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by mta11.migadu.com with ESMTPS id 8df5bfeb0f536a53;
	Sun, 06 Dec 2026 18:26:48 +0000
X-Mizu-Trace-ID: 8df5bfeb0f536a53
X-Migadu-Flow: FLOW_OUT
Message-ID: <ec1866c2-3a54-480e-98ed-175960e92c8a@linux.dev>
Date: Sun, 6 Dec 2026 18:26:47 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 18/29] scsi-multipath: revalidate paths upon device
 unblock
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-19-john.garry@linux.dev>
 <sashiko-outbox-204059@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204059@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_102651_184034_707C3E82 
X-CRM114-Status: GOOD (  26.95  )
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

On 11/8/26 21:08, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] scsi: multipath: race in scsi_internal_device_unblock() on
>    scsi_mpath_head
> - [High] scsi: multipath: use-after-free in
>    scsi_mpath_revalidate_paths() requeue_work
> - [Medium] scsi: multipath: race in scsi_device_block() accessing
>    scsi_mpath_head
> - [Medium] scsi: multipath: premature scsi_mpath_dev publish in
>    scsi_mpath_dev_alloc()
> --
> 
> commit ed012aa632cd8957f54296618fde6fa312555b38
> Author: John Garry <john.garry@linux.dev>
> 
> scsi-multipath: revalidate paths upon device unblock
> 
> This commit adds scsi_mpath_revalidate_paths() and calls it from
> scsi_internal_device_unblock() to clear paths and requeue bios when a
> multipath SCSI device is unblocked.
> 
>> diff --git a/drivers/scsi/scsi_lib.c b/drivers/scsi/scsi_lib.c
>> index 1950034f580f4..4dbd01484b4a5 100644
>> --- a/drivers/scsi/scsi_lib.c
>> +++ b/drivers/scsi/scsi_lib.c
>> @@ -3121,6 +3121,8 @@ static int scsi_internal_device_unblock(struct scsi_device *sdev,
>>   	mutex_lock(&sdev->state_mutex);
>>   	ret = scsi_internal_device_unblock_nowait(sdev, new_state);
>>   	mutex_unlock(&sdev->state_mutex);
>> +	if ((ret == 0) && sdev->scsi_mpath_dev)
>> +		scsi_mpath_revalidate_paths(sdev->scsi_mpath_dev);
>>   
>>   	return ret;
>>   }
> 
> [Severity: High]
> Can scsi_internal_device_unblock() race with __scsi_remove_device() and
> dereference a NULL or freed scsi_mpath_head?

I don't see how we allow a scenario to in which we are removing a 
blocked device. However, again, like the previous comments, I need to 
check if we can make this more robust. Maybe we can free the scsi mpath 
head later.

> 
> Callers such as scsi_target_unblock() and scsi_host_unblock() iterate
> devices with shost_for_each_device(), which pins sdev->sdev_gendev (deferring
> scsi_device_dev_release() where sdev->scsi_mpath_dev is freed) without
> holding shost->scan_mutex.  Because sdev->state_mutex is dropped before
> calling scsi_mpath_revalidate_paths() (and
> scsi_internal_device_unblock_nowait() also returns 0 in SDEV_CANCEL),
> __scsi_remove_device() can tear down scsi_mpath_dev->scsi_mpath_head
> concurrently:
> 
> CPU0                                  CPU1
> scsi_target_unblock()
>    scsi_internal_device_unblock()
>      mutex_lock(&sdev->state_mutex)
>      scsi_internal_device_unblock_nowait()
>      mutex_unlock(&sdev->state_mutex)
>                                        __scsi_remove_device()
>                                          ...
>                                          scsi_mpath_remove_device()
>                                            scsi_mpath_remove_head()
>                                              scsi_mpath_put_head()
>                                              scsi_mpath_dev->scsi_mpath_head = NULL
>      scsi_mpath_revalidate_paths()
>        mpath_revalidate_paths(mpath_head)  <-- NULL deref or use-after-free
> 
> In scsi_mpath_revalidate_paths(), &scsi_mpath_head->mpath_head is at offset
> 0, so mpath_clear_paths() and mpath_schedule_requeue_work() dereference a
> NULL or freed mpath_head.
> 
> [Severity: Medium]
> Can scsi_internal_device_unblock() also observe a partially initialized or
> freed sdev->scsi_mpath_dev during LUN scanning?
> 
> In scsi_add_lun(), sdev is already on shost->__devices and starget->devices
> and set to SDEV_RUNNING or SDEV_BLOCK before scsi_mpath_dev_alloc() runs:
> 
> CPU0                                  CPU1
> scsi_add_lun()
>    scsi_mpath_dev_alloc()
>      scsi_multipath_sdev_init()
>        sdev->scsi_mpath_dev = scsi_mpath_dev
>                                        scsi_target_unblock()

Is it really viable to call scsi_target_unblock() when the lun is being 
probed? It does not seem viable, but I can make more robust by 
publishing sdev->scsi_mpath_dev later.

>                                          scsi_internal_device_unblock()
>                                            if (ret == 0 && sdev->scsi_mpath_dev)
>                                              scsi_mpath_revalidate_paths()
>                                                mpath_revalidate_paths(NULL)
>                                                <-- NULL pointer dereference
>      scsi_mpath_unique_lun_id()
>      ...
>      sdev->scsi_mpath_dev->scsi_mpath_head = ...
> 
> If scsi_mpath_dev_alloc() fails later at out_uninit,
> scsi_multipath_sdev_uninit() also frees sdev->scsi_mpath_dev before clearing
> the pointer, allowing a concurrent unblock to hit a use-after-free.
> 
>> diff --git a/drivers/scsi/scsi_multipath.c b/drivers/scsi/scsi_multipath.c
>> index 67e9010d54782..008bcafe73ad2 100644
>> --- a/drivers/scsi/scsi_multipath.c
>> +++ b/drivers/scsi/scsi_multipath.c
>> @@ -240,6 +240,14 @@ static int scsi_multipath_sdev_init(struct scsi_device *sdev)
>>   	return 0;
>>   }
>>   
>> +void scsi_mpath_revalidate_paths(struct scsi_mpath_device *scsi_mpath_dev)
>> +{
>> +       struct scsi_mpath_head *scsi_mpath_head = scsi_mpath_dev->scsi_mpath_head;
>> +       struct mpath_head *mpath_head = &scsi_mpath_head->mpath_head;
>> +
>> +       mpath_revalidate_paths(mpath_head);
>> +}
> 
> [Severity: High]
> Can mpath_head->requeue_work queued by scsi_mpath_revalidate_paths() run
> after scsi_mpath_head is freed?
> 
> Transport target teardown paths such as fc_starget_delete(),
> iscsi_remove_session(), and rport_dev_loss_timedout() call
> scsi_target_unblock(..., SDEV_TRANSPORT_OFFLINE) immediately followed by
> scsi_remove_target():
> 
> CPU0                                  kworker
> fc_starget_delete()
>    scsi_target_unblock()
>      scsi_internal_device_unblock()
>        scsi_mpath_revalidate_paths()
>          mpath_revalidate_paths()
>            mpath_schedule_requeue_work()
>    scsi_remove_target()
>      ...
>        scsi_mpath_remove_device()
>          scsi_mpath_put_head()
>            scsi_mpath_head_release()
>              kfree(scsi_mpath_head)
>                                        mpath_requeue_work()
>                                          spin_lock_irq(&mpath_head->requeue_lock)
>                                          <-- use-after-free
> 
> Unlike scsi_mpath_device_iopolicy_store(), which calls
> flush_work(&mpath_head->requeue_work) with a comment noting that
> requeue_work could otherwise run after mpath_head is gone, neither
> scsi_mpath_revalidate_paths() nor scsi_mpath_head_release() /
> mpath_head_uninit() flushes or cancels mpath_head->requeue_work.

We only get bios from the scsi_mpath_disk. The scsi_mpath_disk must be 
gone by the point in which the scsi_device/scsi_mpath_head is going. And 
we flush the requeue work when removing the scsi_mpath_disk - see 
mpath_put_disk()

> 
>> +
>>   void scsi_mpath_dev_clear_path(struct scsi_mpath_device *scsi_mpath_dev)
>>   {
>>          struct mpath_device *mpath_device = &scsi_mpath_dev->mpath_device;
> 
> [Severity: Medium]
> Can scsi_device_block() hit the same race against __scsi_remove_device() or
> scsi_mpath_dev_alloc() when calling scsi_mpath_dev_clear_path()?

Yes, I have commented on this previously.

> 
> drivers/scsi/scsi_lib.c:scsi_device_block() {
>      ...
> 	mutex_unlock(&sdev->state_mutex);
> 	if ((err == 0) && sdev->scsi_mpath_dev)
> 		scsi_mpath_dev_clear_path(sdev->scsi_mpath_dev);
>      ...
> }
> 
> Once scsi_device_block() drops sdev->state_mutex, __scsi_remove_device() can
> transition sdev from SDEV_BLOCK directly to SDEV_DEL and run
> scsi_mpath_remove_device(), freeing scsi_mpath_head and clearing
> scsi_mpath_dev->scsi_mpath_head before scsi_mpath_dev_clear_path()
> dereferences it in mpath_synchronize().
> 


