Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A40D606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 12:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e4me97Yj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mLnuTgW6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=S6zFdwRGktm8Ye0M/aY7bB1OEMiVCGCSRHudXFXfOdw=; b=e4me97YjuLMu+x
	MntUeUSDz9gSd3JHM4gU5nQUCdu2jPL6RI/rMqJSvbM7gbz5As2moC7WuLfhoLZypqDmQUITipVin
	rS3HaFxtzbyuY941t3f1kCk5luK/4sTXBxReBOfE9bJGiSf7uSxR+WFBLkvzMlH67fvcK+cPU0VDm
	1k2wVh/+UDlVucSFJOBEV6jNJjLA93dVrOg/JgDNCcf3EAEkmyfH/poY/20ftsv3SYqwjS3OSsqx+
	28AZPmeHD/bzl6FQNTw1+HkbTxeLh3tF8RurPuW0/MJCJZG8IItDd2pI5jTe8HSCUKAqcGXzt1bOS
	bE/gdvQRocXrkqODE8EQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzQO-00000000eJj-25r4;
	Fri, 11 Dec 2026 12:08:32 +0000
Received: from mail-yx2-x0b.google.com ([2607:f8b0:4864:41::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzQM-00000000eJ8-05fQ
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 12:08:31 +0000
Received: by mail-yx2-x0b.google.com with SMTP id 00721157ae682-8b70fa0f163so2033157b3.0
        for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 04:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990908; x=1797595708; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S6zFdwRGktm8Ye0M/aY7bB1OEMiVCGCSRHudXFXfOdw=;
        b=mLnuTgW6wBkfrwFuEp5TzQkr2TDl7o1nsGW+++XRv8RqR5quZlkuunE0ax5zLxGo2G
         Z0xEiPl4tZhijUCKTmPHW935bPgmcv8WmLDS8w2uStKTTIfAnWxFH/jHZrLsDWxiVzs/
         u4hk+6xdiWOGfE0+IL7fkQUGQtSSwrhWtHTFKu75AaL64iFWRXd8jyoTm7tyNDo/QH/m
         uB836L8dJPgtGJMTc/g/sKrLJl5pzMw21eU6UTudc+VA0S/LETMwANkyGegsc27L/e/c
         a0kpR+KJgeA0xm8Wsa4DGU90KjgwgxD9apZRpQg6OJFqsVYowkHCNs0OCSN0cfjz2GJW
         Iu3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990908; x=1797595708;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S6zFdwRGktm8Ye0M/aY7bB1OEMiVCGCSRHudXFXfOdw=;
        b=QLCmoz988Iw1I1QBQPRtUg5E2UxX8uYrURX6rJfeS1+8d9IwgieOHzXA0X01NakmBr
         NjUghiFsfgNy6EMeKZE9Ee+aItbo6DL//Zdzn5Tu+0e4OeqR216ljG/KjkbuPHCk6xEA
         sov+0f7hblUIOYKHtF0hazKmIq2dJKzJp2ZEiSy7nCgVbAR0ImAy8KoMz92lSnSKb+32
         jIndo5AWu71wXGstuLTlAeJj+L43k9esTeVdaG0+x2GiClSpcqOTZu2ggsJjvGotr4hN
         tNHPRstQZYco4UfpqkA89ssQNfu3xkOuKRY7wPaMV9UgekT3jxRAG1tzUjNVam0Cpnh5
         MBgw==
X-Forwarded-Encrypted: i=1; AL+hErHq+V89rA0kWJbDMGRRTOHbs8F62UL21rOjybTrG70vXFC+8Jh5th1sIuJojZdqzdVLOUI9gPUKVmX6@lists.infradead.org
X-Gm-Message-State: AB4q+uHluHd8kngfanVJEpu1AztQMH5+TgiL7Pg9kxPXkm8YumO8kuh3
	M2wg+t+ikKKRJvzW++ySWfCQpn2yqdp/ZZQ2XK77F2I8rJTDvv3F/NZp
X-Gm-Gg: AZFdTZf08tCTGXYyJsa0MEyU2aAmjhQHWy1xwyrS7pVlaxoWLozoRKwh9zjzmwTeuI7
	zxQW59utuWs8y5RWhWMgD2csbz26C7iRazZnbQsMmxwLkxvAknugtYzBhPitJcNFYK/tQkWLyWn
	utEClf5k84JrzPYZO1BwC91X/kZD256cJsqrb2phOIUx1a42UaiLzeHwUy9zxbatHmOMVWDT9la
	I4aVp4NkWPn4tT98cqMIdOKpjwN0EWj3wSG4kcAfOXQMTVEc5+jFSVu9XELF9KXHD5B6wNy39Q4
	7yss91gRWavttwGdIvQ89v09NkLoXuD3XoEogWDjyqFoUt2QooeZPojFUtmxtN2CyLBtN9FNro6
	D+gmXfqYozhTA1Axae35kQ/ttpNelI4xd+QH5X0u0PP7unh8rs+qLZg2313/yMDX/wsapFs//PA
	tS/G7ekHiO4Y36qSxK5kEj3eoNnPhWry6Vt5e9DKQrHCYbRwsqs3DIQtNxeAACJXisW/MyfH23E
	KjaeoPInfHArXfTLLkbYVY0X3mBckXa+RkvfznTOseCIOdXYEpm6v5UQcfNlQA7JdsndrTgSp9f
	pJQrZFCa9MVLqnc9KNzBL7KkgOmr4DCnC97t2Q8KYrz5lZb8pCoUtsKWZw==
X-Received: by 2002:a05:690c:6608:b0:8b4:ef8d:88a9 with SMTP id 00721157ae682-8b75e9ab039mr10862437b3.12.1796990908500;
        Fri, 11 Dec 2026 04:08:28 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebffd57sm9270707b3.38.2026.12.11.04.08.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:08:27 -0800 (PST)
Message-ID: <9c3f0b58-1c9d-48b4-8aca-59b80dad5196@gmail.com>
Date: Fri, 11 Dec 2026 07:08:26 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC net-next 4/4] handshake: perform TLS 1.3 KeyUpdate
To: Hannes Reinecke <hare@suse.de>, Sabrina Dubroca <sd@queasysnail.net>,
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
 Alistair Francis <alistair.francis@wdc.com>, netdev@vger.kernel.org,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org,
 linux-kernel@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
 <20261210-keyupdate-handshake-rfc-v1-4-42c927f5b26c@gmail.com>
 <3b5f0d99-a4f9-4e1d-9ee9-a63ba7f19b66@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <3b5f0d99-a4f9-4e1d-9ee9-a63ba7f19b66@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_040830_111558_32A44CA6 
X-CRM114-Status: UNSURE (   9.75  )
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



On 12/11/26 06:39, Hannes Reinecke wrote:
>> +    buf[0] = TLS_HANDSHAKE_KEYUPDATE;
>> +    buf[1] = 0;
>> +    buf[2] = 0;
>> +    buf[3] = 1;
>> +    buf[4] = request;
> memzero()?

All 5 bytes of the message are written here, and only these 5 bytes
are sent (the function returns HS_KU_MSG_SIZE). So no byte of the
buffer goes out uninitialized.

>> +    u8 next[HS_KU_MAX_SECRET];
>> +    int rc;
>> +
> memzero(next) before use?

The first HKDF call writes next[] before it is read, and the
function wipes it with memzero_explicit() before it returns. If the
first call fails, next[] is not read at all. I will add "= {}" in the
next version.

About max-len 48 on 3/4: the netlink policy is static, so it can only
give the upper bound (SHA-384). But you are right that the length
should follow the cipher: handshake_keyupdate_attach() accepts 32 or
48 bytes for any cipher today. v2 will check the length against the
negotiated cipher (48 only for AES-256-GCM, 32 for the others).

Thanks for the review.

Martin

