Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD2A606A33D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 09:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1ZN16SZZ;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qtZLK43n;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qESP8Kt8;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qtZLK43n;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qESP8Kt8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CxZxWVTiBIvxRwi0NAmX2VPdeMYIb9cWp2EVjAHGoiQ=; b=1ZN16SZZ2JrWjr
	dEiQRTFCcCU4eB1UGKE62A6JPtq/OWi1jGJNC5/bPJFHfG3TBuEVGp/en/GAXC8Ywq5DBptTdeEmP
	ZH1cxwbev2x2JE01TbEYgHxekyUo8524Q5yQNfZnfcXFbutMK6DILCG++2FLOle+XzvyBHzVnJS7n
	HIdqrJR01XR8kPtbTv21CmYfYDMQJei7S14i9OHIVpwxG8RT4R5YH8/YwrjvRFLJu1T1HI0YUXo4a
	G5+aW8qCqZtCIxJg38kNnuKGxSG99GL62sn2ja513HRBJY4ZXixS5YG5qPAj8UCfprIyYPOHNOneV
	4zEflGLEIlKLCCkP2zWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7zF-0000000GFzv-3msW;
	Thu, 17 Dec 2026 09:41:21 +0000
Received: from smtp-out1.suse.de ([195.135.223.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7zD-0000000GFzG-2KaW
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 09:41:21 +0000
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 3004D22932;
	Thu, 17 Dec 2026 09:41:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797500477; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CxZxWVTiBIvxRwi0NAmX2VPdeMYIb9cWp2EVjAHGoiQ=;
	b=qtZLK43nhXejQj2sZ0a/eGiH0OXrsyOCAqFuRlnWnXvc8/EZCi4XiveGog35DDHdwdt1Sm
	RI1qb1S8bNUGjD4OWmLY/u7ixqMckQ3vz0ghrOHSPS6JaRKnojEvzwgs4NUOeR2RP4ggd9
	5rnFQSSxcxUMur8rr0eGNk/2pwUf8hs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797500477;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CxZxWVTiBIvxRwi0NAmX2VPdeMYIb9cWp2EVjAHGoiQ=;
	b=qESP8Kt8zgnPJTDYm37Kh52hbrJAq5B1V9J1Psw1qX0eGlAtn4fbNQ7SL4xs/fDwPzDo+3
	WhU/FwpoDeEcEpCg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=qtZLK43n;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=qESP8Kt8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797500477; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CxZxWVTiBIvxRwi0NAmX2VPdeMYIb9cWp2EVjAHGoiQ=;
	b=qtZLK43nhXejQj2sZ0a/eGiH0OXrsyOCAqFuRlnWnXvc8/EZCi4XiveGog35DDHdwdt1Sm
	RI1qb1S8bNUGjD4OWmLY/u7ixqMckQ3vz0ghrOHSPS6JaRKnojEvzwgs4NUOeR2RP4ggd9
	5rnFQSSxcxUMur8rr0eGNk/2pwUf8hs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797500477;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CxZxWVTiBIvxRwi0NAmX2VPdeMYIb9cWp2EVjAHGoiQ=;
	b=qESP8Kt8zgnPJTDYm37Kh52hbrJAq5B1V9J1Psw1qX0eGlAtn4fbNQ7SL4xs/fDwPzDo+3
	WhU/FwpoDeEcEpCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5E48B1348F;
	Thu, 17 Dec 2026 09:41:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id jtjKDDyuI2veagAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 17 Dec 2026 09:41:16 +0000
Message-ID: <68e33805-ed4b-44bf-9e44-05b9de0e23c1@suse.de>
Date: Thu, 17 Dec 2026 10:41:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 07/11] nvme-keyring: add 'dhchap' key type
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
 <20261216-dhchap-keyring-v4-v10-7-2aa8028e00fa@kernel.org>
 <sashiko-outbox-273531@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-273531@kernel.org>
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
	RCPT_COUNT_TWELVE(0.00)[17];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_ALL(0.00)[];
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
X-Rspamd-Queue-Id: 3004D22932
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_014119_897864_24FF6B6A 
X-CRM114-Status: GOOD (  29.20  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 5:48 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] nvme-keyring: quota and datalen mismatch in
>    nvme_dhchap_psk_update()
> - [Low] nvme-keyring: sscanf() accepts whitespace in dhchap key header
> - [Low] nvme-keyring: memchr() and strlen() truncate dhchap keys at NUL
> --
> 
> commit bfef6c90c59e8225e240b33f444450e4daef7185
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-keyring: add 'dhchap' key type
> 
> This commit adds the 'dhchap' key type in a separate module to store
> DH-HMAC-CHAP secret keys using a user-type compatible payload, with
> base64 decoding on preparse and encoding on read.
> 
>> diff --git a/drivers/nvme/common/keytype-dhchap.c b/drivers/nvme/common/keytype-dhchap.c
>> new file mode 100644
>> index 0000000000000..6f775908a039a
>> --- /dev/null
>> +++ b/drivers/nvme/common/keytype-dhchap.c
>> @@ -0,0 +1,279 @@
> 
> [ ... ]
> 
>> +static int nvme_dhchap_psk_preparse(struct key_preparsed_payload *prep)
>> +{
> 
> [ ... ]
> 
>> +	if (sscanf(data, "DHHC-%01hhu:%02hhu:%n",
>> +		   &version, &hmac, &offset) != 2 || offset != 10) {
>> +		pr_debug("%s: invalid key header\n", __func__);
>> +		goto out_free_data;
>> +	}
> 
> [Severity: Low]
> Can sscanf() accept malformed headers with embedded whitespace here?
> 
> vsscanf() skips leading whitespace before parsing integer conversions, so
> 10-byte prefixes like "DHHC- 1:1:" or "DHHC-1: 1:" parse version and hmac
> with offset == 10 and are accepted instead of returning -EINVAL.
> 
I don't think that matters. %n should be set to the correct offset, so 
whitespaces can be accepted. But the check for 'offset = 10' is wrong,
so removed that from the next version.

> [ ... ]
> 
>> +	datalen = prep->datalen - offset;
>> +	p = memchr(data + offset, ':', datalen);
>> +	if (p) {
>> +		*p = '\0';
>> +		datalen = strlen(data);
>> +		datalen -= offset;
>> +	}
> 
> [Severity: Low]
> Does mixing memchr() with strlen() silently truncate payloads at embedded
> NUL bytes?
> 
> Because memchr() scans past NUL bytes while strlen() stops at the first
> one, an input like "DHHC-1:01:<valid-base64>\0garbage:" is accepted
> instead of returning -EINVAL.  Any trailing bytes after the ':' delimiter
> are also ignored rather than rejected.
> 
It is safe here as the string is expected to be an base64-encoded 
string. So any embedded NULL character will mark the end of the string
(and base64 decoding will stop there), irrespective of the 'datalen'
setting; that is only used to size the 'upayload' data structure.
So a false positive.

> [ ... ]
> 
>> +	upayload->datalen = ret;
>> +	prep->quotalen = ret + 6;
> 
> [ ... ]
> 
>> +static int nvme_dhchap_psk_update(struct key *key, struct key_preparsed_payload *prep)
>> +{
>> +	struct user_key_payload *upayload = NULL;
>> +	int ret;
>> +
>> +	/*
>> +	 * Check the quota against the length of the key data,
>> +	 * excluding the 4 bytes of CRC and version and hmac bytes.
>> +	 */
>> +	ret = key_payload_reserve(key, prep->quotalen - 6);
>> +	if (ret < 0)
>> +		return ret;
> 
> [Severity: Medium]
> Should nvme_dhchap_psk_update() reserve the same quota length as
> generic_key_instantiate()?
> 
> generic_key_instantiate() reserves prep->quotalen (ret + 6), so updating a
> key with the same payload drops its quota charge and key->datalen (shown
> by user_describe() via KEYCTL_DESCRIBE and /proc/keys) by 6 bytes.  Near
> the quota limit, add_key() can also fail with -EDQUOT where update works.
> 
> Both paths should reserve the same length, either by passing
> prep->quotalen here or by setting prep->quotalen = ret in
> nvme_dhchap_psk_preparse().
> 
Hmm. Reverted to use 'user_update()' and set both prep->quotalen and
prep->datalen to the same value.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

