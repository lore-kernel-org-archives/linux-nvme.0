Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B9F606A325
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 11:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V3Xot1wf;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=LYFMKpB2;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ACz4QmFM;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vtfobSmV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lnd8/E4R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GbgLnp0bxVOFzc+ktKAi2qX2JrMvEEVMdaFOyIwhVrk=; b=V3Xot1wf8T6LSj
	T1AGaGf10KKnza+mCxo3TfawltwQ0fEJgn8dmeQafZJQV+fCyUU1ASTU1sW0MAo1VF5TKe86Xs4fY
	V88zlVXGxKM0juxmjyWCQhBHFQBIxZvW5rAeqy+asifdLpUqM/JfIyizDMyOXCAl99xy6RsHGAXO0
	d2oBd+BTsBm2x0wTjs4aLPT9u1NRj9hQnRemHXQBd6DuoIJE4iib0HRIx/9ArxdC0pEGhozKdMCNP
	73gnI1nPGkFNpQ+10F4uLX2KO33AnutP9ISY7JRv74j1ywa5QltqEk1QpSrSP8KAPN5MolszPtFYh
	I7dO/xrsTVwXLAADfjew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc7O-0000000Ehhq-3rkI;
	Thu, 10 Dec 2026 11:15:22 +0000
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc7B-0000000Ehgy-1jGd
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 11:15:10 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 621CC1F7B1;
	Thu, 10 Dec 2026 11:15:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796901307; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GbgLnp0bxVOFzc+ktKAi2qX2JrMvEEVMdaFOyIwhVrk=;
	b=LYFMKpB2/WkbeGsl4IeKqb+V5RGOgAeyXWRrgrtdTWfN1Yd0EYck13FNzVkrQmUp/BJlTY
	quW1mdkYfwqONGnTUOw6FMfFh6boEIgfsPrpGlABiULGcgwXra5yx+RFzWCNvgT8XYwnh2
	FGcbhOAKVDyAQnoAOprVkmr6PD+6/Wc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796901307;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GbgLnp0bxVOFzc+ktKAi2qX2JrMvEEVMdaFOyIwhVrk=;
	b=ACz4QmFM1ncD422O2amupRETHAbk5PTBHoOkkJLTIfcPadeRy96nSX4nlZSPGrfGPshEBh
	MLIb7nRy1XHBG6Bw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796901306; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GbgLnp0bxVOFzc+ktKAi2qX2JrMvEEVMdaFOyIwhVrk=;
	b=vtfobSmV/cJQ/pqlrBHyzBPNuYSXGq+pHm2iXXkegp5SEvR7Bimam8yZsQm7y1uo90yACQ
	L88Gi0zsCbFpQiGoeQw/Fdyhp/T/Q0YRHKecnXVkzjZ1X0mSS1PH/mMF6nWCRF68eTIU5m
	x5wa/m3mDyzgpGV97vYsN+msSl95SjA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796901306;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GbgLnp0bxVOFzc+ktKAi2qX2JrMvEEVMdaFOyIwhVrk=;
	b=lnd8/E4RcuZdGwRVh/sgA3OQotXtkHDz5sHedR/ukzzDb/I0AzjdSzlDrKolatQSaezjNE
	gKwtzNCfF8Iy0fBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DB46A13A56;
	Thu, 10 Dec 2026 11:15:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id jcTLLLmJGmvjLQAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 10 Dec 2026 11:15:05 +0000
Message-ID: <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
Date: Thu, 10 Dec 2026 12:15:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 00/15] nvme-auth: switch to use the kernel keyring
To: Eric Biggers <ebiggers@kernel.org>, Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org, Martin Belanger <martin.nvme.dev@gmail.com>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261209034938.GE2380@sol>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261209034938.GE2380@sol>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
	RCVD_TLS_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,kernel.dk,lst.de,grimberg.me,nvidia.com,redhat.com,lwn.net,linuxfoundation.org,infradead.org,lists.infradead.org,vger.kernel.org,gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.79
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_031509_613646_4E604396 
X-CRM114-Status: GOOD (  27.18  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 4:49 AM, Eric Biggers wrote:
> On Tue, Dec 08, 2026 at 01:21:02PM +0100, Hannes Reinecke wrote:
>> Hey all,
>>
>> the current NVMe authentication code is using a hand-crafted key
>> structure; idea was to have the initial implementation with a minimal
>> set of dependencies.
>> (And me not having a good grasp on how to use the kernel keyring :-)
>> That had the drawback that keys always had to be specified on the
>> nvme-cli commandline, which is far from ideal from a security standpoint.
>>
>> So this patchset switches the authentication code over to use
>> 'struct key' to hold DH-HMAC-CHAP secrets. User-facing interfaces
>> (namely argument to 'nvme connect') remain the same, but the key data
>> is converted into keys which are stored as a new key type 'dhchap' with
>> a random UUID as description in the .nvme keyring.
>>
>> With this I have updated the dhchap arguments to 'nvme connect' and
>> the configfs interface to either be the keydata (ie the original
>> interface), a key description, _or_ a key serial referring to a
>> pre-populated dhchap key in the kernel keyring. This allows for external
>> provisioning of keys and avoids the security risk from having to specify
>> the key data on the kernel commandline.
>>
>> The entire patchset can be found at
>> git://git.kernel.org/pub/scm/linux/kernel/git/hare/nvme.git
>> branch dhchap-keyring.v8
>>
>> As usual, comments and reviews are welcome.
>>
>> Signed-off-by: Hannes Reinecke <hare@kernel.org>
> 
> This seems to have left most of the things we discussed on v6
> unaddressed.  The cover letter also omits the real motivation(s).
> 
Ah, right, yeah, forgot to update the description. Will be doing that.

But coming back to the design:
I am trying to address two things here:
1) Avoiding having to specify the keys on the nvme-cli commandline
and/or sysfs representation.
2) Allow for external provisioning of the keys.

DH-HMAC-CHAP keys do not have a nice 'identity', so there really
is no 'name' which would reference to the matching key details.
So without the keystore the only alternative is to read it either
from a file (which just moves the problem), or from stdin (which
won't work for sysfs).
But using the keystore gives us exactly this: an abstract identifier
(by virtue of the key serial) allowing us to reference the correct key.

And for external provisioning the problem is that DH-HMAC-CHAP keys are 
tied to a host/subsystem combination. But the host userspace/sysfs 
representation is actually the nvme controller, which is referenced by
the host, the subsystem _and_ the port used for the connection.
So if we were delegating it to nvme-discd we would need to iterate all 
controllers, exchange the authentication on all controller, and hope 
that everything goes well here as _undoing_ that operation will be hell.
So using the keystore is _way_ easier.

And having phrased it like that, I _do_ need to update the description.

I don't think that your argument about mismatching semantics
between the key subsystem and the storage holds here; for DH-HMAC-CHAP
authentication we only require the key to be present during the actual
authentication protocol. Once that is done the key itself is no longer
used, and in particular a removed or changed key does _not_ affect the
running connection. So lifetime issues are not really a concern.

Your argument about 'request_key()' is true, though; I will drop the
respective patch.

And, of course, I'd be happy to address any other issues you might have.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

