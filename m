Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC629606A32F
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 17:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4DDXwWCQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=pEjz+b+g;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=P3FNiUVb;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Paq+db7c;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=P3FNiUVb;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Paq+db7c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Duaow1d3omCy5DAFQwpgDqU+E+0oUt4EtyBKd4yCtok=; b=4DDXwWCQCihD3k
	K2ZyC9QF8Kekvo1fEPJP7IrBYoyR1NFfT1ziu4ij3qSHOVfX6mjMeZVHuBWVX2tfcXHeDCvDW2nkU
	boDlXAJSYx7VQHQMKXvTpi4z5sAbjqbxtnoBPWQ3YQi5gUSa488yoP1XjTZmrWmXCXUDRCdcUCSh6
	PcHKLcxPX4UkgixkTPdEPEh8xmzpMMmZfd0cIOFU50QxA3r+FjQbwvEabE+ormW6ZjmmCdwAA7KeH
	6bxG7AsELUMK/pMsGNk1iUD+0pYUi3drDVwZ6UHPuCT2+XgRpbfZT4o7MBNlBJCPuUKsagaFic6JR
	OdurB4yowFsZKPJZ5VxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsZU-0000000EbBf-1bdV;
	Wed, 16 Dec 2026 17:13:44 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsZS-0000000EbBB-3iUb
	for linux-nvme@bombadil.infradead.org;
	Wed, 16 Dec 2026 17:13:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=Duaow1d3omCy5DAFQwpgDqU+E+0oUt4EtyBKd4yCtok=; b=pEjz+b+gcl0GFI7JfsqdclYx6V
	HD0Ylwh5qpgwmq1bo1L8EHdf44MbvUcMhu+3Fwbm8jn5JF7YGPe3/by0LWzHMFU0gjn4DbZTFyX7c
	ShspS4NhkrdCNRbRYlwxmsZqOhcIQWIY1we0Pvb+NeOAfHFDdOB85B/TN/3Cs6Lx+tVELajj2ZEIa
	B6pTBMF1mrAmoCCX1KiZyxP26RWOQnXrmtvjZyafi/FiUkRDKPUmC6RlQyq9vdOaOfoSOEVKUWWHA
	6YfDYHqhZT+HMv7fOtg4Pw/RalneC8HVFhp1TTDr2k2KAjGDOMV/zfxrQp68p7OndGMB4hzkh6+nH
	AihGcEjA==;
Received: from smtp-out1.suse.de ([195.135.223.130])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsZQ-00000006nwH-14rh
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 17:13:41 +0000
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id B21B221DC7;
	Wed, 16 Dec 2026 17:13:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797441218; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Duaow1d3omCy5DAFQwpgDqU+E+0oUt4EtyBKd4yCtok=;
	b=P3FNiUVbJHuxh0YvOzPQnmGYym66klOgEud+9yinYDOy1VViUHmDnvgZASkSZ7yiJ44RcP
	NJ14HeoZr7+frCrG3J8Ku1vxs6nHLbZQIdi7mf9F3z9Umzft+5PKj6IcTegqzure3/+dOX
	/rNEQeTRz6AXktGHpEWODivO+3ib6k0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797441218;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Duaow1d3omCy5DAFQwpgDqU+E+0oUt4EtyBKd4yCtok=;
	b=Paq+db7c8q6D6OUdE7Mk7Ij+ZhjZS0MiwMtpsLZ4FGff+EffMc53o4zzx/bUOvdBaRS+ri
	wBsHDwnM88nonaCw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=P3FNiUVb;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Paq+db7c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797441218; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Duaow1d3omCy5DAFQwpgDqU+E+0oUt4EtyBKd4yCtok=;
	b=P3FNiUVbJHuxh0YvOzPQnmGYym66klOgEud+9yinYDOy1VViUHmDnvgZASkSZ7yiJ44RcP
	NJ14HeoZr7+frCrG3J8Ku1vxs6nHLbZQIdi7mf9F3z9Umzft+5PKj6IcTegqzure3/+dOX
	/rNEQeTRz6AXktGHpEWODivO+3ib6k0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797441218;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Duaow1d3omCy5DAFQwpgDqU+E+0oUt4EtyBKd4yCtok=;
	b=Paq+db7c8q6D6OUdE7Mk7Ij+ZhjZS0MiwMtpsLZ4FGff+EffMc53o4zzx/bUOvdBaRS+ri
	wBsHDwnM88nonaCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0D2B013505;
	Wed, 16 Dec 2026 17:13:38 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id l3MCOcHGImvxTQAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 16 Dec 2026 17:13:38 +0000
Message-ID: <1709ad56-de03-4e2a-be4f-71a0891fc9f5@suse.de>
Date: Wed, 16 Dec 2026 18:13:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 00/11] nvme-auth: switch to use the kernel keyring
To: Martin Belanger <martin.nvme.dev@gmail.com>,
 Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <68e91edf-4b52-43f0-830f-75f6fc30785b@gmail.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <68e91edf-4b52-43f0-830f-75f6fc30785b@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-12.00 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[20];
	FREEMAIL_TO(0.00)[gmail.com,kernel.org,kernel.dk,lst.de,grimberg.me,nvidia.com,redhat.com,lwn.net,linuxfoundation.org,infradead.org];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.00
X-Spam-Level: 
X-Rspamd-Queue-Id: B21B221DC7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_171340_242991_2C8F24F2 
X-CRM114-Status: GOOD (  29.60  )
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 3:45 PM, Martin Belanger wrote:
> 
> 
> On 12/16/26 07:04, Hannes Reinecke wrote:
>> Once pre-populated keys are used the keys themselves
>> cannot be exchanged; if a key rotation is requested the keys themselves
>> need to be updated via 'keyctl update', and the key serial needs to
>> be written into the 'kxchap_host_key' or 'kxchap_ctrl_key' sysfs attribute
>> to start re-authentication.
> 
> Hi Hannes,
> 
> I tested v9 with nvme-keysd, on a kernel with KASAN and lockdep. I
> added the kxchap options to NVMF_ALLOWED_OPTS, otherwise the connect
> is refused. I also applied local fixes for two other issues Sashiko
> found: the uninitialized 'ret' in nvme_tls_psk_validate_key() and the
> missing NULL check for ctrl->opts in nvme_auth_clear_key(). My tests
> do not exercise these two.
> 
> With these, the host side does what we need:
> 
> - connect with kxchap_host_key and kxchap_ctrl_key
> - nvme-keysd updates the key, and the serial stays the same
> - the next controller reset or reconnect uses the new secret, without
>    a write to sysfs
> - writing the serial to kxchap_host_key re-authenticates at once
> 
Nice.

> Please keep this in v10. The text above and the ABI entry read as if
> the sysfs write is required to rotate a key. Could you say there that
> the write is only needed to re-authenticate immediately, and that a
> reset or reconnect always uses the current key contents?
> 
Sure, can do.
(In v11, that is :-)

>> For the target side the configuration interface stays the same, only the
>> 'dhchap_key' and 'dhchap_ctrl_key' configfs attributes now accept a
>> key serial, too.
> 
> One more point for the documentation: the lookup needs search
> permission on the key. With the default permissions, only a process
> that possesses the key has it. Writing a serial to the nvmet
> dhchap_key attribute from a root shell fails with EACCES, until
> .nvme is linked to the session keyring ("keyctl link %:.nvme @s").
> 
Yeah, that was on request from Eric Biggers. He really is not a fan
of the .nvme keyring for dhchap keys, so I changed it to require that
the 'dhchap' keys are reachable via the session keyring.

Which gives us better flexibility on where to store the keys, and
from the user perspective it doesn't matter whether one needs to
link to .nvme or the session keyring.

We need to fixup nvme-cli, though, as I've now added the 'kxchap_X'
sysfs attributes, and dropped the possibility to write a key description
into any of the attributes.
(Really didn't see the point; the 'dhchap_secret' attribute is
pretty much fixed, and needs to retain the 'output raw secret'
mechanism. And for pre-populated keys it doesn't matter; the
output will have to be interpreted anyway)

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

