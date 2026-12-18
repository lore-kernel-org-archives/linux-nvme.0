Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A64606A332
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 11:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1QsQbCoR;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jL5DI72s;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JvZQFJgg;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VmXcrdTK;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+qJBn71i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YrH01OkV2GafZbIKhyCncr9jPQxlzTuH8jNhypHts3k=; b=1QsQbCoRwZXHlv
	3X1hTTTwFOFBIPXh+/baDqIgeC8hNjWUVPN9NQzlbhDuK2V9KOhrT5F9rD5CRPSoS07HeG+8AlVjA
	dMylFTqOgod8KXl8M1zFhA8FC9bUnHb0hZyQM6NBHNinviw6Oe9Lp/0M5SYfYq5E+fIXarqFimSoP
	Lc8Nce/2vD5Vq7nquxne6/+OW6ZUyjfbNZuuhJBJf2pXQEgOdrarHOoGhD0mlRzq+Y6vXULK5ytAP
	wjpHcDFGrDpzQIFQ6oQKo9fnEcsQ2s0QNamf6KpsnHgd9CoXkzbJWNKUtG+1vj7deF44sV99R7OP9
	Gvp9/swvoqMi8eKSZNtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWVM-00000002GXF-2TAC;
	Fri, 18 Dec 2026 11:52:08 +0000
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWVJ-00000002GWm-09J8
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 11:52:06 +0000
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id C14E31F460;
	Fri, 18 Dec 2026 11:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797594722; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YrH01OkV2GafZbIKhyCncr9jPQxlzTuH8jNhypHts3k=;
	b=jL5DI72sQCaKPgn8OQlKMUhiRQ5B0VThRvgkXq9v+nFU9zkbzDro2JvSwWRDAd1qqyuM67
	Vod8CGGbdKtqpc60VAETcOjhQBJy1tKMzYYDXdpKqm/FNJQSVrymrhRAjwHLOgxOhzL4HS
	mLVmz7KNl6ZpmVdWDFXHkFi5+7EBcf4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797594722;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YrH01OkV2GafZbIKhyCncr9jPQxlzTuH8jNhypHts3k=;
	b=JvZQFJgg3bJ+4X0d4ahhmM+/ln1v18X2sZnSthnIEQHwwKASy8zEY9j9b7QuUKpLeHZ3+N
	gLKPPc5ekmAX8/DA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=VmXcrdTK;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=+qJBn71i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797594720; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YrH01OkV2GafZbIKhyCncr9jPQxlzTuH8jNhypHts3k=;
	b=VmXcrdTKlOA4Q9O/vKDkFfb1qhH7ebhI/e7Msk76gDhwjVRMoRidyHVmXeKonT6weL6nPf
	Q6dghbsFaGTogC30bbggpqemQ9iLQWO7MV39YKBmHqwdJ5lMMZ5RFU5ulsS6I+hiH1AL7+
	bvzCHGyjfsNH4jzj9kTeQEEe9e2lS2c=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797594720;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YrH01OkV2GafZbIKhyCncr9jPQxlzTuH8jNhypHts3k=;
	b=+qJBn71il9/NYhVHxCy9G+jeAuZxsaSzW/uAlHKKJah06ULP8Xeeldz+clYFyDa+/XN/01
	vHv/Nk0Tdx7mL3Ag==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5E0EF1348F;
	Fri, 18 Dec 2026 11:52:00 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id D9RfEmAeJWt7XwAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 18 Dec 2026 11:52:00 +0000
Message-ID: <e5c9dcc1-47a3-405b-a06d-fd83c110437e@suse.de>
Date: Fri, 18 Dec 2026 12:51:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 08/11] nvme-auth: switch to use 'struct key'
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-8-12bb3090bc9a@kernel.org>
 <sashiko-outbox-277223@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-277223@kernel.org>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.50
X-Spam-Level: 
X-Rspamd-Queue-Id: C14E31F460
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035205_247007_3F535825 
X-CRM114-Status: GOOD (  24.89  )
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 10:44 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] nvme-keyring: uninitialized keyref used in
>    nvme_dhchap_psk_create()
> - [Medium] nvme-auth: key_invalidate() on unlinked dhchap keys triggers
>    global keyring GC
> --
> 
> commit 87c0fca8ea1805b06a05b052738205eee1dfa812
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-auth: switch to use 'struct key'
> 
> This commit replaces the internal struct nvme_dhchap_key representation with
> kernel struct key objects of the 'dhchap' key type across the common, host,
> and target NVMe authentication paths.
> 
>> diff --git a/drivers/nvme/common/keytype-dhchap.c b/drivers/nvme/common/keytype-dhchap.c
>> index d282d327091a9..04162c913d341 100644
>> --- a/drivers/nvme/common/keytype-dhchap.c
>> +++ b/drivers/nvme/common/keytype-dhchap.c
> 
> [ ... ]
> 
>> +struct key *nvme_dhchap_psk_create(const char *data, size_t data_len)
>> +{
>> +	struct key *key = ERR_PTR(-ENOKEY);
>> +	const struct cred *cred = current_cred();
>> +	char *description;
>> +	key_ref_t keyref;
>> +	uuid_t key_uuid;
>> +	int ret;
>> +
>> +	if (data == NULL || !data_len)
>> +		return ERR_PTR(-EINVAL);
>> +
>> +	generate_random_uuid(key_uuid.b);
>> +	description = kasprintf(GFP_KERNEL, "%pU", &key_uuid);
>> +	if (!description)
>> +		return ERR_PTR(-ENOMEM);
>> +
>> +	key = key_alloc(&nvme_dhchap_psk_key_type, description,
>> +			GLOBAL_ROOT_UID, GLOBAL_ROOT_GID, cred, 0,
>> +			KEY_ALLOC_NOT_IN_QUOTA, NULL);
>> +	if (IS_ERR(key)) {
>> +		pr_warn("failed to create dhchap psk '%s', error %ld\n",
>> +			description, PTR_ERR(keyref));
>> +		goto out_free;
>> +	}
>> +
>> +	/* instantiate it and link it into the target keyring */
>> +	ret = key_instantiate_and_link(key, data, data_len, NULL, NULL);
>> +	if (ret < 0) {
>> +		pr_warn("instantiate dhchap psk '%s' failed, error %ld\n",
>> +			description, PTR_ERR(keyref));
>> +		key_put(key);
>> +		key = ERR_PTR(ret);
>> +	} else {
>> +		pr_debug("generated dhchap psk %08x\n", key_serial(key));
>> +	}
> 
> [Severity: Medium]
> Does this pass an uninitialized keyref to PTR_ERR() in both error paths?
> 
> keyref is never assigned, which breaks CONFIG_WERROR=y builds with
> -Wuninitialized and logs uninitialized stack data when key_alloc() or
> key_instantiate_and_link() fails (e.g., on a malformed DHHC-1 secret).
> Dropping keyref and logging PTR_ERR(key) and ret (with %d) fixes both.
> 
Fixed for the next version.

> [ ... ]
> 
>> diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
>> index 295e0a9533c89..bec593cba7cd7 100644
>> --- a/drivers/nvme/host/auth.c
>> +++ b/drivers/nvme/host/auth.c
> 
> [ ... ]
> 
>> @@ -1090,11 +1108,13 @@ void nvme_auth_free(struct nvme_ctrl *ctrl)
>>   		kvfree(ctrl->dhchap_ctxs);
>>   	}
>>   	if (ctrl->host_key) {
>> -		nvme_auth_free_key(ctrl->host_key);
>> +		key_invalidate(ctrl->host_key);
>> +		key_put(ctrl->host_key);
>>   		ctrl->host_key = NULL;
>>   	}
>>   	if (ctrl->ctrl_key) {
>> -		nvme_auth_free_key(ctrl->ctrl_key);
>> +		key_invalidate(ctrl->ctrl_key);
>> +		key_put(ctrl->ctrl_key);
>>   		ctrl->ctrl_key = NULL;
>>   	}
>>   }
> 
> [Severity: Medium]
> Is key_invalidate() needed here when keys created by
> nvme_dhchap_psk_create() are never linked into a keyring?
> 
> nvme_dhchap_psk_create() calls key_instantiate_and_link() with a NULL
> keyring, so no keyring holds a link to these keys.  key_invalidate()
> still calls key_schedule_gc_links(), forcing key_garbage_collector() to
> walk key_serial_tree and run keyring_gc() on every keyring in the kernel.
> 
> Using key_put() alone still destroys the unreferenced key on controller
> teardown or secret rotation without scanning all keyrings.  The same
> pattern also appears in nvme_auth_init_ctrl(), dhchap_secret_store(),
> dhchap_ctrl_secret_store(), nvmet_setup_auth(), and nvmet_destroy_auth().
> 
Dropped calls to key_invalidate() for the next version.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

