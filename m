Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A977B606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 22:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZDwAe9J0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEDl2Xaj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R217wNep8WJCltHuPfP9rZXxZdwGgtrSmlyEvIO5m4Y=; b=ZDwAe9J0Z1Er7q
	L3ex5zdzf7h68jqRZKadoPdZHyVrsaXYlIwp5QHluqYxPjk4SQJgZ/jono6ouBYhoJRSnNlikzhfj
	e114gF+A5z0sagHV4K+56vEiBdWucspCg/sR29RsxCkXkSTTGGLbuuG2hWhgrWydV6j43vfD/YFO/
	4RaYSe7xnRaasFwooaBPkHOHgL5MUbO6SPFjBtISM0OTYRUPunrpYFFZaiYiKHcs10mlN4Mq8u/WQ
	KUCUUgGaoeGYTHgqBcTKJqYLh+/cZcAQhr0fZ+uchBPN4DDtjdUaAQszQEnbxRTjcfxy46SPpGQ70
	Yk1iyFSay7MloQCruE9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEAF-0000000918q-0dPh;
	Mon, 14 Dec 2026 22:04:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEAE-0000000918h-0AQk
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 22:04:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6F25543E71;
	Mon, 14 Dec 2026 22:04:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 338001F00936;
	Mon, 14 Dec 2026 22:04:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797285897;
	bh=R217wNep8WJCltHuPfP9rZXxZdwGgtrSmlyEvIO5m4Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OEDl2XajHjcX1xzCO9Wa1nT9OITpJog376Fqii3hr3Yvv26IVP5pDqMp48/8lbGso
	 6y02DhoxFe5FS3vSZvnxfyK8ef5LtKcuJnReiYPWBBzZVH1aIYgLXaf4gL1bFVBQfa
	 +C96nxa1DEkIBIwtS3bAJltzEg3PZjF22/fBvqIeQHvvKyBtsasXnMRBRgYoO1sAmr
	 dwdbBq53UKUW5bFRs6vwJgaMmID7ugtuYC9V85Q2Ir7sv1dma6FE9Adfr2UwsD+8iV
	 Zkyf03Ohf3mLw2UFEzMtIOT1+m5St1hNCi4s2Lk1zzGgCiEB4Pkbo0XVxFUptnM0mK
	 hIhrvJZAlU9gg==
Message-ID: <sashiko-outbox-269519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] perf tests: Add NVMe PMU event parsing test
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org, linux-nvme@lists.infradead.org
In-Reply-To: <20261214215445.1896086-4-irogers@google.com>
References: <20261214215445.1896086-1-irogers@google.com>
 <20261214215445.1896086-4-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 22:04:56 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf: wrong 1000000000B scale for NVMe endurance group data
  unit counters
--

commit 855a6585a262ae2b070894e305eb152cba266e24
Author: Ian Rogers <irogers@google.com>

perf tests: Add NVMe PMU event parsing test

This commit adds a unit test suite for the NVMe tool PMU that registers a
mock test NVMe PMU and verifies event parsing, config/unit/scale encoding,
invalid term rejection, and open/enable/disable handling.

> diff --git a/tools/perf/tests/nvme_pmu.c b/tools/perf/tests/nvme_pmu.c
> new file mode 100644
> index 0000000000000..a84c56cc647d5
> --- /dev/null
> +++ b/tools/perf/tests/nvme_pmu.c
> @@ -0,0 +1,444 @@

[ ... ]

> +static const struct test_event {
> +	const char *name;
> +	const char *unit;
> +	double scale;
> +	uint64_t config;
> +} test_events[] =3D {

[ ... ]

> +	{
> +		"endurance_data_units_read",
> +		"B",
> +		1000000000.0,
> +		NVME_ENDURANCE(16, data_units_read),
> +	},

[Severity: Medium]
Should endurance_data_units_read expect a scale of 512000.0 instead of
1000000000.0?

In the NVMe Endurance Group Information log page (09h), only Endurance
Estimate is in billions of bytes.  Data Units Read, Data Units Written,
and Media Units Written are in thousands of 512-byte units (512000 bytes),
matching SMART data units and nvmet_execute_get_log_page_endgrp().

Commit "perf pmu: Implement tool-provided NVMe PMU" uses 1000000000B for
all three counters in tools/perf/util/nvme_pmu.c, overreporting byte
counts in perf stat by 1953.125x.  Asserting 1000000000.0 here locks in
that wrong scaling instead of catching it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214215445.1896=
086-1-irogers@google.com?part=3D3

