Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C370606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 03:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1POULjQQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+xduoF8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+lGe+DlYWKdVGBePoCaUyUQwATznAQy+7Z2OU6BR/1A=; b=1POULjQQEBN9j7
	fRF/9KFYx9YieV4bti0Q9EVqnU+QzguNJfZDDSrRMO9mah3sRFH+SEaxw6MkS1RyFVw4NhOTO121v
	mPUgRGQkoIcgh38Q6Q7E7fNlqWV3Lf67yWwqbNAA9kqe7NPk3v44xQSUnNrt5navZoOqR06JQYDQg
	Y3HGr/aJnWAZzNoaxzldfB5X0A4/QDdAn5uxWG9qMFQSHrMgj6/oYhjC/+JP6UMnD79tuxabCxUxK
	YMlivxS1jeuYI8ncaoETQAKDVUbjgdwHN9p/Btv5Hj1ij6cOtYmhiGzDRBjPRb1CEJPwq0ZFVKLe0
	xVpRgLPG3wnrjWwlL2hQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDsw-00000002PX3-2IHf;
	Sat, 12 Dec 2026 03:34:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDsv-00000002PWP-0HJc
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 03:34:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2969660F73;
	Sat, 12 Dec 2026 03:34:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB4A21F00936;
	Sat, 12 Dec 2026 03:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797046495;
	bh=+lGe+DlYWKdVGBePoCaUyUQwATznAQy+7Z2OU6BR/1A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D+xduoF8RzZKZs+5cIyQxgEsRtVchuRJgLsvpmmh6aIAwplDMVDloeThlpWfOSL2l
	 Qu4fIITgVIGdbN2zjeuJR6oL0xoPTqKMpBjvRbHUNer7YSCShC1HUVKsGurjBkRCaL
	 YAE3blQ2xU5PJS6pKhAtEQcjYV2SnY9wk2JiCWhwdAuuWTFeh4u86RF3L6zmOzvhpK
	 Rz44GBWRjkzEv4C+sdFkNNfgMUpLYTsJikRAkrz53VnfcjhmfnKIHU4f+mwLTtUaiT
	 Tq2IOTNuTGQBFssCrZnmqoHcE8ptd72Sdko1sNs8HjuBQme/W4AerbAj5LuhP89QZ7
	 YbGWpzgl3qYqA==
Message-ID: <sashiko-outbox-264940@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet: reject TCP ports with TREQ required and no TLS
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261212032433.8960-1-bugs@stellman-greene.com>
References: <20261212032433.8960-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 03:34:55 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvmet: TOCTOU bypass of TCP TREQ/TLS check across
  request_module()
--

commit 6279597e2a54456e5b7d36b07550e5182b246445
Author: Andrew Stellman <astellman@stellman-greene.com>

nvmet: reject TCP ports with TREQ required and no TLS

This commit updates nvmet_enable_port() to return -EINVAL when a TCP port
has TREQ set to required without TLS 1.3 enabled, and documents the
requirement in Documentation/ABI/stable/configfs-nvmet.

> diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
> index 4a8c1b989f5bb..8294ee754d883 100644
> --- a/drivers/nvme/target/core.c
> +++ b/drivers/nvme/target/core.c
> @@ -322,6 +322,12 @@ int nvmet_enable_port(struct nvmet_port *port)
> =20
>  	if (port->disc_addr.trtype =3D=3D NVMF_TRTYPE_MAX)
>  		return -EINVAL;
> +	if (port->disc_addr.trtype =3D=3D NVMF_TRTYPE_TCP &&
> +	    nvmet_port_secure_channel_required(port) &&
> +	    port->disc_addr.tsas.tcp.sectype !=3D NVMF_TCP_SECTYPE_TLS13) {
> +		pr_err("TCP port with treq 'required' needs TLS 1.3\n");
> +		return -EINVAL;
> +	}
> =20
>  	ops =3D nvmet_transports[port->disc_addr.trtype];
>  	if (!ops) {

[Severity: Medium]
Can a concurrent write to addr_trtype bypass this check while
nvmet_enable_port() drops nvmet_config_sem for request_module()?

When the transport module is not yet loaded, nvmet_enable_port() drops
nvmet_config_sem for request_module() while port->enabled is still false.
In that window, nvmet_addr_trtype_store() can reset tsas.tcp.sectype to
NVMF_TCP_SECTYPE_NONE while leaving NVMF_TREQ_REQUIRED in disc_addr.treq:

CPU0                                 CPU1
nvmet_enable_port()
  treq/sectype check passes
  up_write(&nvmet_config_sem)
  request_module(...)
                                     nvmet_addr_trtype_store()
                                       down_write(&nvmet_config_sem)
                                       port->enabled is still false
                                       sectype =3D NVMF_TCP_SECTYPE_NONE
                                       up_write(&nvmet_config_sem)
  down_write(&nvmet_config_sem)
  ops->add_port(port)  <-- enables TCP port with no TLS
  port->enabled =3D true

After re-acquiring nvmet_config_sem, nvmet_enable_port() reloads ops and
calls ops->add_port() without re-checking treq and sectype, leaving the
port accepting plaintext connections while discovery advertises treq as
required.

Moving this check into nvmet_tcp_add_port() in drivers/nvme/target/tcp.c
(or after the request_module() block in nvmet_enable_port()) would close
the window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212032433.8960=
-1-bugs@stellman-greene.com?part=3D1

