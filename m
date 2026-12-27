Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2C3606A31A
	for <linux-nvme@archiver.kernel.org>; Sun, 27 Dec 2026 11:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tktl+X3E;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B36vTaUc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1XaOXe7qTW4OS53Zzdn8i0l9yQAF342wz28H1DVJKZ4=; b=tktl+X3ESi+s0Y
	k4/4kxVSQ7NlSd8KKRTyRcBKBhlYFH3NqAcaEhr+PgC0yAdsH86f+/pwmDpb9rzBAGVrVq9FprEom
	2eNqs1e/xVyQRUiuGHlsaACDY3CaDWJ7A16QVHgXsOOdj/6VAj40GrIqRj47UcAdg1jL8Lsgf4hDH
	y1R+WxJ9m+K3fdZlydIgd2+0LsZ81BrI6jmco/w+tD98TBhqXyXOcqtUCRXaMfQZ2HUeFo3SAxFgw
	1k3+KACNMC/6vCV7+YXPoD2/6awraPj3qycUQZeeJC6VEB8etMLrQSoI9lVCREw7EJbZvC3qwINAm
	my7atrREVapIkUZhowRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhmd7-00000000d9x-2TUk;
	Sun, 27 Dec 2026 11:41:37 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhmd5-00000000d9n-0wu3
	for linux-nvme@lists.infradead.org;
	Sun, 27 Dec 2026 11:41:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 57287609F5;
	Sun, 27 Dec 2026 11:41:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F239B1F000DA;
	Sun, 27 Dec 2026 11:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798371694;
	bh=1XaOXe7qTW4OS53Zzdn8i0l9yQAF342wz28H1DVJKZ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B36vTaUc8rKEFDc9k+e7cy8vMcLXZTRlTvzscVBlUuQA3kPf6mUIaLt2X7Gog5Xc/
	 qdhHNTn+0LlFFKJgppfep5n6MjRSYY/35/jhwLfBx/ZivBGp37lmB2XtobIVXuOvFU
	 9RCnqcij+gH2Lzdu5AtozgE9T/f8Z/mOcK/e2389rBT8SLwb4S9rxKGYN1CbWXs5zf
	 q0mzdTxDVmc386iiIIEzzUcKdsHYvrYhPqn0tYsBQWtcqQsR2L0Pw555yEpY1/u/zM
	 EW3wLRTD/UJH4Q8R1G6V8FF69md1omaqF7E+KbjklI/QfrFtzm8JaliJtQ6K4Y9qDu
	 F5aqP+AlZ0F1Q==
Message-ID: <sashiko-outbox-289554@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] net/handshake: pin consumer module across TLS
 handshake callbacks
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <179828528297.375.9735988549923111688.nvmet-tcp-tls-teardown-v2-1@b4>
References: <179828528297.375.18240648583500908070.nvmet-tcp-tls-teardown-v2-0@b4>
 <179828528297.375.9735988549923111688.nvmet-tcp-tls-teardown-v2-1@b4>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 11:41:33 +0000
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net/handshake: missing Fixes trailer on stable-targeted bug fix
--

commit 19a90dd003b707975d6ba0d00c042876886dca22
Author: Bin Luo <luob87709@gmail.com>

> net/handshake: pin consumer module across TLS handshake callbacks
>
> TLS handshake completion callbacks (args->ta_done) run in tlshd's
> preemptible netlink syscall context.  When the consumer is a loadable
> module such as nvmet_tcp, unloading the module after cancelling or
> draining handshakes can still race with tlshd returning out of the
> completion callback and unmap module text while it is executing.
>
> Add an optional ta_owner module pointer to struct tls_handshake_args
> and an hp_cancel hook to struct handshake_proto.  When ta_owner is set,
> take a module reference on submission and release it from built-in
> net/handshake code only after ta_done() returns, on successful
> cancellation, or on error/destruction.
>
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

[Severity: Low]
Since this is a stable-targeted networking bug fix, should the commit
message include a Fixes tag for the commit that introduced the TLS
handshake API and tls_handshake_done()?

  Fixes: 2fd5532044a8 ("net/handshake: Add a kernel API for requesting a TL=
Sv1.3 handshake")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179828528297.375.18=
240648583500908070.nvmet-tcp-tls-teardown-v2-0@b4?part=3D1

