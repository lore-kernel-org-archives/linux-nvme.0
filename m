Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34E3606A324
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 13:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0H0tzvgb;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=K4i4RtW+;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pb5jHSr0;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=K4i4RtW+;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pb5jHSr0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SUmCwot2pk7eGXu+RtMoLPzRV1GBFpnwIhjNNkv7Pmc=; b=0H0tzvgbFZgSyT
	MlMK2NolKeXjKQ9ccwizWm2rtL0W5Ik3/Nd0yobMW7K9BR03JFxV4AhBRHQeSXj/j0kXWSb496Kp5
	tqLHz8vh9lChnQLoNg/o0BF1OiQKyuR793FKdtjjynozD+yOMRY58J38SlX8HRWUKb/LLEe5FarKq
	VLcCDgGwXq8j2ZTy1wW/RrzTt2a+1uv7mehns8bP1Bo0nSimEGngoubW2UpCNxMvfAFl8r31DbQbO
	r6FPBCkTpAWd2YYG6L/fVC+l1/7sfpFAOeJDCy5ghHF3q4mNihMl0eSHomjOYImPf9fqVvvagew5H
	eTsn2FoBcac4i9WlDOBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdov1-0000000Dq3t-0598;
	Wed, 16 Dec 2026 13:19:43 +0000
Received: from smtp-out1.suse.de ([195.135.223.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoux-0000000Dq3I-2xSg
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 13:19:41 +0000
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 3D4EF21D13;
	Wed, 16 Dec 2026 13:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797427177; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SUmCwot2pk7eGXu+RtMoLPzRV1GBFpnwIhjNNkv7Pmc=;
	b=K4i4RtW+1yLD7h7rRTy4+p/OZffeB2G7uGgQce+1+q7+MgIY7KDsPyTDmt5hvbErKoDB4V
	pXiKzW6wQu5CXaVwiHB2iBx76MKLd7eP0YmvP4yfBDukgHJy9b2wGRCryS/f0E+985EOly
	ZBMPFDJkUBnimCujABefxcxEPFJ9vtA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797427177;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SUmCwot2pk7eGXu+RtMoLPzRV1GBFpnwIhjNNkv7Pmc=;
	b=pb5jHSr0RX3IZQLYF1vKVGlf/i8xgmqAvCpiB8ANzHdDZbX8JajJe7hxM3q9hRL/E7z6Ea
	L7SitX5pUVgRDPAw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=K4i4RtW+;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=pb5jHSr0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797427177; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SUmCwot2pk7eGXu+RtMoLPzRV1GBFpnwIhjNNkv7Pmc=;
	b=K4i4RtW+1yLD7h7rRTy4+p/OZffeB2G7uGgQce+1+q7+MgIY7KDsPyTDmt5hvbErKoDB4V
	pXiKzW6wQu5CXaVwiHB2iBx76MKLd7eP0YmvP4yfBDukgHJy9b2wGRCryS/f0E+985EOly
	ZBMPFDJkUBnimCujABefxcxEPFJ9vtA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797427177;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SUmCwot2pk7eGXu+RtMoLPzRV1GBFpnwIhjNNkv7Pmc=;
	b=pb5jHSr0RX3IZQLYF1vKVGlf/i8xgmqAvCpiB8ANzHdDZbX8JajJe7hxM3q9hRL/E7z6Ea
	L7SitX5pUVgRDPAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9408313408;
	Wed, 16 Dec 2026 13:19:36 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 2KG2IOiPImvRXAAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 16 Dec 2026 13:19:36 +0000
Message-ID: <b7415c2f-22bc-4db3-a923-14ba216f62e4@suse.de>
Date: Wed, 16 Dec 2026 14:19:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 06/11] nvme-common: Separate out keytype 'psk'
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
 <20261216-dhchap-keyring-v4-v9-6-6fa48550137d@kernel.org>
 <sashiko-outbox-272997@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-272997@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 3D4EF21D13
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
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[17];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,infradead.org:email];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Level: 
X-Spam-Score: -13.50
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_051939_903552_A2227FEA 
X-CRM114-Status: GOOD (  25.93  )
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

On 12/16/26 1:17 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] nvme-common: Kconfig inversion breaks vmlinux link on
>    nvme_tls_psk_lookup()
> - [High] nvme-common: uninitialized ret in nvme_tls_psk_validate_key()
> - [High] nvme-fabrics: NVMF_OPT_KEYRING rejects keyrings via
>    nvme_tls_psk_validate_key()
> - [Low] nvme-common: MAINTAINERS typo keytype-psk.c instead of
>    keytype_psk.c
> - [Low] nvme-common: unnecessary select CRC32 in config NVME_KEYTYPE_PSK
> --
> 
> commit 53121c3a7f3e9d434168969da0a26660fa0eb182
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-common: Separate out keytype 'psk'
> 
> This commit moves the 'psk' key_type definition along with its lookup and
> validation helpers out of drivers/nvme/common/keyring.c into a separate
> nvme-keytype-psk module to avoid circular references with the keystore
> rework.
> 
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 93abbb315065d..5a329c4d10c42 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -20051,6 +20051,7 @@ NVM EXPRESS FABRICS AUTHENTICATION
>>   M:	Hannes Reinecke <hare@suse.de>
>>   L:	linux-nvme@lists.infradead.org
>>   S:	Supported
>> +F:	drivers/nvme/common/keytype-psk.c
>>   F:	drivers/nvme/host/auth.c
>>   F:	drivers/nvme/target/auth.c
>>   F:	drivers/nvme/target/fabrics-cmd-auth.c
> 
> [Severity: Low]
> This path uses a hyphen (keytype-psk.c), whereas the new source file is
> named drivers/nvme/common/keytype_psk.c.
> 
Fixed up the filename.

>> diff --git a/drivers/nvme/common/Kconfig b/drivers/nvme/common/Kconfig
>> index f1639db65fd38..6c93ecd984ba4 100644
>> --- a/drivers/nvme/common/Kconfig
>> +++ b/drivers/nvme/common/Kconfig
>> @@ -4,6 +4,12 @@ config NVME_KEYRING
>>          tristate
>>          select KEYS
>>   
>> +config NVME_KEYTYPE_PSK
>> +       tristate
>> +       select KEYS
>> +       select CRC32
> 
> [Severity: Low]
> Is select CRC32 needed here?  drivers/nvme/common/keytype_psk.c does not
> use any CRC32 helpers.
> 
No, indeed not.

>> +       select NVME_KEYRING
> 
> [Severity: High]
> Can this Kconfig dependency cause a vmlinux link failure on
> nvme_tls_psk_lookup()?
> 
> drivers/nvme/common/keyring.c calls nvme_tls_psk_lookup() inside
> nvme_tls_psk_default() under #if IS_ENABLED(CONFIG_NVME_KEYTYPE_PSK), while
> keytype_psk.c does not call into keyring.c.  Because NVME_KEYTYPE_PSK
> selects NVME_KEYRING instead of the reverse, a configuration with built-in
> CONFIG_BLK_DEV_NVME=y and CONFIG_NVME_HOST_AUTH=y (forcing
> CONFIG_NVME_KEYRING=y) paired with modular CONFIG_NVME_TCP=m and
> CONFIG_NVME_TCP_TLS=y (selecting CONFIG_NVME_KEYTYPE_PSK=m) fails to link
> vmlinux with an undefined reference to nvme_tls_psk_lookup().
> 
> Switching IS_ENABLED() to IS_REACHABLE() in keyring.c would silently
> compile out nvme_tls_psk_default() and nvme_tls_psk_refresh() for modular
> TLS transports, so Kconfig or the function placement needs to prevent
> CONFIG_NVME_KEYRING=y with CONFIG_NVME_KEYTYPE_PSK=m.
> 
Switched the Kconfig options to have NVME_KEYRING select NVME_KTYPE_PSK 
if NVME_TCP_TLS is set.

> [ ... ]
> 
>> diff --git a/drivers/nvme/common/keytype_psk.c b/drivers/nvme/common/keytype_psk.c
>> new file mode 100644
>> index 0000000000000..b6edad0667413
>> --- /dev/null
>> +++ b/drivers/nvme/common/keytype_psk.c
> 
> [ ... ]
> 
>> +int nvme_tls_psk_validate_key(struct key *key)
>> +{
>> +	int ret;
>> +
>> +	if (IS_ERR_OR_NULL(key))
>> +		return -ENOKEY;
>> +	down_read(&key->sem);
>> +	if (key_is_negative(key))
>> +		ret = -EKEYEXPIRED;
>> +	if (!ret)
>> +		ret = key_validate(key);
> 
> [Severity: High]
> Is ret uninitialized when key_is_negative(key) is false?
> 
> For any normal positive key, if (!ret) reads stack garbage and skips
> key_validate() and the key->type check whenever it is non-zero.  This
> breaks valid TLS handshakes on both host and target, and in
> nvmf_parse_key() -> nvmf_parse_options() a negative stack value below
> -MAX_ERRNO wrapped in ERR_PTR(ret) bypasses IS_ERR() and stores a wild
> pointer in opts->tls_key.
> 
> The commit message also does not mention the new key_is_negative(key)
> check, and checking key_is_negative() instead of !key_is_positive() still
> allows uninstantiated keys through once ret is initialized to 0.
> 
Fixup initialisation.

>> +	if (!ret && key->type != &nvme_tls_psk_key_type)
>> +		ret = -EKEYREJECTED;
>> +	up_read(&key->sem);
>> +	return ret;
>> +}
> 
> [Severity: High]
> Does this key->type check break the keyring= (NVMF_OPT_KEYRING) option?
> 
> In drivers/nvme/host/fabrics.c, nvmf_parse_options() still calls
> nvmf_parse_key() for NVMF_OPT_KEYRING, which commit "nvme-keyring: drop
> nvme_tls_psk_revoked()" changed to call nvme_tls_psk_validate_key():
> 
Already fixed with previous patches.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

