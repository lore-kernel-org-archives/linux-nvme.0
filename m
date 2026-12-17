Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9653F606A68A
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 09:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hPLjNSgy;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kVZRtcZC;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VEk2f/E7;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kVZRtcZC;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=VEk2f/E7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=htM3tPO6ZF6xeJuAl8eBub11Zj1LRCt3VRosZ4KunrU=; b=hPLjNSgyzr8aLw
	ZnnO0/6KUk/6z0/R59Z4Ot6TdNHqc/tOEHuTcz8uPr+XY2aswc0xccYmgUzPWsWmYQebfa5MA13xm
	lYL8doRK9KRqON/b7ooHMp8U+FgNW0jUkwBQqab3aKNQvsxs449sAVKJtapsGeAIvHrAD9TDzWBFd
	7L0X/MHBGldSxheEXWpiP/XO9ylPdvgUR7bCg/pVepXKLFvAGfgN5FpdJJRBhDL2yhTOKMgnXi3V3
	D9vGmIfdop4LThyT0QH2y7VxqLvhChFJw3MN4/MB3KmeAwNbJIQ1q3T/y+PmwRVjl1IwPM0QHTEb5
	Rq9yMtuXyauQ74tCsOag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7U7-0000000GAg1-1g4x;
	Thu, 17 Dec 2026 09:09:11 +0000
Received: from smtp-out1.suse.de ([195.135.223.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7U4-0000000GAfT-3Vme
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 09:09:10 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id A9C9521ED3;
	Thu, 17 Dec 2026 09:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797498546; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=htM3tPO6ZF6xeJuAl8eBub11Zj1LRCt3VRosZ4KunrU=;
	b=kVZRtcZCTptUgyMOX4sVUUlfFl/cdLEKdSbHT+7te9YLDrJC+bB6gsv9/B8n0UpiLMsKzX
	YbCW1lkqi/e4W/kC6yoKMsicEYMp7DJ3hacLVsbvHPYm6R/aLVaa47NpsddL21vVYyvgRY
	A7uEKXayaNYxbOE4qLeSKJLe6De+uSM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797498546;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=htM3tPO6ZF6xeJuAl8eBub11Zj1LRCt3VRosZ4KunrU=;
	b=VEk2f/E7/vL3JqIisdNNVRPpjfDAWhgkOlC6lwqWCgbPV6q7g4ORLktOAIalgpNL1FzeMS
	B8dESvc4rmOwXDBQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797498546; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=htM3tPO6ZF6xeJuAl8eBub11Zj1LRCt3VRosZ4KunrU=;
	b=kVZRtcZCTptUgyMOX4sVUUlfFl/cdLEKdSbHT+7te9YLDrJC+bB6gsv9/B8n0UpiLMsKzX
	YbCW1lkqi/e4W/kC6yoKMsicEYMp7DJ3hacLVsbvHPYm6R/aLVaa47NpsddL21vVYyvgRY
	A7uEKXayaNYxbOE4qLeSKJLe6De+uSM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797498546;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=htM3tPO6ZF6xeJuAl8eBub11Zj1LRCt3VRosZ4KunrU=;
	b=VEk2f/E7/vL3JqIisdNNVRPpjfDAWhgkOlC6lwqWCgbPV6q7g4ORLktOAIalgpNL1FzeMS
	B8dESvc4rmOwXDBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id EDFF813408;
	Thu, 17 Dec 2026 09:09:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id q9TEMrGmI2utSAAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 17 Dec 2026 09:09:05 +0000
Message-ID: <da447ace-f405-492b-b9ac-7a81e3161ac9@suse.de>
Date: Thu, 17 Dec 2026 10:08:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 06/11] nvme-common: Separate out keytype 'psk'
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
 <20261216-dhchap-keyring-v4-v10-6-2aa8028e00fa@kernel.org>
 <sashiko-outbox-273520@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-273520@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.999];
	NEURAL_HAM_SHORT(-0.20)[-0.999];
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -13.29
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_010909_027649_5A9E8BA3 
X-CRM114-Status: GOOD (  22.29  )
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

On 12/16/26 5:47 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] nvme-common: NVME_KEYRING=y with NVME_KEYTYPE_PSK=m breaks
>    vmlinux link
> - [High] nvmet: dropping NVME_KEYRING select breaks vmlinux link and
>    target TLS
> - [Medium] nvme-common: missing inline on nvme_keyring_validate() stub
>    breaks WERROR
> --
> 
> commit 8415b10331445be06305f022c28542a9fb6adbfd
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-common: Separate out keytype 'psk'
> 
> This commit moves the 'psk' keytype definition and its lookup and validation
> helpers out of drivers/nvme/common/keyring.c into a separate nvme-keytype-psk
> module selected via CONFIG_NVME_KEYTYPE_PSK.
> 
>> diff --git a/drivers/nvme/common/Kconfig b/drivers/nvme/common/Kconfig
>> index f1639db65fd38..f62b0080d8ab5 100644
>> --- a/drivers/nvme/common/Kconfig
>> +++ b/drivers/nvme/common/Kconfig
>> @@ -3,6 +3,11 @@
>>   config NVME_KEYRING
>>          tristate
>>          select KEYS
>> +       select NVME_KEYTYPE_PSK if NVME_TCP_TLS
>> +
>> +config NVME_KEYTYPE_PSK
>> +       tristate
>> +       select KEYS
> 
> [Severity: High]
> Can this break vmlinux linkage when CONFIG_NVME_KEYRING=y and
> CONFIG_NVME_KEYTYPE_PSK=m?
> 
> With CONFIG_NVME_HOST_AUTH=y, CONFIG_NVME_TCP_TLS=n, CONFIG_NVME_TARGET=m,
> and CONFIG_NVME_TARGET_TCP_TLS=y, NVME_HOST_AUTH forces CONFIG_NVME_KEYRING=y
> while NVME_TARGET selects CONFIG_NVME_KEYTYPE_PSK=m.  Because
> IS_ENABLED(CONFIG_NVME_KEYTYPE_PSK) is true for m, built-in
> nvme_tls_psk_default() calls nvme_tls_psk_lookup() in modular
> nvme-keytype-psk.ko, failing the vmlinux link with an undefined reference.
> 
> Selecting NVME_KEYTYPE_PSK if NVME_TCP_TLS || NVME_TARGET_TCP_TLS under
> config NVME_KEYRING avoids the mismatch.
> 
Fixed for the next version.

> [ ... ]
> 
>> diff --git a/drivers/nvme/target/Kconfig b/drivers/nvme/target/Kconfig
>> index 69bde270115e2..c0cb0dbc4ff47 100644
>> --- a/drivers/nvme/target/Kconfig
>> +++ b/drivers/nvme/target/Kconfig
>> @@ -4,8 +4,7 @@ config NVME_TARGET
>>   	tristate "NVMe Target support"
>>   	depends on BLOCK
>>   	select CONFIGFS_FS
>> -	select NVME_KEYRING if NVME_TARGET_TCP_TLS
>> -	select KEYS if NVME_TARGET_TCP_TLS
>> +	select NVME_KEYTYPE_PSK if NVME_TARGET_TCP_TLS
>>   	select SGL_ALLOC
> 
> [Severity: High]
> Does dropping "select NVME_KEYRING if NVME_TARGET_TCP_TLS" break both vmlinux
> linkage and standalone target TLS?
> 
> When CONFIG_NVME_TARGET=y and CONFIG_NVME_KEYRING=m (for example with
> CONFIG_NVME_TCP=m and CONFIG_NVME_TCP_TLS=y), built-in nvmet_ports_make() and
> nvmet_auth_insert_psk() call nvme_keyring_id() and nvme_tls_psk_refresh() in
> modular nvme-keyring.ko, failing the vmlinux link.
> 
> In a target-only TLS build (CONFIG_NVME_TARGET_TCP_TLS=y with
> CONFIG_NVME_KEYRING=n), nvme_keyring_id() resolves to the stub returning 0,
> leaving port->keyring NULL so nvmet_addr_tsas_store() rejects enabling TLS
> 1.3 with -EINVAL; nvmet_auth_insert_psk() also fails with -ENOTSUPP.
> 
> Keeping "select NVME_KEYRING if NVME_TARGET_TCP_TLS" alongside
> NVME_KEYTYPE_PSK fixes both problems.
> 
Fixed for the next version.

>> diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
>> index 5db12c4de1b07..79fc37c2d43e2 100644
>> --- a/include/linux/nvme-keyring.h
>> +++ b/include/linux/nvme-keyring.h
> 
> [ ... ]
> 
>> @@ -35,10 +51,6 @@ static inline key_serial_t nvme_keyring_id(void)
>>   {
>>   	return 0;
>>   }
>> -static inline int nvme_tls_psk_validate_key(struct key *key)
>> -{
>> -	return -EKEYREJECTED;
>> -}
>>   static int nvme_keyring_validate(struct key *keyring)
>>   {
>>   	return -EKEYREJECTED;
> 
> [Severity: Medium]
> Should nvme_keyring_validate() be marked inline like the other stubs in this
> #else block?
> 
> Without inline, compiling a translation unit that includes
> include/linux/nvme-keyring.h without calling nvme_keyring_validate() (such as
> the new drivers/nvme/common/keytype-psk.c) with CONFIG_NVME_KEYRING=n triggers
> -Wunused-function and fails the build under CONFIG_WERROR=y.
> 
Already fixed with a previous patch.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

