Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C99606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 08:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oxLLMENQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eq4t8goh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7C8wN+8nw5fDp9ULLE0EKvJ5x+04EHC2ANQsl2VkP8U=; b=oxLLMENQwagreW
	sA0Dk2HTEh0HA2vMtTH9f+ZqNMkmcoQIu8Z7k7+N8wy8303AgUSamc9M2SvkVji32rmbWaDXpQTkS
	LeJ3z7zmmePCWFLEcHumfGQ8AKgYtIXIpJFw/B0IXtHOzfN4yaIy9GT3z4a+pxJQS2/flR+AyPO58
	gBn6XP3JhqBGp6Mdk+OiJELYlVtI+wvdTItW7Zfu5bkcHiX9o0AMN3VTkJYFv9piei1l6u8oICpgq
	CPU6PdXPdM6mKPKGmBEAvyLY7BhcUVf5/jhXnFMDB2UdmxtVjbyiYHbHzFJMh+5u9xDRxy+K2NDV6
	ogjef9lt2tuvRy1QVD6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN5x-0000000HAzr-07xw;
	Sat, 26 Dec 2026 08:25:41 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN5l-0000000HAv7-1c31
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 08:25:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CE120441FC;
	Sat, 26 Dec 2026 08:25:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A07741F00AED;
	Sat, 26 Dec 2026 08:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798273528;
	bh=7C8wN+8nw5fDp9ULLE0EKvJ5x+04EHC2ANQsl2VkP8U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eq4t8gohiaJnp4eHIOGS4cOlUcsRGwILprBVXfZ3Es3oXizd2ROVr2ancKdc2xwBL
	 UYL59ODsx4BfgFJDe3mNNVGraliOGxarXLO+5NDDM9XV98mgiDxXV2KnkSWZTr2tl7
	 rQU1q4bHL7XZbtUpURzY/kM+l0YrFg3LKCTRXlurMvjN8WIyys2VA9rJMMgXJ4l5NW
	 szJu1mE4wLqfiVc7q/NPondDs6C2UB2AE0jasTQbYkd0Bf70OkVZ6FZe/iO7LH2s/s
	 4V9TiL2SSbf5D6WcrmrUGr4WH1XFq/3S8m2Q6qb2ZJfpsNMQJvQUhkOpt58G7fpxvu
	 sm4/C5TsLYYVg==
Message-ID: <sashiko-outbox-288737@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] nvmet: pci-epf: release DMA channels on epc_init()
 error
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261226081903.125079-2-congnt264@gmail.com>
References: <20261226081903.125079-1-congnt264@gmail.com>
 <20261226081903.125079-2-congnt264@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 08:25:28 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvmet: pci-epf: Fixes trailer cites wrong introducing commit
--

commit 51e53e8d276583b106bc500ab15bc1ebe3a71b94
Author: Cong Nguyen <congnt264@gmail.com>

> nvmet: pci-epf: release DMA channels on epc_init() error
>
> nvmet_pci_epf_epc_init() calls nvmet_pci_epf_init_dma() before writing
> the PCI header, setting BAR 0, and initializing IRQs. If any of those
> fail, the error path destroys the controller without calling
> nvmet_pci_epf_deinit_dma(), leaking the RX and TX DMA channels.
>
> Call nvmet_pci_epf_deinit_dma() on the error path in
> nvmet_pci_epf_epc_init().
>
> Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver=
")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  In 0faa0fe6f90e ("nvmet: New
NVMe PCI endpoint function target driver"), nvmet_pci_epf_init_dma() was
called in nvmet_pci_epf_bind() rather than nvmet_pci_epf_epc_init().

The missing error-path cleanup was introduced when nvmet_pci_epf_init_dma()
was moved into nvmet_pci_epf_epc_init(), so this should instead cite:

  Fixes: 511b3b644e28 ("nvmet: pci-epf: move DMA initialization to EPC init=
 callback")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226081903.1250=
79-1-congnt264@gmail.com?part=3D2

