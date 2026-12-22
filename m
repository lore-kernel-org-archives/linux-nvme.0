Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE1A5606A31A
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 01:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2Y5gEVxx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QkI134iol98+mjl8evlFwzhV2tKsj97eqGQ2p0gEDVM=; b=2Y5gEVxxc2OI2Pi6VvwdldenTD
	Yu7C7oJfXkSaFMZtURRx2yoixRHXa1mTpT7Q2/3NemCiSqBLHBCSavLo+nVbSy+2AcRpWFZwBpXpC
	OKMJ5aT2913M39e/MwQ+gZQb7Zwb+01lf5zSjSmtOhdzZpBIPGZ0W6PA9sW5wjG1yjuuIZgJ09g6Q
	02SofcFkO4pR4nV5O53TxdG8dr3mZRfQzhavCiBSBHM0UdlRGa94aueRZfDgbJqk2zjLa6awvpPOF
	lGrKayaey4TYU90ecN0oNTqduD/6uuW/j+z/EnzuTOSBo2Fu+8fP9k7k2huDU7HuJ7Lj9M0NH1Emj
	gdID4YBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfoVf-00000009Q7C-3CxU;
	Tue, 22 Dec 2026 01:17:47 +0000
Received: from mail-yw1-f170.google.com ([209.85.128.170])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfoVc-00000009Q6o-3aPh
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 01:17:46 +0000
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b7e7436bbeso2740197b3.2
        for <linux-nvme@lists.infradead.org>; Mon, 21 Dec 2026 17:17:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797902263; x=1798507063;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QkI134iol98+mjl8evlFwzhV2tKsj97eqGQ2p0gEDVM=;
        b=Qa9N55S0h5DwB/gm81j+/7sdrRz5rXqnfLXcHYKKtrw/pGYZGgZ8VSL+/A3OTB7DSp
         hS4WmRQGic/eBT2TAAQ3SbNJuAs7qzzOC6YfoH5L3yxvCqSkoRrgs7DGdlHRLAXCXXvk
         qmGZ7XuspWV2SFYJtV8DEt3WYJfOQog5Ey2Dtyvk8NAGDkGxyrq0yTCKs5KQCNhwuRI2
         MT9f8vbiAIdNvRl3Y12kQ36UGaqASnrETaJKMag0wPlIRr9wyUPf4Nb2skYbdiUlOX13
         4t7l8/VkDAI15CUaR+UeD7uaoHG6+RhBUIPq4HjSktatpUnBiaelHdD/3J1kTwYU9/2b
         dmrw==
X-Forwarded-Encrypted: i=1; AL+hErFAAYZQN25dJSuC4w//vCcj/fpkeiV8y/hiPCGAYiz1OOpTAmiJ69PwBqJdGCtsrkihihc67NE+zAUo@lists.infradead.org
X-Gm-Message-State: AB4q+uHqpFey4bkT49UPZyqhwj0/lXaVpNUF6REpDcawvSXvQNUK9+cP
	YtY64+S4ippBIGpHvIOWnnJdPly50kBpE3qJTDRO/Fw95udLHMCNvaoTGzmmKf3j8k4=
X-Gm-Gg: AZFdTZcE0DYIxxdsAbotq8iOekAk3qNL34LL/9Sc+2L4oF1RU98ybRa2YA8D94SYzCm
	h1axgBXrJV6NWF9n5WzwzRMpViELLsa1Iukp2zVQvBVufVlgQlK0JaTcTSllwk/r4EXih9oZJ14
	VOK4M09KWErWkAtHGwG7X2qSawTjHM2T8Rk0sOMM1jYK+OtHb3qiV6jK0FBLwzzIve1YaSR7Lu/
	rqlCteupL7Pa+Gx7ByPGgC5x4hJuaJl1Cb8RNyIwIjPreTaun1PBF79x0UODvewyRkztuJ/g2C8
	IPQe+dR7JrFRFS7I+iq3eMT1oYYDe2plOj3QdIMBmhodT1OEKPHC2NHiuDQ/Kph0FSFHGVS6uN+
	RauZocLC/HNt2O1DRKE8WZmX6EWMKIREpkquVN4fZikTv94fiNOGvFs+O7gmpoAig1sJtGz0z84
	L+Ue5UYmAZ2vgNK+OwDL1KbHOrkl7pPj4U6pZVQIwZXwFkHctHRwSBf1T71jBd11vtgaveBhLrk
	joioZB0jETiihNzeG/xBBttUnedOoSXi1gabpfpWzK19VCXWLvmuuYn6NR67SjLm4YaZfcUFABn
	l4wvOvFTkUHaWtryUggte2F+0FPu8Tw4lK/vjqCT5HQkbgAoMZf8XpQOXV75CWNQXVyWZe0nVDX
	7IhPkmRnLoKC76rGi5LBruymdVmwByI0=
X-Received: by 2002:a05:690c:a20f:10b0:8b1:70be:d4d0 with SMTP id 00721157ae682-8b9192345a6mr778987b3.48.1797902262843;
        Mon, 21 Dec 2026 17:17:42 -0800 (PST)
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com. [74.125.224.43])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5d4b5sm41980247b3.12.2026.12.21.17.17.42
        for <linux-nvme@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 17:17:42 -0800 (PST)
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-681f48a0295so328236d50.1
        for <linux-nvme@lists.infradead.org>; Mon, 21 Dec 2026 17:17:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHaLj4AupHHGZjmhCUCVAWRgkZzJ8U3RkK3EmnLbHYvHpWUz51rW278khMhwXNICklbBVADnEURCDuy@lists.infradead.org
X-Received: by 2002:a05:690e:484f:b0:67d:a3f0:7d94 with SMTP id
 956f58d0204a3-6820e9a1297mr83226d50.4.1797902262021; Mon, 21 Dec 2026
 17:17:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221-nvmet-psk-identity-fix-v1-1-917fc58ced1d@7xz.dev>
In-Reply-To: <20261221-nvmet-psk-identity-fix-v1-1-917fc58ced1d@7xz.dev>
From: Sihyeon Park <me@7xz.dev>
Date: Tue, 22 Dec 2026 10:17:30 +0900
X-Gmail-Original-Message-ID: <CAD6jxUeYqwrvfOmUh6QZJphBfDDk__YDAji0Q_ZBaYWnEGE7sA@mail.gmail.com>
X-Gm-Features: Aa3M54pg0glZ-qV-fGVDI4YIt8eWcfCUJn3MH24MrtiFuccJiaH_vhH0t7_8tDE
Message-ID: <CAD6jxUeYqwrvfOmUh6QZJphBfDDk__YDAji0Q_ZBaYWnEGE7sA@mail.gmail.com>
Subject: Re: [PATCH] nvmet: check the TLS PSK identity against the Connect data
To: Christoph Hellwig <hch@lst.de>, Hannes Reinecke <hare@suse.de>, Sagi Grimberg <sagi@grimberg.me>, 
	Chaitanya Kulkarni <kch@nvidia.com>, Keith Busch <kbusch@kernel.org>
Cc: Hannes Reinecke <hare@kernel.org>, linux-nvme@lists.infradead.org, 
	Mykola Marzhan <mykola@meshstor.io>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_171744_932430_7818531C 
X-CRM114-Status: GOOD (  16.06  )
X-Spam-Score: -1.6 (-)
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Chaitanya asked me to post the analysis from my private report on
this list, so that everyone can review it. Here it is. The reproducer
is not included.

Affected versions
  Reproduced on mainline 93204efc930b (v7.4-rc7) and v6.12.122.
  Since 675b453e0241 (v6.7), the first nvmet-tcp TLS support.
  If the impersonated host also has a DH-HMAC-CHAP key, v6.12.122 is
  not affected (DH-HMAC-CHAP is still required there); mainline is,
  since fa2e0f8bbc68 (v6.15) skips DH-HMAC-CHAP on TLS connections.

Problem
  nvmet_tcp_tls_handshake_done() stores the key that tlshd used for
  the handshake in sq->tls_key. The key description is the PSK
  identity "NVMe<v><R|G><hash> <hostnqn> <subsysnqn>[ <digest>]", but
  neither nvmet_alloc_ctrl() nor nvmet_execute_io_connect() compares
  it with the host NQN and subsystem NQN in the Connect data.

  Result: on a port that requires TLS, a host that holds the PSK of
  allowed host B can send a Connect with the host NQN of allowed host
  A and gets a controller for A, with access to the namespaces of a
  subsystem that only A may use. The same works for the discovery
  controller, which then lists A's subsystems.

Conditions
  - CONFIG_NVME_TARGET_TCP and CONFIG_NVME_TARGET_TCP_TLS.
  - A port with addr_tsas tls1.3 and PSKs for more than one host in
    the keyring the port uses.
  - The host holds the PSK of one allowed host (for example another
    tenant of the same target) and knows the host NQN of the other.
  - The impersonated host does not need to be connected.

Observed on 93204efc930b, host NQN A with host B's PSK:
  nvmet: Created nvm controller 1 for subsystem
    nqn.2026-12.test:subsys-a for NQN
    nqn.2014-08.org.nvmexpress:uuid:aaaaaaaa-0000-0000-0000-000000000001,
    TLS.
  and block 0 of subsystem A's namespace could be read.

With this patch (on top of the I/O queue Connect fix v3), hosts using
their own PSK connect and do I/O as before, also with secure channel
concatenation, a configured PSK with a DH-HMAC-CHAP key, and the
discovery controller. Both cases above are rejected:
  nvmet: connect by host
    nqn.2014-08.org.nvmexpress:uuid:aaaaaaaa-0000-0000-0000-000000000001
    for subsystem nqn.2026-12.test:subsys-a: TLS PSK identity does not
    match

Mitigation until fixed
  Give each host its own port or target, or restrict which hosts can
  reach a port at the network level.

Open questions
  - The I/O queue Connect check was only reviewed, not run: a Linux
    host cannot open only an I/O queue to another host's controller.
  - I did not find whether the NVMe/TCP specification requires this
    check explicitly.
  - Hosts that use PSKs whose description does not follow the
    identity format are rejected after this patch. Is that acceptable,
    or should such keys be allowed through?

Thanks,
Sihyeon Park

