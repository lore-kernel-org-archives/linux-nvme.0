Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A294606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 05:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZWrc/nAe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIczCaIb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=by+1QdtrU8bF0Ie+j6WJ6HmCZdQ8MyNvOJYA59CYKYw=; b=ZWrc/nAeqE8nO2
	31r9ajp6ea1oQSYigoMZFNOPW2t0PepHYBbP6mcHJ9+tUSxkoPjCDqeFx8Wv9BRHEDPZmxdyP9FPn
	bf1FuNY8JfJEMzUfz3Y/CVj98tdcoCihuKpF6kw0wLBKbSmhSmj+rFRk64ymFSX77m6huIMSa3VyP
	C7YU53pMtmm99Llrr/QHSW2amRxdlq9HfMux5I5KiBFNAB1tZM6F8py9hAf+qM50RYPNZTjSURoCZ
	K8rSMtQJyZdOylC7uWhcFaXrnX1sUJr4pY3/H/aYqgzzwrPWjUvGwea0mogAXkZH6UbupR4l6d+sX
	zYq1wdsoSdTtlG0keeXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhMi-0000000CRsF-2S7J;
	Wed, 16 Dec 2026 05:15:48 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhMh-0000000CRs7-0OzY
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 05:15:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1A279611D2;
	Wed, 16 Dec 2026 05:15:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6E221F00936;
	Wed, 16 Dec 2026 05:15:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797398145;
	bh=by+1QdtrU8bF0Ie+j6WJ6HmCZdQ8MyNvOJYA59CYKYw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XIczCaIbBpq2+DX6B7voRq2HCWXz5YikLVuvHfCAG003bz+KiWFaLB3ChlI73M5KT
	 JqKEYmSq2FIOGM2ZzD1Dn/hES7S2eMNYzv+K2Np5d6vgsLtL2NoxgO7eAucYGfSHxn
	 /Aag/bT8LVV6lM41iIJ1NUijiay6Y1pSLdiAeGi47ubT58gx96pkC8B7HFKU4oc4h/
	 9LzaYfGiJFyjkaMWcIGnYrDj76x7QQwn+V2uLI/7r434suh/fGhTEkEKxh7LA6IQzb
	 XvsPDvEorigGv1LInz8u5tYns6ZprsAAuxNC88EW6W6yKH38dzrubT2Om8NXSHdoYb
	 zRoXkVWH/R8hg==
Message-ID: <sashiko-outbox-272147@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/3] perf build: Add libnvme feature detection
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org, linux-nvme@lists.infradead.org
In-Reply-To: <20261216050448.4104876-2-irogers@google.com>
References: <20261216050448.4104876-1-irogers@google.com>
 <20261216050448.4104876-2-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 05:15:45 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf build: non-override LDFLAGS +=3D drops libnvme -L flags on
  static builds
--

commit bdd0a294b2790f7feb12a57c7815bc2136a3145d
Author: Ian Rogers <irogers@google.com>

perf build: Add libnvme feature detection

This commit adds a pkg-config based libnvme feature check and wires
HAVE_LIBNVME_SUPPORT and NO_LIBNVME into the perf build, check
subcommand, tests, and dependency install script.

> diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
> index 576afb8ebfb6e..3a319ac15ecb9 100644
> --- a/tools/perf/Makefile.config
> +++ b/tools/perf/Makefile.config
> @@ -1130,6 +1130,20 @@ ifndef NO_CAPSTONE
>    endif
>  endif
> =20
> +ifndef NO_LIBNVME
> +  $(call feature_check,libnvme)
> +  ifeq ($(feature-libnvme), 1)
> +    LIBNVME_PKG_CONFIG_FLAGS :=3D $(if $(findstring -static,${LDFLAGS}),=
--static)
> +    CFLAGS +=3D -DHAVE_LIBNVME_SUPPORT $(shell $(PKG_CONFIG) $(LIBNVME_P=
KG_CONFIG_FLAGS) --cflags libnvme 2>/dev/null)
> +    LDFLAGS +=3D $(shell $(PKG_CONFIG) $(LIBNVME_PKG_CONFIG_FLAGS) --lib=
s-only-L libnvme 2>/dev/null)
> +    EXTLIBS +=3D $(shell $(PKG_CONFIG) $(LIBNVME_PKG_CONFIG_FLAGS) --lib=
s-only-l libnvme 2>/dev/null)

[Severity: Low]
Does this non-override LDFLAGS +=3D silently drop the libnvme -L search
paths on static builds?

Static perf builds pass LDFLAGS=3D-static on the make command line (as in
make_static in tools/perf/tests/make), so GNU Make ignores non-override
LDFLAGS +=3D assignments.

Meanwhile test-libnvme.bin passes pkg-config --libs directly to the
compiler, so feature detection still succeeds when libnvme or a static
dependency lives in a non-default prefix.  The final perf link then
fails without the -L flags.

Using override LDFLAGS +=3D or appending --libs-only-L to EXTLIBS would
preserve the -L paths on static builds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216050448.4104=
876-1-irogers@google.com?part=3D1

