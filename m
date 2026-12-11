Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73698606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 20:44:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AgSe/9CE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJSpDKpW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IS7lycGdUX1oWWwZKvCNrYKRPbQ5MMS+omFlIxYtpmM=; b=AgSe/9CE15atBp
	BLnCrgCARLocPfnsWAl7kKobJlVud8Cvc1NhsiuWhe7Ur4HUVunSRlRzvfxuCL/W8yM6t7t7oPeoj
	pF8wnwXH0xQ8SKfjDCifOiBxR8Jr9M3cJnwiaWQNeTOEJ8/GKZ5sA+tWrDyfuuzc8RU27Pm7nWy3K
	/NOgzYckJwC9u+NVMffXf7QTOEX0if7xAAjkJCH0MIi6zafIeemxdRji0ee21z84749HoHvU2nNzd
	MELkPwBR12REfKbK3eBzkEKOrChGMNcI3LbgyECtSkmWy4QUCUEl+UNUH+3zQPfnVTY7eMro4/YBR
	mdaZqeMB1R4/4FJWccQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7Tj-00000001xBy-0fWR;
	Fri, 11 Dec 2026 20:44:31 +0000
Received: from mail-yx2-x0b.google.com ([2607:f8b0:4864:41::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7Tg-00000001xBN-1ooZ
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 20:44:29 +0000
Received: by mail-yx2-x0b.google.com with SMTP id 00721157ae682-8b70fa0f163so3752147b3.0
        for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 12:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797021867; x=1797626667; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IS7lycGdUX1oWWwZKvCNrYKRPbQ5MMS+omFlIxYtpmM=;
        b=kJSpDKpWAZZdLLFu2TrH/Of1QZMiyKZ5ON1BN5w0Mm8yTYNfX+DFF+NeCsv8azuvdS
         LG3rafcf9WGw+y3XnzplcoZ55s5+vCkRq7zIoef62Vo4MSE76wkBC5ZiMiaSXvQsLLG3
         vn8SYI/ajadlftxW3QmtaLY82rC2J85OGQ05t2/lO/Wm/e8zaKq+fErSlbaZUgwTEfbU
         oZaAgyYkLUIEiXRwjL8fJqXA5bUAKaArQ/TQcksH9sCZYqIzX7kVu8YrosjnVghUOifn
         qBvXSwEBcVbE3SqD++QRnPkrzwUmd+GQGhkfFZFPhsfzD9YJ68eRJtJzNeyGj1WPeVsh
         H2Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021867; x=1797626667;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IS7lycGdUX1oWWwZKvCNrYKRPbQ5MMS+omFlIxYtpmM=;
        b=rmVomUaLgQeksx1BsovfXkUX37984W36rnO0kaDMLZ4/4B1uRNxbeuio5MRXPjUEOc
         AE4QdtzzJBNNxlzegz798OY1I3Daf/ApO5f/xHKIH5eKX/cSMyKvdLN0M6niMnk43Y+P
         7pBYuo3neLOHCsRWMm4ESdToHCqcxu1ojMPXjPsY3KWR26T8b0zXl85FssWAfxu3gjzV
         Btc9e6C4QX8oJbvUccDp3yQXUnqAPUg/MAb6dwhP4Hz9aSnoBmo6j2FMla/iL2DpROCc
         sZWJTvf1ZuWKCOha1xt6Y+Lu6FebyMHbgjtTp4t0+pqb7MHnNh72KdzjuEU9vHsYnHmf
         yw6A==
X-Forwarded-Encrypted: i=1; AL+hErG6xTw/eBXEm1d3i0J1np18R5QYFTOWeE+4sw/TWsfWMpp0nfcYnLKTSnq+K0dY1Ew0cveoERzF7Rzs@lists.infradead.org
X-Gm-Message-State: AB4q+uE/TJ6XViSrc92BJ0Pc8URciqK7wEbkdQhHd0Zs+HHEgb6qz40T
	yYnMK+7X1kNWCq+36CdQFiJBG0XcghqkFv5dRPTZ0nJxQOXsHuivBSWe
X-Gm-Gg: AZFdTZdI0HStdBgS3M/NQ+hOUkdv6bDMCT9BXuz7n7aG+y4u1Y4NjULfJYaM9BaCDM6
	aFSaQb7b5/Bl1YKHL8jAEwaqsqRzngMn561hz4fhT1wNwC3GYXG1AD1DSvX5ZCRowO97p3ngXU8
	zcge7M3CXLuuLa2L0J3afKsCoEnT++m1gaTeXvkYBAyPJu9pE3ip4XEsT82gTFmKFD16RNb22Iw
	6iHe9aDHxZeXZWjWhxGpRoqlbR/fsQZgpQ9WZDXxJ2UHLzV6POae59MkmFmPP4GUxdFmhZKGxGL
	GqTTvt+/L8pwSOgZSYSURIfIHyb1tUVcYf+0CNEYAdAzA450C93EkIJ3eZZFy0LSR91nwDnHLGf
	6r1RpFcymoJ2vgV4ktw8Jq8mt699/9mnvdQ6GVpyv+4bE/1LIPJ2X9VXxvvtIgtplyzumdr03qD
	dUfcxQJPgam314tJLgs3HmpCJpBRowJtGPZeoY+TljSZ36FrfK4crdsL8wVzjH6VcOKX0sNvCdZ
	nf6vxUMsgtGLvs5Ji++gKi83rD+Fc9H8QDHtX33wsid4u/u6c6Op2jr+Y7LcwHHEPmXgbM9oYEf
	FzHVMNFNdyWLun1jraeVKEqmyVD8vO68XSXc
X-Received: by 2002:a05:690c:e247:10b0:8b4:b5e4:e76d with SMTP id 00721157ae682-8b75ead3b7bmr10628077b3.59.1797021867149;
        Fri, 11 Dec 2026 12:44:27 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec21196sm15169697b3.45.2026.12.11.12.44.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:44:26 -0800 (PST)
Message-ID: <3b08af07-2191-423e-8cb4-b5801b49c16d@gmail.com>
Date: Fri, 11 Dec 2026 15:44:25 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC net-next 4/4] handshake: perform TLS 1.3 KeyUpdate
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
 <20261210-keyupdate-handshake-rfc-v1-4-42c927f5b26c@gmail.com>
 <sashiko-outbox-264378@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <sashiko-outbox-264378@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_124428_665071_F233D072 
X-CRM114-Status: UNSURE (   7.67  )
X-CRM114-Notice: Please train this message.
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
> - [Medium] handshake: validate cipher_type, secret length, and CCM limit
>   on KeyUpdate

Correct. v2 will check the secret length against the negotiated cipher
in handshake_keyupdate_attach() (already promised to Hannes), and
return -EOPNOTSUPP for SM4 and unknown ciphers.

For AES-CCM: RFC 8446 and RFC 9846 give no limit. RFC 9147 (DTLS 1.3)
section 4.5.3 and Appendix B.1 derive 2^23 records for
AEAD_AES_128_CCM for the same confidentiality target as TLS 1.3. The
analysis applies to TLS too, so v2 will use 2^23 for AES-CCM-128.

> - [Medium] handshake: fix 32-bit jiffies wraparound in hs_ku_rx_record()
>   rate limiter

Correct. KeyUpdates can be weeks apart on a slow connection. v2 will
use get_jiffies_64() and time_after64().

> - [Medium] net/tls: NULL deref in tls_hs_rekey() when setsockopt clears
>   ctx->hs_ops

Same race as in 2/4. v2 will fix it there.

> - [Low] handshake: document built-in keyupdate module parameters in
>   kernel-parameters

The parameters are an open point of the cover letter. If they stay,
v2 will document them in kernel-parameters.txt and make
keyupdate_request depend on CONFIG_DEBUG_KERNEL.

> - [Low] handshake: fix premature ku->asked update and RX race in
>   hs_ku_tx_record()

Correct. This affects only the test parameter keyupdate_request: the
peer then sends one extra KeyUpdate. v2 will set ku->asked in
hs_ku_next_key(), after the record is sent.

> - [Low] net/handshake: traffic secrets in DONE netlink skb not zeroized
>   before free

Correct. v2 will clear both attributes in handshake_nl_done_doit(), on
all paths.

I checked these by reading the code, not by testing.

Martin

