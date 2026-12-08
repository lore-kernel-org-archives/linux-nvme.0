Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF9B606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 14:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vOMssguH;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=oNEnDapp;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+WJEGuYB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=oNEnDapp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+WJEGuYB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ymBgyxrr1keUBHkvJxz4YhGmhhuJbJlPX92a4tB5mEY=; b=vOMssguH8FYHYs
	yRt9U/fFopVpyR0IJSpmpMfOJQ5L+M4vgI3AUxOnNefPM0DkRV8UTvt8RwFLSgQTnDW0Q3Mhos+Zo
	3xvbp6cjD9svFtlH7n8v/DuG9tKoSnjtZ0srpigNSBP+LddfypCsQ7+q8xypzBaIztmw97eo+pUmh
	GdKqFkHufiHSO92RRRI4oEZ1IzFcZeq1v/8aIXcyRy+HQKCOXrHOED76ldZiNRsYFZBFX11qbvsN7
	5nvLlsfFS/do0YPTRhz7MSbdccaQw7+FLz4UK4GcF4GqbLahObUGbUghO0IfhOGTSTfinXo1FClEp
	A2PIBjI6hlEs92K/Bmyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawPG-00000009GVR-0dyv;
	Tue, 08 Dec 2026 14:43:02 +0000
Received: from smtp-out2.suse.de ([195.135.223.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawPD-00000009GUh-0aUM
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 14:43:00 +0000
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 1C3D31FE13;
	Tue,  8 Dec 2026 14:42:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796740975; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ymBgyxrr1keUBHkvJxz4YhGmhhuJbJlPX92a4tB5mEY=;
	b=oNEnDappE6WNsbtJarQYsphsOOaHu6QzeMOoCrkpsjur0e8zFQiE6x++NFvp/XJPmyijBd
	O7FkoqqcQCfDcjlE8HWHbS6SN1lATL2TWq5eaKhlYZxJ5cSLraziGEa2wry8Wodx3RjjtP
	M+IwPucgMLq9msZ7Z/DGoR5lHV1GzNU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796740975;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ymBgyxrr1keUBHkvJxz4YhGmhhuJbJlPX92a4tB5mEY=;
	b=+WJEGuYB2nWB/82hp6KD3FQ9Jr5bH+ZVC/uhIqA6i3ajDfIDecWBS2gTANVOkvzmLHORKj
	Fbm9+rBb7TZelVBw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=oNEnDapp;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=+WJEGuYB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796740975; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ymBgyxrr1keUBHkvJxz4YhGmhhuJbJlPX92a4tB5mEY=;
	b=oNEnDappE6WNsbtJarQYsphsOOaHu6QzeMOoCrkpsjur0e8zFQiE6x++NFvp/XJPmyijBd
	O7FkoqqcQCfDcjlE8HWHbS6SN1lATL2TWq5eaKhlYZxJ5cSLraziGEa2wry8Wodx3RjjtP
	M+IwPucgMLq9msZ7Z/DGoR5lHV1GzNU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796740975;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ymBgyxrr1keUBHkvJxz4YhGmhhuJbJlPX92a4tB5mEY=;
	b=+WJEGuYB2nWB/82hp6KD3FQ9Jr5bH+ZVC/uhIqA6i3ajDfIDecWBS2gTANVOkvzmLHORKj
	Fbm9+rBb7TZelVBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BFBA0134C6;
	Tue,  8 Dec 2026 14:42:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id d9oeJm4XGGsoMwAAD6G6ig
	(envelope-from <hare@suse.de>); Tue, 08 Dec 2026 14:42:54 +0000
Message-ID: <2feb29d1-dc9b-4eb4-8314-42bdb6d11c68@suse.de>
Date: Tue, 8 Dec 2026 15:42:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 03/15] nvme-keyring: drop nvme_tls_psk_revoked()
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
 <20261208-dhchap-keyring-v4-v8-3-78b559207d47@kernel.org>
 <sashiko-outbox-256498@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-256498@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[17];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MID_RHS_MATCH_FROM(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.de:dkim];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Score: -13.50
X-Spam-Level: 
X-Rspamd-Queue-Id: 1C3D31FE13
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_064259_354983_0475495C 
X-CRM114-Status: GOOD (  19.43  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 1:45 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] nvme-tcp: nvme_tcp_tls_done() breaks reconnect stop on
>    revoked/expired keys
> --
> 
> commit ddbd293718c4f3f17c0923edea5838c583a741d3
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-keyring: drop nvme_tls_psk_revoked()
> 
> This commit replaces nvme_tls_psk_revoked() and nvme_tls_key_lookup() with
> nvme_tls_psk_validate_key() using key_validate(), and updates callers to
> call key_lookup() followed by nvme_tls_psk_validate_key().
> 
>> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
>> index 62a594b8ab9bf..55710558b4ea7 100644
>> --- a/drivers/nvme/host/tcp.c
>> +++ b/drivers/nvme/host/tcp.c
> 
> [ ... ]
> 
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
> Can assigning ret directly to queue->tls_err prevent reconnect attempts from
> stopping on revoked or expired TLS PSKs?
> 
> Previously, nvme_tcp_tls_done() mapped all lookup errors to -ENOKEY.  Now
> nvme_tls_psk_validate_key() calls key_validate(), which returns -EKEYREVOKED
> for revoked keys and -EKEYEXPIRED for expired keys.
> 
> When that error propagates to nvme_tcp_reconnect_or_remove(),
> nvmf_should_reconnect() only stops retries for -EKEYREJECTED and -ENOKEY, so
> the host keeps rescheduling reconnects instead of removing the controller.
> 
> Because nvme_tcp_consume_tls_record() returns -EKEYEXPIRED for TLS KeyUpdate
> records where reconnect is wanted, normalizing validation failures to -ENOKEY
> in nvme_tcp_tls_done() would avoid conflating the two.
> 

Correct, will be fixed in the next version.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

