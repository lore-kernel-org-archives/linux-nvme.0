Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F8DF606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 17:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IpbjgehP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=RbgjatA0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zl4cMsVn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JAYKazVQa5g5ALHCb3Y+uV3bpTKS1AJtBODvKEq2F/s=; b=IpbjgehPzXhWtT
	g9VfdSjKH9GFMnwar18tp3mI2TGan+y2LCyvVWCrkibTw6MZC6sPK7d+Tvm86duJEA+kM6rF55evs
	lwtwMjH7A4ZAKLBuyHE8IYQdoHBNbC/1r9fLzcHht3JgC/5KxdUXCNd6WJ5wxcxJkWADpnIitqxoj
	PFkpvF8VNqmVOS+Tipu80chgP55Rja3eqVbs4Mr3N5yILhXcVVZHMX7LL/bjpdzo+FS8SdBqVe5H0
	3aii0cBnLH4gh3z8A/c1Af1po7TEGzJj9FKCyX82ZLFdcuVutlkJ8Ygc/W84Uwb9UfRDqUfI7D7gT
	U6yWH9dQWQgYpF/o8Yyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdspv-0000000EdaU-1r5e;
	Wed, 16 Dec 2026 17:30:43 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdspu-0000000EdYt-19M3
	for linux-nvme@bombadil.infradead.org;
	Wed, 16 Dec 2026 17:30:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=JAYKazVQa5g5ALHCb3Y+uV3bpTKS1AJtBODvKEq2F/s=; b=RbgjatA0YuFZglb//z61INRYgA
	FB8wQPNupCorimYA6epjNP2vTPHrYLIDpNlkU+i1CTBA9xEYYPT2gBYu70REGSjFsw/By9BDzQaR0
	YyRr/CQGKAau9MWubv6iPPaWBbc/TK8EyKIpmX/jYVjH/kL0vlJfcUqJ0EN4CrusdWVlfg0yAAI6X
	W7wo38dX2pwppzmEYoLJDVfM0sbaNB/3YEJaJkyEza0/JnZGd2+NtzgCIPFwUz818ojePyODI3s/L
	Om98eHk5cyXeojpZFbFiMk7GM1lEwsEJaV2v8IBGDDlR+ec7jja5DpsUkuI7EjSFQNq0FqP5gzpKj
	T0BSzrLg==;
Received: from mail-yx2-x05.google.com ([2607:f8b0:4864:41::5])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdspr-00000006pRW-2BGh
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 17:30:41 +0000
Received: by mail-yx2-x05.google.com with SMTP id 00721157ae682-8b7d067fa27so388957b3.0
        for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 09:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442237; x=1798047037; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JAYKazVQa5g5ALHCb3Y+uV3bpTKS1AJtBODvKEq2F/s=;
        b=zl4cMsVnOnDr10UNeeYZPNNnhuqihlOX5nCBQ3SPq5wxr2Fs3FYm5oyaLn/P1Ej2YD
         GHs3BHzr9kdzhR9oLYDN/uainesYTEnYv0VzdGnReKaZiq2bD2wV0B8GkgOUZ11i8v3X
         1TGBCuotPbsLf6ieUDdrICyBjJ2hPtrUGj0eyRelbjX15tdDqoZ250eIxwEcjN2nxF5o
         N2HQZh4G8B55HmwR46lQcU2mg3B3XDutIa905xeIwsC6I8Hw+Pvp80PEDAV8Vatbh+4v
         voDSTDOB6Wj5ZvTpAWBcQcmxvI42g8OBf6xrfRQ0VrKi1qgk7/FPkV4NYTUQtUHy6iU1
         OcJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442237; x=1798047037;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JAYKazVQa5g5ALHCb3Y+uV3bpTKS1AJtBODvKEq2F/s=;
        b=e3bZnLnRtakRXB4FpGH+v4RhbGg7eO7u5WU7Xx6WNlmxBPWe9znK5PODvEnrw1jqq9
         3cTw+4sb9Uxf+twivlBlHlwUWeKeDqnTEn1w1qwIBD/4NpXXbrp8ogltn5AoKZPM7r4Z
         87twfCgKPFv1/ru1VYzwaUZRqm9MiNUHrdJWQrpYotblADngsEbO4uioYZbdhcKtTxDF
         rlr3csPiOBzOxR8qJ8WFVb5QUzoBeBZWdsm0KnB+N/PktdFXTWjTBqHghGPlLiBDOYzk
         9GVlgJ/WfBwbNUDnqmwhLnA6thCVdWZLk3iaqu/CtjH0XkEtiouT5gouMrJSYy9GhAPc
         M4GQ==
X-Forwarded-Encrypted: i=1; AL+hErF56iJ2THP38gJ+/B2CgzxVS9YDr5H0iUK1NEKz8X5c4yim5QH+k+dZIhQdeORdJLFas7AGex/bdEAE@lists.infradead.org
X-Gm-Message-State: AB4q+uHboygHcTPbrob3NnaYumd7gxWQqMbcL+3ymWZ5v1ZPnXLZKvQj
	d+cmgziRjidsVvkeHECPEtISYeM7hR3CNE/09ME0AKtTbpqTq8xv1wu6
X-Gm-Gg: AZFdTZfWW9kn6Z1nTfCDP+oaKG0EizmB0oB5aZB5CdAv082QxajsdbzBYtzyJnDB+Ps
	Hjka2GJHz2RbbFLBQeTNpQVJ2LGqoP2a/xqFXJNSp8iEedWAQB3ip25DZu/7oAs8vU2rEaWpaz6
	IpMLY4emMIGRSzG0k0nl42TGedlAuxZ9phu3N7oThhBmCrO8oy2DKtAlA4Z1ctRUhpJV6Kc36tl
	S9dlAD3z+g7FiyatrpXbP4ZlDHC8g6dXpBOfZyJqCFcEigmgo7ACMnDVmo+1ogmpuYBB0j6ufOn
	TAU5eA8m5U0DzavZqLZrcg7EEnzjcGC+o38/JA1x3Fuf4OlQe8KGMAO4dWjN8XbP11CK3fP2IVf
	grmNfJwCi9PBIARH/ikpIsl4JSH+Jjx79AZgawBAj9GPEC+G+AG3ZWPf3BLzw20dORLConvJ8xd
	a+izfH1jEvhqRXvHcssOfRHk65ZaJ4RQ4QT34WDVxmsUz5AcJu3BYTGZRwFZ9A6yQX/2hxPqDH1
	p+hjc5832bWpO9rGcJmeB2ULuFWP0Hy0EfjqcgUCsX2ukgrzcYlr9a9wzsdHHL+m2JYwqLvMebL
	alaCkfM6Xv+JI7H22QaFaRVvq67B4nTR9nI1exrN4OCdJWj3Y0Ks+UFV7Q==
X-Received: by 2002:a05:690c:34c9:b0:8b5:f473:aca4 with SMTP id 00721157ae682-8b7bf2b8ca8mr13946077b3.61.1797442236693;
        Wed, 16 Dec 2026 09:30:36 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a84834e8sm27092097b3.40.2026.12.16.09.30.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 09:30:35 -0800 (PST)
Message-ID: <f37570a4-b336-4150-8688-a4e21ba058aa@gmail.com>
Date: Wed, 16 Dec 2026 12:30:34 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC net-next 0/4] tls, handshake: TLS 1.3 KeyUpdate for
 kernel TLS consumers
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: John Fastabend <john.fastabend@gmail.com>,
 Jakub Kicinski <kuba@kernel.org>, Chuck Lever <cel@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemb@google.com>,
 Donald Hunter <donald.hunter@gmail.com>,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Hannes Reinecke <hare@kernel.org>,
 =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Eric Biggers <ebiggers@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>,
 Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>,
 Alistair Francis <alistair.francis@wdc.com>, netdev@vger.kernel.org,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org,
 linux-kernel@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
 <ayLDQy1TI9W8IYS3@krikkit>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <ayLDQy1TI9W8IYS3@krikkit>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_173039_465209_1013C6C8 
X-CRM114-Status: GOOD (  14.24  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/26 11:58, Sabrina Dubroca wrote:
> I'd really like to see something where ktls only calls the rx_record
> op from tls_check_pending_rekey() (which would either abort, ignore,
> or fully handle the RX rekey), and the tx_record op from
> sendmsg_locked if the threshold has been reached (and that would also
> fully handle the rekey, send a KeyUpdate and install the new key
> together).

Thanks, this is better. I have a prototype that works this way. The
changes in tls_sw.c go from 268 lines to 93. It passes the TLS
selftests and my NVMe/TCP tests. v3 will use this design.

What stays in kTLS:

- the threshold check and the two calls
- dropping a consumed record in recvmsg, splice_read and read_sock
- a helper that sends the KeyUpdate record, waits for the encryption,
  and installs the key

> > net/handshake is built in,
>
> But... why?

It is a bool in Kconfig, and I took that as fixed. It does not matter
any more: kTLS passes two function pointers to the ops, one for the
helper above and one to install the RX key.

> Since you hook into tls_sw_sendmsg via _locked, tls_device_sendmsg
> will also need to get that type of modification.

Yes. For now, the handler is only accepted on sockets with software
crypto in both directions. v3 will say so in the cover letter.

> Uh? There's one tls_tx_maybe_update_key() per iteration of
> tls_sw_sendmsg_locked()'s loop.

You are right. I meant no indirect call per record. v3 will fix the
text.

Martin

