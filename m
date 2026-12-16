Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4408F606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 14:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YZ829pUK;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QCtkMAem;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vLpJewoU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QCtkMAem;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vLpJewoU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3h0IsypTyw8qp+vp19LSgEYQNpzkjdASlEVJczqxcGM=; b=YZ829pUKxfKcBm
	K5s1M3ouynuqVtC0rMB+z/8zPme2Qa5jRWqDiuj4gFi+I5vS3wj/T61h6yftZbwYnH99RCsKVpAAa
	RTsJB/Qv3Sj1j8mzG+L4xogiAYLIBa+16HWWZrY6LnzhNaKygEDWp3exgPuAEAuOwJLjZ6UW07xiZ
	lDuiY2rHShsv4bwyLki7qIJv/omoBv1v+ccKkQmN2eeDfj3LllxulGuRNpAKyWYDJ+Zviu7wRJpiJ
	xeTPMWtPbJCnbPHR5OPaGVwZ9hRDLAUSINNBE5w0fVk7Lqf/6IpuIr4/gwsB8iK/K3UWhHbcjq+uA
	m1dxmbmCnaeDg7j1Q2gQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpjY-0000000E0W6-0dIU;
	Wed, 16 Dec 2026 14:11:56 +0000
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpjQ-0000000E0V7-3xIj
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 14:11:54 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 08DA221C05;
	Wed, 16 Dec 2026 14:11:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797430307; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3h0IsypTyw8qp+vp19LSgEYQNpzkjdASlEVJczqxcGM=;
	b=QCtkMAemeYWXbU1OAd6tw1uDKtEhy16qN/58Dd0ZLdwdQp5Q4WZFm4C96DWoCHWV/0dzLH
	wam23LbkqMZlR/IFG4TLvkjxSt4hxEabXIwbVx5zEQ6VqqegwZmHCT+a4T/LJpo21kreE5
	9o24FmdrDpalF00fKxtf1nfzznuUwG4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797430307;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3h0IsypTyw8qp+vp19LSgEYQNpzkjdASlEVJczqxcGM=;
	b=vLpJewoUBMtAETBlDoTrm/9rE8+6vyNojkDU2C2V2qmrh0HlgMgp0nIIUuJXZZRh74r1bF
	u/UN1L2Udrj03VBA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797430307; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3h0IsypTyw8qp+vp19LSgEYQNpzkjdASlEVJczqxcGM=;
	b=QCtkMAemeYWXbU1OAd6tw1uDKtEhy16qN/58Dd0ZLdwdQp5Q4WZFm4C96DWoCHWV/0dzLH
	wam23LbkqMZlR/IFG4TLvkjxSt4hxEabXIwbVx5zEQ6VqqegwZmHCT+a4T/LJpo21kreE5
	9o24FmdrDpalF00fKxtf1nfzznuUwG4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797430307;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3h0IsypTyw8qp+vp19LSgEYQNpzkjdASlEVJczqxcGM=;
	b=vLpJewoUBMtAETBlDoTrm/9rE8+6vyNojkDU2C2V2qmrh0HlgMgp0nIIUuJXZZRh74r1bF
	u/UN1L2Udrj03VBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9475E13505;
	Wed, 16 Dec 2026 14:11:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id FOieIiKcImvPEwAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 16 Dec 2026 14:11:46 +0000
Message-ID: <5c93364f-ebef-47f6-8864-713e35a50596@suse.de>
Date: Wed, 16 Dec 2026 15:11:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 08/11] nvme-auth: switch to use 'struct key'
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
 <20261216-dhchap-keyring-v4-v9-8-6fa48550137d@kernel.org>
 <sashiko-outbox-273007@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-273007@kernel.org>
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
X-CRM114-CacheID: sfid-20261216_061152_938620_25507F00 
X-CRM114-Status: GOOD (  26.71  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 1:21 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] nvme-auth: unmet NET dependency for NVME_KEYTYPE_DHCHAP causes
>    NULL deref
> - [High] nvme-auth: NULL deref on optional secrets/unwind in
>    nvme_auth_init_ctrl()
> - [High] nvme-target: NULL dereference in nvmet_setup_auth() via
>    key_invalidate()
> - [Low] nvme-target: nvme_dhchap_psk_hash() called unlocked under
>    AUTH_DEBUG
> --
> 
> commit f293bffe3c88ad23cb39c3293fb844273fa3b6d3
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-auth: switch to use 'struct key'
> 
> This commit converts NVMe host and target DH-HMAC-CHAP authentication
> from the internal struct nvme_dhchap_key representation to the kernel
> key subsystem using the dhchap key type, and removes the old key
> helpers.
> 
>> diff --git a/drivers/nvme/common/Kconfig b/drivers/nvme/common/Kconfig
>> index 2531bd1e6e591..e9e4904726afa 100644
>> --- a/drivers/nvme/common/Kconfig
>> +++ b/drivers/nvme/common/Kconfig
>> @@ -24,6 +24,7 @@ config NVME_AUTH
>>   	select CRYPTO_DH_RFC7919_GROUPS
>>   	select CRYPTO_LIB_SHA256
>>   	select CRYPTO_LIB_SHA512
>> +	select NVME_KEYTYPE_DHCHAP
>>   
>>   config NVME_AUTH_KUNIT_TEST
>>   	tristate "KUnit tests for NVMe authentication" if !KUNIT_ALL_TESTS
> 
> [Severity: High]
> Does selecting NVME_KEYTYPE_DHCHAP here violate its "depends on NET"
> dependency when CONFIG_NET is disabled?
> 
> NVME_AUTH, NVME_HOST_AUTH, and NVME_TARGET_AUTH do not depend on NET
> (for example, drivers/nvme/common/.kunitconfig enables NVME_HOST_AUTH
> without NET).  Because nvme_dhchap_psk_key_type sets
> KEY_TYPE_NET_DOMAIN, creating a dhchap key on a CONFIG_NET=n kernel
> triggers a NULL pointer dereference in key_set_index_key() when
> reading current->nsproxy->net_ns->key_domain, since
> init_nsproxy.net_ns is NULL.
> 
No, authentication is indeed not dependent on 'NET'. Removed that
dependency.

> [ ... ]
> 
>> diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
>> index 295e0a9533c89..ebb5031ca5c36 100644
>> --- a/drivers/nvme/host/auth.c
>> +++ b/drivers/nvme/host/auth.c
>> @@ -1038,13 +1038,21 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
>>   	INIT_WORK(&ctrl->dhchap_auth_work, nvme_ctrl_auth_work);
>>   	if (!ctrl->opts)
>>   		return 0;
>> -	ret = nvme_auth_parse_key(ctrl->opts->dhchap_secret, &ctrl->host_key);
>> -	if (ret)
>> +	ctrl->host_key = nvme_auth_extract_key(ctrl->opts->dhchap_secret,
>> +				strlen(ctrl->opts->dhchap_secret));
>> +	if (IS_ERR(ctrl->host_key)) {
>> +		ret = PTR_ERR(ctrl->host_key);
>> +		ctrl->host_key = NULL;
>>   		return ret;
>> -	ret = nvme_auth_parse_key(ctrl->opts->dhchap_ctrl_secret,
>> -				  &ctrl->ctrl_key);
>> -	if (ret)
>> +	}
>> +
>> +	ctrl->ctrl_key = nvme_auth_extract_key(ctrl->opts->dhchap_ctrl_secret,
>> +				strlen(ctrl->opts->dhchap_ctrl_secret));
>> +	if (IS_ERR(ctrl->ctrl_key)) {
>> +		ret = PTR_ERR(ctrl->ctrl_key);
>> +		ctrl->ctrl_key = NULL;
>>   		goto err_free_dhchap_secret;
>> +	}
>>   
>>   	if (!ctrl->opts->dhchap_secret && !ctrl->opts->dhchap_ctrl_secret)
>>   		return 0;
>> @@ -1065,10 +1073,12 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
>>   
>>   	return 0;
>>   err_free_dhchap_ctrl_secret:
>> -	nvme_auth_free_key(ctrl->ctrl_key);
>> +	key_invalidate(ctrl->ctrl_key);
>> +	key_put(ctrl->ctrl_key);
>>   	ctrl->ctrl_key = NULL;
>>   err_free_dhchap_secret:
>> -	nvme_auth_free_key(ctrl->host_key);
>> +	key_invalidate(ctrl->host_key);
>> +	key_put(ctrl->host_key);
>>   	ctrl->host_key = NULL;
>>   	return ret;
>>   }
> 
> [Severity: High]
> Can strlen(ctrl->opts->dhchap_secret) or
> strlen(ctrl->opts->dhchap_ctrl_secret) dereference NULL here?
> 

Fixed with the next version.

> Both options are optional, so any NVMe-oF connection without
> DH-HMAC-CHAP secrets (or with unidirectional authentication) crashes
> before reaching the NULL check below.
> 
> In the error unwind below, key_invalidate() also dereferences NULL
> when ctrl->ctrl_key or ctrl->host_key is unset, since unlike key_put()
> it accesses key->flags unconditionally.  This is fixed later in the
> series by commit "nvme: parse dhchap keys during option parsing", but
> breaks git bisect at this commit.
> 
Fixed with the next version.

> [ ... ]
> 
>> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
>> index 150818d7009d8..d505b357d239c 100644
>> --- a/drivers/nvme/target/auth.c
>> +++ b/drivers/nvme/target/auth.c
> 
> [ ... ]
> 
>> @@ -188,42 +191,42 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
> 
> [ ... ]
> 
>> -	nvme_auth_free_key(ctrl->host_key);
>> +	key_invalidate(ctrl->host_key);
>> +	key_put(ctrl->host_key);
>>   	ctrl->host_key = host_key;
>> -	nvme_auth_free_key(ctrl->ctrl_key);
>> +	key_invalidate(ctrl->ctrl_key);
>> +	key_put(ctrl->ctrl_key);
>>   	ctrl->ctrl_key = ctrl_key;
> 
> [Severity: High]
> Will key_invalidate() dereference NULL on initial connection or
> unidirectional re-authentication?
> 
> Unlike key_put(), key_invalidate() does not check for NULL before
> accessing key->flags.  During nvmet_alloc_ctrl() ->
> nvmet_setup_auth(), both ctrl->host_key and ctrl->ctrl_key are NULL,
> causing an immediate NULL pointer dereference on every authenticated
> target connection.  This is fixed later in the series by commit
> "nvmet-auth: parse dhchap key from configfs attribute", but breaks
> git bisect here.
> 
Fixed with the next version.

>>   	ctrl->shash_id = host->dhchap_hash_id;
>>   #ifdef CONFIG_NVME_TARGET_AUTH_DEBUG
>> -	pr_debug("%s: using hash %s key %*ph\n", __func__,
>> -		 ctrl->host_key->hash > 0 ?
>> -		 nvme_auth_hmac_name(ctrl->host_key->hash) : "none",
>> -		 (int)ctrl->host_key->len, ctrl->host_key->key);
>> -	if (ctrl->ctrl_key)
>> -		pr_debug("%s: using ctrl hash %s key %*ph\n", __func__,
>> -			 ctrl->ctrl_key->hash > 0 ?
>> -			 nvme_auth_hmac_name(ctrl->ctrl_key->hash) : "none",
>> -			 (int)ctrl->ctrl_key->len, ctrl->ctrl_key->key);
>> +	host_hash = nvme_dhchap_psk_hash(ctrl->host_key);
>> +	pr_debug("%s: using hash %s key %u\n", __func__,
>> +		 host_hash > 0 ?
>> +		 nvme_auth_hmac_name(host_hash) : "none",
>> +		 key_serial(ctrl->host_key));
>> +	if (ctrl->ctrl_key) {
>> +		ctrl_hash = nvme_dhchap_psk_hash(ctrl->ctrl_key);
>> +		pr_debug("%s: using ctrl hash %s key %u\n", __func__,
>> +			 ctrl_hash > 0 ?
>> +			 nvme_auth_hmac_name(ctrl_hash) : "none",
>> +			 key_serial(ctrl->ctrl_key));
>> +	}
>>   #endif
> 
> [Severity: Low]
> Is nvme_dhchap_psk_hash() called without holding key->sem here?
> 
Indeed. Fixed up with the next version.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

