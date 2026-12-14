Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6AC606A697
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 11:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OMpBkaxE;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=oY2Mi+uM;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dqK1Rm1G;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=oY2Mi+uM;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dqK1Rm1G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OP6htixiz9h8o/mVysCJ2l08XbS7Sx2ZvQGs2EMZKG0=; b=OMpBkaxEeicuGo
	mIPkpNqmZzkt/2GSiUoel3Wuk7ma4jAiQ9SqWe8PcGVzkcbzGwVCKgKsxEoqdx1Qq86bYxoyPGMoJ
	nl/QsvM/B9LTOHoRlb6CNv4XSUsNipKId7tFlR7AwG8o1b5YJVC2jzSwGangPWoPAn/K5g/59Hrk6
	WTQY76Xg2XCY4tFnEfz6GxBJTsOzJz2G1RzUFGFmeWPj6KEot7ZtfEpRUz2pZX4I2d2p2FKsu2kuA
	VKt/EOLn0EHubQHYwGOjaaw0SYeiV4965lXA4KYvd5yp5G7qKLyUwfOmBOW9Y7woA7FLN6Do9XwLb
	/UxjDE6dJd2t5YBV7JdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd41d-00000007J2y-0Sqi;
	Mon, 14 Dec 2026 11:15:25 +0000
Received: from smtp-out1.suse.de ([195.135.223.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd41Z-00000007J2H-2Dzu
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 11:15:23 +0000
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 473AF220B7;
	Mon, 14 Dec 2026 11:15:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797246913; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OP6htixiz9h8o/mVysCJ2l08XbS7Sx2ZvQGs2EMZKG0=;
	b=oY2Mi+uMXcZRdy4KiCiyg9NsScMs+GI3RZErhalzlxzXSzQGSADmXA8aPRGw0/6wFgyMkb
	gOjH4kB56g7eskUCrVkSSkcl5MfO7Vng+y8CLdZXfIhJJ2USUQX5GNKLLI0u4fdeVfiNTb
	KdztAr25WsBrnY/VQgF6aOEy8bjdQtI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797246913;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OP6htixiz9h8o/mVysCJ2l08XbS7Sx2ZvQGs2EMZKG0=;
	b=dqK1Rm1GpCuxI3jnYbx6HNiV88556rb6oATLxDkJymQYIaelAEyAbV2xKQoKXkVpApZKLe
	EknmUnedxzZNEHAQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=oY2Mi+uM;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=dqK1Rm1G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797246913; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OP6htixiz9h8o/mVysCJ2l08XbS7Sx2ZvQGs2EMZKG0=;
	b=oY2Mi+uMXcZRdy4KiCiyg9NsScMs+GI3RZErhalzlxzXSzQGSADmXA8aPRGw0/6wFgyMkb
	gOjH4kB56g7eskUCrVkSSkcl5MfO7Vng+y8CLdZXfIhJJ2USUQX5GNKLLI0u4fdeVfiNTb
	KdztAr25WsBrnY/VQgF6aOEy8bjdQtI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797246913;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OP6htixiz9h8o/mVysCJ2l08XbS7Sx2ZvQGs2EMZKG0=;
	b=dqK1Rm1GpCuxI3jnYbx6HNiV88556rb6oATLxDkJymQYIaelAEyAbV2xKQoKXkVpApZKLe
	EknmUnedxzZNEHAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 90A9713353;
	Mon, 14 Dec 2026 11:15:11 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id RxCcGr/PH2uWaQAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 14 Dec 2026 11:15:11 +0000
Message-ID: <8a75a732-d890-42b6-bf47-f6069fa02d3b@suse.de>
Date: Mon, 14 Dec 2026 12:15:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] nvme-tcp: don't splice the header of a PDU with data
To: Chris Mason <mason@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
 Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org, David Hildenbrand <david@kernel.org>,
 Josef Bacik <josef@bacik.io>, Hannes Reinecke <hare@kernel.org>,
 linux-kernel@vger.kernel.org
References: <20261210192717.31744-1-mason@kernel.org>
 <20261210192717.31744-3-mason@kernel.org>
 <4025a21a-c22c-4146-9dc8-e8f9e3e4dcf0@suse.de>
 <1796989184.1.8630.0@kernel.org> <1797007693.1.15706.0@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <1797007693.1.15706.0@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	MID_RHS_MATCH_FROM(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[10];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.50
X-Spam-Level: 
X-Rspamd-Queue-Id: 473AF220B7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_031522_750154_B2277A80 
X-CRM114-Status: GOOD (  19.44  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 6:44 PM, Chris Mason wrote:
> On Fri, Dec 11, 2026, at 10:06 AM, Chris Mason wrote:
>> Only the header gets copied.  The data goes out from
>> nvme_tcp_try_send_data() with its own msghdr, and that's still spliced.
>>
>> I don't love this part, I can send claude back to Christoph's idea and
>> see if it can come up with a better patch.
> 
> The bots tried two versions that only kick in after a failure, and it
> looks like the copy is still better.
> 
> Leaving the request for error recovery does get the socket uncorked
> first.  But the header still got overwritten when packets were delayed,
> and if the controller is connecting or being deleted, the request sits
> there until it times out.
> 
> Swapping in a spare pdu does keep the header intact, but it's more code
> and a page per queue.  It also only helps when the send itself fails.
> If a reset cancels an inline write, its header can get overwritten the
> same way, and the copy covers that too.
> 
> The copy is at most 76 bytes per pdu, and we already do it for every
> H2CData header except the last one.
> 
Okay then.

Reviewed-by: Hannes Reinecke <hare@kernel.org>

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich

