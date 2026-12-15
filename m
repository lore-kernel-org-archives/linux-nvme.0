Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14979606A336
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 16:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I1YXU6Ij;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etLxL7Nw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sTqtGFquzUANgjhCm27sucyQ/FdUVnUw1D6wDlC98AA=; b=I1YXU6IjOqJhm8
	qwBm5p6XKSO6J1PMuVSXSQ8LpkQI8WOuYPnK13JVvqsTuN9MqnrGjinmxoGUh2Ctih+MgNIN2Abdw
	BlyqNXdEZR30u6lKPOrYFI/T0dz5QKK3xVOKKIy9TK2AbI8AWi805xuupUa/+iL8imWDdRIE6wIXP
	/YrLEvPySKEseTcK0BPBJNyDjaH9GkTKDiTGoB7Rv+DgItzBO2lXWUFF9VIT4Oq4hvRtTdbDz8+Q2
	iilI1xUupGVJfO2NdIKPpDHe30zCgzpy+OVUKRTW5CuiN6cAZz4IrXTCXZS+jK542HpIBZchMCUgB
	bF56dTiFQTjfm6ViI/cQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVij-0000000BD3h-0xxg;
	Tue, 15 Dec 2026 16:49:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVih-0000000BD3b-42t9
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 16:49:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 218A1609F3;
	Tue, 15 Dec 2026 16:49:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91A011F01565;
	Tue, 15 Dec 2026 16:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353382;
	bh=sTqtGFquzUANgjhCm27sucyQ/FdUVnUw1D6wDlC98AA=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=etLxL7NwIZThD0GpIfQj0w8TbK9GxYbugXCpZ0zVmIHjaNNEhtwL1YeI0uS+xR1es
	 bUmxkXjxxalAIWchSU1psQ20FkUsU32M9+gLWrXlJdQHd2KKCaNkmfjl+RIWrSSFtA
	 LHpTnJxv3As/4TLnl+/kkBRu8LNVgJUqDib6EQeSMdqQMLyWWbRCmmLPT9JK5yE+iq
	 KlBKwFSkDm/KM396caTvkgsITa4kVbKFzJGo0mCjacDO04ppxKO+WgEiA2ftOrddMr
	 qrSjFLKVIGjxGpsQjnOIB3PCehKQnNA3MhvYK+fRF0B6vrHrcuccu2X0OnEbFVUBnV
	 n++G5Seh6vU7w==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 0114B780043;
	Tue, 15 Dec 2026 11:49:41 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 11:49:42 -0500
X-ME-Sender: <xms:pW8ha_noFk5qA0GunsZXryw0u1t2keoZBZ2PXUCVdqa1qsw0kZGXnw>
    <xme:pW8ha9q7K2TZ1_DHAa1eHfYeVsrAmnTkPg1MzQGjy4b7dqQEucTKFTsbYNcZPgwtJ
    dXioE31jdG248A7Fj2QjEB2VAwBVIgj3upbRXHVNu5eoSjKvXz5LHI>
X-ME-Proxy-Cause: dmFkZTEzVsXS5jJwpht0fzoNatCcmwfO4Uv5BxdphDx1A8Bi0LHTtp8jJeq8LX//0oUJpX
    ef6i7nBzpgYH4//HgB3noZB/GdcjGibzQI7wtW7KfkSMcDT0NRNhaLQveMmj8bmMl+x6MB
    kxqWP+pFHkbu7Om8LbDEY9/8hAfZS0C8ya8h3tyABykOdqgYw+TOZ/7Afl91pCZ683Pbvb
    VL7WRVxKNjWRI+6T8FJSvmM8aUGcBBQ6xc7TM2sUoTrhtiWAFlR79h1NzkR2G0U+kYRuho
    p+hj6evh/IA7MN26KD0TC6FALesTzfa7swL8zcVTH6ckLw2RUfNIm/sBaWeH41hN+TnsDK
    RQ0zEYOB7ZOV3aqSFZTNL1UMvIGzdmpZJ0iP+LAcqgieKwuY/dYbCUJK63S4LUT/8YXkWv
    Z+fdTwTFnS9Y6/T9Jy2uq68jOGG0CS8+SK+lIipRN3Dw6eiMSTGDp4171WsK7dYOARmhmM
    sQDhWOtYMjJbLUCoiyI6mPgSxXi5oQyZUv9q++qH+CIelzN8W0k50YIIuMcHSyi+UdVrja
    fpV7KFNdeSRB3dYUfMy9Bcf4dxsr9W8QCmq58KjIta3klbiWGs5c1YXBRAhtsr+EN6oplH
    N2p294Wr6PurQLuQl0S2QKqu9Xb1SkrRsxhXRqnQVo/mhd8bvU8wYBd4DBnQ
X-ME-Proxy: <xmx:pW8ha03UjSfBvGbdbbmS80mvB5wdb-AF2nKW2AFCWOoA7rIWOHXt8w>
    <xmx:pW8ha7cS_QEtqAK9v9FqEr2VYPDPlKkmJgeWWiVLVOltIMnJZ6TlOg>
    <xmx:pW8haxXzAG39pqsJ88TOV-vK9iqyDwZfju6HliNVp5IcWgXUZzwmcg>
    <xmx:pW8ha79yXRhzNJj0jHJKULoboejSHIROAjlMPLo7fEDYQqRsUldGDw>
    <xmx:pW8hazgVvGtlm8ClyaRnYaOIgjuozhEf21v4nIqJi2bnUE5Ahq-2CzNh>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id B3F02F6008E; Tue, 15 Dec 2026 11:49:41 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: Aw1fE-HlVEPN
Date: Tue, 15 Dec 2026 11:48:34 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Pedro Falcato" <pfalcato@suse.de>
Cc: "Eric Dumazet" <edumazet@kernel.org>,
 "Neal Cardwell" <ncardwell@google.com>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>,
 "David Hildenbrand" <david@kernel.org>, netdev@vger.kernel.org,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "Simon Horman" <horms@kernel.org>,
 "Christoph Hellwig" <hch@lst.de>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
Message-Id: <1797334866.1.33845.0@kernel.org>
In-Reply-To: <ayEZoV8E4-V3V_J5@pedro-suse.tail5790ac.ts.net>
References: <20261211172730.32051-1-mason@kernel.org>
 <ayEZoV8E4-V3V_J5@pedro-suse.tail5790ac.ts.net>
Subject: Re: [PATCH net] tcp: fall back to a copy at the folio refcount limit
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026, at 6:00 AM, Pedro Falcato wrote:
> On Fri, Dec 11, 2026 at 12:42:55PM -0500, Chris Mason wrote:

[ ... ]

>> skb_splice_from_iter() has no socket to allocate from or wait on, so the
>
> This read a bit confusing. Yes, skb_splice_from_iter() can't allocate. I'm
> not sure you need to mention that.

Thanks Pedro.  Happy to reword in a v2.

>> fix used here is to switch to TCP's existing copy path. Zerocopy TLS
>> offload still gets the error, which it needs to limit its own page
>> references.
>
> Why?

tls_append_frag() does its own get_page() without checking the limit,
and keeps that reference until the record is acked.  Today, the -EFAULT
from TCP is what stops it from taking more, and David's series counts on
that (see the merge, 656683f2e292).  If TCP copied instead, TLS offload
would keep going past the limit.

>> nvme-tcp mishandles other send errors the same way, and that needs a
>> separate fix.

[ ... ]

> What is fixed? nvme-tcp still mishandles send errors, so that wasn't fixed.
> Is there a separate bug? I assume not, or this would be Cc: stable?

There are two bugs.  Since 7cdb6670b716, an unprivileged user can make
nvme-tcp's sends fail on a healthy connection, and the same goes for
iscsi_tcp, drbd and ceph.  So yeah, I should have cc'd stable.

The error handling in nvme-tcp is an older bug, with its own fix:

https://lore.kernel.org/all/20261214113736.31744-1-mason@kernel.org/

>> +				if (err == -EFAULT &&
>> +				    !(flags & MSG_SENDPAGE_DECRYPTED)) {
>
> This is IMO too flimsy, perhaps MSG_ZEROCOPY_OR_FAIL (or some
> less-horribly-named variant) would be good. At least internally.

It looks like TLS offload is the only caller that needs the error, and
it's also the only one that sets MSG_SENDPAGE_DECRYPTED.  A new flag
would be easier to read, but it would get set in exactly the same
places.  I'll defer to the netdev maintainers.

> We're also not falling back on any other zerocopy errors. What makes this
> special?

Callers can avoid the -EIO from skb_splice_from_iter() by checking
sendpage_ok() first.  They can't avoid this one, because someone else can
push the page to the limit at any time.

> Perhaps what we want is MSG_ZEROCOPY_MAYFAIL, which users can then use.
> (or the inverse semantic, but I don't think it's useful to switch semantics
> for userspace consumers of zerocopy)

MSG_SPLICE_PAGES is already just a hint, so its callers shouldn't need to
opt in?  The existing comment says "Splice in data if we can; copy if we can't."

-chris

