Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E98606A31F
	for <linux-nvme@archiver.kernel.org>; Sun,  6 Dec 2026 18:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BfigaMZc;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TxeXTrWa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=feo/szvbtNsyouQllFrdWY4PErvIR9xY7LcbofLQPoE=; b=BfigaMZc4OKWSx
	XPf/RUGFM+I0XbG8i1lsCNag09M6GIckCBzxzbA6768wck0q2R4lnCUqALTKvVMxO9teuE4B1qhXX
	ZDBhzRZfvwOXrDJ88wc4mnsGkwti85rGfKQblpS0ciaRulO++xGzCDRJh+N+1Dd8tyzYvidq9cI5U
	KZov8g4pYI1gNfwqrOtFaaNspeTmxyCIQsZ+n3nA4gCCir96QdWLgm01WOSxvl2wwj/ThstfIRMYO
	MhsqXSRR5T/GrpCziW2pi328qWntNW8h3/xb/YDok9ly5OauF7bu6sSPiI9Uaiob8YC6ERnrZuyTX
	moD6/+qVhikmCzoM/VUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGYR-00000003uhM-0hkU;
	Sun, 06 Dec 2026 18:01:43 +0000
Received: from out-112.mta0.migadu.com ([2001:41d0:1004:224b::70] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGYO-00000003ugy-3Vvy
	for linux-nvme@lists.infradead.org;
	Sun, 06 Dec 2026 18:01:42 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=YpjyXjoX7NdosF8DnAbSeNY3AyHD2Hgcl9H/r1PFZGU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796580098; v=1; x=1797184898;
 b=TxeXTrWa3wSQY87p8Q7Q57omNOo56PtGatiUwwgtE5pPHbS3TfURadyakmerqRqmJh5usnAF
 Dqi4S6ntRarVGEP7Nx5DG++cm1pfR1iDfgOzOiuFPv/XXeSkIguyshM6XhX8FiIddvVt78LBIrQ
 K/ga+QieczGodMJ843yLqmCQ=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by mta11.migadu.com with ESMTPS id f2197fcbb3a6ffc6;
	Sun, 06 Dec 2026 18:01:38 +0000
X-Mizu-Trace-ID: f2197fcbb3a6ffc6
X-Migadu-Flow: FLOW_OUT
Message-ID: <6806ade7-3135-43fa-9958-07406ea39e2b@linux.dev>
Date: Sun, 6 Dec 2026 18:01:33 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 09/29] libmultipath: Add support for block device IOCTL
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-10-john.garry@linux.dev>
 <sashiko-outbox-204063@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204063@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_100141_094916_50457FD7 
X-CRM114-Status: GOOD (  20.56  )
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
> - [High] libmultipath: deadlock in mpath_bdev_ioctl() holding SRCU lock
>    across ioctl
> --
> 
> commit df75a2df3968a2931d7f98024b2fce55905a7703
> Author: John Garry <john.garry@linux.dev>
> 
> libmultipath: Add support for block device IOCTL
> 
> This commit adds mpath_bdev_ioctl() and wires up .ioctl and .compat_ioctl
> in mpath_ops to forward block device ioctls to an active path's gendisk.
> 
>> diff --git a/lib/multipath.c b/lib/multipath.c
>> index ae5a73d570b33..d59d7ba81087f 100644
>> --- a/lib/multipath.c
>> +++ b/lib/multipath.c
>> @@ -455,11 +455,53 @@ static void mpath_bdev_release(struct gendisk *disk)
>>   	mpath_put_head(mpath_head);
>>   }
>>   
>> +static int mpath_bdev_ioctl(struct block_device *bdev, blk_mode_t mode,
>> +		    unsigned int cmd, unsigned long arg)
>> +{
>> +	struct gendisk *disk = bdev->bd_disk;
>> +	struct mpath_head *mpath_head = mpath_gendisk_to_head(disk);
>> +	struct mpath_device *mpath_device;
>> +	int srcu_idx, err;
>> +
>> +	/*
>> +	 * This check is duplicated from sd_ioctl() as we don't pass the
>> +	 * partition bdev to fops->ioctl. That is not yet possible as the
>> +	 * per-path disk is hidden and, as such, does not have partitions
>> +	 * scanned.
>> +	 */
>> +	if (bdev_is_partition(bdev) && !capable(CAP_SYS_RAWIO))
>> +		return -ENOIOCTLCMD;
>> +
>> +	srcu_idx = srcu_read_lock(&mpath_head->srcu);
>> +	mpath_device = mpath_find_path(mpath_head);
>> +	if (!mpath_device) {
>> +		err = -EWOULDBLOCK;
>> +		goto out_unlock;
>> +	}
>> +
>> +	if (!mpath_device->disk->fops->ioctl) {
>> +		err = -ENOTTY;
>> +		goto out_unlock;
>> +	}
>> +
>> +	err = mpath_device->disk->fops->ioctl(
>> +			mpath_device->disk->part0, mode, cmd, arg);
>> +out_unlock:
>> +	srcu_read_unlock(&mpath_head->srcu, srcu_idx);
>> +	return err;
>> +}
> 
> [Severity: High]
> Can holding mpath_head->srcu across fops->ioctl() self-deadlock when the
> underlying ioctl synchronously blocks or removes the path?
> 
> For example, when fops->ioctl() dispatches to sd_ioctl() -> scsi_ioctl(), a
> host reset ioctl (SG_SCSI_RESET) on ib_srp or a host rescan ioctl on
> pqi/hpsa can synchronously block or remove the SCSI device in the same
> task:
> 
> mpath_bdev_ioctl()
>    srcu_read_lock(&mpath_head->srcu)
>    sd_ioctl()
>      scsi_ioctl()
>        scsi_ioctl_reset()
>          ...
>            srp_reset_host()
>              srp_reconnect_rport()
>                scsi_block_targets()
>                  ...
>                    scsi_device_block()
>                      scsi_mpath_dev_clear_path()
>                        mpath_synchronize()
>                          synchronize_srcu(&mpath_head->srcu)  <-- deadlocks
> 
> Waiting for the mpath_head->srcu grace period while the same task holds
> srcu_read_lock(&mpath_head->srcu) hangs the caller in uninterruptible sleep
> and blocks subsequent path removals and state transitions on mpath_head.

So previously I was getting report of a deadlock if a device is removed 
(in the ioctl context), and this should not happen in the SCSI ioctl. 
Indeed NVMe does deal with this by dropping the SRCU read lock in 
certain paths - see nvme_ns_head_ctrl_ioctl().

I am going to have to check further viability of report above, and maybe 
we need to handle like NVMe does, but similar handling is pretty messy 
in libmultipath/SCSI case.

> 


