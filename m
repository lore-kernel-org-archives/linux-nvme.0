Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4E6606A327
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 10:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lY7K/ehh;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kvtde0O3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5B3ay4EK;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kvtde0O3;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5B3ay4EK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hvOEbR62s3sJDVZ/IXuaNJh86qXxPBd+5DWm9p0cCwk=; b=lY7K/ehhQuGxNQ
	hN7LiLW9Mmm1WvJy4z0V5HYN5MwgRZqjhZV+jaT36033exGwaIoH92sFABu5s0EyRsBTLwnNlvdBT
	sSHQvP5e14G1oZVGp8lO+DXCr1Slr8FhYA/h5SPDFKyMKVDqeXI73tlKVkBVTujewY3+lJWLEsBTm
	FF6T4pwkagdvIolbaQAJkgSCaBAwhJh5mkmISWeqoBSeSjYozXLPxPoCQDx06q2iupx23d2VrEjul
	gmjM23TyuBwv8ewuCFX+uz4A5kpjOnYjOKgY7xBS36GDh3ugnAfRfqvqtA6g1xVKNntNRT6CC/p8F
	hycQ+p4EDOHLaABjZJBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhn9-0000000BD31-1de0;
	Wed, 02 Dec 2026 10:42:27 +0000
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhn6-0000000BD1t-2fGK
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 10:42:26 +0000
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 320881F863;
	Wed,  2 Dec 2026 10:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796208141; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hvOEbR62s3sJDVZ/IXuaNJh86qXxPBd+5DWm9p0cCwk=;
	b=kvtde0O3aJi0aadA5OBJJcaINYHRu6tE8YC9wNOBcGXFbVnmNNnA87HpK3AeoMN+1Z30W5
	W4lW3Y+mrbFe5tcm7lTGtai4CjpOFwNpOyi2lnvODCG4k8wkLIVMTBtnfs/A9CxpyK3S82
	Ab7KFCoMnHUZZ6ddFx1aeONTxNelgAI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796208141;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hvOEbR62s3sJDVZ/IXuaNJh86qXxPBd+5DWm9p0cCwk=;
	b=5B3ay4EKHOIdzvuSRyb+zhwzpVr8LlQqB5CndC7ynmocTXKU6Z1kXHSl2AzwEf6Fd72MOs
	E0ONB0L7SE0MSuCw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=kvtde0O3;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=5B3ay4EK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796208141; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hvOEbR62s3sJDVZ/IXuaNJh86qXxPBd+5DWm9p0cCwk=;
	b=kvtde0O3aJi0aadA5OBJJcaINYHRu6tE8YC9wNOBcGXFbVnmNNnA87HpK3AeoMN+1Z30W5
	W4lW3Y+mrbFe5tcm7lTGtai4CjpOFwNpOyi2lnvODCG4k8wkLIVMTBtnfs/A9CxpyK3S82
	Ab7KFCoMnHUZZ6ddFx1aeONTxNelgAI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796208141;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hvOEbR62s3sJDVZ/IXuaNJh86qXxPBd+5DWm9p0cCwk=;
	b=5B3ay4EKHOIdzvuSRyb+zhwzpVr8LlQqB5CndC7ynmocTXKU6Z1kXHSl2AzwEf6Fd72MOs
	E0ONB0L7SE0MSuCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id EE72D13505;
	Wed,  2 Dec 2026 10:42:20 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id sSmbLwz2D2trdwAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 02 Dec 2026 10:42:20 +0000
Message-ID: <1b16c1fc-1030-4a8c-a499-d0ef65880168@suse.de>
Date: Wed, 2 Dec 2026 11:42:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nvmet: fix one-byte overflow in configfs string show
 callbacks
To: Lin Tzu Yang <rongh7426@gmail.com>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261130114711.842577-1-rongh7426@gmail.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <20261130114711.842577-1-rongh7426@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 320881F863
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[gmail.com,lst.de,grimberg.me,nvidia.com];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_TRACE(0.00)[suse.de:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[7];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim,suse.de:email]
X-Spam-Score: -13.50
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_024224_827788_23B25F05 
X-CRM114-Status: GOOD (  19.85  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 12:47 PM, Lin Tzu Yang wrote:
> The show callbacks for the namespace attribute device_path and the
> host attributes dhchap_key and dhchap_ctrl_key print the stored string
> with sprintf(page, "%s\n", ...). configfs accepts up to 4095 bytes in a
> store, and the store side keeps them all, so with a 4095-byte value the
> show writes the string, the newline and the terminating NUL, one byte
> past the PAGE_SIZE buffer.
> 
> KASAN in a QEMU arm64 guest, after writing 4095 bytes to
> namespaces/1/device_path and reading it back:
> 
>    BUG: KASAN: slab-out-of-bounds in vsnprintf+0xdd8/0xdfc
>    Write of size 1 at addr ffff0000127cf000 by task cat/4329
>     vsnprintf+0xdd8/0xdfc
>     sprintf+0xb0/0xec
>     nvmet_ns_device_path_show+0x44/0x68
>     configfs_read_iter+0x284/0x46c
>    The buggy address is located 0 bytes to the right of
>     allocated 4096-byte region
> 
> dhchap_key and dhchap_ctrl_key with "DHHC-1:00:" followed by 4085
> bytes give the same report.
> 
> Use scnprintf() with PAGE_SIZE, as the passthru device_path show
> already does. A value that does not fit loses its trailing newline
> instead of overflowing the buffer.
> 
> Fixes: a07b4970f464 ("nvmet: add a generic NVMe target")
> Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
> ---
> Tested on configfs-next 2e0fad9d2eae in a QEMU/KVM arm64 guest with
> KASAN and kasan_multi_shot. Writing 4095 bytes to each of the three
> attributes and reading it back gave one KASAN report per attribute
> before the patch, and none after; reads return 4095 bytes. Normal
> values such as /dev/nullb0 and DHHC-1:00:abcd: still read back with
> their newline, and enabling the namespace still works. Build-tested
> with W=1 on nvme-7.4.
> 
> Found by writing boundary values to every nvmet configfs attribute.
> 
> This patch was written with the help of an AI coding assistant
> (Claude). I ran the tests above and reviewed the change.
> 
>   drivers/nvme/target/configfs.c | 7 ++++---
>   1 file changed, 4 insertions(+), 3 deletions(-)
> 
Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

