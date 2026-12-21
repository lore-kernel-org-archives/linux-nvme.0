Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997AB606A687
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 13:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OdUYwM0U;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBzrP2+l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2F4jZcdhG6AXoKkP8UtcinKJSh5w1AIoxtSP2snJStI=; b=OdUYwM0UImFVD+
	scgOHcs8LFbl/tgfBNvprPAGVw7UX+IT10CNSk7MEJAH0dqjRbMKN2Q/vhnBfp8a+NsQyC3W703EK
	+HsKsBPmDfFvI1npkm23K72Eo5B0BmQJQxUELX/cF543CYMf9pxIpo7nlX/QE6E0d+JmM0rEW6Tqr
	XRQGhUcnoaJ+lF84Sz1n3goGwoluw7+bSDi7L79YKiXv3YmCiNm8cFFH9HM6Mrnolf2/O5mC5i7Ub
	f2LTI7lEZ5brBeJIHUfuolJAqi31sZs/mdPkK/T5Phgct63/pDhDJA1IMlOvXXqEZRYO0oSP+v9gU
	eGHIIBm9XL0DE4cfCgRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdWL-000000089Lt-3V3w;
	Mon, 21 Dec 2026 13:33:45 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdWI-000000089LH-0KzQ
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 13:33:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0B25661EF1
	for <linux-nvme@lists.infradead.org>; Mon, 21 Dec 2026 13:33:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A162C1F000DC;
	Mon, 21 Dec 2026 13:33:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860020;
	bh=2F4jZcdhG6AXoKkP8UtcinKJSh5w1AIoxtSP2snJStI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iBzrP2+lo1H8K1+MvykE9T0F77bbY8i4bwFYTVWnRwjwS1iPsY5P+2ITX/gBrmD6j
	 HSaBE6jaHPkO1TUULyFgjOzIaSC7slOLRF7nqmUYlsCaoUfi1y8VjIcfMGh3p0Hhh4
	 mNLjB6rHIF0KrQ/9BWWvqQuyBS2/JVGa9YkkQWSHAXs0e8itX+S/W09JZzhYEgaF0I
	 hq3gclMJdwmouJJypelcnHwZtBq57kh9U9p/BN7E/bQGpFXZhADKcYFlDJzCOHGD8T
	 e8Zl2S8fqGw5dwrtXSJMMygtwxDfrRX1Uqx2yZ66PlPV9Idmcm5hDZUkGNlSP4VStr
	 bB53duD149HGg==
Message-ID: <sashiko-outbox-281703@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] nvmet-fcloop: unlink a local port before
 unregistering it
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261221132113.1887818-2-sashal@kernel.org>
References: <20261221132113.1887818-1-sashal@kernel.org>
 <20261221132113.1887818-2-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 13:33:40 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvmet-fcloop: fcloop_lport_lookup() destructively unlinks from
  fcloop_lports
--

commit 0169369ea89a9cf0ac6ce8035157777fd8286db1
Author: Sasha Levin <sashal@kernel.org>

nvmet-fcloop: unlink a local port before unregistering it

This commit unlinks a local port from fcloop_lports under fcloop_lock
before unregistering it in fcloop_lport_lookup() and fcloop_exit(),
preventing lookups from dereferencing a freed nvme_fc_local_port.

> diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
> index 8cb26c436e1a7..eb80738298072 100644
> --- a/drivers/nvme/target/fcloop.c
> +++ b/drivers/nvme/target/fcloop.c
> @@ -1316,6 +1316,8 @@ fcloop_lport_lookup(u64 node_name, u64 port_name)
> =20
>  	spin_lock_irqsave(&fcloop_lock, flags);
>  	lport =3D __fcloop_lport_lookup(node_name, port_name);
> +	if (lport)
> +		list_del_init(&lport->lport_list);
>  	spin_unlock_irqrestore(&fcloop_lock, flags);
> =20
>  	return lport;

[Severity: Low]
Should fcloop_lport_lookup() unlink lport from fcloop_lports while keeping
its lookup name?

Sibling helpers fcloop_nport_lookup() and __fcloop_lport_lookup() only take
a reference without mutating list membership.  Although
fcloop_delete_local_port() is the sole caller today, any future caller
expecting a read-only lookup would silently detach and leak the local port.

Renaming it to fcloop_lport_unlink() would keep the lookup contract
consistent with __unlink_remote_port() and __unlink_target_port().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221132113.1887=
818-1-sashal@kernel.org?part=3D2

