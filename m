Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D35606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 11:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NClPDZmC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKQpoCMe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c9vryEqVCzetkulNzXDXNRsK1Qr13QY6jhcy4DmMrdM=; b=NClPDZmCVMLZ81
	jIKqn3EdVOfRPXPgiJBJy6Wd1Uu/oL+1sfJeKOtoCowV+x8qA0tJkvlOPtf7h4yAjUMgpm0+DTxsH
	eoyDfNOrt7rFE6VbOad+p/wH8dRUYo3E0Hq79kLI7aoyJCU39egeoRwdCQN2wj67dM1oVTFri35pb
	OT0OVh4d9Gqa9LWG+FeIqCu9ndrTGwttFY0ZUneBQwlMSidOEqYVOFje/dipEHu3pAGb1CWW3hcPJ
	rNiPsj6N/Erkc8ppaI03bVQ0lQFqujYJzOrJIxsdQDPewQPU+iBq6zpoj1UfGK4pPRWMKZ/UokJQ8
	znhlWgGwNsXvLqbKYjLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyU9-00000000Wia-0Ppy;
	Fri, 11 Dec 2026 11:08:21 +0000
Received: from mail-yx2-x07.google.com ([2607:f8b0:4864:41::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyU6-00000000WiA-2lIp
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 11:08:19 +0000
Received: by mail-yx2-x07.google.com with SMTP id 956f58d0204a3-67da3aca3b8so280277d50.1
        for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 03:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796987297; x=1797592097; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c9vryEqVCzetkulNzXDXNRsK1Qr13QY6jhcy4DmMrdM=;
        b=PKQpoCMe4CW7cVj8jQgxRXRnMar3102NQbRasrVlE07fpzpyJaYkQzxotbJFt0I81o
         3B8kSXYsqKwge/v3U8r4ubK6wqVQ0jTw0P/oGh7/1Uw7HrORVLl1zlsDAG8afZoqnaYC
         L6H7KfLNu2u9E//Opo93f7W4X4l1PLoUj4UXavcxIZFicfrYp9zhRM+9g6Hod7+L3eBZ
         b+gsJ/SBcDE3w8VvjZt/QPWDjy97TNWSix1FRt0yF6WFLj/SDYaDSyoBTcETplDaycTG
         Lwwy+2jGO5//CbDCKfVQzB+wIlRJkMMe00XsF6U1cL+Squ305GUMbj+yv8u1ijTKrpNi
         eiTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987297; x=1797592097;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9vryEqVCzetkulNzXDXNRsK1Qr13QY6jhcy4DmMrdM=;
        b=Iuc1+i+yyWAKb57ZstlIG1yMYVHs7IQ0RRavqGY7xxCd6KSSoHZQ44ApuUUYlOVxA7
         PFFnv4WlpCcbAo2hOCME4M1jUlcUJ5fAHeqy7Yhn6KZmp6PNahlNvuq88FIbk8fi9jzF
         RvIhWBvU6PcchUrlIRGG0g4d2YbnTzaW2KPGJ/m1jECKDBY56hkEMTauiAvn0SW2WNEO
         hA87JHuFge0jbYRVPDkFzoi3cBQkvOO0KNB9BmrXVa1v7kl5YsdnugWuLFDdBPASMq+u
         WMNlNnOZ9MAjQlTt6SYLWEIB0ovyfuJ5vKTH37NsmAke9jM6SxvRnZ53EndxW6qjwede
         kJ6g==
X-Forwarded-Encrypted: i=1; AL+hErHEZiEbzMYWx1yAiR/uSET5aAMlIeflX6FL9fr3XziaWKKX5kTqvlWNyJcws4KWzs7i0CfsOlzksxmw@lists.infradead.org
X-Gm-Message-State: APuU4Z84EE7pRn64rZ4xS3Koh0z7rQ1Tv+wRyKsNt0h5tKTlULMBoED3
	4BekQI3gLg+QJHRUUhEHyDw/y11xTFCdEuIiIs1vQoa0EvTtNLwWm7iZ
X-Gm-Gg: AZFdTZdVmaahoGy4WHWy1mfBnUhSbEFqEjfCzlHrMCEL8B1oPeyAhYIX9K0ypyrRIGz
	UhCYl07/L3LGS0YiliRJHCaEWyOBqLBP0N2R6CFcaWtTdYfW7S9ont8HYuYjUBJo77l37dtoc0q
	7Ly1aZz9PgXhMhuXNXP4KvpMqHY8ttw5IDC6Pxj5RjTHdsqbLisz5X7NCSeLNMqi1hHoLBs5eYm
	MV8tlV23PLI4V6Ya58/SBYU08VQ4vCYRo81XNWRmzIs1Dz0xaM4e8YNv7dGfl0fpsjeeIvzRmPS
	WhyRUIgpyYlWwSP8oVmoP6ObRlMiCIANl/s7KRPAMrYm0BerRp4wUY/Ofq6E/EuyAwbRTiAiC/C
	CYd96O+oTdxysrf5fT1YPHFKycWd1KjSi8Q8TF2dkFiC0Ltetc7ClIzuwRYxlNWnmoKZ1XuCpVs
	kSHjJYTbEYLiwxommxzhT3Ed4O7zkPk+yS2ZeIEjglbpeRjS8PIpQI+0gp4suJ4UACChIA9eIi6
	7hGoQRgfNhhzSgbPvqKnVxCjgvdr6QodEkE7Wni26tEISJWgrWoyQ/Cgwf/ni0/J4LU/vCk98K8
	CNOuhLY/JzoHtFj947KCBcTIlWtphXrOupk=
X-Received: by 2002:a05:690e:43d3:b0:67d:a6fc:6ba9 with SMTP id 956f58d0204a3-680501f7f35mr813154d50.106.1796987297116;
        Fri, 11 Dec 2026 03:08:17 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050aec61esm1072184d50.10.2026.12.11.03.08.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:08:16 -0800 (PST)
Message-ID: <0cb6c36f-90cb-4bd2-a302-d12af9761b4d@gmail.com>
Date: Fri, 11 Dec 2026 06:08:16 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 00/15] nvme-auth: switch to use the kernel keyring
To: Eric Biggers <ebiggers@kernel.org>, Hannes Reinecke <hare@suse.de>
Cc: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261209034938.GE2380@sol> <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
 <20261211022427.GA2514083@google.com>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261211022427.GA2514083@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_030818_735063_2F69384E 
X-CRM114-Status: GOOD (  14.82  )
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



On 12/10/26 21:24, Eric Biggers wrote:
> - For external rotation on the host, userspace can scan sysfs for
>   controllers matching the rotated key and write the key serial.
[...]
>   The only case where keyctl update avoids touching sysfs is if you
>   wait for controllers to reconnect on their own.

That case is the main one for us. A path failure or a target reboot
makes controllers reconnect, and each reconnect authenticates again.
If the kernel holds the key, a rotated key reaches every controller at
its next authentication, without any action from userspace.

nvme-keysd does not know which controllers use a key, by design. It
only loads keys into the keyring. nvme-discoverd creates connections
at any time, so a sysfs scan by nvme-keysd races with new connects, as
you wrote. Holding 'struct key' avoids that race.

So I would prefer that the kernel keeps the 'struct key' reference,
as Hannes proposes.

> - ".nvme" key description lookup should be dropped.  Userspace can
>   resolve descriptions to serials.
[...]
> - Overloading the host's dhchap_secret and the target's dhchap_key with
>   serials, descriptions, and raw secrets creates parsing ambiguities.
>   Separate key-serial options like tls_key=%d would be much cleaner.

Both are fine for us. libnvme will resolve the key name to a serial
and pass it in the new option. The new option also lets libnvme detect
kernel support.

> - "dhchap" keys should be write-only, with no ->read method.

Fine for keys loaded by nvme-keysd. nvme-keysd never reads them back.

> - Key lookup should use lookup_user_key(serial, 0, KEY_NEED_SEARCH) so
>   permission checks aren't bypassed.

Agreed. nvme-keysd will then add search permission for the key owner
(KEY_USR_SEARCH). By default only a possessor of the key has search
permission, and the connecting process does not possess a key that is
linked only into ".nvme".

Martin

