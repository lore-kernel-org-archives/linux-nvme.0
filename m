Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC19606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 18:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u9EHewFx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEYXi5an
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TG4bJxlMjj9NfaAjsCbLiz9GHCjd+fXdJCNZgqANqIM=; b=u9EHewFxek3HtP
	uIoVN2c2zTHIbXpdqEIQM/mf7JuntPgTKXZZOHN8/N54J6DvxsaGTM0eRhsAU1skWG0xx+30cIXx+
	4a19T+3ETsC4wpdR0skbffUx0KwCu9FXf4iTFuZc6ROnE3awKJYwedKWSWCqXYk8OsQ68VpxfX9tG
	Kyuf00SwnGX88+OQFJ7pP+37X9N+yGeRWkRZxHLMY2VFiNzDNQa6jIkMziLkVGdw4KQbS31zmolmF
	sFVS1AX2ko8Fpdq46W86k43l/HA4qwrSk6aQEPBMel3DMmsnYd/no4ykqLhfezwy/j0uHV9H3p1rK
	g5LUHWtMqvkmIw48CylA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAsi-00000008aHN-1YHj;
	Mon, 14 Dec 2026 18:34:40 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAsg-00000008aGy-2nbu
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 18:34:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EA2054181A;
	Mon, 14 Dec 2026 18:34:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B92FB1F01564;
	Mon, 14 Dec 2026 18:34:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273277;
	bh=TG4bJxlMjj9NfaAjsCbLiz9GHCjd+fXdJCNZgqANqIM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iEYXi5anvo/TxnVvhNifl0c4090wKEdhPYKdTfxuddl1ImmAQpl6/P4pMr5qKKfl0
	 v1MT1CZH7qeN1F82Ul7C62NYlkOfS8hK/amP++9USk9DbcvBa/bvmnj4+6+jCxoVL6
	 gZ4eU716h0t7on9EZ1y/iO+pMwgkP0GgvaPt71ioCSNfSzMDfTAUZZRt3mkHsV1O/D
	 lx+RbaHzLrRzFMpXYeo0JRx3wovCQYglf15EDQgMz5yUXIisUy0CVoi1a2ikiyGyO2
	 BjPQOY4lS7Cq9UOi1Eb4Jk2ESA38AKGlbKpl773YtK8hS9QBiX0kRnLRe14j+EyCuq
	 BlO7SVbrKKyvQ==
Message-ID: <sashiko-outbox-269255@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/11] block: stop integrity walks at the end of the
 payload
To: "Keith Busch" <kbusch@meta.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261214175152.2978421-2-kbusch@meta.com>
References: <20261214175152.2978421-1-kbusch@meta.com>
 <20261214175152.2978421-2-kbusch@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 18:34:37 +0000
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] block: commit message falsely claims multi-bio integrity
  passthrough is unreachable
--

commit 8d5decd8fb1c96c470c4d28d69c080accbe6514c
Author: Keith Busch <kbusch@kernel.org>

block: stop integrity walks at the end of the payload

This commit changes blk_rq_count_integrity_sg() and __blk_map_iter_next()
to stop iterating over a request's bio chain once a bio has no integrity
payload.

> Passthrough attaches the integrity payload to the first bio only, but
> counting the integrity segments and mapping them for DMA walk the whole
> bio chain and would dereference a NULL payload on a second bio. Current
> drivers can't build such a request, since it would exceed the segment
> limits currently used, but stop the walks at the first bio without a
> payload anyway.

[Severity: Low]
Is it accurate that current drivers cannot build a multi-bio passthrough
request with integrity metadata?

In nvme_map_user_request(), blk_rq_map_user_iov() maps the user data before
blk_rq_integrity_map_user() attaches metadata.  When a user buffer spans a
normal RAM page and a ZONE_DEVICE page, iov_iter_extract_bvecs() stops at
!zone_device_pages_have_same_pgmap() after the first page.

blk_rq_map_user_iov() then allocates a second bio and appends it via
blk_rq_append_bio() -> ll_back_merge_fn(), well within NVMe segment
limits.  blk_rq_integrity_map_user() attaches bi_integrity only to rq->bio
and calls blk_rq_count_integrity_sg(), hitting a NULL pointer dereference.

Describing a reachable NULL pointer dereference fix as unreachable could
cause stable backport triage to skip it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214175152.2978=
421-1-kbusch@meta.com?part=3D1

