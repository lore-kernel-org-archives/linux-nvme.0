Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4205606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 09:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5B4iopAc;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=pJCrunw1;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vrNSxA22;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=pJCrunw1;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vrNSxA22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=947x3OkGCUMrItBJZbtLm6LuKC47//rBLr7Mht2ZhtY=; b=5B4iopAcKa8TAq
	DtoWmGvUwJNWq8d+B0QCyH97VVghbohckxhqzg97f1aMVKyzaU4YOXBrBra2tYWmInv/F9Id4U1xS
	wNMYn3LlNcGqoW2XfT4Bv7DQAwdVeLSah1e96JSOMb7G+8g/hgykuGqeWMQs8bzLdc4nnuOXmX1GA
	AYWODQ79G+vFs4oyap6uC1Qqz7XZGvu3sF5Fb64i+9sR8oihJP11nywoimNW2roo7PwheNScmF+H+
	5JSLpUl48BLW7VnFSwZxeIQoTPfL57OpqpIhAWxySLLxFyI1wdvtYFRm47/aqKf+jp4rLV6l2kJBG
	fGUJxWrH09OZmXbOENKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7MT-0000000G9Iz-2c9D;
	Thu, 17 Dec 2026 09:01:17 +0000
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7MP-0000000G9HC-3GBs
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 09:01:15 +0000
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 04C0A21F7E;
	Thu, 17 Dec 2026 09:00:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797498054; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=947x3OkGCUMrItBJZbtLm6LuKC47//rBLr7Mht2ZhtY=;
	b=pJCrunw1e4j/MemDqg5klAnOcPlcQm8Hlf+CtgTHzeVhrukhdfBuN0qYToNKIT17KmjE9a
	nBLWPvMtvU40RElZmfc8FJe6n2UeWCiXpWE3ys1Of9iS3Lc6NmbkvnQw3OFJF42vlOldmJ
	23SpQH1rcfH9oEP5tfSgVR9OB/V2LSE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797498054;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=947x3OkGCUMrItBJZbtLm6LuKC47//rBLr7Mht2ZhtY=;
	b=vrNSxA22rZa+XrtHgSEMkQkdGcV7izgvWNPv2yzWczw6k+6ZKH7/EU5yn81GOkgbuFb8vp
	RDjUj94A7cSyInCg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=pJCrunw1;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=vrNSxA22
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797498054; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=947x3OkGCUMrItBJZbtLm6LuKC47//rBLr7Mht2ZhtY=;
	b=pJCrunw1e4j/MemDqg5klAnOcPlcQm8Hlf+CtgTHzeVhrukhdfBuN0qYToNKIT17KmjE9a
	nBLWPvMtvU40RElZmfc8FJe6n2UeWCiXpWE3ys1Of9iS3Lc6NmbkvnQw3OFJF42vlOldmJ
	23SpQH1rcfH9oEP5tfSgVR9OB/V2LSE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797498054;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=947x3OkGCUMrItBJZbtLm6LuKC47//rBLr7Mht2ZhtY=;
	b=vrNSxA22rZa+XrtHgSEMkQkdGcV7izgvWNPv2yzWczw6k+6ZKH7/EU5yn81GOkgbuFb8vp
	RDjUj94A7cSyInCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7468513408;
	Thu, 17 Dec 2026 09:00:52 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id IZhSFcSkI2vVQAAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 17 Dec 2026 09:00:52 +0000
Message-ID: <79771f3c-92eb-4ec7-af5b-c89866c744df@suse.de>
Date: Thu, 17 Dec 2026 10:00:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 03/11] nvme-keyring: drop nvme_tls_psk_revoked()
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-3-2aa8028e00fa@kernel.org>
 <sashiko-outbox-273532@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-273532@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[17];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim,suse.de:email];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.50
X-Spam-Level: 
X-Rspamd-Queue-Id: 04C0A21F7E
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_010113_964159_F382526B 
X-CRM114-Status: GOOD (  25.12  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 5:49 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] nvme-keyring: nvme_keyring_validate() omits key_is_positive()
>    check
> - [Medium] nvme-keyring: missing inline on nvme_keyring_validate() stub
> - [Low] nvme-keyring: commit message omits material behavioral changes
>    in diff
> --
> 
> commit 856911fac17ae68b9a4aa0ce910efdda771ceaa6
> Author: Hannes Reinecke <hare@kernel.org>
> 
>> nvme-keyring: drop nvme_tls_psk_revoked()
>>
>> Replace nvme_tls_psk_revoked() with the built-in function key_validate()
>> and implement nvme_tls_psk_validate_key() to separate lookup from
>> validation of TLS PSK keys. With that the original nvme_tls_key_lookup()
>> function can be dropped, and callers should key_lookup() followed by
>> nvme_tls_psk_validate_key().
>> It changes the return values of ->tls_err to carry the actual error
>> codes from key validation instead of the generic -ENOKEY.
>>
>> Signed-off-by: Hannes Reinecke <hare@kernel.org>
> 
> [Severity: Low]
> Should the commit message mention the other behavioral and API changes
> in this patch?
> 
> The diff also enforces key->type == &nvme_tls_psk_key_type in
> nvme_tls_psk_validate_key() and remaps -EKEYEXPIRED to -ENOKEY, adds
> nvme_keyring_validate() and nvmf_parse_keyring() to validate
> NVMF_OPT_KEYRING against key_type_keyring, and adds -EKEYREVOKED to
> nvmf_should_reconnect().
> 
>> diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
>> index 04dc2f6007f25..cd86cb74d1aad 100644
>> --- a/drivers/nvme/common/keyring.c
>> +++ b/drivers/nvme/common/keyring.c
> 
> [ ... ]
> 
>> @@ -246,6 +244,21 @@ key_serial_t nvme_tls_psk_default(struct key *keyring,
>>   }
>>   EXPORT_SYMBOL_GPL(nvme_tls_psk_default);
>>   
>> +int nvme_keyring_validate(struct key *keyring)
>> +{
>> +	int ret;
>> +
>> +	if (IS_ERR_OR_NULL(keyring))
>> +		return -ENOKEY;
>> +	down_read(&keyring->sem);
>> +	ret = key_validate(keyring);
>> +	if (!ret && keyring->type != &key_type_keyring)
>> +		ret = -EKEYREJECTED;
>> +	up_read(&keyring->sem);
>> +	return ret;
>> +}
>> +EXPORT_SYMBOL_GPL(nvme_keyring_validate);
> 
> [Severity: Medium]
> Can nvme_keyring_validate() accept an uninstantiated keyring?
> 
> nvmf_parse_keyring() looks up the keyring directly via key_lookup(),
> which can return a key in KEY_IS_UNINSTANTIATED state, and
> key_validate() only checks flags and expiry rather than key->state.
> 
> Once stored in opts->keyring, nvme_tls_psk_refresh() can insert PSK
> keys into keyring->keys via key_create_or_update().  If instantiation
> fails, key_gc_unused_keys() skips keyring_destroy() on non-positive
> keys and leaks the assoc_array nodes and key references.
> 
> Checking key_is_positive(keyring) avoids both this leak and a data race
> if keyring_instantiate() later calls assoc_array_init() without
> keyring->sem.
> 
> In this patch, nvme_tls_psk_validate_key() has the same omission,
> though it is fixed later in commit "nvme-common: Separate out keytype
> 'psk'".
> 
Fixed with the next version.

> [ ... ]
> 
>> diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
>> index ab8971afa9734..5db12c4de1b07 100644
>> --- a/include/linux/nvme-keyring.h
>> +++ b/include/linux/nvme-keyring.h
> 
> [ ... ]
> 
>> @@ -34,9 +35,13 @@ static inline key_serial_t nvme_keyring_id(void)
>>   {
>>   	return 0;
>>   }
>> -static inline struct key *nvme_tls_key_lookup(key_serial_t key_id)
>> +static inline int nvme_tls_psk_validate_key(struct key *key)
>>   {
>> -	return ERR_PTR(-ENOTSUPP);
>> +	return -EKEYREJECTED;
>> +}
>> +static int nvme_keyring_validate(struct key *keyring)
>> +{
>> +	return -EKEYREJECTED;
>>   }
> 
> [Severity: Medium]
> Is inline missing on this stub?  When CONFIG_NVME_KEYRING is disabled,
> translation units that include linux/nvme-keyring.h without calling
> nvme_keyring_validate() (such as drivers/nvme/host/tcp.c) will emit
> -Wunused-function warnings and fail to build under CONFIG_WERROR=y.
> 
Added an 'inline' statement to the next version.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

