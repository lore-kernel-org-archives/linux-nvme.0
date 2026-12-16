Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84319606A32D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 14:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rphlcSgN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZjM4fF1D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=F63kTBaUmvXA4fbEHvdkjshbASS25zMbmAGKBSv/6n4=; b=rphlcSgNf4xKEr
	Tvxh5mi5x06rBi1nzPyqG6hMsj9CW8oCVlQ/ELZ8czpMG6isXUfYQvQVnM8gukk5AvZPdlKFzgrZZ
	fVtm8MAY0CGu45vAva18Oi+mqRhqG0rBM9gfB7R0ZsdMsX7b5Bs2OUT3vmQagw5jsXc/O1FGIhtRg
	lUiWReT2OO3V/Qo7ougvSTnGfJcR29ALIvTrrgjPn1qO8dzNBwepZ2lAtZSjzIbG8WESqvnr/LgcJ
	1T7OaTLZPIqtsvyB3v52wRjtfMTIMEayizOA1ugIIsG2qKcWsz6eI06LjBmVQ/4Mn3RyUa2YFk+Q6
	W1xhfBE+MhoitT/OqtVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqFh-0000000E410-0aJX;
	Wed, 16 Dec 2026 14:45:09 +0000
Received: from mail-qk2-x09.google.com ([2607:f8b0:4864:34::9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqFe-0000000E3zy-2ZfG
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 14:45:08 +0000
Received: by mail-qk2-x09.google.com with SMTP id af79cd13be357-930f7b1eb68so182792985a.0
        for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 06:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432303; x=1798037103; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F63kTBaUmvXA4fbEHvdkjshbASS25zMbmAGKBSv/6n4=;
        b=ZjM4fF1D0EzaC1CURw4jvM7QZBJejPFr2ngd0j1tGywz8l+QftT5c3FZFuu7pU7jgU
         02iiS4rJeuOn985SErN5rI9khlIKQ7xHoah14dHCFr+caCr5JMOPqTqrw/gq8x3qDwR+
         e3fd61Ivq9MmqNhNpDUC+3tOVO9h8z1YB0BQkj8HhmcIq9G1PQM59DxxJ137SqQ7C3PR
         jNLp4jyx3NHsMlfLnLjNNXa52AmU+iWEH06eOw5oa1306cV1eta0Qo9U5LKaLKhDRAbb
         pUWZR1KC5dNCADokekGA/WIQx0cYckncYqC1iv70nJMuv7Wk27Q31vVADynPzdxR9IzM
         fK1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432303; x=1798037103;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F63kTBaUmvXA4fbEHvdkjshbASS25zMbmAGKBSv/6n4=;
        b=mMkMlmDEir2mgDYOGIEFYSs5tB9ZhcY9O3cKhA0D6nSW+NKMNKiIkrGp901KWw1iKi
         /j3Ov5ypANCenvkdpeYN7rKDInqYWP9a1xCP3CSjKJpiUahFvJeuQPD5BmadekwrjlJT
         8A2nLQ2+H+DS1d79D2XAEY9KT8MFjMZHW/Nr1tLqor9FV9zADIfqm+B920W9IeJDd3Hb
         Um/u29wcvQQZShXXbHSKHXfn4xzSaIUk9g8vegUUyxko15YddEwBr9jnbZ71yDUkfo9z
         xxx8i3LW1EZUIYiuMaFbeIK00peq46Vs7aeL5gQwAylK4gg2++2ewJoEH0+m3uNoDhZu
         YgPA==
X-Gm-Message-State: AB4q+uHefyynjgMVF6Pe0iVhKUksAX7MwmEIS5SumSnS5OYFEGw/wtAH
	XwLe9ptUCfDoV5/67m/c0k4oux57YV3uDPuf0PwAEHDJsoAfa4xOR+Ib
X-Gm-Gg: AZFdTZfN5S7x93TKnGlWgtAW6rGHxNZaLh+WmHR/rmlU8ypQAim10p/iPkagPK18H/p
	5vSW7d6HBKkd+xB8hQ8Gm5OBduXmlYdpm6enlq7fFBOloyivTm5GnPs5CNceHGwUArv16Y5mMVx
	xY6CvXQU9XXhHX+/KJw1QgyWLKgkdVajLpuA+9SuzD+Cbw6e0N9olOnVtw4gOLbUgDf0YetvXBl
	h7+L7Z3HctnusCx9xe4n8tUhO0SKWwLghy9ZzDCZ/bSLFq5rElEIg+fWkHkdOdQ142J5aYAw8wE
	uMXNoKqvKOaaeirNBxGR3ZlWlG0M6k7QBEtyJwiaUYzTgvHvHZ7/XPRxVv2Bl/9igzdWHB8A/S0
	kGzbQGkIyeCTGbZ+9yA4eJWSGKCNHvdPR9a5Rn3qu0F8zUcMDQDqAMSB8ensXobrS58G7LtrUuu
	Jp9UpZ7CLguMqhTYjkA7j2sTxQx44Z6LEgMXfuMGt5q98o97NrstA8UUfWp3quUOXmv60kX/a6Q
	D9gpuXUC+Y8bkouni7Pnjy0mQsBaaSP+lOahACvc+cIp3S0bVlOvtgVrXiBFjPCrbeoaGiyA1y5
	sK5EN492Tn0VHsvBmr9bIq9vFf2oZ8bOSGwKbPw8HkATWRWJlFvBTxJQwA==
X-Received: by 2002:a05:620a:294c:b0:94c:9a22:732b with SMTP id af79cd13be357-94d80ee6908mr390725485a.65.1797432302762;
        Wed, 16 Dec 2026 06:45:02 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3aa7f91dsm193442185a.2.2026.12.16.06.45.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:45:02 -0800 (PST)
Message-ID: <68e91edf-4b52-43f0-830f-75f6fc30785b@gmail.com>
Date: Wed, 16 Dec 2026 09:45:00 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 00/11] nvme-auth: switch to use the kernel keyring
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Hannes Reinecke <hare@suse.de>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_064506_665308_55B561F4 
X-CRM114-Status: GOOD (  18.59  )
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



On 12/16/26 07:04, Hannes Reinecke wrote:
> Once pre-populated keys are used the keys themselves
> cannot be exchanged; if a key rotation is requested the keys themselves
> need to be updated via 'keyctl update', and the key serial needs to
> be written into the 'kxchap_host_key' or 'kxchap_ctrl_key' sysfs attribute
> to start re-authentication.

Hi Hannes,

I tested v9 with nvme-keysd, on a kernel with KASAN and lockdep. I
added the kxchap options to NVMF_ALLOWED_OPTS, otherwise the connect
is refused. I also applied local fixes for two other issues Sashiko
found: the uninitialized 'ret' in nvme_tls_psk_validate_key() and the
missing NULL check for ctrl->opts in nvme_auth_clear_key(). My tests
do not exercise these two.

With these, the host side does what we need:

- connect with kxchap_host_key and kxchap_ctrl_key
- nvme-keysd updates the key, and the serial stays the same
- the next controller reset or reconnect uses the new secret, without
  a write to sysfs
- writing the serial to kxchap_host_key re-authenticates at once

Please keep this in v10. The text above and the ABI entry read as if
the sysfs write is required to rotate a key. Could you say there that
the write is only needed to re-authenticate immediately, and that a
reset or reconnect always uses the current key contents?

> For the target side the configuration interface stays the same, only the
> 'dhchap_key' and 'dhchap_ctrl_key' configfs attributes now accept a
> key serial, too.

One more point for the documentation: the lookup needs search
permission on the key. With the default permissions, only a process
that possesses the key has it. Writing a serial to the nvmet
dhchap_key attribute from a root shell fails with EACCES, until
.nvme is linked to the session keyring ("keyctl link %:.nvme @s").

I tested DH-HMAC-CHAP over fabrics only, not the TLS changes or PCIe.
I will test v10 and send my Tested-by for the patches I cover.

Best regards,
Martin

