Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDD4606A31D
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 07:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FtUtD+3I;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=G0IxWqYz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JmMKrS3s;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=G0IxWqYz;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JmMKrS3s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oiMUmCrwIROvuIORBVmCfoUBKPRGolL5aJ4eiORmQEU=; b=FtUtD+3IWm26Xi
	9dokTSysBJnGzSMVD39NOpMwo1FYPBKjfP8bUq15BzJOnkCvXVj306Q9fy6KvdVjuEM9Pl9EnN1Sx
	ENs4QKhASaAuNdkWFLqkVFYS4JW52lPFB/N+CsUy+Y+3ETskOY7rSYpvRt35rm7nvPccluvsdGJuh
	81cIMUlIVHKeWVA4XYZGiW1yveUXhBC50AykRq4WwhpSlrxiDAXgB3NqvL+ty3PQbwTRk2ejkzNbC
	I28DekKMAFIApkGwB7Jc6FEDzFMRgbSbw7yS8iE7BZ0qMh5oi98M23CpGJRczIDRp774EQ3MEIxnh
	m27chMjL0EYNknn2FbUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNMr-00000009pum-2Ui0;
	Tue, 15 Dec 2026 07:54:37 +0000
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNMo-00000009puM-2y68
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 07:54:36 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 80B801F385;
	Tue, 15 Dec 2026 07:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797321272; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oiMUmCrwIROvuIORBVmCfoUBKPRGolL5aJ4eiORmQEU=;
	b=G0IxWqYzPKEKS32ZfpfujuydtwlCv053nH5texQrYIzja1JiidpyezpXy2GZHfKHZ+H7cv
	H4FUffoe+82tRrI70iArKQCC3W7FJlJYBb+tC5aJetGzq7JAgqTyBzJCb65/1mNy+/OtOl
	+CO4mheMHNkWK4UVxVQ231ERhilf6TU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797321272;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oiMUmCrwIROvuIORBVmCfoUBKPRGolL5aJ4eiORmQEU=;
	b=JmMKrS3seyZJUJj+ZSLZxCviOfcVY5rP2fTaBessUbo6Ap9QWZ6NeY2GNC2gCni0Ex9+F7
	VqUNKXNbTk8IoYAQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797321272; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oiMUmCrwIROvuIORBVmCfoUBKPRGolL5aJ4eiORmQEU=;
	b=G0IxWqYzPKEKS32ZfpfujuydtwlCv053nH5texQrYIzja1JiidpyezpXy2GZHfKHZ+H7cv
	H4FUffoe+82tRrI70iArKQCC3W7FJlJYBb+tC5aJetGzq7JAgqTyBzJCb65/1mNy+/OtOl
	+CO4mheMHNkWK4UVxVQ231ERhilf6TU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797321272;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oiMUmCrwIROvuIORBVmCfoUBKPRGolL5aJ4eiORmQEU=;
	b=JmMKrS3seyZJUJj+ZSLZxCviOfcVY5rP2fTaBessUbo6Ap9QWZ6NeY2GNC2gCni0Ex9+F7
	VqUNKXNbTk8IoYAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1B80413408;
	Tue, 15 Dec 2026 07:54:32 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id EA61ATjyIGshRAAAD6G6ig
	(envelope-from <hare@suse.de>); Tue, 15 Dec 2026 07:54:32 +0000
Message-ID: <c3f1d371-65fa-47c2-9347-d0a03eb40523@suse.de>
Date: Tue, 15 Dec 2026 08:54:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] nvme-tcp: copy data if splicing it fails
To: Chris Mason <mason@kernel.org>, Christoph Hellwig <hch@lst.de>
Cc: Keith Busch <kbusch@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
 Jens Axboe <axboe@kernel.dk>, linux-nvme@lists.infradead.org,
 "David Hildenbrand (Arm)" <david@kernel.org>, Josef Bacik <josef@bacik.io>,
 Hannes Reinecke <hare@kernel.org>, linux-kernel@vger.kernel.org
References: <20261214113736.31744-1-mason@kernel.org>
 <20261214113736.31744-2-mason@kernel.org> <20261214150717.GA3494@lst.de>
 <7968d151-1981-4b2a-8fce-66b0f2260252@app.fastmail.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <7968d151-1981-4b2a-8fce-66b0f2260252@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Score: -13.29
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.998];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCPT_COUNT_SEVEN(0.00)[10];
	MID_RHS_MATCH_FROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email]
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_235434_964718_8D1784C0 
X-CRM114-Status: GOOD (  11.99  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 4:37 PM, Chris Mason wrote:
> On Mon, Dec 14, 2026, at 10:07 AM, Christoph Hellwig wrote:
>> So we're not getting the proper networking fix for this?
> 
> Maybe I misunderstood, I thought you wanted this form first
 > and the networking one as a fixup.  I'm happy to send only the
 > networking bits.>
Yes, please. This 'sendpage_ok()' magic should go away, and should
be handled in the network layer.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

