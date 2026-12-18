Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E671606A32E
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 14:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PBc1J+gG;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ErU/9YbN;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ctKgvRNv;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=A4e3E+AF;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vA7Wt411
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aT+synpmBLlDYKZ0NS0uzQGHMBjE0ja33K4j3ah7AGg=; b=PBc1J+gGazziWZ
	E1CY4geQWDsv9i5LMIBrvyLPHRHPaf63YHoqO/BC+xh5WzeCLZI3KGdjq+J5/PElHRTcOT3E6ZugX
	pjx11Q7FfFVvoDGv7Qu9IJeisl39ihGFm6YykWbSqFADyHI5V2yEzGchhgjI+UzJiY5HBJLh09/H2
	ovst723JbitQnSkdAJwhA0/KF0pq4pj0slXkYq1Ouio3h6cAuJRgfzDvDq2jGhaguC5NHSO6trAMc
	CIVGeWg9UKgERAGipKXz6cTlEw+mbE7RMUIsii5OvK/9eIidmjHwqmo5Ioh0WK+WsGQd+SnBgTRBG
	wSdoQ+oEigbQWk9ezWCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZAW-00000002oEl-0JEH;
	Fri, 18 Dec 2026 14:42:48 +0000
Received: from smtp-out1.suse.de ([195.135.223.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZAT-00000002oEA-0Li9
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 14:42:46 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id D2C2B2241C;
	Fri, 18 Dec 2026 14:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797604956; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aT+synpmBLlDYKZ0NS0uzQGHMBjE0ja33K4j3ah7AGg=;
	b=ErU/9YbNvm0KR+sWMfivWNIjcc1g2fZHD9+zG2d3MKjq26LziWwE7lbNbPJ9Qgg0fdwxei
	2HDa/EORMpFcz4NzoiZm/eduTps4J8OfGuatM/KxPwi+YF6335VPvZ/1MJXskIgfml5FXC
	ToE71VTI9mAsF+A8IIyV54zDsE/SvVE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797604956;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aT+synpmBLlDYKZ0NS0uzQGHMBjE0ja33K4j3ah7AGg=;
	b=ctKgvRNv7frWteLbRp0lam/hkVSteb11cSCOc0deuJddiq/Yuu8Px5x1Mive9eNGRiFeZP
	3HUdOggdAmhC+nDw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797604955; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aT+synpmBLlDYKZ0NS0uzQGHMBjE0ja33K4j3ah7AGg=;
	b=A4e3E+AFKndMF8wLSMXL30S+7WH8C6fLj1IylkyGCvQUbpgSrAAQCJxEex2dfLLhDyJLJm
	MPlTjGooMmbaJCbQUj0WuyJMLIwMHkjVpXU7At+HHL58wvxAzNN+iEqSp9hKyCQR50/fMw
	/5e32yZecC3Nr+84reH6DvYtyOVjdrU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797604955;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aT+synpmBLlDYKZ0NS0uzQGHMBjE0ja33K4j3ah7AGg=;
	b=vA7Wt411rWIezrB+fEqAiBUyT1W/5jRPAe8m2621XOUrIVVtOAA0PjyomnAxHmgeqfXGzK
	a0B9vMOGtlybvEDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5EEB9134F4;
	Fri, 18 Dec 2026 14:42:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id j/QgFFlGJWtGCQAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 18 Dec 2026 14:42:33 +0000
Message-ID: <d623e5cb-cabf-47df-af00-c5b2af247fff@suse.de>
Date: Fri, 18 Dec 2026 15:42:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 10/11] nvmet-auth: parse dhchap key from configfs
 attribute
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org,
 Martin Belanger <martin.belanger@dell.com>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
 <20261218-dhchap-keyring-v4-v11-10-4f55c49de35a@kernel.org>
 <sashiko-outbox-277799@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-277799@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.999];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWELVE(0.00)[18];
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
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_064245_834643_39D7ECF1 
X-CRM114-Status: GOOD (  26.35  )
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 2:36 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] nvmet-auth: commit message falsely claims old key is invalidated
>    on update
> - [Low] nvmet-auth: strcspn() breaks keys without trailing colon and
>    trailing space
> - [Low] nvmet: duplicated key show logic in nvmet_host_dhchap_key_show()
>    and ctrl_key
> --
> 
> commit 5cc7859bc5e2c4e5783729322c2733656e6eb602
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvmet-auth: parse dhchap key from configfs attribute
> 
> This commit parses DH-HMAC-CHAP keys into struct key when written via
> configfs instead of storing the raw secret strings on nvmet_host, and
> drops the now unused nvme_auth_extract_key() helper.
> 
>> When a new key is written into the configfs interfaces the old
>> key gets invalidated such that it'll be cleared out by garbage collection
>> once the last reference is dropped.
> 
> [Severity: Low]
> Is this description accurate about invalidating the old key?
> 
> nvmet_auth_update_key() only drops the host's reference with
> key_put(old_key) and does not call key_invalidate().  Invalidating the
> key would cause nvme_dhchap_validate_key() to fail for existing
> controllers still using it, whereas nvmet_host_dhchap_key_store() keeps
> existing authentication valid until the host re-authenticates.
> 
> [ ... ]
> 
>> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
>> index 669b2b4588c6b..02467180fabc1 100644
>> --- a/drivers/nvme/target/auth.c
>> +++ b/drivers/nvme/target/auth.c
>> @@ -19,53 +19,61 @@
> 
> [ ... ]
> 
>>   int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
>>   		       bool set_ctrl)
>>   {
> 
> [ ... ]
> 
>> +	len = strcspn(secret, "\n");
>> +	key = nvme_dhchap_psk_create(secret, len);
>> +	if (IS_ERR(key)) {
>> +		pr_debug("%s: invalid key specification\n", __func__);
>> +		return PTR_ERR(key);
>>   	}
> 
> [Severity: Low]
> Can replacing strim() with strcspn(secret, "\n") cause a regression for
> keys that have trailing spaces or CR before the newline?
> 
> nvme_dhchap_psk_preparse() treats the trailing ':' delimiter as
> optional.  When it is omitted, any trailing whitespace left before '\n'
> stays in datalen and causes base64_decode() to fail with -EINVAL,
> rejecting inputs that strim() previously accepted.
> 
Extended the pattern to ' \r\n' to cover whitespaces, too.

> [ ... ]
> 
>> diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
>> index ff3a8d74de599..dc99478f8c0d1 100644
>> --- a/drivers/nvme/target/configfs.c
>> +++ b/drivers/nvme/target/configfs.c
> 
> [ ... ]
> 
>> @@ -2234,15 +2235,28 @@ static struct config_group nvmet_ports_group;
>>   static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
>>   		char *page)
>>   {
>> -	char *dhchap_secret;
>> +	struct nvmet_host *host = to_host(item);
>> +	struct key *key;
>>   	ssize_t ret;
>>   
>>   	down_read(&nvmet_config_sem);
>> -	dhchap_secret = to_host(item)->dhchap_secret;
>> -	if (!dhchap_secret)
>> -		ret = sprintf(page, "\n");
>> -	else
>> -		ret = sprintf(page, "%s\n", dhchap_secret);
>> +	if (!host->dhchap_key) {
>> +		ret = snprintf(page, PAGE_SIZE, "\n");
>> +		goto out;
>> +	}
>> +	key = key_get(host->dhchap_key);
>> +	down_read(&key->sem);
>> +	ret = nvme_dhchap_validate_key(key);
>> +	if (!ret) {
>> +		ret = key->type->read(key, page, PAGE_SIZE);
>> +		if (ret > 0) {
>> +			page[ret] = '\n';
>> +			ret++;
>> +		}
>> +	}
>> +	up_read(&key->sem);
>> +	key_put(key);
>> +out:
>>   	up_read(&nvmet_config_sem);
>>   	return ret;
>>   }
>> @@ -2267,15 +2281,28 @@ CONFIGFS_ATTR(nvmet_host_, dhchap_key);
>>   static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
>>   		char *page)
>>   {
>> -	char *dhchap_secret = to_host(item)->dhchap_ctrl_secret;
>> +	struct nvmet_host *host = to_host(item);
>> +	struct key *key;
>>   	ssize_t ret;
>>   
>>   	down_read(&nvmet_config_sem);
>> -	dhchap_secret = to_host(item)->dhchap_ctrl_secret;
>> -	if (!dhchap_secret)
>> -		ret = sprintf(page, "\n");
>> -	else
>> -		ret = sprintf(page, "%s\n", dhchap_secret);
>> +	if (!host->dhchap_ctrl_key) {
>> +		ret = snprintf(page, PAGE_SIZE, "\n");
>> +		goto out;
>> +	}
>> +	key = key_get(host->dhchap_ctrl_key);
>> +	down_read(&key->sem);
>> +	ret = nvme_dhchap_validate_key(key);
>> +	if (!ret) {
>> +		ret = key->type->read(key, page, PAGE_SIZE);
>> +		if (ret > 0) {
>> +			page[ret] = '\n';
>> +			ret++;
>> +		}
>> +	}
>> +	up_read(&key->sem);
>> +	key_put(key);
>> +out:
>>   	up_read(&nvmet_config_sem);
>>   	return ret;
>>   }
> 
> [Severity: Low]
> This isn't a bug, but nvmet_host_dhchap_key_show() and
> nvmet_host_dhchap_ctrl_key_show() now duplicate the same locking,
> validation, and read logic, differing only in host->dhchap_key versus
> host->dhchap_ctrl_key.  Could both callbacks share a helper, similar to
> how the store callbacks share nvmet_auth_set_key()?
> 
Possibly. But not for this patchset.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

