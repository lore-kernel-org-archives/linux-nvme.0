Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D31B60A3815
	for <linux-nvme@archiver.kernel.org>; Sun,  6 Dec 2026 19:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WI6/+Wko;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IxSK7kyV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BlX+ZeX6IqLr8daiPrRRGEmLii4EV9wZ+NDoe4t92Fs=; b=WI6/+Wkogiee7y
	UDAukeDTTHkgN+qdkcdMbAnWSY44oUos5+bo0fUrO6F4fAS3VYKZFa4T0dab9V5v1T5s/rpM9fSBl
	U1JTcRWMiwFj953dJhXQIxoLxoUPjpcFYX09220p0b+IjsRLynxTlYbQm9VowN7pJySyFWolrlWWY
	WC1P6EVCQ3cmEiV3ROogw8XI8CeA9aPaxG9cAM2u/grmpYFA4Mv8RPv5PQ5Y6qEyQfVX7bhQ1HzVb
	VQ/1WsbCZPTpGHNouZXD9TjDlTjY9SOM/6w4N1KFboJf8LmGsc2n5sE4DY8u5KE79MvVGUaoPvhvo
	HpGbMVD9ZCz2DRy98U1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaHSv-00000003yao-3BAM;
	Sun, 06 Dec 2026 19:00:05 +0000
Received: from out-62.mta0.migadu.com ([2001:41d0:1004:224b::3e] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaHSs-00000003yZv-2pAA
	for linux-nvme@lists.infradead.org;
	Sun, 06 Dec 2026 19:00:04 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=46DrEW8S5Awn/wv4ZpoqJTVI0wyasDppoRWMlFVKDuo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796583600; v=1; x=1797188400;
 b=IxSK7kyVYZTdVqxoDQwkCH2qHxn/yLzrXAZJMPiRf9brUtrX44w9h7cK769ELWqf0XGvqw7+
 /u0/KIaZwEpPub5Rj+Rf2PXqJHb2wBfwdhaxNb7l/NwmsjAp9o72bbWaerQLextgYqNUe0YWqLu
 12Brd5pRuBgANp0J0ukmY4eU=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by mta11.migadu.com with ESMTPS id b547b073904bcf81;
	Sun, 06 Dec 2026 19:00:00 +0000
X-Mizu-Trace-ID: b547b073904bcf81
X-Migadu-Flow: FLOW_OUT
Message-ID: <e934d977-c20a-4272-bdc7-8ccaa2e33a8e@linux.dev>
Date: Sun, 6 Dec 2026 18:59:55 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 22/29] scsi-multipath: update request for terminal
 request queuing error
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-23-john.garry@linux.dev>
 <sashiko-outbox-204064@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204064@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_110002_945482_14856E4F 
X-CRM114-Status: GOOD (  16.13  )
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

On 11/8/26 21:09, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] scsi-multipath: NULL dereference on bio-less request in
>    scsi_mpath_end_request_no_update()
> --
> 
> commit 6015c0421ae4c77548304e8f223ec4e93492aa00
> Author: John Garry <john.garry@linux.dev>
> 
> scsi-multipath: update request for terminal request queuing error
> 
> This commit adds scsi_mpath_end_request_no_update() and calls it from
> scsi_queue_rq() when a multipath request fails with a terminal queueing
> error, updating active request counts and I/O statistics.
> 
>> diff --git a/drivers/scsi/scsi_multipath.c b/drivers/scsi/scsi_multipath.c
>> index 93a4545f1dbf7..bec6dd94f3be8 100644
>> --- a/drivers/scsi/scsi_multipath.c
>> +++ b/drivers/scsi/scsi_multipath.c
>> @@ -614,6 +614,41 @@ bool scsi_mpath_end_request(struct request *req, blk_status_t error,
>>   	return false;
>>   }
>>   
>> +void scsi_mpath_end_request_no_update(struct request *req, blk_status_t error)
>> +{
>> +	struct scsi_cmnd *scmd = blk_mq_rq_to_pdu(req);
>> +	struct scsi_device *sdev = scmd->device;
>> +	struct bio *clone = req->bio, *master = clone->bi_private;
>> +	struct block_device *bi_bdev = master->bi_bdev;
>> +	unsigned int nr_bytes;
>> +
>> +	/* Don't generate error logs if we are going to try another path */
>> +	if (blk_path_error(error))
>> +		req->rq_flags |= RQF_QUIET;
>> +
>> +	if (scmd->flags & SCMD_MPATH_CNT_ACTIVE) {
>> +		struct Scsi_Host *shost = sdev->host;
>> +
>> +		atomic_dec_if_positive(&shost->mpath_nr_active);
>> +	}
>> +
>> +	if (!(scmd->flags & SCMD_MPATH_IO_STATS))
>> +		return;
> 
> [Severity: High]
> Can clone->bi_private cause a NULL pointer dereference when req->bio is
> NULL?
> 
> blk_kick_flush() initializes fq->flush_rq with flush_rq->bio set to NULL
> and copies REQ_DRV (which REQ_MPATH aliases) into flush_rq->cmd_flags:
> 
> block/blk-flush.c:blk_kick_flush() {
>      ...
> 	flush_rq->cmd_flags = REQ_OP_FLUSH | REQ_PREFLUSH;
> 	flush_rq->cmd_flags |= (flags & REQ_DRV) | (flags & REQ_FAILFAST_MASK);
>      ...
> }

ok, I can give the same treatment as scsi_mpath_end_request()

> 
> Unlike scsi_mpath_start_request() and scsi_mpath_end_request(), which
> only dereference req->bio when SCMD_MPATH_IO_STATS is set,
> scsi_mpath_end_request_no_update() dereferences req->bio unconditionally
> at function entry before checking SCMD_MPATH_IO_STATS.  If a flush
> request hits a terminal queueing error in scsi_queue_rq() (such as when a
> path is transport offline), this crashes.  Deferring the req->bio and
> clone->bi_private dereferences until after the SCMD_MPATH_IO_STATS check
> would avoid this.
> 


