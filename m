Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A44606A31F
	for <linux-nvme@archiver.kernel.org>; Sun,  6 Dec 2026 18:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rWMgSV1I;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C1q0OFxD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DsoqgJ/ldRDFRBqZ8Q4IF+uv4y+9GUv6U4/KOA4A17U=; b=rWMgSV1IZ28tYL
	+fUMt2SBa4d64Z43oV8jiaooJraiGnW9kVt9v9mNF8ApnYyqN7NOYhh8WGnACZBRtjwJZe4/onHrZ
	Vv39ijrd5Q6a2Npa8Ai+7b35Sp7nnHjo4DWa+odxwNAZ5vIqTApZKnY4s6yU2/Aa0FECJgW+VpcdU
	1G+wc+7/2ey2E8pZ7ma7LIo2aDtTX/ltZAVhg7TH+hVQec+/YUo4MDgsILp+6mQflL7QljMXaVnsF
	Uv9Si3v1ow4Ck3xyIEOugq5v8E6Jny6xpyRghPT402tbVpKKX/7jAbVcrAC8MfSCeW1qJj9Toaq2x
	hfVqnbNhdyCjHlbJKfKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaH6A-00000003xJX-3pGy;
	Sun, 06 Dec 2026 18:36:34 +0000
Received: from out-252.mta1.migadu.com ([2001:41d0:203:375::fc] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaH68-00000003xIl-0b1u
	for linux-nvme@lists.infradead.org;
	Sun, 06 Dec 2026 18:36:33 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=9dUXNGolsXH46OMGQ3t9zY4dmFGcBA+ShxiErC1N1SI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796582190; v=1; x=1797186990;
 b=C1q0OFxD3q/5BGzr290qRBJcCOACEqZNgSQlWWCY6ebRF1Kj0JJYBhVzQBkGlb6PooZsu3vb
 ooT8M3Kf5BcxD2sItePJ9jKBad9Q4TkQz6ysWDsUbeAnsTbcW/WXn5oe6uth/tcHWheXXblIBoy
 yiD6m75ks9huvPCq/PBIqbbo=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by mta11.migadu.com with ESMTPS id 059f00ea72fb7859;
	Sun, 06 Dec 2026 18:36:29 +0000
X-Mizu-Trace-ID: 059f00ea72fb7859
X-Migadu-Flow: FLOW_OUT
Message-ID: <509832ef-2f3a-41e8-acf7-7dbb5e96d47b@linux.dev>
Date: Sun, 6 Dec 2026 18:36:29 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 20/29] scsi-multipath: provide callbacks for path state
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-21-john.garry@linux.dev>
 <sashiko-outbox-204050@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204050@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_103632_345799_D2F60889 
X-CRM114-Status: GOOD (  17.04  )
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

On 11/8/26 21:05, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] scsi: scsi_multipath: scsi_mpath_available_path() ignores
>    sdev->access_state
> - [Medium] scsi: scsi_multipath: mpath_device access_state never updated

All these will be improved when ALUA support is added. Currently we 
assume everything is optimised.

EOM

> --
> 
> commit 6f83cc4eccb483172140b55837b87755b4421b91
> Author: John Garry <john.garry@linux.dev>
> 
> scsi-multipath: provide callbacks for path state
> 
> This commit implements the .is_disabled, .is_optimized, and .available_path
> multipath callbacks for SCSI multipath devices using sdev_state and
> access_state.
> 
>> diff --git a/drivers/scsi/scsi_multipath.c b/drivers/scsi/scsi_multipath.c
>> index 4c965650c2bd3..2f47c39d82936 100644
>> --- a/drivers/scsi/scsi_multipath.c
>> +++ b/drivers/scsi/scsi_multipath.c
>> @@ -298,7 +298,56 @@ static struct bio *scsi_mpath_clone_bio(struct bio *bio)
>>   	return clone;
>>   }
>>   
>> +static bool scsi_mpath_is_disabled(struct mpath_device *mpath_device)
>> +{
>> +	struct scsi_mpath_device *scsi_mpath_dev =
>> +				to_scsi_mpath_device(mpath_device);
>> +	struct scsi_device *sdev = scsi_mpath_dev->sdev;
>> +	unsigned char access_state = READ_ONCE(sdev->access_state) &
>> +					SCSI_ACCESS_STATE_MASK;
>> +
>> +	if (READ_ONCE(sdev->sdev_state) != SDEV_RUNNING)
>> +		return true;
>> +
>> +	if (access_state == SCSI_ACCESS_STATE_OPTIMAL ||
>> +	    access_state == SCSI_ACCESS_STATE_ACTIVE)
>> +		return false;
>> +
>> +	return true;
>> +}
>> +
>> +static bool scsi_mpath_is_optimized(struct mpath_device *mpath_device)
>> +{
>> +	struct scsi_mpath_device *scsi_mpath_dev =
>> +				to_scsi_mpath_device(mpath_device);
>> +	struct scsi_device *sdev = scsi_mpath_dev->sdev;
>> +	unsigned char access_state = READ_ONCE(sdev->access_state) &
>> +					SCSI_ACCESS_STATE_MASK;
>> +
>> +	if (READ_ONCE(sdev->sdev_state) != SDEV_RUNNING)
>> +		return false;
>> +
>> +	return access_state == SCSI_ACCESS_STATE_OPTIMAL;
>> +}
> 
> [Severity: Medium]
> Does scsi_mpath_is_optimized() disagree with mpath_device->access_state for
> active/non-optimized paths?
> 
> scsi_multipath_sdev_init() initializes mpath_device->access_state to
> MPATH_STATE_OPTIMIZED, and nothing updates it when sdev->access_state
> changes:
> 
> lib/multipath.c:__mpath_find_path() {
> 	...
> 		switch(mpath_device->access_state) {
> 		case MPATH_STATE_OPTIMIZED:
> 		    if (distance < found_distance) {
> 			    found_distance = distance;
> 			    found = mpath_device;
> 		    }
> 		    break;
> 		case MPATH_STATE_NONOPTIMIZED:
> 	...
> }
> 
> Because __mpath_find_path(), mpath_round_robin_path(), and
> mpath_queue_depth_path() select paths using mpath_device->access_state
> rather than mpdt->is_optimized(), an active/non-optimized path is still
> treated as optimized during path selection.  Under the NUMA policy,
> mpath_numa_path() then checks scsi_mpath_is_optimized() on every bio, sees
> false, and calls __mpath_find_path() to rescan dev_list and pick the same
> non-optimized path again on every I/O.
> 
>> +
>> +static bool scsi_mpath_available_path(struct mpath_device *mpath_device)
>> +{
>> +	struct scsi_mpath_device *scsi_mpath_dev =
>> +				to_scsi_mpath_device(mpath_device);
>> +	struct scsi_device *sdev = scsi_mpath_dev->sdev;
>> +	enum scsi_device_state sdev_state = READ_ONCE(sdev->sdev_state);
>> +
>> +	if (sdev_state == SDEV_RUNNING || sdev_state == SDEV_QUIESCE ||
>> +	    sdev_state == SDEV_BLOCK || sdev_state == SDEV_CREATED_BLOCK)
>> +		return true;
>> +
>> +	return false;
>> +}
> 
> [Severity: High]
> Should scsi_mpath_available_path() also check sdev->access_state?
> 
> When all paths are in SDEV_RUNNING with an unusable ALUA state such as
> standby, unavailable, or offline, scsi_mpath_is_disabled() returns true for
> every path and mpath_find_path() returns NULL.  Because
> scsi_mpath_available_path() still returns true for any SDEV_RUNNING device,
> mpath_bdev_submit_bio() queues bios onto mpath_head->requeue_list instead
> of failing them with bio_io_error(), leaving I/O stuck on requeue_list.
> 


