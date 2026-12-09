Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 227DE606A31D
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 13:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JgixXihW;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=I3dYCydT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pIvNut0L;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1DJj33KP;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=j4kuNnGS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0BRr7zSS2V7+rNOvy4WjMfCzcYEOgAHwFwlBd38y/wA=; b=JgixXihWaAjdg7
	0FBIyf3wR5FHqcfATp84h8e4aIKnTZ0R4LQFZq0zuU1xpQ3Whz6EZVgqbhU/5gIJ4BGHwAIpN7uLz
	pAxT7vthk/kwsuG86Y1/O/+4acH1f7YNZ/yvdfdBGj+9D48Zh7Sl0Rq9uRoqBVvYlfgntNbk7Lnxx
	qYh1DaIZELMPSmZM4c/rEPh6XY+SSErL2bjVT7WwtqFO1yxy6yv2ZOLP37kA5VjCz3UCvopNT97Di
	2wM7he2WX78a0gmqL662rXdnfgoqGGBLdofNkltSuhcT+Zt9GLFqNWwjl9Nh5bc4SMKuXUE8eyGoW
	8RVD7UC4hC16JH5czeqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbI3B-0000000CB9G-0yvH;
	Wed, 09 Dec 2026 13:49:41 +0000
Received: from smtp-out2.suse.de ([195.135.223.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbI39-0000000CB8v-0Gp4
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 13:49:40 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 101C71FD46;
	Wed,  9 Dec 2026 13:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796824177; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0BRr7zSS2V7+rNOvy4WjMfCzcYEOgAHwFwlBd38y/wA=;
	b=I3dYCydTz5xORS8wwZWE4PBuQAP9p4ZmnCIEAqfoEjHnXKazSVcD7Omi6P3HhJO8nw1kMP
	N+8kP+5F75QMmJ5ibleEXo1B9qKzDFbdzy4lGuzMSnmCY6wNCbK0rpU7CTrSSaGIurDp8S
	+ZKCZE1NPmbHFK3pOAPNpzetFMXxDTk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796824177;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0BRr7zSS2V7+rNOvy4WjMfCzcYEOgAHwFwlBd38y/wA=;
	b=pIvNut0LYTZefbwWUhxrpdh1/dBaJh0KMusRW89jEfgBhoVDzuDrapD5+vli23SpsksxMw
	wabtBcvdFTDrdhAg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796824176; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0BRr7zSS2V7+rNOvy4WjMfCzcYEOgAHwFwlBd38y/wA=;
	b=1DJj33KPs/JLxkKm6hmzMqladXlWyXDUmIZdpj6hQIW276Bapbu/eZiveM/3nn/IFKaf91
	JkGpbl+Vx1GSRRANTGwGScvsAxKufhXL+xsMkZuGcZdjekjny+BibjyFWL4MSZQRv9woCQ
	WruAEp0Yk4Jsy1qKL1oLHingujC2F/A=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796824176;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0BRr7zSS2V7+rNOvy4WjMfCzcYEOgAHwFwlBd38y/wA=;
	b=j4kuNnGS65W0Gf1+zdzjFB3zQZCUBz7W63N1clbdEdnvy84V7nLierbPZux2jSTM0YOAuJ
	WaHJjz0Eurc8eaAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BC0F1134C6;
	Wed,  9 Dec 2026 13:49:35 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id TRy3JG9cGWtdFgAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 09 Dec 2026 13:49:35 +0000
Message-ID: <dc82fe77-eeb1-4bb7-b74d-2bf0c068beed@suse.de>
Date: Wed, 9 Dec 2026 14:49:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 11/15] nvme-auth: allow to specify the key by key
 serial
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
 <20261208-dhchap-keyring-v4-v8-11-78b559207d47@kernel.org>
 <sashiko-outbox-256526@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-256526@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Level: 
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
X-Spam-Score: -13.29
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_054939_454157_756EFF08 
X-CRM114-Status: GOOD (  34.15  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 1:49 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Critical] nvmet-auth: unbalanced up_read() and unlocked key read in
>    configfs show
> - [High] nvme-auth: uninstantiated or negative key serial causes NULL
>    dereference
> - [High] nvmet-auth: ERR_PTR dereference via key_serial() in
>    nvmet_auth_update_key()
> - [Medium] nvme-auth: key reference leak on validation failure in
>    nvme_auth_extract_key()
> - [Medium] nvme-auth: key_lookup() in nvme_auth_extract_key() skips
>    state and LSM checks
> --
> 
> commit 6bb712b57ecb9fd81acdb8659346dfbc53abd37e
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-auth: allow to specify the key by key serial
> 
> This commit updates nvme_auth_extract_key() to check whether the input
> string is a positive key serial number and look up that key via
> key_lookup() before falling back to key description lookup or key
> generation.
> 
>> diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
>> index 15e72fe8868af..1760182e1d120 100644
>> --- a/drivers/nvme/common/auth.c
>> +++ b/drivers/nvme/common/auth.c
> 
> [ ... ]
> 
>> @@ -158,7 +158,18 @@ struct key *nvme_auth_extract_key(const char *input, size_t input_len,
>>   				  bool *generated)
>>   {
>>   	struct key *key;
>> -
>> +	key_serial_t key_serial;
>> +
>> +	/* Check if @input is a key serial */
>> +	if (!kstrtos32(input, 0, &key_serial) && key_serial > 0) {
>> +		key = key_lookup(key_serial);
>> +		if (!IS_ERR(key)) {
>> +			if (!nvme_dhchap_validate_key(key)) {
>> +				*generated = false;
>> +				return key;
>> +			}
>> +		}
>> +	}
>>   	/* Check if @input is a key description */
>>   	key = nvme_dhchap_psk_lookup(input);
>>   	if (!IS_ERR(key)) {
> 
> [Severity: Medium]
> Does this leak the key reference when nvme_dhchap_validate_key() fails?
> 
> key_lookup() increments key->usage, and nvme_dhchap_validate_key() does not
> release it.  If a non-dhchap key serial or a revoked key is passed, execution
> falls through and overwrites key without calling key_put(key), permanently
> pinning the key and its quota.
> 
> Falling through to nvme_dhchap_psk_create() also masks the validation error
> (such as -EKEYREVOKED or -EKEYEXPIRED) behind -EINVAL.
> 
Already fixed with an update to a prevous patch.

> [Severity: High]
> Can key_lookup() return an uninstantiated or negatively instantiated dhchap
> key here and cause a NULL pointer dereference during authentication?
> 
> nvme_dhchap_validate_key() only calls key_validate() and checks key->type,
> neither of which checks key_is_positive(key).  If a request_key("dhchap", ...)
> upcall fails, key_reject_and_link() leaves a negative key in key_serial_tree
> with a future expiry and a NULL payload, which passes validation.
> 
> When authentication later runs nvme_auth_transform_key(), user_read()
> dereferences upayload->datalen on that NULL payload.  Checking
> key_is_positive(key) in nvme_dhchap_validate_key() would reject these keys
> and provide the acquire barrier pairing with mark_key_instantiated().
> 
Fixed with the next version.

> [Severity: Medium]
> Should the key_lookup() path also enforce LSM permission checks in addition
> to verifying positive key instantiation?
> 
> Unlike nvme_dhchap_psk_lookup(), which goes through keyring_search() and
> key_task_permission(), raw key_lookup() bypasses security_key_permission()
> and does not wait for or verify positive instantiation (allowing a negative
> dhchap key to crash user_read() in nvme_auth_transform_key()).
> 
> Because the .nvme keyring is not linked into process keyrings,
> lookup_user_key() is not a drop-in replacement; checking key_is_positive(key)
> and calling security_key_permission() or key_task_permission() with
> KEY_NEED_SEARCH would match the existing description lookup path.
> 
Updated to check for 'key_is_positive()'. The other checks do not apply
here as the 'task' is a kernel task, and so the normal user permissions
don't apply.

> [Severity: High]
> In nvmet_auth_update_key(), introduced earlier in this series by commit
> "nvmet-auth: parse dhchap key from configfs attribute", does the IS_ERR(key)
> path dereference an ERR_PTR via key_serial()?
> 
> drivers/nvme/target/auth.c:nvmet_auth_update_key() {
>      ...
> 	key = key_lookup(old_key_id);
> 	if (IS_ERR(key)) {
> 		pr_warn("%s: failed to lookup old %s key %08x\n", __func__,
> 			set_ctrl ? "ctrl" : "host", key_serial(key));
> 		return PTR_ERR(key);
> 	}
>      ...
> }
> 
> key_serial() only guards against NULL, so passing ERR_PTR(-ENOKEY) when the
> old key has been reclaimed before updating or clearing the host key causes a
> kernel oops.  This should log old_key_id instead.
> 
Already fixed with updates to an earlier patch.

> [Severity: Critical]
> In nvmet_host_dhchap_key_show() and nvmet_host_dhchap_ctrl_key_show(),
> introduced earlier in this series by commit "nvmet-auth: parse dhchap key
> from configfs attribute", does reading either attribute call
> key->type->read() unlocked and perform an unbalanced up_read(&key->sem)?
> 
> drivers/nvme/target/configfs.c:nvmet_host_dhchap_key_show() {
>      ...
> 		if (nvme_dhchap_validate_key(key))
> 			ret = sprintf(page, "<invalid>\n");
> 		else if (host->dhchap_key_generated) {
> 			ret = key->type->read(key, page, PAGE_SIZE);
> 			if (ret > 0) {
> 				page[ret] = '\n';
> 				ret++;
> 			}
> 		} else
> 			ret = scnprintf(page, PAGE_SIZE,
> 					"%s\n", key->description);
> 		up_read(&key->sem);
> 		key_put(key);
>      ...
> }
> 
> nvme_dhchap_validate_key() releases key->sem before returning, and neither
> show function calls down_read(&key->sem).  Because CONFIGFS_ATTR() makes
> these attributes world-readable, any unprivileged local user reading them
> corrupts key->sem via the unbalanced up_read().
> 
> When the key was generated, key->type->read() also calls
> user_key_payload_locked(key) without holding key->sem, racing with
> user_update() or user_revoke() and risking a use-after-free.
> 
Already fixed with an update to a previous patch.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

