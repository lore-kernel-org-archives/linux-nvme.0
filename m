Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2E4606A31F
	for <linux-nvme@archiver.kernel.org>; Sun,  6 Dec 2026 18:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1twUXuYp;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KLvQUQxV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=q3VdfrPzsNGDawLqInLIZEUleAdtZZYreRINbf7c1/4=; b=1twUXuYp6tEWfg
	iAgkcIfinDg1/x6ZiRS1mXxKC5ysddgUw/PDikU8jjMFCFfyrcgYew6BgEbn6oE9RtqBlr19yfeeV
	Mq02wIu5VvAd7V2nsw1gWSf+NC16DUSDvJTenECzYT731DXkVId7TVdZ0/KTphk2FFUS7s7RedZZt
	YctUm5MJdbDUv9X5ItPq4MJO+ttoWOuwnZWzrGpGNiHidOP/gsrwXWYrJ8z4GEC33OTAJkNrapY8Y
	wMX35FN1zbcBmXwizOEElpSyLdg8gDprKt0MTDqE2M0OWLXiFV9DPLUgARzCTL8xmg2fPVLRQGo+S
	kpVp6WgGifD/8eHBPaSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaHPE-00000003yNM-3S5g;
	Sun, 06 Dec 2026 18:56:16 +0000
Received: from out-40.mta0.migadu.com ([2001:41d0:1004:224b::28] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaHP8-00000003yMy-0E5k
	for linux-nvme@lists.infradead.org;
	Sun, 06 Dec 2026 18:56:15 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=qG/cK4fpI9i6ZgR+B5n8PuLsezYHgtPDPcR5G0nWjIE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796583366; v=1; x=1797188166;
 b=KLvQUQxVKeA6z7kE2V3zxSwYxefIXHX54oNINdPkWx0DrTDQZ+04mmQdivhcuOTGQh4HOISu
 wK9rncGj1NOTGvHiATWH7dwx0e7u6ob2hGGacgAnDJjSFO9qkpF2V/oV0QHDMqtDQ+7cbXjS8ye
 Yqwo1TP8r9Ma5cB5bofymo6Y=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by mta11.migadu.com with ESMTPS id 82cfa5d299d7689a;
	Sun, 06 Dec 2026 18:56:06 +0000
X-Mizu-Trace-ID: 82cfa5d299d7689a
X-Migadu-Flow: FLOW_OUT
Message-ID: <ee767fdb-c228-49ea-a72d-14ca6940fc54@linux.dev>
Date: Sun, 6 Dec 2026 18:56:05 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 21/29] scsi-multipath: add
 scsi_mpath_{start,end}_request()
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-22-john.garry@linux.dev>
 <sashiko-outbox-204075@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204075@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_105611_164361_6217D0A5 
X-CRM114-Status: GOOD (  20.41  )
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

On 11/8/26 21:28, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] scsi: multipath: premature bio completion in
>    scsi_mpath_end_request()
> - [Medium] scsi-multipath: mismatched bdev I/O accounting in
>    scsi_mpath_end_request()
> --
> 
> commit 29255340e39c30a34f5cb1da674871fdd2c627ea
> Author: John Garry <john.garry@linux.dev>
> 
> scsi-multipath: add scsi_mpath_{start,end}_request()
> 
> This commit adds scsi_mpath_start_request() and scsi_mpath_end_request()
> to track per-host active multipath requests for the queue-depth I/O policy
> and perform block device I/O accounting on multipath requests.
> 
>> diff --git a/drivers/scsi/scsi_multipath.c b/drivers/scsi/scsi_multipath.c
>> index 2f47c39d82936..93a4545f1dbf7 100644
>> --- a/drivers/scsi/scsi_multipath.c
>> +++ b/drivers/scsi/scsi_multipath.c
>> @@ -545,6 +545,75 @@ void scsi_mpath_put_head(struct scsi_mpath_head *scsi_mpath_head)
>>   }
>>   EXPORT_SYMBOL_GPL(scsi_mpath_put_head);
>>   
>> +void scsi_mpath_start_request(struct request *req)
>> +{
>> +	struct scsi_cmnd *scmd = blk_mq_rq_to_pdu(req);
>> +	struct scsi_device *sdev = scmd->device;
>> +	struct scsi_mpath_device *scsi_mpath_dev = sdev->scsi_mpath_dev;
>> +	struct scsi_mpath_head *scsi_mpath_head =
>> +				scsi_mpath_dev->scsi_mpath_head;
>> +	struct bio *clone = req->bio, *master;
>> +	struct mpath_head *mpath_head = &scsi_mpath_head->mpath_head;
>> +	struct gendisk *disk = mpath_head->disk;
>> +
>> +	if (mpath_qd_iopolicy(&scsi_mpath_head->iopolicy) &&
>> +	    !(scmd->flags & SCMD_MPATH_CNT_ACTIVE)) {
>> +		struct Scsi_Host *shost = sdev->host;
>> +
>> +		atomic_inc(&shost->mpath_nr_active);
>> +		scmd->flags |= SCMD_MPATH_CNT_ACTIVE;
>> +	}
>> +
>> +	if (blk_rq_is_passthrough(req) || !blk_queue_io_stat(disk->queue))
>> +		return;
>> +
>> +	if (!clone) {
>> +		scmd->flags &= ~SCMD_MPATH_IO_STATS;
>> +		return;
>> +	}
>> +
>> +	if (scmd->flags & SCMD_MPATH_IO_STATS)
>> +		return;
>> +
>> +	master = clone->bi_private;
>> +
>> +	scmd->flags |= SCMD_MPATH_IO_STATS;
>> +	scmd->start_time = bdev_start_io_acct(master->bi_bdev, req_op(req),
>> +				jiffies);
>> +	scmd->start_bytes = blk_rq_bytes(req);
>> +}
>> +
>> +bool scsi_mpath_end_request(struct request *req, blk_status_t error,
>> +				unsigned int nr_bytes)
>> +{
>> +	struct scsi_cmnd *scmd = blk_mq_rq_to_pdu(req);
>> +	struct scsi_device *sdev = scmd->device;
>> +	struct block_device *bi_bdev = NULL;
>> +
>> +	if (scmd->flags & SCMD_MPATH_IO_STATS) {
>> +		struct bio *clone = req->bio, *master = clone->bi_private;
>> +
>> +		bi_bdev = master->bi_bdev;
>> +	}
> 
> [Severity: Medium]
> Can scsi_mpath_start_request() and scsi_mpath_end_request() account I/O
> against different block_device structures when a merged request completes
> partially?
> 
> scsi_mpath_clone_bio() directs all clone bios to the underlying path
> disk's part0 while storing the original bio in clone->bi_private.
> Contiguous clone bios from adjacent partitions on mpath_head->disk can
> therefore be merged into a single request on sdev->request_queue.
> 
> When that request starts, scsi_mpath_start_request() calls
> bdev_start_io_acct() on the first bio's master->bi_bdev and sets
> SCMD_MPATH_IO_STATS.  If a partial completion advances req->bio past the
> first bio (returning true from blk_update_request()), the final call to
> scsi_mpath_end_request() re-derives bi_bdev from the remaining bio's
> master->bi_bdev and calls bdev_end_io_acct() on the second partition,
> leaking in_flight on the first partition and underflowing it on the
> second.
> 
> Accounting against mpath_head->disk->part0 in both functions (or saving
> the accounted block_device) would keep the start and end calls paired.

No, that is no good as we want to account for the mpath_head->disk 
paritions individually. I need to consider this further.

> 
>> +
>> +	if (blk_update_request(req, error, nr_bytes))
>> +		return true;
>> +
>> +	if (scmd->flags & SCMD_MPATH_CNT_ACTIVE) {
>> +		struct Scsi_Host *shost = sdev->host;
>> +
>> +		atomic_dec_if_positive(&shost->mpath_nr_active);
>> +	}
>> +
>> +	if (!(scmd->flags & SCMD_MPATH_IO_STATS))
>> +		return false;
>> +	bdev_end_io_acct(bi_bdev, req_op(req),
>> +			 scmd->start_bytes >> SECTOR_SHIFT,
>> +			 scmd->start_time);
>> +
>> +	return false;
>> +}
> 
> [Severity: Medium]
> Does calling blk_update_request() before updating shost->mpath_nr_active
> and calling bdev_end_io_acct() complete master_bio too early?
> 
> blk_update_request() runs bio_endio(clone) -> scsi_mpath_clone_end_io(),
> which either schedules mpath_head->requeue_work on a path error or calls
> bio_endio(master_bio).  Because mpath_head->disk is bio-based,
> __submit_bio() drops its queue reference as soon as
> mpath_bdev_submit_bio() returns, so nothing pins bi_bdev once master_bio
> completes:
> 
> CPU0                                  CPU1
> scsi_mpath_end_request()
>    blk_update_request()
>      ...
>        scsi_mpath_clone_end_io()
>          bio_endio(master_bio)
>                                        blkdev_put()
>                                        bdev_del_partition()
>                                          ...
>                                          bdev_free_inode()
>                                            free_percpu(bdev->bd_stats)
>    bdev_end_io_acct(bi_bdev, ...)
>      <-- use-after-free on bi_bdev

This seems s very unlikely scenario, but maybe we need to take a 
reference of the bi_bdev until the accounting is done.

> 
> In addition, when scsi_mpath_clone_end_io() triggers failover or a
> caller immediately submits dependent I/O under MPATH_IOPOLICY_QD,
> mpath_queue_depth_path() reads shost->mpath_nr_active before this request
> has decremented it.

That is not important, as there would be no visible performance impact.

> 




