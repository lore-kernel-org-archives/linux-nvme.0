Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B0B5606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 14:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Zz2xOGQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7NZB6fS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IPW7DPSmO+74set325yKIg4T1n5Ktql98Q/8133cd4w=; b=1Zz2xOGQrhD5/U
	w4DaIhSMyGkE0DlGzzy/C0u657VVPTjwbukTth5j5MF9tfEExzAkZCnzEaPAxk/OHYHu3XWkWgIyk
	JH3+OVBxydudczSJrvO5IbdknUHEXqeF3j4h/gS7woU12zaxxVPAWbc2um4ctr3P77TiqMvthvAIZ
	StpW62zk93Hu4L/TpIbqCKaq2Txhg3BchohomuoIAWs1Ffb8WNi68aOJNDmGNJ7alOA/VTafCsZYM
	jk0K+x8nwJq2NS0kWL4HUN/MqV9iTEOeyBeXZZqg6UtNxWSDzJT3dBYR2KzSSTYIZ4WTzoMrqw0BU
	Ie3GQtAaGVyNvMSR9+vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYXx-00000002hyi-1CVK;
	Fri, 18 Dec 2026 14:02:57 +0000
Received: from mail-yw1-x1143.google.com ([2607:f8b0:4864:20::1143])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYXu-00000002hxp-1PO1
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 14:02:56 +0000
Received: by mail-yw1-x1143.google.com with SMTP id 00721157ae682-8b51871c5c4so5419347b3.1
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 06:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602573; x=1798207373; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPW7DPSmO+74set325yKIg4T1n5Ktql98Q/8133cd4w=;
        b=g7NZB6fSZAyCKK2bauY+mSKNSlpNgn5hwTpgsgIDIaFoM/11rB14eC1970do+PfbNC
         CML2xJ3HR8XojTtLNlKLQLWD2QjNBgazxvuqae4RtDlwgjp+KDH1BQl/AMsqt/sAvzGr
         CxioFqz18+Uojl0Rm2HCQ9b36F2Aqhx28plWbpMzH7S5hMqKHH5LzAIXzGMdQnerhHRi
         XoF+1nkqNrve4kV5pQpD12GQwrmT5wehKipf4EHGm4lPSaSxe5aLYoimLJui7VIGrd4b
         PZamnUJwNklwVkraZIIwTJ+Ml7uNwHuYnxLfM0FPIjutBLV9VkX+yH1/AytpB6v9dTYJ
         tzAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602573; x=1798207373;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IPW7DPSmO+74set325yKIg4T1n5Ktql98Q/8133cd4w=;
        b=OiO2xPZgMeDvP7vixfME+GdN0y8chy92ROaYeUpoz/jnd1RKwR5//BltcGnqx0VWxD
         0zXG7Z9QJgSz1S/17sNFbWnND2P2H/g6x3MvpOs+XQh5VLHcOICUgnYt2vgzj1oeXLX8
         QBFEHnoblt4TizT6XxkkwSYLsq1nIj7i0N3KGgxb1HYJEDXqYtZQtzh3A7rLME8ZbR1t
         AHHmQ2W/ylRNJuh5/hl2SEr0+9S9M+KvPQrUc3XYp2m8k1TbjsYEVF7lT4tg1v4yB9At
         g+psIBaYeFOYXWM9XjoexGd7j03hLFDBCqfMk+0VJ27NAyuwqu0CspMxoUzqjKanqvvf
         SiOg==
X-Forwarded-Encrypted: i=1; AL+hErFq93n45zwCRjXG42MsJ7OnK3cZGo0Jin5uGDKFmpm2hQZpBNLn+wtoPRQjXwmlKg4i2p0+3DH99Lsb@lists.infradead.org
X-Gm-Message-State: AB4q+uFtyqQ83XPh9ukbemDidZ9hUJGN3inHngT3iOuoT79vIZsTp/4u
	su1QPayJeY/fMLwwxNf5a1JvHvBfhydTo9PtZq33kVYTEwE1LoVONUfY
X-Gm-Gg: AZFdTZcl8ONcxiH3fofF2hkZREIEyn3crAbfBH/ZtL81dq0UMcDwrByTiNndJ4R1VBu
	Eap7L12jazddTXua7yAQz50JwY3f/QA6di7wn3nLfaRYiMDb3XpSGJtrfm0RNvJVF5YPvUSmqkY
	CYDXje5yha4gxoz3txcTDofZbjQetLKK1l36CyuR0fMZlH5KT9S/sGx3+j8L8D9GWrqOr2+mM+d
	Z3S1OfUOsMtmVufHeIcRlCGb8vZ61rGmACG2nXt9LH6VUcWNYWXlfXdqmBErr6j8dVThTs8UZ3p
	YKNSHhJYpytUYMRDuKfKBl5PkoPGKajY5VYGwmvoMBauwh3gFBV+iBIuEoUmxSR2yF8F6LcjsUg
	eG2adaE8/0mAWK7VdfKRKlGbfg5qd/rBb6pPJf9EzH8d2f8Qw0svUrS0z5WdRR6EuluR+wOlYwi
	SOGxkP0Y5kIuwLdvxgSF1GofDsdxIoG6DVTHJFrm1WeBmOYPkKf3CN4SyPhrb5jlOvkmUKaknbD
	3sy9VWqIUZUwDV5xQWQTENV0hceV78VkftFoXiVQNpyCwieVWxI4vUo3JqmJd+poQl1Xlcfi+vL
	dU0M7LJUQbSs9c3MGeT2Y1wAy5gqOBhM4omJd+RbBllQavOe2aT2YnfVK918gZrrLOePh+knAwb
	IyQ==
X-Received: by 2002:a05:690c:450e:b0:8b3:4dd:5fb5 with SMTP id 00721157ae682-8b7ce8a7ee4mr29753857b3.27.1797602573045;
        Fri, 18 Dec 2026 06:02:53 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8355f7fsm54077957b3.3.2026.12.18.06.02.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:02:52 -0800 (PST)
Message-ID: <cfdf6de1-55f5-4980-892c-c37529826628@gmail.com>
Date: Fri, 18 Dec 2026 09:02:51 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC net-next v3 2/4] tls: let an in-kernel handler perform
 KeyUpdate
To: sashiko-reviews@lists.linux.dev, Sabrina Dubroca <sd@queasysnail.net>,
 John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
 Donald Hunter <donald.hunter@gmail.com>,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Hannes Reinecke <hare@kernel.org>,
 =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 Eric Biggers <ebiggers@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>,
 Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>,
 Alistair Francis <alistair.francis@wdc.com>,
 David Laight <david.laight.linux@gmail.com>, linux-nvme@lists.infradead.org,
 linux-crypto@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
References: <20261217-keyupdate-handshake-rfc-v3-0-e45efc101fde@gmail.com>
 <20261217-keyupdate-handshake-rfc-v3-2-e45efc101fde@gmail.com>
 <sashiko-outbox-277784@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <sashiko-outbox-277784@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_060255_183472_49B649DC 
X-CRM114-Status: GOOD (  12.65  )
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/26 08:29, sashiko-bot@kernel.org wrote:
> Should the kernel-doc for send_key_update() and struct
> tls_handshake_ops note that send_key_update() can sleep and
> temporarily drop the socket lock?

Yes. hs_ku_tx_record() already handles it: it clears ku->reply before
the send, so a request that rx_record() takes in the meantime is kept.
v4 will say in the kernel-doc that send_key_update() can sleep and
release the socket lock.

> Does placing handshake at the cache-cold tail of struct tls_context
> pull cold cache lines on every SW kTLS transmit?

I measured no slowdown against net-next (9 rounds, all differences
about 1% or less). I will check if the ops pointer fits in the
read-mostly cache line for v4.

> Can a concurrent getsockopt(SO_ERROR) clear sk->sk_err between the
> two loads in the ternary, causing ret to become 0?

Yes. v4 will read sk->sk_err once with READ_ONCE().

> Can sk_stream_error() in tls_sw_sendmsg_locked() clear sk->sk_err
> and hide KeyUpdate send failures?

sk_stream_error() clears sk_err on -EPIPE for every kTLS sendmsg()
today, so this is not specific to the KeyUpdate. In the case
described, tls_tx_records() has already called tls_err_abort(), so the
connection is broken whatever key is installed. I will not change
this.

> When rx_record() returns a negative error, does leaving
> ctx->strp.msg_ready set cause the next read to re-decrypt the
> already-processed record?

The connection is already aborted at that point, and the next read
fails too. But the error code changes to EBADMSG and the decrypt error
counter goes up. v4 will finish the record on this error path.

> Can a remote peer bypass the 128-record ctx->empty_run burst limit
> by interleaving KeyUpdate records with empty data records?

Yes. v2 counted consumed handshake records toward empty_run, and v3
lost this. v4 will count them again.

