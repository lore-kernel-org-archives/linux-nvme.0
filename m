Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D1B606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 08:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dSjSBCas;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=o9uL00rV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=w5qRQvMs;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ApCws4J2;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=r/dNLAR6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bzBtJIWGCfk3u36vVN1QX496l5unTSI/YJJcOzpLOUM=; b=dSjSBCasqemZv9
	qerB7y3/y+bmGU6PjHFw36WrnOHNXlkjGSDs7BvcFuYb4bw9R+luhWvP0KtX5WJ4ooNxXkp0fk0Yc
	bWmR46yRvfOKmAUnQ731TFXmam/X1WS31TnoG+e+AtHTcsj1BHjdSeRxPtwVZlzYNhXoQN6PL3ROb
	3EJ1LRb17a4GE9KiYhHGIhO8I2YIjmi9XHF/UfII1P9ud1l67mmtsauSpKjmigibO7MZjymqF/W3/
	OeslBrO0B+/1eqo8USvXEIJZa66D8S5f+plpT2WqrDjEiONvs/yv+MYhNXXIF+TgC2of0TfFWRjPa
	+4W/dJrEWH/oEjP80RLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd17y-00000006d19-2JBr;
	Mon, 14 Dec 2026 08:09:46 +0000
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd17v-00000006czK-4132
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 08:09:45 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 5F98E221C0;
	Mon, 14 Dec 2026 08:09:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797235778; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bzBtJIWGCfk3u36vVN1QX496l5unTSI/YJJcOzpLOUM=;
	b=o9uL00rV6lDYDz/GcJNhsRb9mOisJ10V13ouCmcJyUYu3rSRvdcQoLMk2uKMO55CKcWBeq
	2thE55bNzrQRb8CuK0joE9bsu/rqyz4QUUFjOHnGoXqzkm6JJxZyQ+xka0oOBVrZGmajwm
	JxkEIRzBJNACRk9lWVw/R8p74nXVRhQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797235778;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bzBtJIWGCfk3u36vVN1QX496l5unTSI/YJJcOzpLOUM=;
	b=w5qRQvMsB4OWAgXqTdCOncElnsipEckjkR6Lf6ztc5PVhXlPWy2ghMvRmIXMyJoCeki+qF
	9Y/MhW+g1dnKMXBw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797235777; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bzBtJIWGCfk3u36vVN1QX496l5unTSI/YJJcOzpLOUM=;
	b=ApCws4J2M1iVG831L6IwRLTCePO//jFMVimY5s867vi3/ZfWOfdaIvWlnHOXrgWuq4oug8
	D0QVnuiG6uto7D9n52I2ftDnzGKCIGYVc/5cGboh1vWn2ZL8c8lI+mfobZuQCsUI21eHFK
	U6q7ORnqsCCGFIm2MsEpIH+ix9nLEhM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797235777;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bzBtJIWGCfk3u36vVN1QX496l5unTSI/YJJcOzpLOUM=;
	b=r/dNLAR63QawKDM6QIAZpolw3COe/rHym3wqwMRMLKuwuG91ilFKlDK5Z7Ef8pNj4FUgYG
	l9s65AJRmdZYu1AQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 874421344F;
	Mon, 14 Dec 2026 08:09:36 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id +G0FF0CkH2sECAAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 14 Dec 2026 08:09:36 +0000
Message-ID: <c5f5850d-00f4-4c78-9c8d-645e74a81527@suse.de>
Date: Mon, 14 Dec 2026 09:09:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 08/15] nvme: parse dhchap keys during option parsing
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
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-8-78b559207d47@kernel.org>
 <49dfb23a-4f22-464b-84e3-849755d4171d@gmail.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <49dfb23a-4f22-464b-84e3-849755d4171d@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Score: -11.79
X-Spamd-Result: default: False [-11.79 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TAGGED_RCPT(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[20];
	FREEMAIL_TO(0.00)[gmail.com,kernel.org,kernel.dk,lst.de,grimberg.me,nvidia.com,redhat.com,lwn.net,linuxfoundation.org,infradead.org];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_000944_287252_A086F9CF 
X-CRM114-Status: GOOD (  21.68  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 4:39 PM, Martin Belanger wrote:
> 
> 
> On 12/8/26 07:21, Hannes Reinecke wrote:
>> --- a/Documentation/ABI/stable/sysfs-nvme
>> +++ b/Documentation/ABI/stable/sysfs-nvme
>> @@ -166,7 +166,9 @@ Description:
>>   What:                /sys/class/nvme/nvmeX/dhchap_secret
>> +What:                /sys/class/nvme/nvmeX/dhchap_key
>>   What:                /sys/class/nvme/nvmeX/dhchap_ctrl_secret
>> +What:                /sys/class/nvme/nvmeX/dhchap_ctrl_key
>>   Date:                June 2022
>>   KernelVersion:       6.0
> 
> Hannes,
> 
> I would like to come back to the names of dhchap_key and
> dhchap_ctrl_key.
> 
> They are new ABI, and the file is Documentation/ABI/stable. After the
> merge, the names cannot change any more. Before the merge, a rename
> costs nothing.
> 
> I see two reasons to use kxchap_key and kxchap_ctrl_key:
> 
> - Base 2.4 renamed DH-HMAC-CHAP to KX-HMAC-CHAP. New attributes should
>    use the current name.
> - nvmet configfs already has dhchap_key and dhchap_ctrl_key, and there
>    they hold the secret itself. In host sysfs, the same names would
>    hold the key serial. The same name with two meanings will confuse
>    users.
> 
> The existing dhchap_secret and dhchap_ctrl_secret attributes keep
> their names, of course.
> 
I've already updated the patches to use the 'kxchep_key' and
'kxchap_ctrl_key'. These attributes act purely on key serial
numbers, ie they print out the key serial number and a key
serial number can be written to them.
'kxchap_key' and 'dhchap_secrat' are exclusive; the latter
is the default/compat 'raw key'; when set updates to 'kxchap_key'
will be errored out, and when 'kxchap_key' is set writes to
'dhchap_secret' are errored out.

That also means that I'll be adding new 'connect' arguments
'kxchap_key' and 'kxchap_ctrl_key', so nvme-cli will need to
be updated.

The current plan is also to leave the translation from key
serial to key description over to nvme-cli / nvme-keysd.
I can add a compat mode to display the key description
in dhchap_key if needed, though.

> Also, the new attributes are added to the existing dhchap_secret
> entry. That entry has "Date: June 2022" and "KernelVersion: 6.0", so
> the documentation says that the new attributes exist since 6.0. A
> separate entry for the new attributes would give them the correct
> date and kernel version.
> 
Yes, sashiko already complained. Will be fixed with the next
round.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

