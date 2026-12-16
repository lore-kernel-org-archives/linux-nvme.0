Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FB5606A321
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 13:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UYhHcMkl;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BwujGKrL;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=hL49RS+f;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Vg2dWk5u;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ieh7ncKZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=U4039OW+k+hwiyTkGVYXIQP+Jgtf4LqpWj4q0jtulPE=; b=UYhHcMkl1ZMoyL
	4QWK/0r0nJjiDwr9TQnsWe9o99R3TdCXAQmoQ8nB9YIYa9df7OLP+9Ip/wueZ6bMGnrlwqiIOp21G
	SMWniB5RNQfEdHWZihrK6ETE4emIennOPf3KEsPXzxaL8n12mnbezCN2iwch8gIyp3k53xAB2mAL0
	/oXsq4P/8bCXO3FsEb2KNt+jw4eDCfgc2k2HUTR9v4tofgRA2KqslhMMf63f6uOx2vI4E0Gk8eHon
	D9v8gEUYUsanvNYh7rnnKFWDO/ZrCF08Z8GhizddNpWLcpTYYdHl8ivZGCzXuJHsJqVIAR+djIiaC
	YuhbdiuB5NouGHZ66d5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdogu-0000000Dnwq-3NsM;
	Wed, 16 Dec 2026 13:05:08 +0000
Received: from smtp-out1.suse.de ([195.135.223.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdogs-0000000DnwE-1CZG
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 13:05:07 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 4B65221D88;
	Wed, 16 Dec 2026 13:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797426303; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U4039OW+k+hwiyTkGVYXIQP+Jgtf4LqpWj4q0jtulPE=;
	b=BwujGKrLiIjEyWZYLxv3nCYze7jhZ/OyQrFeDhWtSR78fTYd2UY3eRibn3LClBt/0/ioV8
	QrNy9XUuxVPuGCZ+xxYlL4Ym9Fqx/wPMuBnDrdoHp+FfSvrOSqLIVSqmfgf5bXZ94hxuIT
	rRZgzcIZfIRzBo5A8aMQNl8nZiPK5A8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797426303;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U4039OW+k+hwiyTkGVYXIQP+Jgtf4LqpWj4q0jtulPE=;
	b=hL49RS+fmIy3CTrywZl1/IgA8Az4Tt3u16ACXLsM0BFSUp19SoUk2mJmQrZ9gSOCrGAITy
	84wwuC6QS39loICw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797426302; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U4039OW+k+hwiyTkGVYXIQP+Jgtf4LqpWj4q0jtulPE=;
	b=Vg2dWk5u24FcPQXwYm8piXlF9HMvn+ucxmhzgxVdDocWs8xm/9kOO9odflYKMkui2yZPpc
	7BZy+Bj0lNDD3FrgJc6pVai0jYIKnDh5Mgbn2Wn+FE/KEx/WK6KiU12aOH8Gmm7oKLz2J2
	NnXZ2hlXpQGJIgF39X2eQZoQ7VnKbQw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797426302;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U4039OW+k+hwiyTkGVYXIQP+Jgtf4LqpWj4q0jtulPE=;
	b=Ieh7ncKZQAEfd+ZfOfGI8DdBhJLx+yY7iaQwwhpuZjlp5GHmgyw1d5UpXgeuOacKBI7p1M
	Vx3zWWB1UaNRW2CA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id EF67113408;
	Wed, 16 Dec 2026 13:05:01 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id epzNOH2MImt1TgAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 16 Dec 2026 13:05:01 +0000
Message-ID: <1f2930be-bf73-4e41-84fa-9ea2f3af2fc7@suse.de>
Date: Wed, 16 Dec 2026 14:05:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 05/11] nvme-auth: wait for authentication to finish
 when changing keys
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-5-6fa48550137d@kernel.org>
 <sashiko-outbox-273002@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-273002@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.998];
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,grimberg.me:email,suse.de:email]
X-Spam-Score: -13.29
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_050506_482248_29ACADF0 
X-CRM114-Status: GOOD (  23.15  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 1:18 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] nvme-auth: nvme_auth_stop() moved after key swap in
>    dhchap_*_secret_store()
> - [Low] nvme-auth: missing Fixes trailer for commit f50fff73d620
> --
> 
> commit 21daf0c8dc4ff7bfd4c0ec6789edaa94adc3f8b9
> Author: Hannes Reinecke <hare@kernel.org>
> 
>> nvme-auth: wait for authentication to finish when changing keys
>>
>> When changing DH-HMAC-CHAP keys in sysfs we need to wait for authentication
>> to complete on all queues. Otherwise the user might change the keys while
>> authentication is in progress, causing the authentication to fail and
>> I/O to be interrupted.
>>
>> Signed-off-by: Hannes Reinecke <hare@kernel.org>
>> Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
> 
> [Severity: Low]
> This fixes a bug where dhchap_secret_store() and dhchap_ctrl_secret_store()
> returned without waiting for ctrl->dhchap_auth_work to finish.  Should this
> include:
> 
>    Fixes: f50fff73d620 ("nvme: implement In-Band authentication")
> 
Hmm. Yeah, obviously. Will do it.

>> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
>> index 35f871e3e0c0a..6097a6795bba8 100644
>> --- a/drivers/nvme/host/sysfs.c
>> +++ b/drivers/nvme/host/sysfs.c
>> @@ -843,7 +843,6 @@ static ssize_t dhchap_secret_store(struct device *dev,
>>   	if (!dhchap_secret)
>>   		return -ENOMEM;
>>   	memcpy(dhchap_secret, buf, count);
>> -	nvme_auth_stop(ctrl);
>>   	if (strcmp(dhchap_secret, opts->dhchap_secret)) {
>>   		struct nvme_dhchap_key *key, *host_key;
>>   		int ret;
>> @@ -864,7 +863,9 @@ static ssize_t dhchap_secret_store(struct device *dev,
>>   		kfree_sensitive(dhchap_secret);
>>   	/* Start re-authentication */
>>   	dev_info(ctrl->device, "re-authenticating controller\n");
>> +	nvme_auth_stop(ctrl);
>>   	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
>> +	flush_work(&ctrl->dhchap_auth_work);
>>   
>>   	return count;
>>   }
> 
> [Severity: Medium]
> Does moving nvme_auth_stop(ctrl) after the key swap allow ctrl->host_key
> and opts->dhchap_secret to be replaced while authentication is already in
> progress?
> 
> ctrl->dhchap_auth_work can already be running when a sysfs write arrives,
> for example after __nvme_complete_rq() queues it on NVME_SC_AUTH_REQUIRED:
> 
> CPU0                            kworker
> dhchap_secret_store()           nvme_ctrl_auth_work()
>                                    nvme_auth_negotiate(ctrl, 0)
>                                      (admin queue uses old host_key)
>    ctrl->host_key = key;
>    nvme_auth_free_key(host_key);
>                                    nvme_auth_negotiate(ctrl, 1)
>                                      <-- I/O queue uses new host_key
>    nvme_auth_stop(ctrl);
> 
> The same regression applies to dhchap_ctrl_secret_store(), where
> ctrl->ctrl_key can change between nvme_auth_set_dhchap_reply_data() and
> nvme_auth_dhchap_setup_ctrl_response() within a single handshake, and both
> nvme_auth_negotiate() and nvme_auth_set_dhchap_reply_data() read the key
> pointers without holding ctrl->dhchap_auth_mutex.  Mixing old and new keys
> causes authentication to fail and interrupts I/O.
> 
> Because nothing serializes concurrent sysfs writers across the key swap and
> flush_work(&ctrl->dhchap_auth_work), a second writer entering while the
> first is waiting in flush_work() can also swap the key before reaching
> nvme_auth_stop(ctrl).  In addition, nvmf_connect_admin_queue() and
> nvmf_connect_io_queue() run chap->auth_work directly rather than through
> ctrl->dhchap_auth_work, so nvme_auth_stop(ctrl) and flush_work() do not
> synchronize with them.
> 
> Parsing the new key before nvme_auth_stop(ctrl) avoids disturbing active
> authentication on invalid input, while stopping authentication and
> serializing writers before replacing ctrl->host_key or ctrl->ctrl_key would
> prevent mid-handshake key changes.
> 
Reverted to the previous version.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

