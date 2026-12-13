Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37425606A31D
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 21:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p3crOYTG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/tOU2l2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Zw+Uylcq1mCPkkpFv0J+nB94rpkCQT7THVfk4SA/4Ak=; b=p3crOYTG5MaWd/
	uw/9dbB1S29+h+vT6sC9PsEaOmWIoCOVkqeoN0dh30YJ8y42uVbF1Eb3GLVYbDFZudf0FXonPEB5l
	LjqSCjI5PFDMW1RZHbTwVzXG6v2itu/OU8SDzjscn0eKX9WDcQjDHVyefbM4hiCdROFo9+jMZSZgv
	myXdM53IiHdH5/wX8jcGqvPB2aCaCKdBE1toX3ulqfBwLDY3GfXzX9ETwuEJik7GZy12IV40wHv7g
	FHvwIMguqolgZeAUpP9+USeTNImIA+w9xc8+618AZ4lSl1CM4MnmNfJrlaOuVwQBAg3hi8c/Wk0JB
	WOZgQGPnP3UFA2hYi9+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcrQJ-00000005md3-15y6;
	Sun, 13 Dec 2026 21:48:03 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcrQH-00000005mcj-3VDk
	for linux-nvme@lists.infradead.org;
	Sun, 13 Dec 2026 21:48:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8248240C3E;
	Sun, 13 Dec 2026 21:48:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D45A1F00936;
	Sun, 13 Dec 2026 21:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198481;
	bh=Zw+Uylcq1mCPkkpFv0J+nB94rpkCQT7THVfk4SA/4Ak=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=i/tOU2l2jcsOEWeZZwhxi/kx4IHelnc66qcCUtWfnQIwnwkEvgZuCNuJtYtwlaIAu
	 sA/wpk+3uLCU8+nlSiUJ07L5Y885ojKQYyRmo0qkbDnsOIzXo2zOjneMnpay7SdqH6
	 V2ExilrV36UyqXGWbSzGtCdU6pKNkpH6q1YXZevUwmX9VhpPg9AYr5/a+SrFhjSMuU
	 Cy3o1fySvrtAyObEqQ5/EnOgg/Z1INdI0ogqzuxtXySMkBdbp8grhkPVVw8QZ0s3bj
	 eLhk321JBtfwzM1+xVQ1ZVoJIqTzQUFfmEfpzKb7SyFb5zY1WTRYlqQ4dirA5qw6n1
	 8RcnSJvf0Zb9Q==
Message-ID: <sashiko-outbox-267323@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] nvme: log ignored AWUPF once per controller
To: "Chung-Wei Lan" <zwwe1f@gmail.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261214-nvme-awupf-v2-1-cef9745f09f1@gmail.com>
References: <20261214-nvme-awupf-v2-1-cef9745f09f1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 21:48:00 +0000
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
- [Medium] nvme: 1-byte cmpxchg() on awupf_ignored_logged breaks on
  Hexagon
--

commit 9ca0abd584cf6d6a64c5ebe22860d3506fa84d04
Author: Chung-Wei Lan <zwwe1f@gmail.com>

nvme: log ignored AWUPF once per controller

This commit replaces dev_info_once() in nvme_configure_atomic_write() with
a per-controller bool awupf_ignored_logged updated via cmpxchg(), so each
controller that reports AWUPF without NAWUPF logs the message once.

> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> index 1b6ca9fadbca3..487f9544b0495 100644
> --- a/drivers/nvme/host/core.c
> +++ b/drivers/nvme/host/core.c
> @@ -2077,9 +2077,10 @@ static u32 nvme_configure_atomic_write(struct nvme=
_ns *ns,
>  		if (id->nabspf)
>  			boundary =3D (le16_to_cpu(id->nabspf) + 1) * bs;
>  	} else {
> -		if (ns->ctrl->awupf)
> -			dev_info_once(ns->ctrl->device,
> -				"AWUPF ignored, only NAWUPF accepted\n");
> +		if (ns->ctrl->awupf &&
> +		    !cmpxchg(&ns->ctrl->awupf_ignored_logged, false, true))
> +			dev_info(ns->ctrl->device,
> +				 "AWUPF ignored, only NAWUPF accepted\n");
>  		atomic_bs =3D bs;
>  	}
> =20
> diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
> index 3d24cd4147146..6fb169f9178f2 100644
> --- a/drivers/nvme/host/nvme.h
> +++ b/drivers/nvme/host/nvme.h
> @@ -518,6 +518,7 @@ struct nvme_ctrl {
>  	enum nvme_dctype dctype;
> =20
>  	u16			awupf; /* 0's based value. */
> +	bool			awupf_ignored_logged;
>  };
> =20
>  static inline enum nvme_ctrl_state nvme_ctrl_state(struct nvme_ctrl *ctr=
l)

[Severity: Medium]
Can cmpxchg() on the 1-byte awupf_ignored_logged bool crash on Hexagon?

awupf_ignored_logged sits right after u16 awupf at the end of struct
nvme_ctrl, leaving it 2-byte aligned.  Hexagon's arch_cmpxchg() in
arch/hexagon/include/asm/cmpxchg.h has no size check or 1-byte emulation
and unconditionally issues a 32-bit memw_locked on the pointer.

When an NVMe-oF controller on Hexagon reports a nonzero AWUPF without
NAWUPF, this executes an unaligned 32-bit memw_locked, causing an
alignment exception and accessing 3 bytes past awupf_ignored_logged.

Using a 32-bit atomic_t or a bit in ctrl->flags with test_and_set_bit()
(like NVME_CTRL_DIRTY_CAPABILITY in nvme_command_effects()) avoids 1-byte
cmpxchg().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-nvme-awupf=
-v2-1-cef9745f09f1@gmail.com?part=3D1

