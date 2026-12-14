Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA41A606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 22:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LCq/aFJq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+tmWjYv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vKOtXyFGH7A1miiDFywZ7KBO/WKlTpQvPuxYgWqK6SY=; b=LCq/aFJqhkPTUG
	BjoX4BQ/wPuuHHByHgXDz8Xdf31/ragiE28cPKTvUY3Y2DNj7jM8KwL5x2ZAc/Uux3kMoqr4uFCqM
	f4yYzdiZ4UaXQRgrTEE+mQPqmp9uufS0BwZFxy5Bn0C+UZSuQylvxdcrGBlTXjTBqhZWraJdl1vac
	F6YKQD3cD0eOLWR7uaINwLWyQBgYEUjh87m5aqeXVDxc9yjBfF9rA17Ui8luQkh4OtMuuFQKJxwPg
	MDSjhjYlGiWLiGIknmIBNiJg+ft4FZTDq1uBz3cULksicEOklJFpRlbN3CNyaEP8I7t0uiu20Pf1K
	yBWRRmyrpeXkXnf5UAeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEFW-000000091JV-3Fth;
	Mon, 14 Dec 2026 22:10:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEFV-000000091JL-0FAO
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 22:10:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 30A57605F1;
	Mon, 14 Dec 2026 22:10:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE72D1F00936;
	Mon, 14 Dec 2026 22:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797286223;
	bh=vKOtXyFGH7A1miiDFywZ7KBO/WKlTpQvPuxYgWqK6SY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a+tmWjYv51pre+ShwzGE0nPVVlYLncIKQV470o9cLUG2yKDxnRUULnACYlTTy9qnc
	 HokB5f3LOGpNskEr5DdkPYjYW1Ge2vRbS1T3mdUXYbYJHr/HAU8zY8Tym1UpRQ45HE
	 XIlW+64pYuTcH4aKfhRyAg69OwEJNORVU0bdKtOSF4U05qJ3+/7Bf+gNVzKuxuBNLL
	 BoW7S2DDEdyO3EXXEEsh1PMSivd4fUYrr82N9mg/EsBYDCPFik7hhMSIJaHVuwIN87
	 SdWY1qrY7udHSWhB65IwFhkddF4KeywfuYtd2msroK3pcZ4JKvP46Jbv84HR2xfngC
	 5r9KDNhwa/QLw==
Message-ID: <sashiko-outbox-269524@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/3] perf build: Add libnvme feature detection
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org, linux-nvme@lists.infradead.org
In-Reply-To: <20261214215445.1896086-2-irogers@google.com>
References: <20261214215445.1896086-1-irogers@google.com>
 <20261214215445.1896086-2-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 22:10:23 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] perf build: libnvme pkg-config omits --static and standalone
  link flags
- [Low] perf build: libnvme in FEATURE_TESTS_BASIC defeats test-all.bin
  fast path
- [Low] perf build: test-libnvme.c uses NULL without including stddef.h
- [Low] perf build: install-build-deps.sh missing libnvme package
  mappings
- [Low] perf build: missing HAVE_LIBNVME_SUPPORT and NO_LIBNVME
  companion updates
--

commit ea45c24ab337ed32a2822c4e41d5ce6293436b96
Author: Ian Rogers <irogers@google.com>

perf build: Add libnvme feature detection

This commit adds a pkg-config based feature check for libnvme in
tools/build and wires up HAVE_LIBNVME_SUPPORT and NO_LIBNVME in
tools/perf/Makefile.config.

> diff --git a/tools/build/Makefile.feature b/tools/build/Makefile.feature
> index c010049d97207..3a60cf5c5b082 100644
> --- a/tools/build/Makefile.feature
> +++ b/tools/build/Makefile.feature
> @@ -73,6 +73,7 @@ FEATURE_TESTS_BASIC :=3D                  \
>          libbfd                          \
>  	libbfd-threadsafe		\
>          libelf                          \
> +        libnvme                         \
>          libelf-getphdrnum               \
>          libelf-gelf_getnote             \
>          libelf-getshdrstrndx            \
> @@ -144,6 +145,7 @@ FEATURE_DISPLAY ?=3D              \
>           libdw                  \
>           glibc                  \
>           libelf                 \
> +         libnvme                \
>           libnuma                \
>           numa_num_possible_cpus \
>           python-module          \

[Severity: Low]
Will adding libnvme to FEATURE_TESTS_BASIC and test-all.c defeat the
test-all.bin fast path on hosts without libnvme-dev/libnvme-devel?

Because Makefile.config includes Makefile.feature before checking
NO_LIBNVME, test-all.bin fails when libnvme headers are absent, even with
NO_LIBNVME=3D1.  That falls back to running every per-feature sub-make on
each rebuild and reprints the feature matrix via FEATURE_DISPLAY.

Moving libnvme to FEATURE_TESTS_EXTRA, dropping it from test-all.c, and
probing it inside ifndef NO_LIBNVME via $(call feature_check,libnvme)
(similar to libcapstone and commit a39516805992 ("tools build: Don't assume
libtracefs-devel is always available")) would preserve the fast path.

[ ... ]

> diff --git a/tools/build/feature/Makefile b/tools/build/feature/Makefile
> index 359da8b98bc5d..52ae95b6c8070 100644
> --- a/tools/build/feature/Makefile
> +++ b/tools/build/feature/Makefile
> @@ -148,6 +149,9 @@ $(OUTPUT)test-libcap.bin:
>  $(OUTPUT)test-libelf.bin:
>  	$(BUILD) -lelf
> =20
> +$(OUTPUT)test-libnvme.bin:
> +	$(BUILD) # -lnvme provided by $(FEATURE_CHECK_LDFLAGS-libnvme)
> +
>  $(OUTPUT)test-eventfd.bin:
>  	$(BUILD)

[Severity: Medium]
Can this break static perf builds (LDFLAGS=3D-static) and standalone feature
builds?

FEATURE_PKG_CONFIG in Makefile.feature and the NO_LIBNVME block in
Makefile.config invoke $(PKG_CONFIG) without --static, omitting private
static dependencies of libnvme.  Under LDFLAGS=3D-static, this either makes
detection falsely fail or breaks final linking with undefined references.

Standalone make -C tools/build/feature builds also fail to link because
FEATURE_CHECK_LDFLAGS-libnvme is unset and BUILD_ALL omits libnvme.
Querying the --static-aware PKG_CONFIG there (as in commit 5c980ab238c8
("tools build: Correct link flags for libopenssl")) would cover both.

[ ... ]

> diff --git a/tools/build/feature/test-libnvme.c b/tools/build/feature/tes=
t-libnvme.c
> new file mode 100644
> index 0000000000000..3fefad70a6804
> --- /dev/null
> +++ b/tools/build/feature/test-libnvme.c
> @@ -0,0 +1,11 @@
> +// SPDX-License-Identifier: (LGPL-2.1 OR BSD-2-Clause)
> +#include <libnvme.h>
> +
> +int main(void)
> +{
> +	nvme_root_t r =3D nvme_scan(NULL);
> +
> +	if (r)
> +		nvme_free_tree(r);
> +	return 0;
> +}

[Severity: Low]
Should test-libnvme.c explicitly include <stddef.h> for NULL instead of
relying on transitive inclusion from <libnvme.h>?  perf builds against both
glibc and musl, and relying on implicit headers can break the feature check
if <libnvme.h> does not pull it in.

> diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
> index 576afb8ebfb6e..128bccda466ea 100644
> --- a/tools/perf/Makefile.config
> +++ b/tools/perf/Makefile.config
> @@ -1130,6 +1130,18 @@ ifndef NO_CAPSTONE
>    endif
>  endif
> =20
> +ifndef NO_LIBNVME
> +  ifeq ($(feature-libnvme), 1)
> +    CFLAGS +=3D -DHAVE_LIBNVME_SUPPORT $(shell $(PKG_CONFIG) --cflags li=
bnvme)
> +    LDFLAGS +=3D $(shell $(PKG_CONFIG) --libs-only-L libnvme)
> +    EXTLIBS +=3D $(shell $(PKG_CONFIG) --libs-only-l libnvme)
> +    $(call detected,CONFIG_LIBNVME)

[Severity: Low]
Should HAVE_LIBNVME_SUPPORT and NO_LIBNVME also be wired into the companion
perf build and query lists?

supported_features[] in tools/perf/builtin-check.c and
tools/perf/Documentation/perf-check.txt do not list libnvme, so perf
version --build-options and perf check feature libnvme cannot report it.

tools/perf/Makefile.perf also omits NO_LIBNVME from its build option
comments, and tools/perf/tests/make omits NO_LIBNVME=3D1 from make_minimal
and has no make_no_libnvme test target.

> +  else
> +    $(warning No libnvme found, disables NVMe PMU support, please instal=
l libnvme-dev/libnvme-devel)
> +    NO_LIBNVME :=3D 1
> +  endif
> +endif

[Severity: Low]
Should tools/perf/scripts/install-build-deps.sh also add libnvme mappings
to fedora_pkg_for() (libnvme-devel) and debian_pkg_for() (libnvme-dev)?
Without them, make -C tools/perf install-build-deps silently skips libnvme
and leaves NVMe PMU support disabled with the warning above.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214215445.1896=
086-1-irogers@google.com?part=3D1

