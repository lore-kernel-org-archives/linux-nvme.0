Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B2E606A322
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 19:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jhyPhnko;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6Fqy89p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D+sNniMbpApwM3kpcLgb9YzE/k/BVvS8ojR2pQfAN8s=; b=jhyPhnkoj+AE+u
	JyRt6qO78/0B7iK24PtMINdTXyy97wsH+5IwkKDB5LE5qbQStHWqq583FaXEszJDSw5JuG8yWbeO9
	07pFJNDK2+8HYzjSTRVLlYu+2eH6KBzXCYY8sx5BNzsba0qUqJ+EGIDla/iXZfrou3ZvaT37BTxSS
	19t4hZubxJ5m2QOQC0VKHEpMmeNX6VQ9BkrGZPKJPhsTZVirbnhmcrF4eREMBfd/daU1y2TveYS+O
	ZQpW1MDevYkvSG3nOBG0sjJBOdWt1BxU590ToNz4hqYhO3iU4FFXiH57TtT38GFZMquMwdb3E3h7n
	XQlKJK/4hA2rSHQoNDug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZFr-00000001Lmf-3d7S;
	Fri, 04 Dec 2026 19:47:39 +0000
Received: from mail-qt1-x844.google.com ([2607:f8b0:4864:20::844])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZFb-00000001LlC-34x9
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 19:47:38 +0000
Received: by mail-qt1-x844.google.com with SMTP id d75a77b69052e-55db674106fso13215401cf.1
        for <linux-nvme@lists.infradead.org>; Fri, 04 Dec 2026 11:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413642; x=1797018442; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D+sNniMbpApwM3kpcLgb9YzE/k/BVvS8ojR2pQfAN8s=;
        b=z6Fqy89pqlHO3csZqN7X9AiMpJOWwwWWa8KonVANz4hthmZMy0GI7VKWRawE+gL8Po
         sLk9OooEbRIgWf239kErpNK4OSRJRI/2vEyEt6NkajhI7UHG4kp/n3dlEBEmxI/o5MH6
         qHy5DIPf3+L8MDhhrxbrSSyQFJXOcphaq8tgR7G51Vmya5hDsXLBdJT6XmflVJSOZyE1
         xjyN0N6Kox5rv2Fj/jARDzBhXugnkjSisQ08J6N1lkByVMme0j1qpW1Ees7NN6X6RscL
         CH9WqSCCJFOnibsUnuEQR9F07yyyS2r8HAF1Dt2c2zcometIBwJi6H5iDWJvKF0/Khmf
         bGsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413642; x=1797018442;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+sNniMbpApwM3kpcLgb9YzE/k/BVvS8ojR2pQfAN8s=;
        b=ZmqrvDLPkVWViAHJbpt2ZdcgEiZ7z2n/xG0KeKJBfMXo3dF7e4uvMfferPcdK5ip0B
         2jFRWQOQmWENQS7DitbUSCwj73EYYMVlgCdLhKuwmOGVNtz2BCULDp8G3HGTkIX1uCMx
         AuXPBRIA1+KWlla+SpHL4ZkE77pOOcl1Ik2+WDA6aXGYpIena4r1OHhIKyStGz5G4tCY
         0pUgFUlcuuNZ4SmJD39cZ1OV7vHmtcsGFRxKyH2icKpmr9qcJ7nx037UUf3IE6qQ/6Dx
         p4TSgXGgNsKWWNmS7iTAhvhyMxX/2mPZiWb2x+LelTrb1eczUt+9bTwn+L0zpwrnOlPS
         eA/A==
X-Forwarded-Encrypted: i=1; AL+hErHnWa3Rk+jrvMCTTxpRTDVaYTfJyd2ZF5dzQS035Xah/uGkLrc0LCDVcp8PoB4JF1bmCXyD7pWSk91A@lists.infradead.org
X-Gm-Message-State: APuU4Z+KB5ncTPkq+5oy9lUAqc2lDCODeENstnKBc32uMNy90TMLA+JN
	GLFk/apn3MvqYL/zVt4D4RH2u2FzVPsEwIlsgjPpd9PpNagXzMapcinW
X-Gm-Gg: AZFdTZfRqDNmvu9HbrPpPEUNnv2UjgXYNhWjM9xlftGMUy8P3USOlH9TU2glA4olhWE
	eJtv1R1jYef3IrRXxe4FoC0QbGVsCj4iQvfE+f/QtmScbgtfC1aCnLAgv26a5hLCf+ujul50I6f
	b5XCCM20kJodfIUfr2SMeTRvoTHpPB1eFdtO5t+83Pse1COhwakhLW7ledHszIypBrkOJAb7blo
	XNEFl817bvn9KQmWCgllnn74cmDoObEkEKHHvid7BMfQpSvcj4dmUhLGtOuyh70Uo9Rq8aXW+xN
	c4LOxaSzEt6ZRYF64w9vx1HSv9SYDFd2y+CaQN4yOGA7JNLbOMFbbqRc8d9S70IYj8/Mvv/9Hpe
	14ZljpOqtF6gT21+fnQrLql/6wWyUQYQ5+i0R8GYGl8MOGjS1ORx+aitSOEDkGqMiCehzlpe0JG
	7n7gOT/CMhR+WkC0xtpgUiEvNRfUDGMWTJUNttyCtnc12OJSgSjMSf1xIriTx2Pcr1ligSJlhDr
	udtqkwQGI+QAEccqxdMZD6LwwrKlaL6IQV6BPJG9rKckawhRxzo3iBIemU0sMGElNpEb5oURnRO
	5SWZTFbLVPpGhQDWjznV4wdSF+iM9fVOb6o=
X-Received: by 2002:a05:622a:c01:b0:547:9b43:b1b1 with SMTP id d75a77b69052e-55e28256518mr101596481cf.12.1796413642257;
        Fri, 04 Dec 2026 11:47:22 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e366710d8sm27347851cf.21.2026.12.04.11.47.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 11:47:21 -0800 (PST)
Message-ID: <53800e01-0902-4dd2-b609-12e797734c55@gmail.com>
Date: Fri, 4 Dec 2026 14:47:20 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v6 0/6] tls: perform TLS 1.3 KeyUpdate in the
 kernel
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: Chuck Lever <cel@kernel.org>, John Fastabend <john.fastabend@gmail.com>,
 Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 Hannes Reinecke <hare@kernel.org>, kernel-tls-handshake@lists.linux.dev,
 linux-nvme@lists.infradead.org, Alistair Francis <alistair.francis@wdc.com>,
 Martin Belanger <martin.belanger@dell.com>,
 Daniel Pereira <danielmaraboo@gmail.com>
References: <20261105-keyupdate-rfc-v6-0-99b695f9eb4f@gmail.com>
 <au5JP__7P_PzwDUe@krikkit> <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
 <aw6-EhjhIh5TuHIt@krikkit> <f198d112-d8b1-455c-932a-e191b441a2ec@gmail.com>
 <9afa5b2f-e3b4-42cc-9486-605547d8f0d9@app.fastmail.com>
 <2e7566b3-6b8e-40fa-99f3-033d7b276207@gmail.com> <axL2iyuw7WxHz3Zp@krikkit>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <axL2iyuw7WxHz3Zp@krikkit>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_114734_695206_FE8B8AF4 
X-CRM114-Status: GOOD (  11.24  )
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

Hi Sabrina,

On 12/4/26 12:21, Sabrina Dubroca wrote:
> This is in (slow) progress, and includes KeyUpdate support, which is
> quite complex:
>
https://lore.kernel.org/all/20260917224355.2288021-1-rjethwani@purestorage.com/
>
> Since TLS offload is currently transparent to users, we want it to
> also be transparent for 1.3.

Thank you, I had missed this series. It corrects what I wrote to
Chuck: the device path does not need a new driver op. In v17 the
rekey goes through the TLS_TX/TLS_RX setsockopt update, and the
device code installs the key.

The in-kernel KeyUpdate will install its keys through the same path
as that update, instead of calling tls_set_sw_offload() directly.
Then an offloaded socket gets KeyUpdate without extra code, and
offload stays transparent.

> If you have time, you could run some tests using those patches.

I do not have a NIC with TLS offload at the moment. If I get access
to one, I will test the series.

Martin

