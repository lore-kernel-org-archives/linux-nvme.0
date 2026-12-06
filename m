Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBE2606A31F
	for <linux-nvme@archiver.kernel.org>; Sun,  6 Dec 2026 17:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G7LonHg4;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eGfUUmU3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BXGt/BIoKoAfebtt4+NOlstpwLBOidb7LG4RLZUEVFg=; b=G7LonHg4EY5Fe8
	pc9XinymC8ApaA7cGGsuvLg6XmeYq5z1dxVZTbDCSAsvhNqQFHzeff8ycWL/3ETIILlePJrMucSam
	7UfRA+lTKotWHGnAj+rKQca3HTEFb55TgiVuiLwPJM4b4sgreyR/LK3RkVQQYod9kkbsWjbalONwb
	SkaDdZr+jDViYVmb0KIpsJb+XMzNqrfhrNBbv8J8/cNZ+kR35gRVYwgPfpYJY/22MvEmhzdqwhDZB
	ap3AfvhH5haJn2th7d78R/gupxUARThqzbSKyb/8/vN+HrYxmxel/Q+lRGYDoGIXNNKhz8uQLcWKV
	BrAgB+x+Kp8nlkPYF2WA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGPO-00000003uDQ-009a;
	Sun, 06 Dec 2026 17:52:22 +0000
Received: from out-140.mta1.migadu.com ([2001:41d0:203:375::8c] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGPL-00000003uCd-1QnH
	for linux-nvme@lists.infradead.org;
	Sun, 06 Dec 2026 17:52:20 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=ZAwN8Xe7tC0EPp3qbJMJJjoVPz0ldtQCvdOjPr3J4U0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796579537; v=1; x=1797184337;
 b=eGfUUmU3szNVF23MgKpytD3dGZB+jIARaFM6ilAUSrJhXoziL7E+jhmJyJAOXtZ5bDNYZEYm
 cp/pHQzinWeRD8dAaSXDucS45tkCgtxkVL+t5tY2QGzfmLqgPG2WjYMRUjI6p0YI/Ox8SEmNOMg
 qnaaNQbOTCKQYMO3DitmmciU=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by mta11.migadu.com with ESMTPS id c9f63e14dcb41b22;
	Sun, 06 Dec 2026 17:52:17 +0000
X-Mizu-Trace-ID: c9f63e14dcb41b22
X-Migadu-Flow: FLOW_OUT
Message-ID: <57e2c5d5-4166-4dc9-b30c-e9964246b52f@linux.dev>
Date: Sun, 6 Dec 2026 17:52:12 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 08/29] libmultipath: Add sysfs helpers
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-9-john.garry@linux.dev>
 <sashiko-outbox-204044@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204044@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_095219_528718_3B6E7F88 
X-CRM114-Status: GOOD (  10.43  )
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/8/26 21:02, sashiko-bot@kernel.org wrote:
>> +static void mpath_iopolicy_update(enum mpath_iopolicy_e *iopolicy,
>> +		int new)
>> +{
>> +	int old = READ_ONCE(*iopolicy);
>> +
>> +	if (old == new)
>> +		return;
>> +
>> +	WRITE_ONCE(*iopolicy, new);
>> +
>> +	pr_info("iopolicy changed from %s to %s\n",
>> +		mpath_iopolicy_names[old],
>> +		mpath_iopolicy_names[new]);
>> +}
>> +
>> +bool mpath_iopolicy_store(enum mpath_iopolicy_e *iopolicy, const char *buf)
>> +{
>> +	int i;
>> +
>> +	for (i = 0; i < ARRAY_SIZE(mpath_iopolicy_names); i++) {
>> +		if (sysfs_streq(buf, mpath_iopolicy_names[i])) {
>> +			mpath_iopolicy_update(iopolicy, i);
>> +			return true;
>> +		}
>> +	}
>> +
>> +	return false;
>> +}
>> +EXPORT_SYMBOL_GPL(mpath_iopolicy_store);
> [Severity: Low]
> Can mpath_iopolicy_store() reuse mpath_iopolicy_parse(), and how can callers
> tell whether the policy actually changed?

Yeah, it should be possible to reuse that function with a bit of a rework.

scsi_mpath_device_iopolicy_store() returns 0 for an update, and an error 
code otherwise.

> 
> lib/multipath.c already defines mpath_iopolicy_parse() using
> __sysfs_match_string() to match against mpath_iopolicy_names[].  Also,
> because mpath_iopolicy_store() returns a bool that is true for any valid
> policy name even when old == new in mpath_iopolicy_update(), a sysfs store
> caller cannot both reject invalid strings with -EINVAL and avoid clearing
> cached paths and flushing requeue_work when the existing policy is written
> again.


