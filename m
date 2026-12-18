Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CFB606A685
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 14:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VVMVAxEM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wFV/Xv2Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2VhW+zTR+pLaExcV7VZ5L6NjpOhxAKoENTHN4JPb/z4=; b=VVMVAxEMz6FIk9
	awFvvMaHolWL3u541ONzPSfXmFrfkFaFj+Uxn0mYjGDKp6zoaKrj2TuhyYMqMawcFcygAZz7i6ceO
	SpJLN+bRYV67EzTyshTUt6AI748nng6r5iRy6JmRfDpnoQeHbv9EPbEyHdLHe5Y0yIPHgw7A28wdZ
	ycULIjkJgR/REwwARqs+QEaV8z8QI4qMP9Ng713+DPN6ptk5V3t660nPXtjBzhpw+g8UPNoPkwbEP
	YKZFlIGve6kH4IMMnq5Mq0d1njDeHLbnyWtQ64FzQwPeXMrNXm8WkAAhRmj6sn7Cw38z5SIm9sbVa
	P2yt3oYuSmf1xNj58YTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYZl-00000002iIM-0KEv;
	Fri, 18 Dec 2026 14:04:49 +0000
Received: from mail-yx2-x07.google.com ([2607:f8b0:4864:41::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYZi-00000002iI1-3K3M
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 14:04:47 +0000
Received: by mail-yx2-x07.google.com with SMTP id 00721157ae682-8b72a042330so5691847b3.1
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 06:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602685; x=1798207485; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2VhW+zTR+pLaExcV7VZ5L6NjpOhxAKoENTHN4JPb/z4=;
        b=wFV/Xv2YqUygFl0ITtejauewH65UGz66qLxOZZ6nBNCYxHvWHyFnFSOPLwB5zhaf97
         4WP8ZldBt8lRcJlIivaF8cYssfzzeNB28kaziznIaqtgDxj130TQ5R44YU/ZfaPted0u
         QKzWIQINsPc8lLXIOdMrm573NTCiaNjzD1iVZgdZrDUxCMdkcVLpypNh1jj3RydcvMZ7
         ZwFOrOPhBRh/WlquzG+rCenTmhB4+ShfOO4hksJTsVsk4Tf88JrHW7l1zYK4XqHZm6JE
         LfupwC+9lH+iQDGG/mwUBWdiyKwPov4Wa1qVbo6II02izOwU7HvDccnInvQ/X9JG8CY4
         jYrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602685; x=1798207485;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2VhW+zTR+pLaExcV7VZ5L6NjpOhxAKoENTHN4JPb/z4=;
        b=TLccVPjHrPy75Py35BY2IleuUfKjq7eNLM9206Dd2aZNkwaOtXukWo27ED1ZUMp3pF
         fnyXjgzR1bjVKasB5rBLQvQka6v/gYhkGw732zx9kWs590qmA8fQuE8a6ZHcW2uSZXhS
         AgstkSykSuVAUbUuaULawnljpCzX8Qb98lKOC1eGqQE8WTAEgVrvKVnvOayVN8QmxRZm
         Z4LHIxEBczx28E1Aw1lQ8iaPl0kZ+YhSHxNwo28fCrNm1zFiulo/iB9BtgDMsvI096Bk
         b400bo4/XvrLFX9Pi6AhzWmnApxvewZWkN/tVdEkF6TeOtjPc9+Jqcsrxl0iURvK6OhQ
         qKpA==
X-Forwarded-Encrypted: i=1; AL+hErHumeMx2uMRegLjmh7n67iNUR6dlqiSYFRDRK8Q3/X62hVN4o3P0XNTr0Lv6PQJ+Uhcwn91ZsCk9qz6@lists.infradead.org
X-Gm-Message-State: AB4q+uHDd8GuFInkJtnhXgzasU7Tz9EjFjatK8JwgxzLBB6jM9jP++nT
	8PBqGfQyj+4TERXJHX8DFeuB+KKwtGCVMFSalVrbvY9tR5HIZjJ2+0JM
X-Gm-Gg: AZFdTZdtRZ7npt4hTYgOjufanq2TbG2716PkbXE8XUAvb01evpasXI1fnfA5oHy8GZ5
	TheEs3Lh7d7DuJTh7CC/iqBVXGQYN6h+QRXNGTU2bxeb6ucMGEXTGkKdz8JaZJLmytny0zAU1WI
	9F17D+ECA6cNFsTIH6MajXPcprlDTFmOVrfx413nAotEx7Ax/MnNSRqogi2Yq8G0L0Z7JGg4GNo
	mWHIyFgadoxR0EkwgjvCsvesLKVo4ISwmWCS81zK3HO38OB5kthw+DzTU/8vkFSKDzIF8rPI+Jv
	CMKCw9rX+ZOn6YmRPUtwVbOCJID9XTebDhrCKpoCYRlfU/rJpG33xz9GIn/QyEZKCghOBQ1Dnkf
	xGuWOiQ2uATODOWIMJZw9f8JSfWsfz9gceVk63ejySFGb4WsRQ0vxdclrvsu5kq/Gh4oW7GoVZl
	ZdUmkyfrc22U/BbuuICR0CGaSZKkDGkL6ZWbertUjUtflXxSbqlnjf8u2o67y8rXSyFjpDtkDZA
	bkVN07ETAirsIxdSQPmGHR5VIPTG0p/WF1OTo8FFacDc87oCOiI1rVkjEOcZzkRQXIOkrDkDNOf
	8qFfAiEGFDngN+/jxgkDaYa1R5FG6XcqPaPBJPrl8BzB/UFuPOT6MQAo14Vr0RitOzc36d/c4nb
	r0GLh
X-Received: by 2002:a05:690c:a08b:b0:8b5:27f1:6889 with SMTP id 00721157ae682-8b7d89e929bmr19481777b3.30.1797602685508;
        Fri, 18 Dec 2026 06:04:45 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a843394asm54257787b3.13.2026.12.18.06.04.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:04:45 -0800 (PST)
Message-ID: <1f533a4b-aa21-4afc-a17d-73f92afae3bf@gmail.com>
Date: Fri, 18 Dec 2026 09:04:44 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC net-next v3 3/4] handshake: pass the traffic secrets
 in the DONE command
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
 <20261217-keyupdate-handshake-rfc-v3-3-e45efc101fde@gmail.com>
 <sashiko-outbox-277785@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <sashiko-outbox-277785@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_060446_880617_04AE2FB9 
X-CRM114-Status: UNSURE (   8.99  )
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
> Does passing tx-secret and rx-secret over generic netlink expose
> plaintext traffic secrets to nlmon tap listeners before
> handshake_nl_done_doit() can wipe them?

HANDSHAKE_CMD_DONE uses GENL_ADMIN_PERM, which needs CAP_NET_ADMIN in
the initial user namespace. An nlmon device sees only the netlink
traffic of its own network namespace. A user who owns a network
namespace through a user namespace does not see the DONE command of
a handshake agent that runs in another network namespace.

WireGuard passes its private key the same way (WGDEVICE_A_PRIVATE_KEY,
also wiped in place in wg_set_device_doit()), with the weaker
GENL_UNS_ADMIN_PERM. Keeping secrets away from nlmon taps would need a
change in af_netlink for all users, not in this series.

> Can handshake_wipe_attr() mutate a shared sk_buff data buffer while
> another context is reading it?

WireGuard wipes its key attributes in place in the same way. The wipe
reduces the time the secret stays in memory. It does not protect
against a privileged tap, see above.

> Can traffic secrets remain unwiped in freed slab memory if generic
> netlink rejects the message before handshake_nl_done_doit() runs?

True for messages that fail validation, and for duplicate attributes.
The sender is the privileged handshake agent, so these are its own
malformed messages. WireGuard has the same limits. I will not change
this in the series.

