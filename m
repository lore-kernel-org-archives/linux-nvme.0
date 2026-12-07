Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC869606A31D
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 14:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lHR7mJBx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U05uTYPx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:To:From:
	Subject:Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m6yLCLhCyBD5jJuME6ALot2vNYA5SMrviC02ZwUEr7w=; b=lHR7mJBx1yO7+FTwaQj8MEaKb1
	wWg06r8+NlY8Xe8MobUXfCtphWPOapBji+vD3IBV7s/I/+dvE2xPR8HXQ/u9y7XM5tPGmM3AGbyT3
	bU3bealfu/NCMhoV5MRlBj54w0BmJO44+/a0WgOkrWx7lnU5idWCx92UEjPQzCWI2SHzw4MgrShut
	2yOXpvVKrMxMQNNfazxBO+Iewg7IiIYlyibObM7DoaNsxj/7S2njiZ7e1bY3tErL//q2vhjvuql2U
	HNF+IprBGkXj20gNwZrJPtcPQUNE4Z3lYDqWI1Rw/cSRsQkNI+PrY9gbf1AEfsQq1gxMfUpYe2V+S
	Jwe/smDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZXY-00000005x5E-0CsT;
	Mon, 07 Dec 2026 14:18:04 +0000
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZXV-00000005x46-1TWp
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 14:18:02 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so2127099b3a.0
        for <linux-nvme@lists.infradead.org>; Mon, 07 Dec 2026 06:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653079; x=1797257879; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m6yLCLhCyBD5jJuME6ALot2vNYA5SMrviC02ZwUEr7w=;
        b=U05uTYPxSjAH3trOY58t+VTt8tJhhtwycBtEvojGWUzXjooOw0VOfVvODntE4zLPbR
         iSSn9WI4xtghmUyhjj0cX+fxQ7iQsjRuyiUAFMX5kcx2A5Ied/4LIiWNyEKwmhHsaW00
         EXG0sNBsadDJpzlCgisX/qWn5zYi8wD33jbRlFcgmGvggnw8ZSd5B3Og4n+bFxT5hEp/
         P91FIk0toltE7skWdCWFJqEMTc45njlIsh94C5vIhsjv6VlnLYkxCeibGHdAvzK87nPQ
         UYs94r0KrKpHPzTWBUUZ3MN3Ixr/I1SA+GKFVA7MuMNmVPGSZA4WUuGf1F/MOXvHKpzn
         Kifw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653079; x=1797257879;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m6yLCLhCyBD5jJuME6ALot2vNYA5SMrviC02ZwUEr7w=;
        b=KvH/ygGCOrlSxtBoqt+BtxwqJCcBK4gDAN4AHCjfxg3523jmj631w/Wk57Wo+mn3KQ
         AoXQPoY1pMRtx9CvW+qbNP/qUhPdkLkKSfsAD7Ch+sxCLpxxoWKL9MpPasGgKxBThi3S
         Ggv5a2rrN20HdqlULCbrh7MUYq6Sq54WUxnWvwgTHhjpWM3yAYeUiwuzBapquQrqrZv3
         dsU2W1cQt9ADqJgqWA3ybBTLBlXeLoulj65u6oj6cw0C4GCMmZ07Rcy0ZjnTLatk10WH
         IDjRITxwwGshEBZl9Q3zUaI3eCGMz27CqkPG8BKoPSyF+A8p9M/B5KaOMzQj70gk5qmH
         kJSw==
X-Forwarded-Encrypted: i=1; AL+hErF8rUUsYLQQuABekL1Wv5KLzWvTfhhhkK90NaIuUVFJk+FJ/PuI8RxP28dw6UKnl3CKd5lPwhvtZIsH@lists.infradead.org
X-Gm-Message-State: AB4q+uFP9fqKLLoFUtTasuXZLUg1fZfN930EDtgaRDRMFsYmcTqS+7C/
	ZVUABEgd8p7/MZ7LoOKYxfrdmpaNhHU5Pt4/ddGME/pHHmPgmDOBoto4a0bVJ6lwiaI=
X-Gm-Gg: AZFdTZcg4L2w5qaZVbHNW7nKvzWEnQe128u5w790YRoD99n4LPc4KZ2+qjtbM0twjVN
	OznjNO1ws4qDe8d0N9rt1CPmlxFw9ymyF7eHRqftZZWkVZamT9exnwmIkr/equAS4tSNNPWxExJ
	7qRMssFpxCg3kepU6L0u5CSqMiWB346iSau2+wphj7cKzjVRG+tS+QncVYxHwHMV7a3z4tOP18O
	b4D4UBSxVI7gf8cBWIq6rCYEauDGeekcdvt1WG+Xc5tfy7FbTX0mwXaommDw6ecJzn9p+/xQzV/
	QrkpECh6jl/6EpCZzeceaXBsMEB8P4VCqmWq5NOTeokco0OBire5+1AOEDJF+P0ecBG4XQhrUrL
	QRkTGV6w2Be4Zthd+pj9U4EV0e81WQgQVC6Fe0IVL9WOHVc5Ep/7yyIteuYRaMOLEqQtcmxHLCn
	TkTOKkbZtABtTsWZ4cWOu1oMjRr+EdYs1TUUbS6f/t+U84PzjPbA1DjVwa4Qtg43i41Zyw1GPEE
	171mOGwHOW1VZOlftHnfzPgtoxtkoG6fGZY9qVx+FQnBR+oUaqJcGJWG7oHNr1eW/PZKaJILLOx
	lx9JXQGqHvMktBl1qoySk+6+lkKk6FxyAHwXBh6ePLjwOAJyKnwrf0SY7eDok3EqebhY
X-Received: by 2002:a17:90b:1dc1:b0:3b3:b453:2453 with SMTP id 98e67ed59e1d1-3b5e067f4b8mr10961918a91.37.1796653079221;
        Mon, 07 Dec 2026 06:17:59 -0800 (PST)
Received: from [10.0.2.15] ([136.226.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6168d3e2fsm6269015a91.2.2026.12.07.06.17.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:17:58 -0800 (PST)
Message-ID: <f492c2b3d94b46d9fbf5f5882b9b5d721d5231e7.camel@gmail.com>
Subject: Re: [PATCH] nvme-fabrics: avoid reviving a nvme_host on reuse
From: Martin George <martinus.gpy@gmail.com>
To: sashiko-reviews@lists.linux.dev, linux-nvme@lists.infradead.org
Date: Mon, 07 Dec 2026 19:47:56 +0530
In-Reply-To: <sashiko-outbox-253791@kernel.org>
References: <20261207100845.9637-1-marting@netapp.com>
	 <sashiko-outbox-253791@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_061801_393420_D73A0845 
X-CRM114-Status: GOOD (  16.44  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-07 at 10:23 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] nvme-fabrics: missing Fixes trailer for nvmf_host_add() UAF
> fix
> --
>=20
> commit e5bd9328c8e8cf09aa8ce4a3f9c690150690c412
> Author: Martin George <martinus.gpy@gmail.com>
>=20
> > nvme-fabrics: avoid reviving a nvme_host on reuse
> >=20
> > nvmf_host_add() reuses a matching host from nvmf_hosts with
> > kref_get().
> > But nvmf_host_destroy() drops the last reference before taking
> > nvmf_hosts_mutex to unlink the host, leaving a window where the
> > host is
> > still on the list with a zero refcount. A concurrent
> > nvmf_host_add() can
> > then kref_get() that dying host and use it after it is freed
> > (use-after-free).
> >=20
> > Use kref_get_unless_zero() instead and skip such a host, as
> > __nvme_find_get_subsystem() already does for the identical
> > nvme_subsystem lookup.
> >=20
> > Signed-off-by: Martin George <marting@netapp.com>
>=20
> [Severity: Low]
> This fixes a use-after-free introduced when kref_get() was added on
> host
> reuse in nvmf_host_add().=C2=A0 Should this include a Fixes tag for stabl=
e
> backport tracking?
>=20

Noted. I will send a v2 of this patch with the Fixes tag included.

-Martin

