Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E221F606A31D
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 10:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WeJi1Mbn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5VTJK1p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ivyG21k7CTuhvWg9H/MZWpPX9NZilHp3cMeuDZrqtvs=; b=WeJi1Mbn2TV0WKSOW9pPhSTfJq
	fQ1lnisgvmXmG9ObBRlYOVb8W3lDoT/JaCKtCKMMbD7z0R4QESjkipfNvhlklXKXcPQStQzTv5tRj
	WlVhwxaazcyU8jJhe/XO9VK/AzNIV2AqjWKWENjudjLfUI63mEEZuAOBQCegJS2L0jxhrt+HPwW2h
	eaaoXNLFi1Z9bGZsLDU2hEDyQvI14bosXPk1hkSO3c0O7ade8x8v2DaOZOsIZCfnokX4R+BjwOhC6
	0PPertoLCgsffWLGe+7rE7w4tE5RGEXPvXONhk6j6H+cSYy6boxPGJn7AI22fdkBwhYuTUBRzvIPP
	OKWeKrTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVsx-00000005EaL-2WbA;
	Mon, 07 Dec 2026 10:23:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVsv-00000005EaF-3B7h
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 10:23:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 35E33417CF;
	Mon,  7 Dec 2026 10:23:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 075281F00936;
	Mon,  7 Dec 2026 10:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639033;
	bh=ivyG21k7CTuhvWg9H/MZWpPX9NZilHp3cMeuDZrqtvs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=h5VTJK1p/yhZB/TJVUeWiEeu59Ry82OfJwlL7Uy377om3zi/sLm1GpAe9jJsoAqmO
	 oSjwRTPKa3tXRu+cElPt9vhEfyzt26cq1IO24NSPjA/w17+P7y8yXhHfWaDAcLczAx
	 IdqdCUc1SGEUR/QW0ic5ceMmzNhAqgifF48SZ0WOxVN0WJnnO70vEfCHeKaNaD7PDR
	 5TRQLVfW/czPjn8PuF3GviXclZakQrlpeBXDuqKVrc1kb6K+H/YrOiBfilQxgN3HyD
	 vysfFvmrGdmZvm0M7X5/4GrItZQeqW8GXCWTLMTEVR/vZkAdyTUPHDnwh0HpVkVBaG
	 n1bK/uCoA8kAQ==
Message-ID: <sashiko-outbox-253791@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvme-fabrics: avoid reviving a nvme_host on reuse
To: "Martin George" <martinus.gpy@gmail.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261207100845.9637-1-marting@netapp.com>
References: <20261207100845.9637-1-marting@netapp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:23:52 +0000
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvme-fabrics: missing Fixes trailer for nvmf_host_add() UAF fix
--

commit e5bd9328c8e8cf09aa8ce4a3f9c690150690c412
Author: Martin George <martinus.gpy@gmail.com>

> nvme-fabrics: avoid reviving a nvme_host on reuse
>
> nvmf_host_add() reuses a matching host from nvmf_hosts with kref_get().
> But nvmf_host_destroy() drops the last reference before taking
> nvmf_hosts_mutex to unlink the host, leaving a window where the host is
> still on the list with a zero refcount. A concurrent nvmf_host_add() can
> then kref_get() that dying host and use it after it is freed
> (use-after-free).
>
> Use kref_get_unless_zero() instead and skip such a host, as
> __nvme_find_get_subsystem() already does for the identical
> nvme_subsystem lookup.
>
> Signed-off-by: Martin George <marting@netapp.com>

[Severity: Low]
This fixes a use-after-free introduced when kref_get() was added on host
reuse in nvmf_host_add().  Should this include a Fixes tag for stable
backport tracking?

  Fixes: 98096d8a787f ("nvme-fabrics: get a reference when reusing a nvme_h=
ost structure")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207100845.9637=
-1-marting@netapp.com?part=3D1

