Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38904606A338
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 11:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v0muyRGf;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=IzwKc1le;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=X64pmAUn;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=IzwKc1le;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=X64pmAUn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4I89MPVFqvyoVNDtzfCAaIqCzXCDTAbnXwDUh9Ze8T4=; b=v0muyRGfU7FfKb
	eHJwXdCjwKuJL12LkoAIBoS2JKjT/uXeY6qP60u/qhX5I6El+nEJYN63rajgpksKdx4dRNwx5qE0E
	u8CapwUbfqb8POiTnd28W/nXYu/X4vNbLsscE8dUExWXmZcZWGJfVMDAy9hyJZZIN9If5ortDjfrj
	Kba1b8TF9Dpyh8l+dz+WsQvMmNDIDZ3Wwq0wq3RwqbW3AdGC1NEc6+5pZvLim9hQJ+vCivFo3eGff
	64kFHIgCmlQeFYCjBkv6PVJ1/7w+2ZKfq2eP2qsW0+XVFL5FIxQehJb1JIl1XhF8bC2e5pmbPXBfA
	LViHnon8r8bkRmJ3kn5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFSC-0000000Bizq-22PT;
	Wed, 09 Dec 2026 11:03:20 +0000
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFRx-0000000Biwy-1YzS
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 11:03:19 +0000
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 731621FB3B;
	Wed,  9 Dec 2026 11:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796814183; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4I89MPVFqvyoVNDtzfCAaIqCzXCDTAbnXwDUh9Ze8T4=;
	b=IzwKc1lex6fD1DTSypXhEWJAsC4GE3zZvNGljALCfRoYY41T0dvB1BUl5F0x3FZocHEupM
	0QiKbTO2s8Al/AL2oHkXV08xzJNKj2xI3FgJdsvFNcH7eS8pfk9Rx5TN8rDkcoGyUsolfH
	sdnno7WWaKFutlKtg/yhgq32etQXo0w=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796814183;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4I89MPVFqvyoVNDtzfCAaIqCzXCDTAbnXwDUh9Ze8T4=;
	b=X64pmAUno2BvFrk6al+j3JlfX0DWmUjXH3LftFx2ByUr3oWvbqq56EVGnNHgis0ePN0Pty
	fabGf0IHkdzsLGBg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=IzwKc1le;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=X64pmAUn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796814183; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4I89MPVFqvyoVNDtzfCAaIqCzXCDTAbnXwDUh9Ze8T4=;
	b=IzwKc1lex6fD1DTSypXhEWJAsC4GE3zZvNGljALCfRoYY41T0dvB1BUl5F0x3FZocHEupM
	0QiKbTO2s8Al/AL2oHkXV08xzJNKj2xI3FgJdsvFNcH7eS8pfk9Rx5TN8rDkcoGyUsolfH
	sdnno7WWaKFutlKtg/yhgq32etQXo0w=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796814183;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4I89MPVFqvyoVNDtzfCAaIqCzXCDTAbnXwDUh9Ze8T4=;
	b=X64pmAUno2BvFrk6al+j3JlfX0DWmUjXH3LftFx2ByUr3oWvbqq56EVGnNHgis0ePN0Pty
	fabGf0IHkdzsLGBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 20F93134C6;
	Wed,  9 Dec 2026 11:03:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id GciNOmY1GWs0XQAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 09 Dec 2026 11:03:03 +0000
Message-ID: <1ae16dfd-1f0a-457d-a1e0-53788976ed51@suse.de>
Date: Wed, 9 Dec 2026 12:03:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 06/15] nvme-keyring: add 'dhchap' key type
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-6-78b559207d47@kernel.org>
 <sashiko-outbox-256484@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-256484@kernel.org>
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
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[17];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[infradead.org:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.de:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Score: -13.50
X-Spam-Level: 
X-Rspamd-Queue-Id: 731621FB3B
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_030316_637783_06A9AD6F 
X-CRM114-Status: GOOD (  29.57  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 1:40 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] nvme-keyring: KEY_TYPE_NET_DOMAIN causes NULL deref when
>    CONFIG_NET=n
> - [Medium] nvme-keyring: user_update() reserves raw datalen instead of
>    quotalen
> - [Medium] nvme-keyring: %lu format mismatch for size_t in
>    nvme_dhchap_psk_preparse()
> - [Low] nvme-keyring: wrong filename keytype-dhchap.c in MAINTAINERS
> - [Low] nvme-keyring: inverted kernel-doc for
>    nvme_dhchap_encoded_key_size()
> --
> 
> commit b88b2e1c1f7c086a944cd0ad04cdf638773edeb2
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-keyring: add 'dhchap' key type
> 
> This commit adds a standalone 'dhchap' key type module for storing
> DH-HMAC-CHAP secret keys using a user-type compatible payload with a
> base64-encoded read callback.
> 
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index c69ba4d35d7f3..7f46345640169 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -20052,6 +20052,7 @@ L:	linux-nvme@lists.infradead.org
>>   S:	Supported
>>   F:	drivers/nvme/common/auth.c
>>   F:	drivers/nvme/common/keyring.c
>> +F:	drivers/nvme/common/keytype-dhchap.c
> 
> [Severity: Low]
> The file added by this patch is drivers/nvme/common/keytype_dhchap.c with
> an underscore rather than a hyphen, so this entry will not match it.
> 
Will be fixed with the next round.

>> diff --git a/drivers/nvme/common/keytype_dhchap.c b/drivers/nvme/common/keytype_dhchap.c
>> new file mode 100644
>> index 0000000000000..8d00f2f754303
>> --- /dev/null
>> +++ b/drivers/nvme/common/keytype_dhchap.c
> 
> [ ... ]
> 
>> +	/* Limit the maximum size of a key to 1k to avoid overflow */
>> +	if (!prep->data || prep->datalen < 10 || prep->datalen > 1024) {
>> +		pr_debug("%s: Invalid key data length %lu",
>> +			 __func__, prep->datalen);
>> +		goto out_err;
>> +	}
> 
> [Severity: Medium]
> Should %lu be %zu here?  prep->datalen has type size_t, so %lu triggers a
> -Wformat warning (and breaks CONFIG_WERROR=y builds) on 32-bit
> architectures.  The format string is also missing a trailing newline.
> 
Fixed for the next version.

> [ ... ]
> 
>> +/**
>> + * nvme_dhchap_encoded_key_size - Size of the base64-encoded key
>> + * @size: size of the decoded key
>> + *
>> + * Returns the expected size of the key after base64 decoding
>> + * including 4 bytes of CRC.
>> + */
>> +static inline int nvme_dhchap_encoded_key_size(int size)
> 
> [Severity: Low]
> This kernel-doc says "after base64 decoding", but
> nvme_dhchap_encoded_key_size() returns the size after base64 encoding.
> 
Fixed for the next version.

> [ ... ]
> 
>> +static struct key_type nvme_dhchap_psk_key_type = {
>> +	.name           = "dhchap",
>> +	.flags          = KEY_TYPE_NET_DOMAIN,
> 
> [Severity: High]
> Can KEY_TYPE_NET_DOMAIN cause a NULL pointer dereference when CONFIG_NET
> is disabled?
> 
> NVME_KEYTYPE_DHCHAP does not depend on NET, and init_nsproxy.net_ns is
> NULL when CONFIG_NET=n.  Any add_key("dhchap", ...) then dereferences
> current->nsproxy->net_ns->key_domain in key_set_index_key() and oopses.
> Either depend on NET in Kconfig or gate the flag on IS_ENABLED(CONFIG_NET).
> 

Fixed with the next version.

>> +	.preparse       = nvme_dhchap_psk_preparse,
>> +	.free_preparse  = user_free_preparse,
>> +	.instantiate    = generic_key_instantiate,
>> +	.update         = user_update,
> 
> [Severity: Medium]
> Does pairing generic_key_instantiate() with user_update() overcharge key
> quota on update?
> 
> nvme_dhchap_psk_preparse() sets prep->quotalen to the decoded payload
> size (38, 54, or 70 bytes) while prep->datalen stays at the raw input
> length (up to 1024 bytes).  generic_key_instantiate() reserves
> prep->quotalen, but user_update() reserves prep->datalen.
> 
> Updating a key via keyctl(KEYCTL_UPDATE, ...) therefore inflates
> key->datalen and quota usage, and can fail with -EDQUOT when rotating a
> key in place near the quota limit.  A dedicated update callback reserving
> prep->quotalen would keep creation and update consistent.
> 
Added a new nvme_dhchap_psk_update() function in the next version.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

