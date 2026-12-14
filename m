Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA41606A689
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 11:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FOJhZqQg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bGTBOrST
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=p3eaH5bWHWtwguC/YfSG3yLqTQV9V7Xc6RSamF+A6V4=; b=FOJhZqQgUp5X/2
	fBlJYc8o/bm6TIKsyg/UBVyipMdREdp+YqesGp7blyZnCSNMWtSfT9BCJOEbDlumD7VAM+n9aR+zp
	Qdi4/O9y/B/vNlU49UjSVtRhnkVJfQcjjct+wkVB2rQs8aRE3ZVosKRptUFUqPgwU06AHjuPHbWjy
	KdeJpyZrzM9wFJQoYoHwzxss5fKJvtm49XawZ06/j4Oq188W2zHjrZxBLYZXTRGDg1PV+ktytEek0
	CT1EegzlpNMq5PjXszj8qqZM2lA492YucpRA0VOXQNy0Tpe4mnlPi0GNoUftTT8a6TRvsNVEZclv0
	aF3PjZnndhuFU9W7EmAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4JB-00000007NAX-3clV;
	Mon, 14 Dec 2026 11:33:33 +0000
Received: from mail-yx2-x06.google.com ([2607:f8b0:4864:41::6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4J9-00000007NAC-0bHH
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 11:33:32 +0000
Received: by mail-yx2-x06.google.com with SMTP id 00721157ae682-8b4c97d6130so9547557b3.1
        for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 03:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797248009; x=1797852809; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p3eaH5bWHWtwguC/YfSG3yLqTQV9V7Xc6RSamF+A6V4=;
        b=bGTBOrSTgU9nWKul8q1kFeHYYRjFAID5iir9PTL4aCXEO9CqM50lW59r3BmGWFNcnX
         VZtiQCE+kd65hPpDBBY/1FkS40YPrmjE+I92wGNqncoojA34s1YdRIQH7Vz3uc5IuPYQ
         vag9VDNnPbGGucCtcE5DbpbFkBH0uNVIQeYFltOJ1OZY7VsgLY+mQFefrATDmNqfhbWu
         sW/XCZoudhjL3lKBqRO20UZm2cwdeB2qt+zPmS2mn6cEBg3KgWN6yQhDLO+HlFKHW1RG
         Hlel2FzwcFzOaKe12AdYtUuPFA1P8ytIchbG5rQdOb71z1cemmfk5IXQ32KyuTPcp4E/
         8uhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248009; x=1797852809;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p3eaH5bWHWtwguC/YfSG3yLqTQV9V7Xc6RSamF+A6V4=;
        b=fUyYPY9tWeMkSEu0RiZtAIf5lkh7zqArzI6WrOk5l+eFxPieNBCxsrI2ZExyVnYHfT
         wkJBcrBqB+t6GMBFUwwvkGDYeLFiPPPDde9idUUmOyjDzne/zeihRBoOfy0czJnCx7Ty
         uO+aQq4s3qSVxOU0iPL86/Dgylnvqn08xWmbHMysWNImBCbalstp579G50QVaQfnNLXt
         Oq51b64EPDJlGJ2I2OJ/FjqhREElg+p0yntxv5QBKc/1VYHj57pPaKTakPqnqiHzbGwc
         GByw6PNOwGWYH4ZspRhSoA6iwTcszwAieIjP1r1ZaKOAIB7jG11MJ+O5yx5X2acJRq+b
         gN9w==
X-Forwarded-Encrypted: i=1; AL+hErGUiB8gDJ8rGB/QpegN2t2jw+eHbENpNGuQahXyrOAM0Xe0RAv7tveK78b78y3NpXHPfvcA0/nOyoJs@lists.infradead.org
X-Gm-Message-State: AB4q+uFKNJR6o/YGbyliYuLqboEfpcti8LKGIWjRnHLNxDxkmFCNU6Qn
	NizTu6MI++ZN6CZ9g0pC8BQZkSTKYzW5AhgUNQ2EjxgIDLf6C9rSPFY5
X-Gm-Gg: AZFdTZd2zjNe0mXZNV93U10J1SM0FoGr51oLCiyQS1IW7zMfbPBx+5YOO/c6HG3Zq4s
	NTC/8abWqx/dLgrSZvbqeOK+nks3RugghleJmbr/wVR3rmdTeGmEccXOdDvg8JcLCPPne5ui+Ug
	UI+1KwKbWuc+rXJ7qW22APKgMcrYv0MV3TdOWVxxqqxFrKHLvxF5iktR0TP35TvifNysuseEKL2
	SruMUFxWtPsTDJ3pPmvaH0L4wKc1moryZZbSdj/Rm7VXBfnCv2NOyC53UyvAtsYx9lGNH8Kal0a
	JXcWPwuyTQw9M6nOzpz5zuqIq8tus1c0Iai7rUN9qruSObSuduz3Gn0KkOdO82CTOiEAriVPe7b
	XZlv1gLQlovIr/oRaxRemgo8n8OJ0GefRFANqTKpW5x5n7j+WaF6RYQSNJsTHPmXYo6ESEU76tA
	rdXyomp5EB1U18fbkfWETXp/9Cu4c3sWPzWcH0rpWOAJ6AABDNQU9qJqt46kGylIe+qmcCtHG/8
	fyXIdYdxXYGxKWBJJL465lxkZk1Fh4EEo6Dc36hkKAq4+8OfiJMHdhahDkEGhA+DvxNRlE/BjIr
	TJa2ZaRaWJ7vSV++BGW6gyN62nOwEZfeVapyOTwZTLWkCzLq0WxnrVxr
X-Received: by 2002:a05:690e:47c7:10b0:678:fc00:8b60 with SMTP id 956f58d0204a3-68067e2c732mr1365671d50.144.1797248008393;
        Mon, 14 Dec 2026 03:33:28 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b813533sm23614277b3.18.2026.12.14.03.33.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:33:27 -0800 (PST)
Message-ID: <11d7af44-74f4-407a-9fdd-3721197baa94@gmail.com>
Date: Mon, 14 Dec 2026 06:33:26 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 00/15] nvme-auth: switch to use the kernel keyring
To: Hannes Reinecke <hare@suse.de>, Eric Biggers <ebiggers@kernel.org>,
 Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261209034938.GE2380@sol> <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
 <0df6c252-2172-490c-8085-3aaa5c158be9@gmail.com>
 <c3c6d04e-4462-480f-96c6-3b3081a249f8@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <c3c6d04e-4462-480f-96c6-3b3081a249f8@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_033331_193805_8411113D 
X-CRM114-Status: GOOD (  23.17  )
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



On 12/14/26 03:33, Hannes Reinecke wrote:

> Well, yes. But what I meant here was: we only need access to the key
> material during DH-HMAC-CHAP runs. So in the controller structure
> _any_ reference to the key will do, be it a 'struct key' or a key
> serial. When using the key serial the key has a completely independent
> lifetime from the DH-HMAC-CHAP usage; whether that's good or bad
> depends on the use case and the current policy, I guess.
> 
> But I'll be reworking the key handling mechanism anyway; Eric Biggers
> pointed out some issues with the current handling.
> So current plan is to 'duplicate' keys for controllers (ie not just
> keep a reference to the key but an actual copy). That allow us to
> work on abstract keys (ie keys without a keyring), and each key
> can then be revoked/invalidated when the controller is reset.

Hannes,

Let me describe a use case, to see how you think it should work.

A user keeps all secrets and keys (KX-HMAC-CHAP and TLS) in an
external KMS. All hosts and storage arrays get their secrets from
this KMS. The user changes the configuration in one place only: the
KMS.

On the host, nvme-keysd reacts to a change in the KMS. It fetches
the new secret and updates the key in the keyring (keyctl update).
nvme-keysd does not know which controllers use the key.

When should the new secret take effect on the host?

I think it should take effect at the next authentication of each
controller that uses the key, e.g. at the next reconnect. This is
how TLS PSKs work today: nvme-tcp looks up the PSK at each connect
of a queue.

With a copy per controller, it depends on when the copy is taken.
If it is taken once at connect, a reconnect uses the old secret. If
it is taken at the start of each authentication, a reconnect uses
the new secret. Which one do you plan?

Martin

> 
> But the actual details are still being worked out.
> Will be in the next round.
> 
> Cheers,
> 
> Hannes


