Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B22606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 14:06:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O+o9iAQu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ww1pxHLB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VvZE4m9Ke14U8OHzNmHsryY3u/ROZesvkC1yBhllcZ4=; b=O+o9iAQuO3dZVd
	Y8H1FxbKpOkt2cMhlpikcKH/WVYpzAlvfa8iR5Wsm69fnoZChg2eUmLKeJdO9kuHpWA3EFMhqLuxJ
	1iZ5KQnmu78PX24cgnogoPODpZthCC2uJktQwDCU9Frj6k+MTqnYk0t/v59FPq5Pj4XJkvI59B96e
	Ms+sjP4HD8184fjBXJxL1RYKgsQdIXfScMnIRT6vytT6lb6DxlcIyIdm/43wSA/45hjJ4Wd6vY4rL
	VThAYcQxodV+ZbuDWGnn5k892zBHGW9F8x5HPwd0h+dcp3CRgAE6pz1xlXtma5u43AYYxGQaWsvd8
	klp62NMIezldSmJSm8Iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYbf-00000002jdh-3zIN;
	Fri, 18 Dec 2026 14:06:47 +0000
Received: from mail-yx2-x07.google.com ([2607:f8b0:4864:41::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYb6-00000002j9d-0JgI
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 14:06:19 +0000
Received: by mail-yx2-x07.google.com with SMTP id 00721157ae682-8b7f2d4fe24so2393767b3.0
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 06:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602771; x=1798207571; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VvZE4m9Ke14U8OHzNmHsryY3u/ROZesvkC1yBhllcZ4=;
        b=Ww1pxHLBuOY8vqF3N87Vrc5LfX702c/fXySYfQRVvXbOz3/g/f4rWLUMdjwdhMIvuv
         xrm2KJjf6STp9Ikq1e4aD8SeIjVxhDV6crTK3RBBwPC+kIjF+JwDSkKCfSURgPDY2+wl
         ye0iUqbZp8yU+GKbjrxqAZb6ITOFpyCXvwhTHMFXkCnGOsxu9SxGT+Mc/6j4uRkOwVUG
         s2ITXG/eBj3krpF5fccGVN22TRsJ4tQIbGiXCCZQ4Rw6Cqbst+0NC5sjFTJaB1wZaJ/q
         A/1gBuVaY8qvUm2dgEmdDdxXDUVqz9sjc+IDTsrehyGfPxif1cH9tTz7/nKiG1BvBI6s
         5k1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602771; x=1798207571;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VvZE4m9Ke14U8OHzNmHsryY3u/ROZesvkC1yBhllcZ4=;
        b=dp3VmakqQVaTfaMzniJgToR/WFMDwq6XfAuAGR54Zx7L11qPm49w9WEcMcvM4Nk7n0
         Tb0cGFBUqohU1lPTfXkfxeCvZwiw3Qk5nHTbA7lmPGRRusE8dP6+5Wu50jzjhX1hegRo
         HA4KXXgSR+fQxZLatOgqzh0GzKzO95ca4dQLRKi8KYfBh9+lwnCSnA3uReXHG6APrX67
         SZpI8yCrUwLhCbk74nMf7AbQjNP51HqhrykxlO8hEtSh0LkCQpWzwjmKDyz5wroXslBT
         LD+ljzXHVS3rFYhXkS0wVCnLYrehUraSrcA+8ZMDOzPt/BxXmsHx4RBEivNlqB/r/a36
         D/5w==
X-Forwarded-Encrypted: i=1; AL+hErH99x0V1KIZZxcy4lo7ZnsdrjVISmTXoAX83HbCryJJBbFMozqeWRFy37pvEhfqb0NtpgLEJpHLDTrK@lists.infradead.org
X-Gm-Message-State: AB4q+uFVxdr14yuvZaaYCDJQmvfaPLdMMT2QqYth6SstHqtv/qRoq5OM
	q96AYPFtUd/DJcyYejgKo1WgaFV7HMg3hsRPqNby/sPWfvkSNEHNhpU5
X-Gm-Gg: AZFdTZdRZ7AEEGG+46bOw0/RM1h839dXRMNB7iMpP5I3w6lnbhBiCg+sJPK4yISA/si
	kjyrhU0MW1cXy7dOAK0sGCgArbypp3LHHYsfH2w6fIjFNmfFkT5gX6MTPfyzcKyKLjh1SOnwjU7
	9nuVG4thRHlGM9HtkDCzFTNkPPMF5mQsh0krIA0KdPbHRNSIAXhDU/ptbj9S1lOg1WPKxog9Cna
	eYbPlFjbvEUlsD8cHRyTYmA/J5Q9Ofpm0WtRA8sOq64aJO9FL0R7NKGKmc2eYJGuftg8MzbcaVj
	TyJipLc9AqsF6LgHR1K12cCHk71IOC/MJr8Vicvuo0k9fagtwWCk/yiwGs5FXvLgHjKlNK7gHCK
	n4UsUXylH0iocUtMuFFF0YEYpmS0m6FbNBKQF/Zs/0uM8umkRFsI8ZaRmJnX2kP1rMQI1n2ayyc
	zzKcUEGapSjywtUfZaSZSrOzrDo40MEoL4buyvoHzhlBP/obf72Cl8MFDt1nngmOCOuNeQOdvVT
	sRJX2T/BjxlGmyR1ZCd1Jx4a0iMhAXmWnoUns6vFonSaO5WLkQ5Z8xo2rOKfdONrSZb7zwsGrY1
	flgOlCUo4AI6eH/dN+hMpAEjjg6pem4fb0R1ynbVlXFKTJXVf6TZgKVgLdRkZ/ZZjN2EQR4uTsl
	Vhw==
X-Received: by 2002:a05:690c:e155:b0:8b4:f6c0:c80a with SMTP id 00721157ae682-8b7d8a177dcmr10971747b3.79.1797602770809;
        Fri, 18 Dec 2026 06:06:10 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430cb7sm54575407b3.10.2026.12.18.06.06.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:06:10 -0800 (PST)
Message-ID: <65823af1-620a-4dc6-b704-2f38ea5f758a@gmail.com>
Date: Fri, 18 Dec 2026 09:06:09 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC net-next v3 4/4] handshake: perform TLS 1.3 KeyUpdate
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
 <20261217-keyupdate-handshake-rfc-v3-4-e45efc101fde@gmail.com>
 <sashiko-outbox-277786@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <sashiko-outbox-277786@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_060612_173459_0C5D4A73 
X-CRM114-Status: UNSURE (   7.48  )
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



On 12/18/26 08:29, sashiko-bot@kernel.org wrote:
> Does hs_ku_rx_record() handle coalesced or fragmented TLS 1.3
> handshake records?

No. The cover letter lists this as an open point. Mainline
tls_check_pending_rekey() also looks only at the first byte of a
handshake record. GnuTLS and OpenSSL send a KeyUpdate in a record of
its own.

> Can handshake_keyupdate_attach() wedge RX if a peer KeyUpdate was
> already received before HANDSHAKE_CMD_DONE runs?

Yes. v4 will refuse to attach when key_update_pending is set.

> Can READ_ONCE(keyupdate_records) race with sysfs updates to the
> module parameter?

Yes. All limits that the parameter can lower are at most 2^24, so v4
will make it a uint.

