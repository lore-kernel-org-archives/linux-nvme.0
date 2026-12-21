Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6D1606A31A
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 06:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=McCRQSbA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pn3Dj0wj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=seylBXSypAgDqKXDgXUXRD6pygqSSQuIXaQfh4gnrRQ=; b=McCRQSbA8mBTdpjbjb/naRrGdJ
	n++R61Uwd0SZ1LibH1Oha28+C/YIqD/cMx2apw8cKjC5CKC8mmvr/NX5kiNujDXy9xV0A0dd0ayfy
	M3/IdHdeR2N+tGxfe7hY6YuRyTmDPURQ9FfTA3W4Lrku1ZMlcwL7BbSkyjNVJf9EEtjCyPSGBHSQT
	KCkQ13DiZJikYtPnxWGqrksvlmo8PSPmXYQJpsGsCDMLyOJCQjTzguKvXBNu8PfKZgptVE8s1uCQJ
	zg7ZclOgwBbR3O8J1FgHyjm57w+lSu1F3X/WcZgLoF/cV4EtgyFnXi4LQhre7aAswIyHCfYBJbF7x
	eWlkm3Mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWWV-00000007FG2-177B;
	Mon, 21 Dec 2026 06:05:27 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWWT-00000007FFf-0env
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 06:05:26 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f05b465cd1so21221315ad.3
        for <linux-nvme@lists.infradead.org>; Sun, 20 Dec 2026 22:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833124; x=1798437924; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=seylBXSypAgDqKXDgXUXRD6pygqSSQuIXaQfh4gnrRQ=;
        b=Pn3Dj0wjajaC2cYPHHIFpmOKWrZ2lU3PkwQUXWCspDnHqw2/MbPUdBIwd0o7zMWMpQ
         Hm26kM1juRwHTfV3/y0qZvJGraTGnfOxViAP0zYUzKSiIT99Ji+YlvnkVsg8o2+GyRv0
         TH6LoeyXAvFGlwwW5G79+BB55KvMmf9a0+Ia1vJrhw6Wan+Fl7XIqUvLfWefVy3OoX2d
         /i3Kw76KNvU8nIoUiu8UDITKWX29tFkommiwJ6URtm3An9a7FXNp+RFT8FyWTv+sDTn7
         mc/IbqwLZ+8zXjuo6gy35LJSXmmerKNcqKSm6uDuxYj5LgUIg6IzK8uJsAyS4ocMAHXR
         flFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833124; x=1798437924;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=seylBXSypAgDqKXDgXUXRD6pygqSSQuIXaQfh4gnrRQ=;
        b=VKlro0rIh+ZQ05t2si22yjbO+BlT+HlvrRPLnkOlJLWnyVB0u4eLf7hRyKFOsWUiHi
         Ydzli+ajHIqJA3qFb5sj3wOz22nhmp5zjpLJ/stzxirXINo87tySB/bTmT2JUFQPj3cL
         TSuvL/pUWkVy1WyyRPl64FaHGKiSziwOPH0mytgynoiJlRaAjBNetIhrQX2uLUeOmAvz
         tcHVlUnoVdUDjKbjb1+C61HHQawpL0MNd6yM4BSNbc+D5bwFsqKQWhQ78vTYnnEYCXmK
         Oh21APsraxFUfhqeIEaEohgbvXsnhyUk5oQm6p56iSVG2eYLnfDfENOTN/uhz572PuNC
         Oc5g==
X-Forwarded-Encrypted: i=1; AL+hErEGIF/Ty3U/eJ+HFZiepLui8U38B6gP4bIR360pfICEu3wbpOrosHBjJwG+tlNPHg90ueo9pJ7/t5uf@lists.infradead.org
X-Gm-Message-State: AB4q+uG0mfqp3KYhYiN0A5JDs6T1QJi7xsxtj/5eHdUplp/gMcv8XFIq
	Ev8kFJmv/zPXoLokqSdYHznb7t+jCkXVGFX/zXxQYM8WRHMpl7AJNW4S+0YhOMlmF4o=
X-Gm-Gg: AZFdTZfkDYW/xLG8ZcCyaRsZB0nYbJ2pUTIduvxvACbCfyVFHOTh5B9xLZFhnLalT3u
	xCIxHJ22C2uLK16Wi/UKf+2B2nT+zeyVAHdUxNu8Ag8XOThD321XUHAhnhnLe0NuO9tGmvAwFn9
	06ESxAgSu2Eldod/iKDi+s5xKWN0JhWFybKK2B2X6mXwBJTyi54v2MFAh0jFm/X3ck4fO+jaBiL
	b/vyGwNtDjx0n2Fvjk9lkBlnZcAyzseuQFftm11yHnuy/BHtdVVETf4S4wn8YTG/4Ey8+gMNP0r
	D7uo2SLUyEWjB+O9W1E9J/ViTifGtVNf7tArdjMl0W/RPKMMGn3Pe//cYDYNhUJt+DZ3fKETENv
	3JxZ+02SyLPxE6JqlF3/dhN/wVBk7P/gee/12zUu7MOqnDgWGC4OVZw0BNmv7XJOFznk/UC3AG1
	qlLeudPzWteDUbbtZwFD82GJcUjp8lPKweS+mLG9uOXENlQBaUVs77AhKT8b58IJQfSYMIntLQt
	WbPoqtgyfclmB6AZtz1X/iZxdvazAI703Pp9YHxUN3z8G5H8NHg9cEpVOFW2Xb8VWaUVxuHNRLO
	w1a8LB+XW/cAMccmeXF2pz24TiLVVczQ6/2m7Ug2uTLcsSbeJtVcsFkKELzBf381AHQ=
X-Received: by 2002:a17:903:1ac4:b0:2ef:ed25:514a with SMTP id d9443c01a7336-2f58d0feed2mr46379125ad.44.1797833123628;
        Sun, 20 Dec 2026 22:05:23 -0800 (PST)
Received: from [10.0.2.15] ([167.103.88.172])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm5552445ad.35.2026.12.20.22.05.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:05:23 -0800 (PST)
Message-ID: <9eeba4c6cc0d930bc4c212bd98b41f0cb66e8e77.camel@gmail.com>
Subject: Re: [PATCH] nvme-fabrics: remove stale keep_alive_tmo=0 warning
From: Martin George <martinus.gpy@gmail.com>
To: Andrew Stellman <bugs@stellman-greene.com>, Keith Busch
 <kbusch@kernel.org>,  Christoph Hellwig	 <hch@lst.de>, Sagi Grimberg
 <sagi@grimberg.me>
Cc: Jens Axboe <axboe@kernel.dk>, Martin George <marting@netapp.com>, 
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 11:35:19 +0530
In-Reply-To: <20261220142218.17779-1-bugs@stellman-greene.com>
References: <20261220142218.17779-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_220525_216966_F92A2316 
X-CRM114-Status: GOOD (  11.44  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 2026-12-20 at 09:22 -0500, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
>=20
> nvmf_parse_options() warns that setting keep_alive_tmo to 0 disables
> keep alives on an I/O controller, but it subsequently replaces the
> zero
> with NVME_DEFAULT_KATO. kato isn't 0, so remove the warning.
>=20
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with Claude Sonnet 5.5; I wrote this changelog.
>=20
> Fixes: 32feb6de4724 ("nvme-fabrics: fix kato initialization")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---

Looks good to me.

Reviewed-by: Martin George <marting@netapp.com>

