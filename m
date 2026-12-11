Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD75606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 20:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ni7DJvmc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N57sMY4X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1Cdia86UUOkBLSETKQC4DIqP9707iTAzcNmh4OAa58U=; b=Ni7DJvmcCJ4OQ7
	Xvkrs0F4OrUFUPDfZH2Y1k3kLHzs7XG1j3nfS5eDViFS2zjocgwvn8hlEhpmPnlajfV+Ta8jFZUvY
	w7F7MrnhV+fKjWI8GxhETu4dxvXrQhze9GgCO9obINXMObYh2VJuKVRTgz7jMO+X/YhB7GmlLxOjj
	R7tCVwbryuWcU1dtxYI3+S0FI/DWoPu19QY0tytw3/LtFh2WRvjvzC+JBrj+FjL6ZKhm5IgTCVUGr
	+d1uDX+lc0wIxdOWq0JE11OWyRYBMKP7OyyylWO6y+NZ4V3VjTuRBbqCvx2LDQdUQDk618USIUpY8
	vwR57uHoibZl8fP/TI1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7R9-00000001wTR-0qxu;
	Fri, 11 Dec 2026 20:41:51 +0000
Received: from mail-yx2-x06.google.com ([2607:f8b0:4864:41::6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7R6-00000001wT6-11c1
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 20:41:49 +0000
Received: by mail-yx2-x06.google.com with SMTP id 956f58d0204a3-67dadb25d08so417842d50.0
        for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 12:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797021707; x=1797626507; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Cdia86UUOkBLSETKQC4DIqP9707iTAzcNmh4OAa58U=;
        b=N57sMY4XB9HL5cfG5zSmRexPBRfOrB+c7R6ugOroVL8VNM3mylXwE+O0MEOQxCWWZv
         5Jzd4K2Bc61qy7izkZWOv2GUd8PiJ0ibH4A6yxTO3zK/WQtXR/C9ZcJhDQzDwOZtfEho
         n1cgRuIEOhn7iw0EhgDBXsSWyEFw0i9Yg7OPtpvILh+WrpNTFg+1CEkYttpPGGqX0xgx
         ZtwGFssEeWFOcq/y0PVvOf8CBh0rrxJadOEZn/wFqkgC6tY61C+v+slK29S47/B8APcS
         3xR2xpCutgDZQLtYVQBd5GEP0e7hzGnxEWrHINlEnq/0OOZvKUoPgZXjDgX8jA+Nar1a
         e5Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021707; x=1797626507;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Cdia86UUOkBLSETKQC4DIqP9707iTAzcNmh4OAa58U=;
        b=JKrYXjcQ3CQka2zrMRhEj04Zq7EJiBvAp5Xcq7Wj24uSLVI28yi9EydfnkpsqPlYXc
         PT3JHcQRxmztXKUywZso+qL6rpxYiil/Sq14Deo/5teK3/FnRTQUf8H5GUc219SSGh9r
         sMYImsWXD93OlEEs+nyH44c95lpvZzlkdT2LqPdCr63niJUJ3WgpIvL5tt+ErHraVzxk
         wJDqFFLhpUBvnfP/J5jkUUhD5QzDV94eFXVj8AwnfR1K+gUk0Wlok9CeWLwjTuXSaTvb
         0eSmPOZREHAnT9w3a0M+XddvbfnXXEZFF0xaL8CJU1IreGEu99yIdSlsUeDjsArN8Xnj
         4PYA==
X-Forwarded-Encrypted: i=1; AL+hErH1E5lJpZ1pU+8qEcVa0ZQ8KiZ5r6uSpBGd9PnxIpo0Tttt02yXTfKJfPXM+JOwtLes3WurS2SKKeOL@lists.infradead.org
X-Gm-Message-State: AB4q+uEuY3xT9hN/dJRNYdB7iS8DtxrxWqWy0cQrUiGobVJ4mGDtKOx9
	1q05Iq+qHDfg02X5WWbu6WtbzmCt+Q1KIWVCvejB5HTPtjbUiQdi1mwX
X-Gm-Gg: AZFdTZdQLeDlfiLSPa24pdakAZA/wkzOCRdIzulZZ0Q4U4xnwUAoZfH6gE8e00dIFLw
	rUNLrGd6aUsSySW7lmhnec9eidllSiML5cRg1aK0PzX78EyzkUZObJm5xONfgdpDWGI7tC6bCUy
	K/dE0XFcDixY6RjILWgfDmvzNPSKCB2pg1nuYNswmtl7FFSh/Lwo5f00d9XMS1RptNviUR9IlHg
	glUqbzHZ93RPTVGh5AmBXzhQEA2Rj0klsWPI5xlhDh8Rh+CTttwWAnUFqcjnOsC1X/NfhMlaysL
	oPrUWu2s65/MyXGzDtwNzij9NYXSA9BFuwamLgAyd8M0H4pwzrCCz9NeD8IgfQFMUWQ26XH/SnM
	kFz2GErdO5qoNE8oXB+vOZnkozqSjWpapaxe51Jn4jn67REV6X8HLaH7te+UrFYM8rHA5uy/jLD
	kTcmoLmpgXk7AaD4oasNGyast5WyUXN8DiDeFr4M6flb/xKTGI4X9Q0ziuspbXPhd3KCU362yjz
	ErZ5XD9F24z2VqdXObXaebgkEp/1ob2zZevrf9ak4lAHZqA/Z9Lh6wW7W86BEkFzhd/mQTnwrRY
	8dgq1xCzI2aSk5mvSpYArMENV1Bxh/sSdIi8
X-Received: by 2002:a05:690e:1698:b0:67d:9fef:d60c with SMTP id 956f58d0204a3-6804fffdb3cmr1737529d50.17.1797021706856;
        Fri, 11 Dec 2026 12:41:46 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680508248a2sm1783232d50.3.2026.12.11.12.41.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:41:46 -0800 (PST)
Message-ID: <68a1dc23-0866-4fa2-afa6-fe0b6880821d@gmail.com>
Date: Fri, 11 Dec 2026 15:41:45 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC net-next 2/4] tls: let an in-kernel handler process
 post-handshake messages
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
 Alistair Francis <alistair.francis@wdc.com>, linux-nvme@lists.infradead.org,
 drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org,
 Martin Belanger <martin.belanger@dell.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
 <20261210-keyupdate-handshake-rfc-v1-2-42c927f5b26c@gmail.com>
 <sashiko-outbox-264376@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <sashiko-outbox-264376@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_124148_333033_CF43596A 
X-CRM114-Status: GOOD (  13.83  )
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



On 12/11/26 14:11, sashiko-bot@kernel.org wrote:
> - [High] tls: NULL deref in tls_hs_rekey() when setsockopt clears hs_ops
>   during TX wait

Correct. TLS_TX and TLS_RX take only lock_sock(), and
sk_stream_wait_memory() releases it while tx_lock is held. The race
needs a user space process that calls setsockopt(TLS_TX) on a socket
with an in-kernel handler. The kernel consumers keep their sockets in
the kernel, but the code must not depend on that. v2 will take
tx_lock for TLS_TX and TLS_RX, as TLS_TX_MAX_PAYLOAD_LEN already does.

> - [High] tls: consumed handshake records reset empty_run and bypass RX
>   burst limit

The handler consumes only KeyUpdate records, and it aborts the
connection after more than 8 KeyUpdates in one second. A peer can
therefore not keep the reader in the loop for long. v2 will still
count consumed records toward empty_run.

> - [Medium] tls: cold cacheline reads of hs_ops fields on every SW TX
>   data record

v2 will move the TX state into struct tls_sw_context_tx.

> - [Medium] tls: failed tls_rx_handshake() leaves strp msg_ready set
>   after rec_seq bump

This is the same as the existing error path after a failed decrypt.
The connection is aborted in both cases. Only the error code that the
next read returns changes. No change planned.

> - [Medium] tls: tls_tx_key_update() drops tx_hs_pending without abort on
>   tx_record error

The error is not lost: at the record limit, tx_record() returns
-EKEYEXPIRED again at the next record. v2 will call tls_err_abort()
on any error from tx_record(), so the error is reported once.

> - [Medium] tls: tls_tx_key_update() ignores fatal TX error after inner
>   sendmsg returns len

Correct. v2 will abort the connection unless the inner
tls_sw_sendmsg_locked() returns the full record length.

> - [Medium] tls: zero-length TLS 1.3 handshake records bypass
>   hs_ops->rx_record()

The full_len < 1 check is in mainline. Such a record reaches the
consumer as it does today. RFC 9846 section 5.1 does not allow
zero-length handshake fragments, so v2 will abort the connection when
a handler is attached.

> - [Low] tls: tls_ctx_free() invokes hs_ops->release() without socket
>   lock

Correct. v2 will release the handler in tls_sk_proto_cleanup(), under
the socket lock.

I checked these by reading the code, not by testing.

Martin

