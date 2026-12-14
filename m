Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D86606A331
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 08:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4D8l3Asu;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UEUXHYe9;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=IBzCAmNV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UEUXHYe9;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=IBzCAmNV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+EukiwL7yRg+W4efHH5LC+8mB0/OfB+qEcCu/XHO7PM=; b=4D8l3AsuUhlGM2
	6XaluwAKeMUP9Xy+bmfuDE+IrZz8n/Z+4MBaAAK2WKXWcS5xEv5wGenea6EWsrnIjPkxiLnmiJaPV
	liY+cAnZrSbpfQixJvv1Yqh2G70c6AlXgyNCTzHaX+lUj8p/+oKVuSJkTThikqJc+FzdALX75SL7u
	up5b3dXY5zDzmwSe1wl7ShqlP7V1I64qyt8fMA/fatmW3E8ZM0/wcdLpFXBP93P6H1NA4ZG32FR5P
	ctnzgbEOVKfsYYBcjW0R/gNzHxAP26/tGhwRl8L/4y+bzu3hVadmcQJzZBOc/6joEnMs38MqCUDRv
	Clv3tbnVHvDJEwxLw0WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Us-00000006hnP-15Qz;
	Mon, 14 Dec 2026 08:33:26 +0000
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Uo-00000006hmc-3NFQ
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 08:33:24 +0000
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id D0CB7226D7;
	Mon, 14 Dec 2026 08:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797237194; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+EukiwL7yRg+W4efHH5LC+8mB0/OfB+qEcCu/XHO7PM=;
	b=UEUXHYe9Qf4HpUCAEQ+Jgf9pEzulVKjGRg3+uKpPJ3+ObJ7YhC28XHRkONsS4UxNUa8BOh
	N1x8NArToBsLPhpGo57EVS/o69++8IRFW2eAKeISsntQe9dtARmZQiFsjWr9UB529Hhutb
	V051kht+LzcCI1h4HoDYTupe70vw5Nw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797237194;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+EukiwL7yRg+W4efHH5LC+8mB0/OfB+qEcCu/XHO7PM=;
	b=IBzCAmNVdPyBzDJI+ZXM8epy+JAKc+rZi8RFQHNJzAyNSA2Dx18T1pq/QFJrNIO8JjSf66
	rEsEcAnv7a1nwCBA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=UEUXHYe9;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=IBzCAmNV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797237194; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+EukiwL7yRg+W4efHH5LC+8mB0/OfB+qEcCu/XHO7PM=;
	b=UEUXHYe9Qf4HpUCAEQ+Jgf9pEzulVKjGRg3+uKpPJ3+ObJ7YhC28XHRkONsS4UxNUa8BOh
	N1x8NArToBsLPhpGo57EVS/o69++8IRFW2eAKeISsntQe9dtARmZQiFsjWr9UB529Hhutb
	V051kht+LzcCI1h4HoDYTupe70vw5Nw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797237194;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+EukiwL7yRg+W4efHH5LC+8mB0/OfB+qEcCu/XHO7PM=;
	b=IBzCAmNVdPyBzDJI+ZXM8epy+JAKc+rZi8RFQHNJzAyNSA2Dx18T1pq/QFJrNIO8JjSf66
	rEsEcAnv7a1nwCBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3E8731344F;
	Mon, 14 Dec 2026 08:33:12 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id N7D+BcipH2trIgAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 14 Dec 2026 08:33:12 +0000
Message-ID: <c3c6d04e-4462-480f-96c6-3b3081a249f8@suse.de>
Date: Mon, 14 Dec 2026 09:33:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 00/15] nvme-auth: switch to use the kernel keyring
To: Martin Belanger <martin.nvme.dev@gmail.com>,
 Eric Biggers <ebiggers@kernel.org>, Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261209034938.GE2380@sol> <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
 <0df6c252-2172-490c-8085-3aaa5c158be9@gmail.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <0df6c252-2172-490c-8085-3aaa5c158be9@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.00 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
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
	FREEMAIL_TO(0.00)[gmail.com,kernel.org];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_TRACE(0.00)[suse.de:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim,suse.de:email]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.00
X-Spam-Level: 
X-Rspamd-Queue-Id: D0CB7226D7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_003322_991659_F66D1182 
X-CRM114-Status: GOOD (  26.16  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 4:26 PM, Martin Belanger wrote:
> 
> 
> On 12/10/26 06:15, Hannes Reinecke wrote:
>> I don't think that your argument about mismatching semantics
>> between the key subsystem and the storage holds here; for DH-HMAC-CHAP
>> authentication we only require the key to be present during the actual
>> authentication protocol. Once that is done the key itself is no longer
>> used, and in particular a removed or changed key does _not_ affect the
>> running connection. So lifetime issues are not really a concern.
> 
> Hannes,
> 
> This is true for the transformed key, but not for the secret (i.e. the
> struct key in the keyring).
> 
> In v8, nvme_auth_init_ctrl() looks up the struct key once and keeps
> the reference in ctrl->host_key and ctrl->ctrl_key until the
> controller is freed. Each authentication reads the secret again from
> it in nvme_auth_transform_key(): at every reconnect, on the admin
> queue and on each I/O queue, and at every re-authentication. Only the
> transformed key is freed after each authentication.
> 
> So the secret is used for the whole life of the controller:
> 
> - keyctl update: the running connection is not affected. The next
>    authentication uses the new secret.
> - keyctl unlink: the controller still holds a reference. Reconnects
>    work.
> - keyctl revoke or invalidate: the running connection is not
>    affected, but the next reconnect fails.
> 
> I would prefer to keep this behavior, because it allows rotation with
> keyctl update. But the lifetime of the secret is the controller
> lifetime, not the duration of one authentication. The cover letter
> should say that.
> 
Well, yes. But what I meant here was: we only need access to the key
material during DH-HMAC-CHAP runs. So in the controller structure
_any_ reference to the key will do, be it a 'struct key' or a key
serial. When using the key serial the key has a completely independent
lifetime from the DH-HMAC-CHAP usage; whether that's good or bad
depends on the use case and the current policy, I guess.

But I'll be reworking the key handling mechanism anyway; Eric Biggers
pointed out some issues with the current handling.
So current plan is to 'duplicate' keys for controllers (ie not just
keep a reference to the key but an actual copy). That allow us to
work on abstract keys (ie keys without a keyring), and each key
can then be revoked/invalidated when the controller is reset.

But the actual details are still being worked out.
Will be in the next round.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

