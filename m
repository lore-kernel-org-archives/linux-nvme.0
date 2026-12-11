Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F16606A331
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 15:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JvC/GDW7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1hzIAFD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KSP+b59VCuorABah59H4NVR3l+bGPQGwVzhry7TQADQ=; b=JvC/GDW7c5iooM
	686mx44xiR22IPGZs+4ZQcPnGaeBfdiN/qdpIW1Jic4Vj6XeqhSUCrj6cAywmyGhUOtc9RMiCV7ZL
	vE9moer1o83YZ6BU8g+VJUndh8nnSvoDyVllSnK/0arFaJkBmmyu3H1QMy6iuC3BG0FLhv4Kk+aWf
	z45DjNCRkmXi6v4VwZZ+doYqFJMDmVUn+26SI0DAZNp04LUFdLmu125tAh0N1YsGAPi649aXfz0EU
	7r/RVMQlRZQxmmCC4RDNI6e0HzbuMnAB8E3VY9w0EMggT5o3tkOWo5hKIyW94TnMpQmk2YSbq/EpG
	6le8BJTz7AgcTRBC6tbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2WL-000000019N6-3JJm;
	Fri, 11 Dec 2026 15:26:53 +0000
Received: from mail-yx2-x07.google.com ([2607:f8b0:4864:41::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2WH-000000019ML-2JZw
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 15:26:52 +0000
Received: by mail-yx2-x07.google.com with SMTP id 956f58d0204a3-67da3aca3b8so375927d50.1
        for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 07:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002808; x=1797607608; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KSP+b59VCuorABah59H4NVR3l+bGPQGwVzhry7TQADQ=;
        b=Z1hzIAFDyHkEUtn1Zex1fKUXgmNs1lRUL2B2BO5kH10Y5PsQTKEWDT7ln5n9qYw9Mv
         W/gzFQVmJcNJxUH+siJlzKAFoB1lMXAlrOnxsF+GJhB2NvxaUo07lgobsodluebGvg3E
         +zabx6MJmVlafLZOWiHh1PCXkOWi5jm/23UV9VGaMQLFYEwhAqQR2L0P9HzcKfacB5e+
         5JGO1Gqob3omUjSlxfe7nNz8eXaBvQEZAPoc1bWAOt1gZfxDdZXfjnjJyT3X2AwJnyNp
         LwemQCGZFmLKdr2bWSV3RPsjbkOiBR00viJSxkfSDzhDNXsr+FjCiNAnIBXMjK4gxNBK
         SOoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002808; x=1797607608;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSP+b59VCuorABah59H4NVR3l+bGPQGwVzhry7TQADQ=;
        b=F+q9QU+qLSQ37GSETn3TqUvuHrs5lSwRwXKhj0VPuaWBZ26nhKNUoUE3PGh0gCfCfI
         Ip+0LJxlcaaeqzWCa9o6GuU3oWV8SzCA7biFcZJQUSULsBgbrHnBUHi0MAjUebAN+FUQ
         OFhVqgp8Co6kbDLXhCjtSbxdhP/zGyll5nAwd8fpI6LFXmhp7Q2xZ2LiOjh4VPtR9rQm
         XWkFupfaTsLQ1tpoqZuV1Yh890vbC9jMc1ms5GSBgAMdB2XWw3DgFmGuG3yP1+nMmfGm
         +fKIbEpJwZ9jMUwbWmcJ9tuYNWeqdO5g7IUOqyHdZsKHw+GW7+lOEvWFENiAtCSVSydl
         vwzQ==
X-Forwarded-Encrypted: i=1; AL+hErEg9lGn6T86kvwAtWWDh1vUZ6jRb1jV/X7rzBo3GV0QoSnkSGSetVLNMeU1MsF5ctvl2Vho4tjZ2hMY@lists.infradead.org
X-Gm-Message-State: AB4q+uE+bBh13htNvv4vzQXIi4OszEH1qdcbaISIepNJebZ64VRoEP2T
	/5jBs8BkuVBcaAT47Oj1+qhImf0DZN7lYuPiFEU+1OrMLcoyCe74VylM
X-Gm-Gg: AZFdTZftyX2LjLpdI8eqysyGD5ESJ54gjQZ7dMivmPFFHYtg0KNeTLws8Pym0eZCVw6
	gRCNPR45QNkWQ6aw2I2FO32DTbMKB/hZ6p9Nd7WRkdXaXZpy70KQYNkrI7uCMq39pMcfS7E+qON
	RcdYGHSZTX37SVayyELH+IeSB2nYvNFMLNVR6WgVp2DzWMc4eHQx1XUPTBTpjKTDDhzu6cN6dec
	DDNs/oBsZMfsvwkeLerj7gjtiBaDZF0rs/4AuE5tF74zAgyiBFjS73wZBJXu5NR8ht3S5jAx/1O
	dBWBfybGpuxdbU6zEw6/6iLm618N3AOhdPkNH0y6y+wZPrTg7u33arHtiEeO1hwxC/I6Ubsn+UJ
	YLg2oQD96M6OmZ50St3OsNManSdRNPM4UWXqjkktls5s3kaNUQ1WvbQ+515KZvDhtXwc/UMBLUC
	/tFXsyC3t1rm44gkJwGz/u8e34aaz6RAR7MndpXR3UdMZeta8DanSQvKoO7aOZSuyhVt2ZV/p/R
	zPYZkjQZWI1ysZ0/6G5vQsrl5PnDEB4B546zpVB0TVdMBeSiPo8urYVy2+k0vSELc/6nZNCEplL
	7xkVQo3mUNGknokTPmJT8JeWxWBpgrUPJtQ0r3FpFKByEw3AbEH/wjSA
X-Received: by 2002:a05:690e:4797:10b0:679:f97f:fdf6 with SMTP id 956f58d0204a3-680501036f7mr1163989d50.66.1797002808031;
        Fri, 11 Dec 2026 07:26:48 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebd31fbsm11847187b3.30.2026.12.11.07.26.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:26:47 -0800 (PST)
Message-ID: <d66f2e9e-e29c-4238-8e96-b9be01ded28a@gmail.com>
Date: Fri, 11 Dec 2026 10:26:46 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC net-next 1/4] tls: move the key install out of
 do_tls_setsockopt_conf()
To: David Laight <david.laight.linux@gmail.com>,
 Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Cc: Sabrina Dubroca <sd@queasysnail.net>,
 John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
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
 <20261210-keyupdate-handshake-rfc-v1-1-42c927f5b26c@gmail.com>
 <20261211151111.4f0c9007@pumpkin>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261211151111.4f0c9007@pumpkin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_072649_599780_9BE147E7 
X-CRM114-Status: GOOD (  10.43  )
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



On 12/11/26 10:11, David Laight wrote:
Hi David,

Thank you for the review.

> I also think you could kill the 'update' flag by making the caller pass
> crypto_info == NULL (or have I misread the code?).

You read it correctly. The helper uses crypto_info only for
tls_set_sw_offload(), which already takes NULL for the first install.
RFC v2 will drop the 'update' argument: the caller passes NULL for the
first install and the new key for an update. This also removes the
int/bool mix.

> This line isn't long enough to need splitting.

On one line it is 84 columns. The block moved unchanged from
do_tls_setsockopt_conf(). Without 'update ? :' it will fit on one line
in RFC v2.

> That code could go inside the other 'if'.

Agreed. RFC v2 will set tx_conf and rx_conf inside the tx and rx
branches.

Martin

