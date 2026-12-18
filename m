Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18297606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 11:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AzTETvqG;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UnZTsh3x;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=c1Pcg1q9;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UnZTsh3x;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=c1Pcg1q9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xqp7jdOlYvXrPL4IsE/3mb8mGWP1DCflzZLguUqfL+k=; b=AzTETvqGx0MtbY
	8/yg8/RQBhDkInVlXyobWCwgt8AcS2PhkhEHrX7sPIBuCGd4ZC6P9gx3ycYUiCqjSMHQKwQoyh4Fi
	jDih+VWQoKzLUVDrpXPmdojq1tkA7aP12j8THX7Dn0gPfKIXlB9vpFL+nJQsCmGF8CcXNqF2X0UAx
	pVuGGIcgrlsblQvFN+D6fXFRMA4xXl/C1xj4UiTxrPr4ruIjt7kT3G6M03o/wjaZ7yAR+pWnHJRf+
	V4xfw3kL+yBaKj5gxiHfJFzZH8uIsJUVxxilaG15/G/x4onITuONnx2K0TmhM86pIBUQ5oUYBgrig
	vKlB8MvBK0CTw57GupOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWXo-00000002IP4-1nKn;
	Fri, 18 Dec 2026 11:54:40 +0000
Received: from smtp-out2.suse.de ([195.135.223.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWXd-00000002IMP-1Jib
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 11:54:39 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 4F84D1F460;
	Fri, 18 Dec 2026 11:54:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797594867; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xqp7jdOlYvXrPL4IsE/3mb8mGWP1DCflzZLguUqfL+k=;
	b=UnZTsh3x/y5d/fmESpbD5Sxf86DJHYPg+XPv1eMWV4ZjRMATKIVqG2+SXH7JEBFAq6jp5u
	O/A3ng3Jyx8ypVV+OKn4m3jJtgeADwSFG/7TRiRjY0xFIHzWzlu/SL23fiufPLRc4tTGfA
	cKA3y2k3bEN9xFleZVuOIVKAEepix+8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797594867;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xqp7jdOlYvXrPL4IsE/3mb8mGWP1DCflzZLguUqfL+k=;
	b=c1Pcg1q982V38i6LlRrwEdvSAGL/ZQz+B9qQGXw5IOTOyRISvZAmS6MmEoB8/EUHR4ddeT
	4U1Y45YSytLP5sAA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797594867; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xqp7jdOlYvXrPL4IsE/3mb8mGWP1DCflzZLguUqfL+k=;
	b=UnZTsh3x/y5d/fmESpbD5Sxf86DJHYPg+XPv1eMWV4ZjRMATKIVqG2+SXH7JEBFAq6jp5u
	O/A3ng3Jyx8ypVV+OKn4m3jJtgeADwSFG/7TRiRjY0xFIHzWzlu/SL23fiufPLRc4tTGfA
	cKA3y2k3bEN9xFleZVuOIVKAEepix+8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797594867;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xqp7jdOlYvXrPL4IsE/3mb8mGWP1DCflzZLguUqfL+k=;
	b=c1Pcg1q982V38i6LlRrwEdvSAGL/ZQz+B9qQGXw5IOTOyRISvZAmS6MmEoB8/EUHR4ddeT
	4U1Y45YSytLP5sAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 189321348F;
	Fri, 18 Dec 2026 11:54:27 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id cK+RAvMeJWs0YQAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 18 Dec 2026 11:54:27 +0000
Message-ID: <14a167c7-9059-462c-b099-df6b0a3eb4a2@suse.de>
Date: Fri, 18 Dec 2026 12:54:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 10/11] nvmet-auth: parse dhchap key from configfs
 attribute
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
 <20261218-dhchap-keyring-v4-v10-10-12bb3090bc9a@kernel.org>
 <sashiko-outbox-277236@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-277236@kernel.org>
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
X-CRM114-CacheID: sfid-20261218_035430_198745_FF71A623 
X-CRM114-Status: GOOD (  22.97  )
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

On 12/18/26 10:52 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] nvmet-auth: key_invalidate() in nvmet_auth_update_key()
>    breaks active ctrls
> - [Medium] nvme-keyring: nvme_dhchap_psk_create() logs uninitialized
>    keyref on error
> --
> 
> commit 07e572ee0405125c0972ee395c9a4be217c57e44
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvmet-auth: parse dhchap key from configfs attribute
> 
> This commit parses DH-HMAC-CHAP keys into struct key objects when written
> to configfs, holds shared references on controllers instead of re-parsing
> raw secrets, and removes the now unused nvme_auth_extract_key() helper.
> 
>> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
>> index 6457ad2adfa0f..6339ac3731ced 100644
>> --- a/drivers/nvme/target/auth.c
>> +++ b/drivers/nvme/target/auth.c
>> @@ -19,53 +19,62 @@
>>   
>>   #include "nvmet.h"
>>   
>> +static void nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
>> +				 struct key *new_key)
>> +{
>> +	struct key *old_key = NULL;
>> +
>> +	if (set_ctrl) {
>> +		if (host->dhchap_ctrl_key) {
>> +			old_key = host->dhchap_ctrl_key;
>> +			if (key_serial(old_key) == key_serial(new_key))
>> +				return;
>> +		}
>> +		host->dhchap_ctrl_key = key_get(new_key);
>> +	} else {
>> +		if (host->dhchap_key) {
>> +			old_key = host->dhchap_key;
>> +			if (key_serial(old_key) == key_serial(new_key))
>> +				return;
>> +		}
>> +		host->dhchap_key = key_get(new_key);
>> +	}
>> +	if (old_key) {
>> +		pr_debug("%s: invalidated %s key %08x\n", __func__,
>> +			 set_ctrl ? "ctrl" : "host", key_serial(old_key));
>> +		key_invalidate(old_key);
>> +		key_put(old_key);
>> +	}
>> +}
> 
> [Severity: Medium]
> Does calling key_invalidate(old_key) here break active controllers that
> still share a reference to old_key?
> 
> nvmet_setup_auth() now shares host->dhchap_key and host->dhchap_ctrl_key
> with ctrl->host_key and ctrl->ctrl_key via key_get().  Once
> key_invalidate() sets KEY_FLAG_INVALIDATED during a configfs key rotation,
> any in-flight handshake or I/O queue authentication (where
> nvmet_execute_auth_send() does not refresh controller keys on qid > 0) hits
> nvme_auth_transform_key() -> nvme_dhchap_validate_key() -> key_validate(),
> which fails with -ENOKEY and triggers nvmet_ctrl_fatal_error().
> 
> This breaks the soft-state re-authentication behavior documented in
> nvmet_host_dhchap_key_store().  Since nvme_dhchap_psk_create() creates
> unlinked keys, key_put() already schedules garbage collection once the last
> reference is dropped, so dropping key_invalidate() here should suffice.
> 
I've dropped calls to key_invalidate() in the fixes for the previous patch.

> [ ... ]
> 
>> +	len = strcspn(secret, "\n");
>> +	key = nvme_dhchap_psk_create(secret, len);
>> +	if (IS_ERR(key)) {
>> +		pr_debug("%s: invalid key specification\n", __func__);
>> +		return PTR_ERR(key);
>>   	}
> 
> [Severity: Medium]
> Can nvme_dhchap_psk_create() read an uninitialized stack variable when a
> malformed key is written to configfs?
> 
> In commit "nvme-keyring: add 'dhchap' key type", nvme_dhchap_psk_create()
> declares keyref without initializing it and passes PTR_ERR(keyref) to
> pr_warn() on both error paths:
> 
> drivers/nvme/common/keytype-dhchap.c:nvme_dhchap_psk_create() {
> 	key_ref_t keyref;
> 	...
> 	if (IS_ERR(key)) {
> 		pr_warn("failed to create dhchap psk '%s', error %ld\n",
> 			description, PTR_ERR(keyref));
> 	...
> 	ret = key_instantiate_and_link(key, data, data_len, NULL, NULL);
> 	if (ret < 0) {
> 		pr_warn("instantiate dhchap psk '%s' failed, error %ld\n",
> 			description, PTR_ERR(keyref));
> }
> 
> Writing an invalid key string to dhchap_key or dhchap_ctrl_key hits the
> key_instantiate_and_link() failure path, logging a bogus error number and
> leaking an uninitialized stack word to dmesg instead of logging
> PTR_ERR(key) and ret.
> 
Already fixed.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

