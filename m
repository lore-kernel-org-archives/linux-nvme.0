Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD54C606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 20:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=26RDVw5i;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uSLnQFNV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Zr/Y5yVXy+/1M3/3eG5vUx8mHEHxdehkLlRHFM2Zkek=; b=26RDVw5irCaH5M
	pPxz4wVEBguoSozyZDLjvni9eRIOHeRoaA0wLZ2p85tUCml1OOuMTYKhel+8MbEq90Pv4rpbECXVm
	gJgy1q1L8MLCW9V2gkaRiuyafg8UznGZp3PSfCnyDOSygptcgfBIyAEwZyq90FgP0/xDDEFZfvvi+
	hPtW7wdas8GLruNUfwA6wmKHG186ZuWyTmTHo3HWpRPZ02mSiToi0F81w9krtaKEJQLndS6aAqtss
	sSnvU8sZccGM1W/+br9qorWHBudThb+YVWGRQ9NukkIZpD6QqrmlaETEyDvPtO52KDk08Nv2fP0eF
	d8fYwZHfqPLqaHZdED+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7Re-00000001wXq-1Vcr;
	Fri, 11 Dec 2026 20:42:22 +0000
Received: from mail-yx2-x07.google.com ([2607:f8b0:4864:41::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7Rb-00000001wWv-2Zde
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 20:42:20 +0000
Received: by mail-yx2-x07.google.com with SMTP id 956f58d0204a3-67da3aca3b8so504572d50.1
        for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 12:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797021738; x=1797626538; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zr/Y5yVXy+/1M3/3eG5vUx8mHEHxdehkLlRHFM2Zkek=;
        b=uSLnQFNVPHneHekGEmVqF3a7vaexiwnP071lK+Knea5onL/taO22gA7cNY3sb7YTIq
         pG9NtmZKGs5YWGihZLyGYNQlFSiNngW/fHG1wLEQ48urie/Dg3/l9IdE0abEp3bSqOKV
         YUqyxBRcxLwCzMAxF7aXjtkpAK6Ilic4lEvrTfLlorWl44/ISo08CRWkR8Z2T7Mt/+uZ
         0jeRo+5zGH+9iORErZdsBpxczpHBi1NBii3OlOR05TFGV5PjGdtsM520JmkRKPMaLJVY
         KlVIP7cnA+I9ucL7wSN+6HzXn6X7UQfYaikVXe9VHnU4sggmaW5d33xwIUQA/2DBXmn0
         EdVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021738; x=1797626538;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zr/Y5yVXy+/1M3/3eG5vUx8mHEHxdehkLlRHFM2Zkek=;
        b=xGm7WyyRw5lWJRXrbKtdZXVxW+BLvTvA/QQwY35/DeSU5J2jgkb7NSBwhDzfGZ58iy
         ruXafl8FcE0CD83NfCD0emBV4f6N/LAkqW6B9K/w0s6qzLBA1mHudataonrURumBTV2X
         X/s8bzdnlfanXHnzElc1afH4uqJylHXbM4dm9364ZDq/vb8mc+IZ2kWD08GkTIjd6F+q
         H+gilUpFPjkBp1B1rJmv1eeCZPqHgxFRxZuknYfLPYIGTJ1OOH8+QvMrkzDeOyUbt7qE
         q98RzmQDvd5bSiigXUPK3tpCFl1dGSLBzEVKq36H1pvCyBo6N9xZ2ygVL6l4UtHdKVUR
         2E0w==
X-Forwarded-Encrypted: i=1; AL+hErGzneYTMURxpWryOahJ3Qf+AOkdQ27R+8gOOHjrd5NQcPlUv5CeW+8xORJEAqrUNuzG1pmqz0q3yTA6@lists.infradead.org
X-Gm-Message-State: AB4q+uH9NWaxdfR3+T/N/o9ZKKtBlZCHxHxQ/zosCuRNNMSmSzmZBU8v
	tzNTl0YnG04uJ16T3otoFyKwQJQxs+VaxE+cjGTJN0VGtMsrBj8Kf8w3
X-Gm-Gg: AZFdTZfyhbudGVo6NXBJi26NckLmnjSSxFRB9N09v8fB3Yx63x5JsmrpnikO6gF7jiN
	3jQsiUOhS3wMQX8lCGn9XmZSvpfN9ellu4ilFj7KdJNHMAc4amZ+oIm6SLgUOc3xWwnJIbDiRWu
	LcgHudlGSlaUcNV5SrsLjwEnDtwVrBWh52GxSsImz98A3HBzi0uaIMfP1DKlBeSaumSkz9jqlCK
	UPKBTkRB1hNCHDBx3mFdjJX7RlezXseNse3ejc2jNHMu9OzXydNgYefQUpHvTP+ncCeUEmJa/SC
	vEzg23/iih2SaCnXRTto1aOw14hv7lSwtXAPcIiZm0L/zVdQIjQlABdXTZ38r1g6+3zSvNHNlHs
	9u8NwZBCmSYgzBbWsikS+2s+6yijWYwiRUCdyiLSoz5ysIcb14+U3SrP4Pgk9KAT1ESc1Zum8GR
	CY0367RlfNES5d+NzVUm2FK5hLvYO5cjtpLEiVz0w0PxIyVQc/qIfCtOL5+XoRsehPCrx77Qj4G
	tDuVrLEIOr/SS86HbuEPGuIdt6BdBPvPh+TsN9xN6RfIl1VH4UqFNFSwbJzlRhDHRFfQTKb1CbN
	ugXHdpwSTCX7DLbxbcjSFPQdrN8zoeYFAlV/
X-Received: by 2002:a05:690e:4188:b0:679:9bc3:5546 with SMTP id 956f58d0204a3-680500de16emr1962201d50.60.1797021738377;
        Fri, 11 Dec 2026 12:42:18 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050b5d0f9sm1784020d50.17.2026.12.11.12.42.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:42:18 -0800 (PST)
Message-ID: <e4283e33-0470-4970-8dde-a6272857f8a9@gmail.com>
Date: Fri, 11 Dec 2026 15:42:17 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC net-next 3/4] handshake: pass the traffic secrets in
 the DONE command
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
 <20261210-keyupdate-handshake-rfc-v1-3-42c927f5b26c@gmail.com>
 <sashiko-outbox-264377@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <sashiko-outbox-264377@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_124219_677043_10369D7A 
X-CRM114-Status: UNSURE (   5.15  )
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
> Is attribute ID 4 intentionally skipped before tx-secret?

Yes. ID 4 is reserved for the session tag attribute of Chuck Lever's
series "tls session tags" (v4:
20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org).
v2 will say so in the commit message. Whichever series lands second
will be rebased on the other.

Martin

