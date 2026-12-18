Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9AD0606A69B
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 15:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Btj33Agd;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=bfHhpGNB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ngKDFqoH;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=bfHhpGNB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ngKDFqoH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P859/I2Q/r8UagNMaaSQ6BNTbfEkxUbBkw/kQ3eHWk8=; b=Btj33Agd/YmeTv
	cxmywBnTujjCQpcwKE0Zw8+J8bn+paDx7yhUA+dlVafFXKJlHtthwEBvTBkSfLJinbjkZC5nPx1LL
	j2QRDgGJQMvEOoBxor8XPkmWbyN50PpeahlrRCRrZlt74lDPOFm7Y7eopr7QS5Iw04UsfiKwYgOMd
	tMp9Rh/DHtQxxpkElDgxCcU1hGtAEudjow0RhkegQkOyz5+jlzJN6va7kScOykjwDXsfhACY/mTMa
	IlmPJT4wyCHXzbFO1J2bs1W7DNuwBnzlVB4vKMS/r1R2nIvAmFV8NeHstdT7taW18cC2y9c87c0HN
	kuBqKuPFToHJH4HtqKLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZn5-00000002tc8-2TAj;
	Fri, 18 Dec 2026 15:22:39 +0000
Received: from smtp-out2.suse.de ([195.135.223.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZn3-00000002tb8-0jeM
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 15:22:38 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 1ACF01F7B6;
	Fri, 18 Dec 2026 15:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797607355; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=P859/I2Q/r8UagNMaaSQ6BNTbfEkxUbBkw/kQ3eHWk8=;
	b=bfHhpGNBcbcNeZOPsycL5Z6Q3s0kxRKnMLyB0fz5kIlbz2mNN8855U9SklBPJa0zQoe+lw
	XdCGj9wKo+kzI6SFar86/4qB4rKYNzTEdB5GaZ7TzrD3pNF9LTurNJL3A6P41cNYGe7K7V
	rWPs5MN16/THs9u8G8yka0Sl+pZUtZ4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797607355;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=P859/I2Q/r8UagNMaaSQ6BNTbfEkxUbBkw/kQ3eHWk8=;
	b=ngKDFqoHXV03OmirbKIxyn7bwlngIU9INDH0lQY9m5BDGQsC0dobRiWFbt7Oazoy1dQNGb
	ykQbsdIHBKxTnSCg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797607355; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=P859/I2Q/r8UagNMaaSQ6BNTbfEkxUbBkw/kQ3eHWk8=;
	b=bfHhpGNBcbcNeZOPsycL5Z6Q3s0kxRKnMLyB0fz5kIlbz2mNN8855U9SklBPJa0zQoe+lw
	XdCGj9wKo+kzI6SFar86/4qB4rKYNzTEdB5GaZ7TzrD3pNF9LTurNJL3A6P41cNYGe7K7V
	rWPs5MN16/THs9u8G8yka0Sl+pZUtZ4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797607355;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=P859/I2Q/r8UagNMaaSQ6BNTbfEkxUbBkw/kQ3eHWk8=;
	b=ngKDFqoHXV03OmirbKIxyn7bwlngIU9INDH0lQY9m5BDGQsC0dobRiWFbt7Oazoy1dQNGb
	ykQbsdIHBKxTnSCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D57111348F;
	Fri, 18 Dec 2026 15:22:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id pg4WMbpPJWtyMwAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 18 Dec 2026 15:22:34 +0000
Message-ID: <59a3c7a3-46f2-4edf-b75d-6a0e73c548c4@suse.de>
Date: Fri, 18 Dec 2026 16:22:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 11/11] nvme-auth: distinguish between generated and
 pre-provisioned keys
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org,
 Martin Belanger <martin.nvme.dev@gmail.com>,
 Martin Belanger <martin.belanger@dell.com>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
 <20261218-dhchap-keyring-v4-v11-11-4f55c49de35a@kernel.org>
 <sashiko-outbox-277814@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-277814@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Score: -11.79
X-Spamd-Result: default: False [-11.79 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[19];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[lists.infradead.org,vger.kernel.org,gmail.com,dell.com];
	RCVD_COUNT_TWO(0.00)[2];
	TAGGED_RCPT(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_072237_518610_BD6A0690 
X-CRM114-Status: GOOD (  26.50  )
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 2:46 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] nvmet-auth: unsynchronized ctrl key release in
>    nvmet_setup_auth() causes UAF
> - [Low] nvme-auth: undocumented target configfs key serial ABI and
>    format mismatch
> - [Low] nvmet-auth: nvmet_setup_auth() returns 0 after clearing keys on
>    re-auth
> --
> 
> commit 64512fa198fc4a6d42a918fa36b05e3d11932b6c
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-auth: distinguish between generated and pre-provisioned keys
> 
> This commit tracks whether DH-HMAC-CHAP keys were auto-generated or
> pre-provisioned, adds host kxchap_host_key and kxchap_ctrl_key fabrics
> connect options and sysfs re-authentication support, and allows target
> configfs host attributes to accept pre-provisioned key serials.
> 
> [ ... ]
> 
>> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
>> index 02467180fabc1..0b2aad63c8c97 100644
>> --- a/drivers/nvme/target/auth.c
>> +++ b/drivers/nvme/target/auth.c
> 
> [ ... ]
> 
>> @@ -193,6 +205,10 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
>>   
>>   	if (!host->dhchap_key) {
>>   		pr_debug("No authentication provided\n");
>> +		key_put(ctrl->host_key);
>> +		ctrl->host_key = NULL;
>> +		key_put(ctrl->ctrl_key);
>> +		ctrl->ctrl_key = NULL;
>>   		goto out_unlock;
>>   	}
>>   	host_key = key_get(host->dhchap_key);
> 
> [Severity: High]
> Can dropping ctrl->host_key and ctrl->ctrl_key here cause a use-after-free
> when an I/O queue authenticates concurrently?
> 
> nvmet_execute_auth_send() on qid 0 calls nvmet_setup_auth() while holding
> only sq0->auth_lock and shared nvmet_config_sem.  An I/O queue (qid >= 1)
> holds only its own sqN->auth_lock when nvmet_auth_reply() ->
> nvmet_auth_host_hash() (or nvmet_auth_success1() -> nvmet_auth_ctrl_hash())
> passes ctrl->host_key or ctrl->ctrl_key directly to nvme_auth_transform_key()
> without taking a key reference.
> 
Added a mutex for the next version.

> If the administrator clears or replaces the host key in configfs so that
> ctrl holds the last reference, a remote initiator can trigger:
> 
> CPU0 (qid 0)                       CPU1 (qid >= 1)
> nvmet_execute_auth_send()          nvmet_execute_auth_send()
>    mutex_lock(&sq0->auth_lock)        mutex_lock(&sqN->auth_lock)
>    nvmet_setup_auth(..., true)        nvmet_auth_reply()
>      down_read(&nvmet_config_sem)       nvmet_auth_host_hash()
>      key_put(ctrl->host_key)              nvme_auth_transform_key(
>        /* last ref dropped */                 ctrl->host_key, ...)
>      ctrl->host_key = NULL                  down_read(&key->sem)
>                                               <-- use-after-free
> 
> The key replacement path later in nvmet_setup_auth() also calls key_put()
> on the old ctrl->host_key and ctrl->ctrl_key without controller-wide
> serialization, and nvmet_check_auth_status() reads ctrl->host_key
> locklessly.  Pinning the key under a controller-wide lock (or holding
> per-SQ key references) before calling nvme_auth_transform_key() would avoid
> the race.
> 
> [Severity: Low]
> Should nvmet_setup_auth() return an error when host->dhchap_key is NULL and
> reset is true?
> 
> During admin queue re-authentication, nvmet_execute_auth_send() calls
> nvmet_setup_auth(ctrl, req->sq, true) and checks dhchap_status to abort
> immediately with NVME_AUTH_DHCHAP_MESSAGE_FAILURE1.  Returning 0 after
> clearing ctrl->host_key lets the exchange proceed to a challenge only to
> fail unconditionally in nvmet_auth_reply() when it sees !ctrl->host_key.
> Returning NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE when reset is true would
> fail immediately while keeping ret == 0 for initial connect.
> 
> [ ... ]
> 
>> diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
>> index dc99478f8c0d1..3137d701420ea 100644
>> --- a/drivers/nvme/target/configfs.c
>> +++ b/drivers/nvme/target/configfs.c
>> @@ -2248,11 +2248,15 @@ static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
>>   	down_read(&key->sem);
>>   	ret = nvme_dhchap_validate_key(key);
>>   	if (!ret) {
>> -		ret = key->type->read(key, page, PAGE_SIZE);
>> -		if (ret > 0) {
>> -			page[ret] = '\n';
>> -			ret++;
>> -		}
>> +		if (host->dhchap_key_generated) {
>> +			ret = key->type->read(key, page, PAGE_SIZE);
>> +			if (ret > 0) {
>> +				page[ret] = '\n';
>> +				ret++;
>> +			}
>> +		} else
>> +			ret = scnprintf(page, PAGE_SIZE,
>> +					"%d\n", key_serial(key));
>>   	}
>>   	up_read(&key->sem);
>>   	key_put(key);
> 
> [Severity: Low]
> Should target configfs format pre-provisioned key serials consistently with
> host sysfs and update Documentation/ABI/stable/configfs-nvmet?
> 
> nvmet_host_dhchap_key_show() and nvmet_host_dhchap_ctrl_key_show() emit
> decimal ("%d\n"), whereas all four host sysfs attributes (dhchap_secret,
> dhchap_ctrl_secret, kxchap_host_key, and kxchap_ctrl_key) emit 0x-prefixed
> hexadecimal ("0x%08x\n").
> 
> Documentation/ABI/stable/configfs-nvmet was not updated and still states
> that dhchap_key and dhchap_ctrl_key only accept "DHHC-1:" strings,
> contradicting the numeric key serial input in nvmet_auth_set_key() and the
> serial read-back here.  The commit message also omits the new
> kxchap_host_key= and kxchap_ctrl_key= fabrics connect options, the host
> dhchap_secret and dhchap_ctrl_secret hex serial read-back change, and the
> target configfs key serial input and read-back changes.
> 
Fixed documentation and output stirngs for the next version.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

