Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA7A5606A32F
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 12:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TVoV03Q/;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rlQtfOLy;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FlXpfAQH;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rlQtfOLy;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FlXpfAQH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HUKv3e/0CHldUm+NwwY9jwdlE+TMZGO1uUfkHbfywzg=; b=TVoV03Q/FnkfGs
	cyx3b2K1IOUESekVDD0be9W5MWa8ASo0EF2xGYUgmGYmiIAiqVTIufzur/Jhok4bN61a4NfmL5lAj
	MA6XDh8XCUEdw/zCJTmRb7eyb5JxU3zBgcntLQwtA1bnJM8YammMDeaR3MP60z0LGn6rT5yUIDz2f
	fZkvchgGCHjLZuQbBpIt/vhS3gkNMxiZhxkHO74zWaZfe2l7ldDNPdsC6bCFtAdNktWHTjoUZenpA
	aVjLqa1gZvhujN0nStbEnmlmDnE9VJn0CRAgKvsxGjrMaYe2jlej+lOheOo5Yt4mhXZLYVstdZW6z
	JQhO8HSLgYP7989676zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWrf-00000002MFt-3XJj;
	Fri, 18 Dec 2026 12:15:11 +0000
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWrc-00000002MFN-4007
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 12:15:10 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id DCDB321DC8;
	Fri, 18 Dec 2026 12:15:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797596106; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HUKv3e/0CHldUm+NwwY9jwdlE+TMZGO1uUfkHbfywzg=;
	b=rlQtfOLyTUiDx4p2WSHFh1u8TInyciqffBg93Wx8SeTAvcBNBuL5C/V2fvsRlL1nC8ggrW
	nLo6120rrJKbOkN9LUB7scxpV11LOlNpHPWh+aD+zD4Ub1hZzWoPTS698aFf+jh0lR0CTD
	oUP+zSlVthCsa8b0thaqGV7qLR/Vc0I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797596106;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HUKv3e/0CHldUm+NwwY9jwdlE+TMZGO1uUfkHbfywzg=;
	b=FlXpfAQH6jSYeauTVzLln1QnqcO+8VOeXz9G47OJMtDs9lRs42qYW089RCS0RkK+wK0cHI
	toDd5G9odwsNm3CA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797596106; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HUKv3e/0CHldUm+NwwY9jwdlE+TMZGO1uUfkHbfywzg=;
	b=rlQtfOLyTUiDx4p2WSHFh1u8TInyciqffBg93Wx8SeTAvcBNBuL5C/V2fvsRlL1nC8ggrW
	nLo6120rrJKbOkN9LUB7scxpV11LOlNpHPWh+aD+zD4Ub1hZzWoPTS698aFf+jh0lR0CTD
	oUP+zSlVthCsa8b0thaqGV7qLR/Vc0I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797596106;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HUKv3e/0CHldUm+NwwY9jwdlE+TMZGO1uUfkHbfywzg=;
	b=FlXpfAQH6jSYeauTVzLln1QnqcO+8VOeXz9G47OJMtDs9lRs42qYW089RCS0RkK+wK0cHI
	toDd5G9odwsNm3CA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 834A51348F;
	Fri, 18 Dec 2026 12:15:06 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id LVokHcojJWvpdQAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 18 Dec 2026 12:15:06 +0000
Message-ID: <4e6f1d9b-0c32-44a2-9130-04421b9e9fab@suse.de>
Date: Fri, 18 Dec 2026 13:15:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 09/11] nvme: parse dhchap keys during option parsing
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-9-12bb3090bc9a@kernel.org>
 <sashiko-outbox-277238@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-277238@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Score: -13.29
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.999];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWELVE(0.00)[17];
	ARC_NA(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_041509_403437_216EEEB5 
X-CRM114-Status: GOOD (  21.07  )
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 10:53 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] nvme-auth: uninitialized keyref logged in
>    nvme_dhchap_psk_create()
> - [Low] nvme: initial DH-HMAC-CHAP key retained in opts after sysfs
>    secret rotation
> --
> 
> commit a334131da554c5d433bfdfd4389f77b7d9d3aea5
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme: parse dhchap keys during option parsing
> 
> This commit parses DH-HMAC-CHAP secrets into dhchap keys during fabrics
> option parsing and stores key references in struct nvmf_ctrl_options
> instead of plain secret strings.  It also adds kxchap_host_key and
> kxchap_ctrl_key sysfs attributes to display the key serials.
> 
>> diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
>> index 54c52043663d3..e14c6b828fac3 100644
>> --- a/drivers/nvme/host/fabrics.c
>> +++ b/drivers/nvme/host/fabrics.c
> 
> [ ... ]
> 
>> @@ -1121,6 +1114,41 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
>>   			pr_warn("failfast tmo (%d) larger than controller loss tmo (%d)\n",
>>   				opts->fast_io_fail_tmo, ctrl_loss_tmo);
>>   	}
>> +
>> +	opts->host = nvmf_host_add(hostnqn, &hostid);
>> +	if (IS_ERR(opts->host)) {
>> +		ret = PTR_ERR(opts->host);
>> +		opts->host = NULL;
>> +		goto out;
>> +	}
>> +
>> +	if (host_secret) {
>> +#ifdef CONFIG_NVME_HOST_AUTH
>> +		key = nvme_dhchap_psk_create(host_secret, strlen(host_secret));
>> +		if (IS_ERR(key)) {
>> +			ret = PTR_ERR(key);
>> +			goto out;
>> +		}
>> +		pr_debug("using dhchap host key %08x\n", key_serial(key));
>> +		opts->dhchap_key = key;
>> +#endif
>> +	}
> 
> [Severity: Medium]
> Does calling nvme_dhchap_psk_create() here (and in dhchap_secret_store() /
> dhchap_ctrl_secret_store()) log an uninitialized stack value on error?
> 
Already fixed.


> [ ... ]
> 
>> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
>> index 76692a000023b..dcc7b657af4e6 100644
>> --- a/drivers/nvme/host/sysfs.c
>> +++ b/drivers/nvme/host/sysfs.c
> 
> [ ... ]
> 
>>   static ssize_t dhchap_secret_store(struct device *dev,
>>   		struct device_attribute *attr, const char *buf, size_t count)
> 
> [ ... ]
> 
>> +	nvme_auth_stop(ctrl);
>> +	mutex_lock(&ctrl->dhchap_auth_mutex);
>> +	old_key = ctrl->host_key;
>> +	if (old_key) {
>> +		/* invalidate old per-controller key */
>> +		if (key_serial(old_key) != key_serial(ctrl->opts->dhchap_key)) {
>> +			dev_dbg(ctrl->device, "invalidate host key %08x\n",
>> +				key_serial(old_key));
>> +			do_invalidate = true;
>> +		}
>> +	}
>> +	ctrl->host_key = key;
>> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
>> +	kfree_sensitive(dhchap_secret);
>>   	/* Start re-authentication */
>>   	dev_info(ctrl->device, "re-authenticating controller\n");
>>   	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
>>   	flush_work(&ctrl->dhchap_auth_work);
>>   
>> -	if (host_key) {
>> -		key_invalidate(host_key);
>> -		key_put(host_key);
>> +	if (old_key) {
>> +		if (do_invalidate)
>> +			key_invalidate(old_key);
>> +		key_put(old_key);
>>   	}
>>   	return count;
>>   }
> 
> [Severity: Low]
> When rotating the secret for the first time via dhchap_secret_store(),
> should the initial key in ctrl->opts->dhchap_key also be invalidated and
> released (and similarly for ctrl->opts->dhchap_ctrl_key in
> dhchap_ctrl_secret_store())?
> 
> On the first rotation, old_key matches ctrl->opts->dhchap_key, so
> do_invalidate stays false and key_put(old_key) only drops the refcount
> from 2 to 1.
> 
> Because opts->dhchap_key is never replaced or used again after
> nvme_auth_init_ctrl(), the superseded initial secret stays valid and
> un-wiped in kernel memory until nvmf_free_options(), whereas previously
> it was wiped immediately with kfree_sensitive() and invalidated.
> 
Yes, that is by design. The lifetime of 'opts->dhchap_key' and 
'opts->dhchap_ctrl_key' is bounded by 'opts', and is different from the
lifetime of the keys generated for ctrl->host_key and ctrl->ctrl_key.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

