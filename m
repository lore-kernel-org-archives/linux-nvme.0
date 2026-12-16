Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B9F606A339
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 12:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D5OVfiDH;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=H3kcrZ85;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=b+/Oswc+;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=H3kcrZ85;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=b+/Oswc+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OLsEpsH3z82b0xhBCPFLMhQlAAZQKLutiqGkhaNXtTc=; b=D5OVfiDHbqRF+C
	rx/ATQLM2dNTz+GXhhMzVKiDyPSWXH5GE1PWFX36zRr/GVR68kcBx7xwHOIHlRsBY0Wya17VTQdGg
	0OIEY3mPGmYR2ZLlaKsWRzSNIGmrTA6vU/JxkcGklYxru6zBDVOMc5294WVJk65WJv4OCOmZGOOFw
	boG4vRqHCSdY/Qo+JJkcK7s32cn+Gk7XG0zol12VCs2JukwzPc5sgZ2UFRbIR2z7JkSuTj0BQ/m7Q
	gHtNhWe+HDCINTTNoICCRpiAtwcmZzN69+mVsJUMyLFlNYKro3jAQZ0gyLTFlaKFw46Uz2ehirIdc
	6YBExo2NSYlfndirQIHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoTp-0000000DmXm-1MdT;
	Wed, 16 Dec 2026 12:51:37 +0000
Received: from smtp-out1.suse.de ([195.135.223.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoTm-0000000DmXA-1pLn
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 12:51:35 +0000
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 3E4B3228C5;
	Wed, 16 Dec 2026 12:51:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797425491; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OLsEpsH3z82b0xhBCPFLMhQlAAZQKLutiqGkhaNXtTc=;
	b=H3kcrZ85AE1fx4nQWWRdeHk4amOg49D35ajBrhNRxeNl3QoaDbqq3i+BDEu1IGYsbsmMNx
	/kHEUX4cg1KVnDH4YC+vnVwdQR8z+Clr3FRhy3ktLKLp2aoLlb9DmbZInuFaBbYVOnH9x2
	tx+ZFgA2lL1IKmDvoZDAQGcj1wsxMYw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797425491;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OLsEpsH3z82b0xhBCPFLMhQlAAZQKLutiqGkhaNXtTc=;
	b=b+/Oswc+xpiBsLXZ2hqsbBb2ZeRKJNX1tBzblNHGmfK+lFIK5BngPswCnksDuni42gdBgU
	Z5zzwjb3Kwn8SIDg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=H3kcrZ85;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="b+/Oswc+"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797425491; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OLsEpsH3z82b0xhBCPFLMhQlAAZQKLutiqGkhaNXtTc=;
	b=H3kcrZ85AE1fx4nQWWRdeHk4amOg49D35ajBrhNRxeNl3QoaDbqq3i+BDEu1IGYsbsmMNx
	/kHEUX4cg1KVnDH4YC+vnVwdQR8z+Clr3FRhy3ktLKLp2aoLlb9DmbZInuFaBbYVOnH9x2
	tx+ZFgA2lL1IKmDvoZDAQGcj1wsxMYw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797425491;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OLsEpsH3z82b0xhBCPFLMhQlAAZQKLutiqGkhaNXtTc=;
	b=b+/Oswc+xpiBsLXZ2hqsbBb2ZeRKJNX1tBzblNHGmfK+lFIK5BngPswCnksDuni42gdBgU
	Z5zzwjb3Kwn8SIDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CA0C613408;
	Wed, 16 Dec 2026 12:51:29 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id HqRZL1GJImthQAAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 16 Dec 2026 12:51:29 +0000
Message-ID: <42db57c9-8845-42fe-ae8e-605ac5e7ab08@suse.de>
Date: Wed, 16 Dec 2026 13:51:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 03/11] nvme-keyring: drop nvme_tls_psk_revoked()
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
 <20261216-dhchap-keyring-v4-v9-3-6fa48550137d@kernel.org>
 <sashiko-outbox-272994@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-272994@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 3E4B3228C5
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	RCPT_COUNT_TWELVE(0.00)[17];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:email,suse.de:dkim];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Level: 
X-Spam-Score: -13.50
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_045134_743736_7EA843AE 
X-CRM114-Status: GOOD (  27.75  )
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

On 12/16/26 1:16 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] nvme-fabrics: nvmf_parse_key() rejects valid keyrings on
>    NVMF_OPT_KEYRING
> - [Medium] nvme-tcp: nvme_tcp_tls_done() breaks reconnect stop on
>    expired TLS PSKs
> - [Low] nvme-keyring: commit message omits material behavioral changes
>    in diff
> --
> 
> commit b32a4b66f51c9e8fa4adf1c50dbad1851a01276a
> Author: Hannes Reinecke <hare@kernel.org>
> 
>> nvme-keyring: drop nvme_tls_psk_revoked()
>>
>> Replace nvme_tls_psk_revoked() with the built-in function key_validate()
>> and implement nvme_tls_psk_validate_key() to separate lookup from
>> validation of TLS PSK keys. With that the original nvme_tls_key_lookup()
>> function can be dropped, and callers use key_lookup() followed by
>> nvme_tls_psk_validate_key().
>>
>> Signed-off-by: Hannes Reinecke <hare@kernel.org>
> 
> [Severity: Low]
> Should the commit message also describe the behavioral changes in this
> patch?  In addition to separating lookup from validation, the diff stops
> reconnect retries on -EKEYREVOKED in nvmf_should_reconnect(), restricts
> key->type to &nvme_tls_psk_key_type in nvme_tls_psk_validate_key(), and
> propagates the exact validation error into queue->tls_err in
> nvme_tcp_tls_done() instead of mapping failures to -ENOKEY.
> 
Detailing out every error code will be too much noise for the patch
description, but I'll add a note for ->tls_err.

> [ ... ]
> 
>> diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
>> index 5ed91557f0706..54b934b9eb3b4 100644
>> --- a/drivers/nvme/host/fabrics.c
>> +++ b/drivers/nvme/host/fabrics.c
> 
> [ ... ]
> 
>> @@ -660,17 +662,25 @@ static struct nvmf_transport_ops *nvmf_lookup_transport(
>>   static struct key *nvmf_parse_key(int key_id)
>>   {
>>   	struct key *key;
>> +	int ret;
>>   
>>   	if (!IS_ENABLED(CONFIG_NVME_TCP_TLS)) {
>>   		pr_err("TLS is not supported\n");
>>   		return ERR_PTR(-EINVAL);
>>   	}
>>   
>> -	key = nvme_tls_key_lookup(key_id);
>> -	if (IS_ERR(key))
>> +	key = key_lookup(key_id);
>> +	if (IS_ERR(key)) {
>>   		pr_err("key id %08x not found\n", key_id);
>> -	else
>> -		pr_debug("Using key id %08x\n", key_id);
>> +		return ERR_CAST(key);
>> +	}
>> +	ret = nvme_tls_psk_validate_key(key);
>> +	if (ret < 0) {
>> +		pr_err("key id %08x invalid\n", key_id);
>> +		key_put(key);
>> +		return ERR_PTR(ret);
>> +	}
>> +	pr_debug("Using key id %08x\n", key_serial(key));
>>   	return key;
>>   }
> 
> [Severity: High]
> Does this reject valid keyrings passed via the keyring=<id> option?
> 
> nvmf_parse_options() calls nvmf_parse_key() for both NVMF_OPT_KEYRING
> and NVMF_OPT_TLS_KEY.  Keyrings have key->type == &key_type_keyring, so
> nvme_tls_psk_validate_key() now rejects them with -EKEYREJECTED and
> breaks /dev/nvme-fabrics connects that specify keyring=<id>.
> 
> Conversely, passing a TLS PSK serial to keyring=<id> now passes
> validation and stores a non-keyring key in opts->keyring.  Validating
> keyring options against key_type_keyring and using
> nvme_tls_psk_validate_key() only for NVMF_OPT_TLS_KEY would avoid both
> problems.
> 
Yeah, you are correct. Added two new functions 'nvme_keyring_validate()'
and 'nvmf_parse_keyring' to separate these two cases.

>> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
>> index 62a594b8ab9bf..55710558b4ea7 100644
>> --- a/drivers/nvme/host/tcp.c
>> +++ b/drivers/nvme/host/tcp.c
>> @@ -2028,6 +2028,7 @@ static void nvme_tcp_tls_done(void *data, int status, key_serial_t pskid)
>>   	struct nvme_tcp_ctrl *ctrl = queue->ctrl;
>>   	int qid = nvme_tcp_queue_id(queue);
>>   	struct key *tls_key;
>> +	int ret;
>>   
>>   	dev_dbg(ctrl->ctrl.device, "queue %d: TLS handshake done, key %x, status %d\n",
>>   		qid, pskid, status);
>> @@ -2037,18 +2038,26 @@ static void nvme_tcp_tls_done(void *data, int status, key_serial_t pskid)
>>   		goto out_complete;
>>   	}
>>   
>> -	tls_key = nvme_tls_key_lookup(pskid);
>> +	tls_key = key_lookup(pskid);
>>   	if (IS_ERR(tls_key)) {
>> -		dev_warn(ctrl->ctrl.device, "queue %d: Invalid key %x\n",
>> +		dev_warn(ctrl->ctrl.device, "queue %d: key %08x not found\n",
>>   			 qid, pskid);
>>   		queue->tls_err = -ENOKEY;
>> -	} else {
>> -		queue->tls_enabled = true;
>> -		if (qid == 0)
>> -			ctrl->ctrl.tls_pskid = key_serial(tls_key);
>> +		goto out_complete;
>> +	}
>> +	ret = nvme_tls_psk_validate_key(tls_key);
>> +	if (ret) {
>>   		key_put(tls_key);
>> -		queue->tls_err = 0;
>> +		dev_warn(ctrl->ctrl.device, "queue %d: key %08x invalid\n",
>> +			 qid, pskid);
>> +		queue->tls_err = ret;
>> +		goto out_complete;
>>   	}
> 
> [Severity: Medium]
> Can propagating -EKEYEXPIRED here cause reconnect loops on an expired
> TLS PSK?
> 
> nvme_tls_psk_validate_key() calls key_validate(), which returns
> -EKEYEXPIRED once a key reaches its expiry time.  Because
> nvmf_should_reconnect() only stops retries for -EKEYREJECTED,
> -EKEYREVOKED, and -ENOKEY, an expired PSK will keep triggering
> reconnect attempts up to max_reconnects (or indefinitely when
> ctrl_loss_tmo is -1).
> 
> Since nvme_tcp_consume_tls_record() also returns -EKEYEXPIRED on
> TLS_HANDSHAKE_KEYUPDATE where a reconnect is expected, mapping expired
> PSK validation failures to -ENOKEY in nvme_tcp_tls_done() would stop
> pointless retries without breaking KeyUpdate recovery.
> 
Fair point. Mapping -EKEYEXPIRED onto -ENOKEY.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

