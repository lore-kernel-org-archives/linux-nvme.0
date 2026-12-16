Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4922D606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 13:56:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u6SX/ML7;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=T+TYQ4Xi;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zgC7/AuK;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YB2HuyFC;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xXBsKuoZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2SdPyXaZ+Z25SpeJc/AeLV18/FPCeJxaZlM4O+bdZy8=; b=u6SX/ML7l6rjbh
	0IMPq41zvXbass/rfwRB7lPogBHrFRFWi5RJu25isDvcO1kufnJbx+tWyKjsU8anLwm+Zqmgb7kLN
	fiZaQD1RE44JKI1/kRHv7zXPzx7PAtoWOxCtpp56sEz0Y1ktk1BkpeDFQgiubFekiNNhDB2FUoW+y
	K1NrEEB7n11umFxgvXAWG7V/HJs6qZeSat3Ckm63MTTLrIOW0JKnX8N1F/JMTG+kuLRZ9PY8fPgJN
	+CP+D3QngPSIaO6hg4pidlEueKI6nixEiRhQtTgRICqOEfHt6mwSI1rDH6Xsx0n6hyB2F6+wgj8ET
	S2NtHee86HN1nPpQDfmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpUU-0000000DwHj-30hi;
	Wed, 16 Dec 2026 13:56:22 +0000
Received: from smtp-out2.suse.de ([195.135.223.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpUO-0000000DwGd-45Xi
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 13:56:18 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id F11941FE58;
	Wed, 16 Dec 2026 13:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797429375; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2SdPyXaZ+Z25SpeJc/AeLV18/FPCeJxaZlM4O+bdZy8=;
	b=T+TYQ4Xi0jXc2b39Rl2XykeR4UsBtd5lestuzkruo99hM2LdK370hkp0xumQfY46tkmr4X
	zipxp0Pyl3InhkB8uXxI3fAfVhiy4OAov3pSElUn4EqB0oZ4GN+vUW8x96HvmZX2Xwj+XN
	DQhX+84NCdsKRD1hf4OaR7akY8sABOg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797429375;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2SdPyXaZ+Z25SpeJc/AeLV18/FPCeJxaZlM4O+bdZy8=;
	b=zgC7/AuKI6wV/s6b7pqx3tbBKEvXqXJrdkhDVDw917jrtcnsxCeEQbnH5W5itl0Ijwn3Sa
	oDYoIWRqEjHWXBBg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797429374; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2SdPyXaZ+Z25SpeJc/AeLV18/FPCeJxaZlM4O+bdZy8=;
	b=YB2HuyFCijUeGTZhXdxMTBJE6jwhYwBg3XHh4dr45osA62KfE4w1pPU3BNiF4KW+TuL7Zi
	U53uo/fZqHD5n7W4MbISrMtSxbZpExqikfPyBpke5AuQe3axVKZ4eO8m4pcBn8bgTNhjoU
	1QIC7Ilw4By9ZUZrhbl4VczV8jkvTrs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797429374;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2SdPyXaZ+Z25SpeJc/AeLV18/FPCeJxaZlM4O+bdZy8=;
	b=xXBsKuoZ2+9qNJHTmGGLQunZxDE39dk6lr1mZPlH9kMo3CEfh1NuBIUuDuAQwy1WX+MjSX
	aGQwNkayU8E62YCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B1C6513505;
	Wed, 16 Dec 2026 13:56:14 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id kt9pJ36YImtGBAAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 16 Dec 2026 13:56:14 +0000
Message-ID: <dcb67d17-0352-4b91-bdb3-1db9a1551990@suse.de>
Date: Wed, 16 Dec 2026 14:56:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 07/11] nvme-keyring: add 'dhchap' key type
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
 <20261216-dhchap-keyring-v4-v9-7-6fa48550137d@kernel.org>
 <sashiko-outbox-272999@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-272999@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Score: -13.29
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.998];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[17];
	MID_RHS_MATCH_FROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	URIBL_BLOCKED(0.00)[suse.de:email,infradead.org:email,imap1.dmz-prg2.suse.org:helo];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email,infradead.org:email]
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_055617_171312_D1AD037D 
X-CRM114-Status: GOOD (  30.70  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 1:18 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] nvme-keyring: nvme_dhchap_psk_update() corrupts key quota and
>    key->datalen
> - [High] nvme-keyring: select bypasses depends on NET causing NULL deref
> - [Medium] nvme-keyring: missing rcu_barrier() in
>    nvme_keytype_dhchap_exit()
> - [Low] nvme-keyring: MAINTAINERS lists keytype-dhchap.c instead of
>    keytype_dhchap.c
> --
> 
> commit 30c55f11775a114393ad2c90cb1c0928ef4a8cbe
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-keyring: add 'dhchap' key type
> 
> This commit adds a standalone 'dhchap' key type module for storing and
> formatting NVMe DH-HMAC-CHAP secret keys using a user-type compatible
> payload.
> 
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 5a329c4d10c42..987250c5f07cb 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -20051,6 +20051,7 @@ NVM EXPRESS FABRICS AUTHENTICATION
>>   M:	Hannes Reinecke <hare@suse.de>
>>   L:	linux-nvme@lists.infradead.org
>>   S:	Supported
>> +F:	drivers/nvme/common/keytype-dhchap.c
> 
> [Severity: Low]
> The new file is drivers/nvme/common/keytype_dhchap.c (with an underscore), so
> this hyphenated entry will not match it in scripts/get_maintainer.pl.
> 
Fixed up the filename.

>> diff --git a/drivers/nvme/common/keytype_dhchap.c b/drivers/nvme/common/keytype_dhchap.c
>> new file mode 100644
>> index 0000000000000..05ba8451df33f
>> --- /dev/null
>> +++ b/drivers/nvme/common/keytype_dhchap.c
> 
> [ ... ]
> 
>> +static int nvme_dhchap_psk_update(struct key *key, struct key_preparsed_payload *prep)
>> +{
>> +	struct user_key_payload *upayload = NULL;
>> +	int ret;
>> +
>> +	/* check the quota and attach the new data */
>> +	ret = key_payload_reserve(key, prep->quotalen);
>> +	if (ret < 0)
>> +		return ret;
>> +
>> +	/*
>> +	 * The key data is the actual key material plus
>> +	 * 4 bytes of CRC plus 1 byte version and 1 byte hmac.
>> +	 * And we need to subtract these extra bytes in order
>> +	 * for user_read() to just return the key material.
>> +	 */
>> +	key->datalen = prep->quotalen - 6;
> 
> [Severity: High]
> Does overwriting key->datalen here leak 6 bytes of key quota on every
> subsequent update?
> 
> key_payload_reserve() computes delta = (int)datalen - key->datalen and adds
> delta to both key->user->qnbytes and the 16-bit unsigned short key->quotalen.
> Shrinking key->datalen by 6 without releasing those bytes makes every later
> KEYCTL_UPDATE of the same key charge another 6 bytes, eventually failing with
> -EDQUOT or wrapping key->quotalen modulo 65536 so key_put() permanently leaks
> 65536 bytes from key->user->qnbytes.
> 
> In addition, user_read() uses upayload->datalen rather than key->datalen (and
> this key type uses nvme_dhchap_psk_read()), whereas user_describe() prints
> key->datalen, making the reported length change between creation and update.
> Removing this assignment keeps key->datalen in sync with
> key_payload_reserve() and generic_key_instantiate().
> 
Fixed (I hope...).

> [ ... ]
> 
>> +static struct key_type nvme_dhchap_psk_key_type = {
>> +	.name           = "dhchap",
>> +	.flags          = KEY_TYPE_NET_DOMAIN,
> 
> [Severity: High]
> Can setting KEY_TYPE_NET_DOMAIN unconditionally cause a NULL pointer
> dereference when CONFIG_NET is disabled?
> 
> NVME_KEYTYPE_DHCHAP is promptless, so its depends on NET in Kconfig is
> bypassed when NVME_AUTH selects it in commit "nvme-auth: switch to use
> 'struct key'" (for example with drivers/nvme/common/.kunitconfig where
> CONFIG_NET=n), emitting an unmet dependency warning while still building this
> module.  With CONFIG_NET=n, init_nsproxy.net_ns is NULL, so
> key_set_index_key() dereferences current->nsproxy->net_ns->key_domain on the
> first dhchap key creation or lookup.
> 
> Gating KEY_TYPE_NET_DOMAIN on IS_ENABLED(CONFIG_NET) (or omitting it if netns
> scoping is unnecessary) and dropping depends on NET from NVME_KEYTYPE_DHCHAP
> avoids both the Kconfig warning and the oops.
> 
Dropped the KEY_TYPE_NET_DOMAIN flag.

> [ ... ]
> 
>> +static void __exit nvme_keytype_dhchap_exit(void)
>> +{
>> +	unregister_key_type(&nvme_dhchap_psk_key_type);
>> +}
> 
> [Severity: Medium]
> Can unloading nvme-keytype-dhchap race with a pending
> nvme_dhchap_psk_free_payload_rcu() callback and execute freed module text?
> 
> nvme_dhchap_psk_update() schedules nvme_dhchap_psk_free_payload_rcu() via
> call_rcu() without pinning the module.  Neither unregister_key_type() nor
> free_module() calls rcu_barrier() (they only call synchronize_rcu()), so the
> module text can be unmapped before the callback runs:
> 
> CPU0                              CPU1
> key_update()
>    nvme_dhchap_psk_update()
>      call_rcu(...,
>        nvme_dhchap_psk_free_payload_rcu)
>                                    delete_module()
>                                      nvme_keytype_dhchap_exit()
>                                        unregister_key_type(...)
>                                      free_module()
>                                        free_mod_mem(mod)
> <softirq / rcu>
>    nvme_dhchap_psk_free_payload_rcu()  <-- use-after-free
> 
> Calling rcu_barrier() after unregister_key_type() in
> nvme_keytype_dhchap_exit() drains any in-flight callbacks before unload
> completes.
> 
Fixed.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

