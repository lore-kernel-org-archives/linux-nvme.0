Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B10606A325
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 14:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VxprCVeD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNgMggij
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=w4N2ByfDUJL7WaNPPyK4RkCBjihX45rG/E1nNP1MoYc=; b=VxprCVeDF0HEuI
	pTbqsrKQcwezsvDYt3dXE/SKdcRytVTP3/8Efy7PLRtNx+UCbUwOjXqctMXyNOScutR76hXfC/j3o
	xOY92kKvaSiLS6UEKPg+M3GWIlSyl2gC4ApSehqVaSKTTyDj814keYQjWk551wL9gVgz+k+gusTr1
	X2/lwH2gF0JHpN9WQUmnf1lXtfr14Mu454s61TTNt0w2D+EpSPO8qcGX9KMmFEMZwNeINsqaB6p9m
	J+BOOjfCoBZqYYxnChDzEQnWVi70ooLbvLoj+/CNWLr7v+YKWqprQAvUUxjBEo9iY40igowEHIEGL
	VmvPo2nWC22uj/ipKkCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcOPK-00000003CHq-2XY0;
	Sat, 12 Dec 2026 14:49:06 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcOPF-00000003CFw-3IGn
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 14:49:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EC45D61B59
	for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 14:49:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 700671F01564;
	Sat, 12 Dec 2026 14:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086940;
	bh=w4N2ByfDUJL7WaNPPyK4RkCBjihX45rG/E1nNP1MoYc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SNgMggijVW/pylNtXPTQWxZMrBUPxajRfO6Jtj20b8X5lyR3CGag6JnYKdk+FCJra
	 LKWD8+n4yuS7jXrPVVf0aLfUXGGA8meBokshsCyfsjHdmwQaTF2Yea8TOjz7YWK7Vz
	 un8ezcYbbMQObNslBRZrvpqGlIdqgjWpHaimXI4b0SdFAGD5BFPxbuDvKcVU7Jb1sE
	 +Li5tjQIVJC0xAqfMLpDvvyM3eXsit/XRE8uffs/2HYrS/W4ZqKo3dH8ULXNel1/i1
	 MsQdLLdJV2yEImsoH+HbRWxXMsAr4M7681AB2JBXdVHbyxhAMxXkqRg96jb77ZW2mp
	 DRLKB92eD3QTw==
Message-ID: <sashiko-outbox-265662@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 03/10] lib: Add KUnit tests for the
 stringset data structure
To: "Chuck Lever" <cel@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-security-module@vger.kernel.org, "Jeff
 Layton" <jlayton@kernel.org>, "Anna Schumaker" <anna@kernel.org>
In-Reply-To: <20261211-tls-session-tags-v4-3-849356f6c73c@kernel.org>
References: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
 <20261211-tls-session-tags-v4-3-849356f6c73c@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 14:49:00 +0000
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] lib: commit message inaccurately claims KUnit lacks warning
  suppression
--

commit 35e0a1a9d1453f11d6cc0d8a154c00c0ce488d3f
Author: Chuck Lever <cel@kernel.org>

lib: Add KUnit tests for the stringset data structure

This commit adds a KUnit test suite for the stringset data structure,
covering allocation, capacity limits, sorting, deduplication, membership
queries, intersection, iteration, and deep copying.

> The misuse paths guarded by WARN_ON_ONCE() are intentionally left
> out: tripping them taints the kernel, and KUnit has no facility to
> mark a warning as expected.

[Severity: Low]
Is this accurate?  include/kunit/test.h provides kunit_warning_suppress()
and KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT() for testing expected warnings.

Both lib/bug.c:__report_bug() and kernel/panic.c:warn_slowpath_fmt() check
kunit_is_suppressed_warning() and return before __warn() and add_taint(),
so suppressed WARN_ON_ONCE() calls do not taint the kernel.

Either the commit message could be corrected, or the WARN_ON_ONCE()-guarded
misuse paths can be covered using kunit_warning_suppress().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-tls-sessio=
n-tags-v4-0-849356f6c73c@kernel.org?part=3D3

