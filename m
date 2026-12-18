Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6BB606A339
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 14:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kR+LRUv7;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zlHDcJpJ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fhuaXbqJ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zlHDcJpJ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fhuaXbqJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4YXxms/VBd4qeMfCMQEtPT8Sfw6rP9RQlrofmdnGqfk=; b=kR+LRUv7H8U8fY
	aLqlKcMPM+BZFkAMIkYCXKJryRMeLXPcJpOnPfYfOo97mOiTI/ynWUJJvOm6O1OM7HZcybGEGgTa8
	pgQTVTM78Wh1DGnLGCKZ0wJ+LmGnSvVjQGteFOnav0BkK0kQ+VEJzH1kT0JaxTRyQKpCioT39FIBi
	XOwPi1yScgFt8ZMUJ2X43SmD8iqZqRgz3YYkzwVL9j+OAjTItD9ESoYjLGrjdMnFPvmW9FaV97nwJ
	lLOPguo42r3OpsPhlfEp0twcIbVSPDoDZfkhF5Xzbp5F2i14Q91XLPdnupHGWIIiUYvIbf4TXUglV
	UZW23V9ytoFxqU2+Zong==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYup-00000002mA8-0VMs;
	Fri, 18 Dec 2026 14:26:35 +0000
Received: from smtp-out1.suse.de ([195.135.223.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYum-00000002m9I-1JHm
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 14:26:33 +0000
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 7CDDD2236E;
	Fri, 18 Dec 2026 14:26:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797603988; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4YXxms/VBd4qeMfCMQEtPT8Sfw6rP9RQlrofmdnGqfk=;
	b=zlHDcJpJQGS/fp8CDJYKmC+Ged9/QHKPDGOvYg6E4jJYVcG9H2iK4oQDQKFcYOeQeid3ud
	tU8zZPVXefcFWnV82E3Ns95i21flgaPbXnGFyIBbVX31AKkY36Syi3ITWhl19D0SR2kIAd
	duE8dpMdpO0OxkaNSWpLdiFKPwjFNgk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797603988;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4YXxms/VBd4qeMfCMQEtPT8Sfw6rP9RQlrofmdnGqfk=;
	b=fhuaXbqJXs3Q21YtjAmkCeOs00inKfCkrwnMWFM1LxRlv29oxvJntxyWht1t2nrHNmVpMn
	OCY+2u+isGbI2hBQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=zlHDcJpJ;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=fhuaXbqJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797603988; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4YXxms/VBd4qeMfCMQEtPT8Sfw6rP9RQlrofmdnGqfk=;
	b=zlHDcJpJQGS/fp8CDJYKmC+Ged9/QHKPDGOvYg6E4jJYVcG9H2iK4oQDQKFcYOeQeid3ud
	tU8zZPVXefcFWnV82E3Ns95i21flgaPbXnGFyIBbVX31AKkY36Syi3ITWhl19D0SR2kIAd
	duE8dpMdpO0OxkaNSWpLdiFKPwjFNgk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797603988;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4YXxms/VBd4qeMfCMQEtPT8Sfw6rP9RQlrofmdnGqfk=;
	b=fhuaXbqJXs3Q21YtjAmkCeOs00inKfCkrwnMWFM1LxRlv29oxvJntxyWht1t2nrHNmVpMn
	OCY+2u+isGbI2hBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9FCE9134F4;
	Fri, 18 Dec 2026 14:26:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id uTgKJJFCJWt9eAAAD6G6ig
	(envelope-from <hare@suse.de>); Fri, 18 Dec 2026 14:26:25 +0000
Message-ID: <42788c19-cf95-4c43-949c-be46753a80d9@suse.de>
Date: Fri, 18 Dec 2026 15:26:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 07/11] nvme-keyring: add 'dhchap' key type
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
 <20261218-dhchap-keyring-v4-v11-7-4f55c49de35a@kernel.org>
 <sashiko-outbox-277770@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-277770@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 7CDDD2236E
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[18];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Level: 
X-Spam-Score: -13.50
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_062632_496291_8FBA2CB0 
X-CRM114-Status: GOOD (  22.90  )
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

On 12/18/26 2:25 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] nvme-keyring: wrong NVMe spec cited in nvme_dhchap_psk_read()
>    doc comment
> - [Low] nvme-keyring: nvme_dhchap_psk_preparse() truncates keys at
>    embedded NUL
> --
> 
> commit 764a1946ec757c552053a6977d3e442d6772b834
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-keyring: add 'dhchap' key type
> 
> This commit adds a 'dhchap' key type in a separate module to store
> DH-HMAC-CHAP secret keys using a user-type compatible payload, with a
> read callback that formats the key in base64-encoded form.
> 
>> diff --git a/drivers/nvme/common/keytype-dhchap.c b/drivers/nvme/common/keytype-dhchap.c
>> new file mode 100644
>> index 0000000000000..92a988e483c39
>> --- /dev/null
>> +++ b/drivers/nvme/common/keytype-dhchap.c
>> @@ -0,0 +1,236 @@
> 
> [ ... ]
> 
>> +static int nvme_dhchap_psk_preparse(struct key_preparsed_payload *prep)
>> +{
> 
> [ ... ]
> 
>> +	datalen = prep->datalen - offset;
>> +	p = memchr(data + offset, ':', datalen);
>> +	if (p) {
>> +		*p = '\0';
>> +		datalen = strlen(data);
>> +		datalen -= offset;
>> +	}
> 
> [Severity: Low]
> Can nvme_dhchap_psk_preparse() accept malformed keys containing an embedded
> NUL byte before a colon?
> 
> memchr() scans past NUL bytes in the binary payload, while strlen(data)
> stops at the first embedded NUL.  A payload such as
> "DHHC-1:01:<valid-base64>\0garbage:" is truncated before the NUL, so
> base64_decode() never sees and rejects the 0x00 byte.
> 
That is fine; strings without a trailing ':' should be accepted, too,
as long a base64 decodes them and the CRC check is valid.

> Trailing bytes after the closing colon are also silently ignored rather
> than rejected.  Computing datalen as p - (data + offset) and checking that
> no unexpected bytes follow the colon would catch both.
> 
Fixed with the next version.

> [ ... ]
> 
>> +/**
>> + * nvme_dhchap_psk_read - read callback for dhchap key types
>> + * @key: key to read from
>> + * @buffer: buffer for the key contents
>> + * @buflen: length of @buffer
>> + *
>> + * Formats the DH-HMAC-CHAP key in base64-encoded form as
>> + * defined in the NVM Express TCP Transport Specification Rev 1.1,
>> + * Section 3.6.1.5 'PSK Interchange Format'. The payload of @key
> 
> [Severity: Low]
> Does this kernel-doc comment cite the wrong NVMe specification?
> 
> Section 3.6.1.5 'PSK Interchange Format' of the NVMe-TCP Transport
> Specification defines the TLS PSK format (NVMeTLSkey-1:...), whereas
> nvme_dhchap_psk_read() outputs the DHHC-1: DH-HMAC-CHAP Secret
> Representation defined in the NVM Express Base Specification.
> 
Ah, Right. Fixed with the next version.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

