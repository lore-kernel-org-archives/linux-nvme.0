Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36BFD606A324
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 12:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UV23foOf;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=NHk2BxcB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rZb5KPIj;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Tedc8ggp;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JZ3vB4We
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gTqH6ozZ8Ikgp3M/YT14uhIdCAWYBbEtldfTf38mouw=; b=UV23foOfpqvv40
	cFF8OGiPWeeU3Pz2TPI+Ijeej2pc3SLXNlfTmOyMZ67uGfWQDdjZCiEtlymuBnmSJE11A0NhJoahw
	M0USpfaUPTJAUAxx76d8loevf8UfvzYUPkKrr97dzvr/tL8n8ktUF0GcSueL8bSaSgnAmNtiZkjx5
	611tFZIyyPolHET1fH/RdhBjSKKuLHoR+nPhRjVE/p7mS6/D4Wft3zrXgYR7UAdr8rW7P/DQw6b9w
	YmTONdPNPvMWpc5ocSUFrsgEFodyw2GDR7ZVjnaN/+7Sl9MFoYIqmR3Ka4IJKjdMN9vzZAZzLp7ru
	grH70i5+Tpizaz0ITr1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdo5D-0000000DiKy-3mbR;
	Wed, 16 Dec 2026 12:26:11 +0000
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdo5B-0000000DiKE-0p1Y
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 12:26:10 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id A5C7E1F78E;
	Wed, 16 Dec 2026 12:26:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797423967; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gTqH6ozZ8Ikgp3M/YT14uhIdCAWYBbEtldfTf38mouw=;
	b=NHk2BxcBuw0/xIda4jhCWd2hs50VCLx+R5Ib5769tPG+ACSCWLzV0hTEt8o3aNWM5JRgBf
	GU3P3nFHdCSFPvWFimpZHg+ewVuJNP/T1K6XKuoQ1YIGIZyfG/zVgTFywOcSo2hnRYo95E
	OhTn61oAhFlhsEeeVgKSyaR/4Y+JKIs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797423967;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gTqH6ozZ8Ikgp3M/YT14uhIdCAWYBbEtldfTf38mouw=;
	b=rZb5KPIjAXDLUhH626LMMHZ0763gHgtTlCN77zjK3Qe6aQSX3LD26Z8s8iIl/DM/OWpDUv
	Uk+TMpPdX92feMBw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797423966; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gTqH6ozZ8Ikgp3M/YT14uhIdCAWYBbEtldfTf38mouw=;
	b=Tedc8ggpFvsyw7K/HgGkpZwEGJz7305xqcGEr6BHwZQoneSiUolSAOXZH8B407mAp8kY54
	XGkjRImGnt3v1hTS4UVjHbV4xmVKNbnvZuMc+RhEe4eKU7Ab33Lpf3u69V91S5Uhp4vmG0
	UXVoym9CgYSytWyM7uPpNTvBhauZdik=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797423966;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gTqH6ozZ8Ikgp3M/YT14uhIdCAWYBbEtldfTf38mouw=;
	b=JZ3vB4We9VsPgH5UQYV/Xf9POAZKCO4Qef1Vy+u1TBNryhXatj9WvSS095oL116AJPT6Mz
	liYcz/3MQ6n9xsAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6E81313505;
	Wed, 16 Dec 2026 12:26:06 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id NSTdFV6DImt8JgAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 16 Dec 2026 12:26:06 +0000
Message-ID: <d10a2cac-fe9b-449d-abb3-18e0c648ed03@suse.de>
Date: Wed, 16 Dec 2026 13:26:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 02/11] nvme-keyring: use user_describe()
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
 <20261216-dhchap-keyring-v4-v9-2-6fa48550137d@kernel.org>
 <sashiko-outbox-272979@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-272979@kernel.org>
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
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_042609_382738_9EE4F457 
X-CRM114-Status: GOOD (  13.94  )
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

On 12/16/26 1:11 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] nvme-keyring: unused linux/seq_file.h include in keyring.c
> --
> 
> commit 1b762d0a23aa2a50fe409ab24c45491dd66224ca
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-keyring: use user_describe()
> 
> This commit removes the custom nvme_tls_psk_describe() callback and switches
> nvme_tls_psk_key_type to use the generic user_describe() function.
> 
>> diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
>> index 87cb51e1f5a7f..f3b6fb60b312b 100644
>> --- a/drivers/nvme/common/keyring.c
>> +++ b/drivers/nvme/common/keyring.c
>> @@ -42,12 +42,6 @@ struct key *nvme_tls_key_lookup(key_serial_t key_id)
>>   }
>>   EXPORT_SYMBOL_GPL(nvme_tls_key_lookup);
>>   
>> -static void nvme_tls_psk_describe(const struct key *key, struct seq_file *m)
>> -{
>> -	seq_puts(m, key->description);
>> -	seq_printf(m, ": %u", key->datalen);
>> -}
>> -
>>   static bool nvme_tls_psk_match(const struct key *key,
>>   			       const struct key_match_data *match_data)
>>   {
> 
> [Severity: Low]
> Can #include <linux/seq_file.h> also be removed from
> drivers/nvme/common/keyring.c?  nvme_tls_psk_describe() was the only user of
> seq_puts() and seq_printf() in this file, and include/linux/key.h already
> forward-declares struct seq_file for key_type.describe and user_describe().
> 
Yeah, we can do that.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

