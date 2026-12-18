Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D200E606A31D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 02:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o5P6pqn0;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=FypO/8v0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vSmJNVRIej2UclyhW/wdnI5aqzjYBPTxMsUFXAuOL/c=; b=o5P6pqn0m1MGm0
	T/GsUC2gnWOWdo1I8pYcoVYaiE2Ir8CzCGEvPThlGmeeHGbcBHmjamakJz4jy8exbmotNm2l6Ut+0
	Sh05rp8aPFLvTBgWOj3KQ2t6ngONViaFXvUmAsEZZMfwGvsWg0cjfOrCVfRc2O8zmzgIaXfDEHw1g
	kMJ+1eCXpAJx2vS1PkN9JhlYiEJ9T8wZrvPOLX+DSgztFc0pVOoqAfSlfaiH08CEFtDUtZUGD2/6/
	Dilpg4WwDb7Ca55UUUGtXBh4ZxppwszuphZN9uqhXjh+8l7mnsD1Qw95fbJ4r5LOeeZf27dHrc+pY
	RbMUaKoA8QbN9uLFutqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNnY-0000000127E-1jkC;
	Fri, 18 Dec 2026 02:34:20 +0000
Received: from out30-118.freemail.mail.aliyun.com ([115.124.30.118])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNnV-0000000125p-3X96
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 02:34:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797561255; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=vSmJNVRIej2UclyhW/wdnI5aqzjYBPTxMsUFXAuOL/c=;
	b=FypO/8v0jcWwTt/T40/POTvGhHSBDOT+5IoU/wL/eVByyF8iiq3/V+OLB1EWiTnKniiC6gahvSp0AnEOASrowKikbqrYLZuK0w+JVH7cI3OZJbGfvFXLGklVBBSACjKh/cKIqMHROErSnATFzJ948cgOEE5jiRS0L5N13NbFsiw=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R901e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHd2rWO_1797561253;
Received: from 30.178.69.18(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHd2rWO_1797561253 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 10:34:14 +0800
Message-ID: <6687def5-26ad-4923-adae-e75325ed29d4@linux.alibaba.com>
Date: Fri, 18 Dec 2026 10:34:13 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 5/5] nvme: add a tracepoint for I/O without a usable
 path
To: Nilay Shroff <nilay@linux.ibm.com>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
 Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261217094709.2815517-1-kanie@linux.alibaba.com>
 <20261217094709.2815517-6-kanie@linux.alibaba.com>
 <3bc70cef-e7bd-41aa-848d-2817abe38754@linux.ibm.com>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <3bc70cef-e7bd-41aa-848d-2817abe38754@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_183418_063770_DC61CD58 
X-CRM114-Status: GOOD (  14.93  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/17 19:32, Nilay Shroff 写道:
> On 12/17/26 3:17 PM, Guixin Liu wrote:
>> When none of the paths of a namespace can take I/O,
>> nvme_ns_head_submit_bio() either requeues the bio until a path is usable
>> again or, if no path is available at all, fails it.  Both cases are
>> reported with a ratelimited warning, so a burst of requeued or failed
>> I/O leaves only a few lines in the kernel log, and the trace does not
>> show that the I/O was held back at all.
>>
>> Emit a nvme_no_path event for each such bio with the action taken on
>> it, the sector and the number of sectors.
>>
>> Example output:
>>
>>    nvme_no_path: disk=nvme0n1, requeue, sector=1234, nr_sectors=128
>
> This looks good. Could we also include the namespace ID, bio operation,
> and the corresponding I/O counter in the event?
>
> For example:
>
> nvme_no_path: disk=%s, nsid=%u, reason=%s, count=%lu, op=%s
>
> Where:
> disk = disk-name
> nsid = head->nsid
> op = bio_op(bio)
> reason = requeue or fail
> count = head->io_requeue_no_usable_path_count when the reason is requeue,
>         or head->io_fail_no_available_path_count when the reason is fail.
>
> Including the counter would make it easier to understand the frequency of
> these events without having to rely on the rate-limited kernel messages.
>
> IMO, sectors/nr_sectors may not be that useful and so could be dropped from
> the tracing output.
That makes sense, changed in v5, thanks.

Best Regards,
Guixin Liu
>
> Thanks,
> --Nilay


