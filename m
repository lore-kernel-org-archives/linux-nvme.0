Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AA9606A32C
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 10:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lGcP6AhA;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0H9h7v1W;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1K6nSqjj;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=X9Z03d0A;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=BOYSJOAw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dI9Lk78fpdmWVaJVS2KvtWI+BRn8W2XZX8K9GzTe7aU=; b=lGcP6AhATtKZpL
	rqvJK1NmOD0Rbjtp5QwUT4Iq9Y9Gi7mW1xHil4dCFgTaSa1uqoeKLUDhg77ktLnvxvlT9zGavE+va
	vnBmZWWQ4/hj/mKEL7e9EhTV1WCLnJ+RbGVHbK7OknhPN2LIHt1P2/Q6Vztetz2GEwMnjU1ON3oIT
	Rne3h1aJLX1VRJa8hPteDhN/l0nlEsTGmNWFP8Ztw1CQb4tpAxccb5ClTxThx8tPmdjElewdPsAgq
	0gnxLQjKtmd8g24Ow7PlV7a3ltSlsUbSOVShnM4Tf36hiDsl1t3I1xKdky1WotgcjsxERYNvjr51X
	OXpQR9T4kgZUqOW9w5rQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKzf-00000007LgQ-1oVX;
	Tue, 01 Dec 2026 10:21:51 +0000
Received: from smtp-out2.suse.de ([195.135.223.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKzM-00000007Lbl-0V8p
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 10:21:43 +0000
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 97C541F38C;
	Tue,  1 Dec 2026 10:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796120483; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dI9Lk78fpdmWVaJVS2KvtWI+BRn8W2XZX8K9GzTe7aU=;
	b=0H9h7v1W6c4iZ4wB6VpnpQF3DrFHdR42Pg3YximoteH+IzMy+k8ojQDVrD+eXy3/jkyV4m
	e3xvLdG7SUfWCjfBVgCmwGjt2Dl+kXWc8UUp3ELUZhZMvyS0dkkTceglfhg75C5q6OHtce
	1XtFyBo+fp5H8ail0tjbrnuO2mtv1RE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796120483;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dI9Lk78fpdmWVaJVS2KvtWI+BRn8W2XZX8K9GzTe7aU=;
	b=1K6nSqjjJ7XJqVbuxxQtj7MUdkonpBPuHBde0sg2YbRGW4CkLxGuY1+WZW9c6j2A0cCRjl
	z/rwPdyVOJOKYuDA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=X9Z03d0A;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=BOYSJOAw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796120482; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dI9Lk78fpdmWVaJVS2KvtWI+BRn8W2XZX8K9GzTe7aU=;
	b=X9Z03d0A4OYNvPfAWpIknwRJB9T7zqMyTQqm4PFeuAXljCp/HQjvSxBV6BbxmmxmspzJxs
	iJXrkFxaBzPqotPqTSz/aWKhMjwXey27wevuZINGUu+w9Ddn+rGKy5DvabimpI4fq0pe7M
	JBLOeyRgIOVa0ik6z8waTeyOTyz+GVY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796120482;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dI9Lk78fpdmWVaJVS2KvtWI+BRn8W2XZX8K9GzTe7aU=;
	b=BOYSJOAwXO7gNQOO1EgjiLLNRKS9OEYcYrWPiRv9KACMbyOnLeBbP8AjVSihT8qO3t9FUn
	EJ1418WEaOURy0CA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 49D03134E9;
	Tue,  1 Dec 2026 10:21:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id UfgeBKKfDmtmRwAAD6G6ig
	(envelope-from <hare@suse.de>); Tue, 01 Dec 2026 10:21:22 +0000
Message-ID: <2900913f-d7b2-418f-9a1d-4c7c5c8879a6@suse.de>
Date: Tue, 1 Dec 2026 11:21:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 09/14] nvme: allow to pass in key description as dhchap
 secret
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
References: <20261126-dhchap-keyring-v4-v7-0-ee438ffea527@kernel.org>
 <20261126-dhchap-keyring-v4-v7-9-ee438ffea527@kernel.org>
 <17a445a0-16ef-452e-a174-5bb09940d3fc@gmail.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <17a445a0-16ef-452e-a174-5bb09940d3fc@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 97C541F38C
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-12.00 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[20];
	FREEMAIL_TO(0.00)[gmail.com,kernel.org,kernel.dk,lst.de,grimberg.me,nvidia.com,redhat.com,lwn.net,linuxfoundation.org,infradead.org];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim,suse.de:email]
X-Spam-Score: -12.00
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_022132_312168_60332175 
X-CRM114-Status: GOOD (  22.11  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 3:35 PM, Martin Belanger wrote:
> 
> 
> On 11/26/26 09:12, Hannes Reinecke wrote:
>> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> [ ... ]
>> -     }
>> +     } else
>> +             count = sysfs_emit(buf, "%s\n", key->description);
>>        up_read(&key->sem);
> 
> In my reply to the v6 cover letter (Nov 25), I asked that a read of
> dhchap_secret returns the key serial. I would like to change that
> request.
> 
> libnvme reads dhchap_secret and passes the value back on the next
> connect. A serial in dhchap_secret would change what existing user
> space gets from this attribute. Showing the description, as v7 does,
> is fine there: the kernel accepts it on connect.
> 
> Could v8 add the serial as separate, read-only attributes instead,
> kxchap_key_serial and kxchap_ctrl_key_serial ("%08x", like tls_key)?
> NVMe Base 2.4 renamed DH-HMAC-CHAP to KX-HMAC-CHAP, so new attributes
> could use the new name. libnvme can then use the serial, and it can
> tell from the presence of the attribute whether the kernel supports
> keyring keys. Today it cannot, because dhchap_secret= takes all forms.
> 

Grin.
We have been there before with the TLS keys, and found that using
serial numbers to identify keys is really a bad idea if you want
to store it in a configuration file.

The plan is (and was, before someone asked me to change it :-)
to have the existing dhchap_ctrl_secret and dhchap_secret to
return either the encoded from (if it was auto-generated) or
the key description (if it was pre-provisioned).
And there's an additional attribute dhchap_key and dhchap_ctrl_key
which will display the key serial.

To honour you original request of not allowing to rotate
pre-provisioned keys we could return -EBUSY (-EINVAL?)
when someone writes to dhchap_secret / dhchap_ctrl_secret
of a pre-provisioned key, and allow writes to dhchap_key /
dhchap_ctrl_key for pre-provisioned keys.
That should cover everything I guess.

And, of course, naming can be changed.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

