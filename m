Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E6D1606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 25 Dec 2026 19:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RCa6hPX7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwQny9hd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=o/k7U7sPOi9C0CJoIAerVv8YwlIpl/I2suf18t2s9MA=; b=RCa6hPX7ZBBXgf
	KY6HBq3QtZdUzxcC2OcX70QSrh89qVx1abjO0phOI5ZvRFrROYCSGuaaeKP9DboM1c+/U3w6nFGX+
	Ae0thqfO/61Rmzoi2hS2l4DZZH+piwRgBUiGjvis8nGbIFKSlB7TEoyYWCSDc4J0pud850TTNGz0j
	lsXcLXRKut/ENx/y4il+ZqX27m6TRRHUmfgKIDi41lW0/Eb8yGJmmOY4k1o2ZGJUqGUXS17IEYEEA
	p3A8ihj04DbtpHHeQsxysU3YCV6CR7i1h2GbM1c2+J56/2ofODacZTPOJL19u1nQyDoz2sR+2/G5f
	w3D9s8itRrrAYrBYRR0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhBG4-0000000GikW-3YkL;
	Fri, 25 Dec 2026 19:47:20 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhBG3-0000000GikQ-364r
	for linux-nvme@lists.infradead.org;
	Fri, 25 Dec 2026 19:47:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DAB8260181;
	Fri, 25 Dec 2026 19:47:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 800041F000D9;
	Fri, 25 Dec 2026 19:47:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798228038;
	bh=o/k7U7sPOi9C0CJoIAerVv8YwlIpl/I2suf18t2s9MA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gwQny9hd7AvRVTnNfKhi5lVapVA84c+bTdwvDi21GqQdDQE+zZ4UXTXT/V9AK6pnr
	 ki2zvQCpIMNtjoGJ3bu9TCGmKsJmep9RDLlJL/8DOEYHHT3kTZSnF+7xoDLIfkjyoU
	 GmG/Qd+2HiefsGVtQ5xbK7wo0TmKsnrRo/8qurBHw/qEliGXmmPeEEu0xDDsqPh7/f
	 qi847VhdAfEswpzw2ya1ZoIwHii7a8pOeCYQlQ8K0tovRzq94B3LNzrJWryo86Cv1J
	 QSGc9dj1TMrzahMiI4Eo4uFoE69/V90Ie7eK1Gh1UytkYlXBYKArVmVlALelqX6d5s
	 bC/YscpeY4mNg==
Message-ID: <sashiko-outbox-288406@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvme-auth: serialize sysfs dhchap_secret and
 dhchap_ctrl_secret access
To: "Daniel Owens" <dowens@arescorporation.com>, =?utf-8?b?bGludXgtbnZt?=
 =?utf-8?b?ZUBsaXN0cy5pbmZyYWRlYWQub3Jn?= <linux-nvme@lists.infradead.org>
In-Reply-To: <PH1P110MB13638F69BFD516D95FD75D60DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
References: <PH1P110MB13638F69BFD516D95FD75D60DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 19:47:18 +0000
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvme-auth: missing Fixes trailer for commit f50fff73d620
--

commit cd6c1d8387a48322f61af1df01b9c2a5d2f11e97
Author: Daniel Owens <dowens@arescorporation.com>

> nvme-auth: serialize sysfs dhchap_secret and dhchap_ctrl_secret access
>
> The sysfs store and show handlers for dhchap_secret and
> dhchap_ctrl_secret read, compare, free, and replace opts->dhchap_secret
> and opts->dhchap_ctrl_secret without holding a lock [2.3.1]. Because sysf=
s/kernfs
> does not serialize concurrent operations across separate open file
> descriptions, two concurrent writers can race on the free-and-reassign
> sequence and trigger a double-free, or a concurrent reader in the show
> handler can dereference a freed secret buffer (slab-use-after-free) [2.3.=
1].
>
> Serialize access to opts->dhchap_secret and opts->dhchap_ctrl_secret
> across dhchap_secret_store(), dhchap_secret_show(),
> dhchap_ctrl_secret_store(), and dhchap_ctrl_secret_show() using
> ctrl->dhchap_auth_mutex (extending its critical section to cover the
> secret pointer read, comparison, kfree(), and replacement alongside the
> key update) [2.3.1].
>
> Reported by Daniel Owens of ARES, Ron Edgerson of Amtrust, Cory Dunn
> of Citizens Bank, Logan Coulson of RSM
>
> Link: https://seclists.org/fulldisclosure/2026/Dec/57
> Cc: stable@vger.kernel.org
> Reported-by: Daniel Owens <dowens@arescorporation.com>
> Signed-off-by: Daniel Owens <dowens@arescorporation.com>

[Severity: Low]
This fixes a race in the dhchap_secret and dhchap_ctrl_secret sysfs
handlers and carries Cc: stable@vger.kernel.org.  Should it include:

  Fixes: f50fff73d620 ("nvme: implement In-Band authentication")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/PH1P110MB13638F69BF=
D516D95FD75D60DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM?part=3D1

