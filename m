Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F80606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 16:22:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X/I1YpI6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uf+62Abl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FY/Inw2o2Z3d9HnFaCYbhAFO+p1UYHesbXAvV55a+NQ=; b=X/I1YpI6lFje6Q
	IdqS4uzeajT8uWtADgYcK4EV4qeRZkHExcFqqkNzulGCdZQoJ4xG6nkmh2DwXcB1HgZcX23X0nJjq
	klNOah8+dkxjJEnlpgLec2mkwP1mcYVHcViDgF6FthL3WtIPAUxnyUPPkn64Hfu/8+di7s9CmWHJt
	cNXqZUrQPKvIIsYyDD4RN2kSO5k2s3MSv3q8y1PcPcb7nhm1qIJHlyRrTQlmsQMlEcMTdckYPEUUD
	cMDJoUgGJTHPiPfYxeG7lvSj2EnhMXklSMJgsfBpm8tJCBmnKCG+cBAgKl4DcgcfdMBEFgQjWWYe5
	jqiA8TsVKE/Q9OOkZxWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDUX-00000002ZEL-300p;
	Mon, 28 Dec 2026 16:22:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDUW-00000002ZE5-10NR
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 16:22:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AC9E9609DB;
	Mon, 28 Dec 2026 16:22:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51BCE1F000D9;
	Mon, 28 Dec 2026 16:22:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798474951;
	bh=FY/Inw2o2Z3d9HnFaCYbhAFO+p1UYHesbXAvV55a+NQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Uf+62AblS8kfnd0K/vPUkNnE7GpbNJU5Wk4TxW5cA1beIJrClbShqTimDkIb0lB5Q
	 cDwRWMcrN2+D49BEW448aAMddOAmdB6334MmyjyjkQZFNm8hKSPAFtOyybxVqjsAIV
	 d8pWH8mS3tI7IZy0zF0rruqVUDSzhuvpPoiXk/Gbb15YU0PEGUFsrTY9IIOpqGj6qq
	 fVRC8/AzyGAfSUbJj7zB6rjfrdhJ3MrkbRGQOkulR/utD8rxDXpcPGjCsRcX7vKqKM
	 VFhn/j04vEK1AS7saQLjHPa9TkQPhIqa5mvt1z3Km6ExV4zsaz7hLaI3xC6frfYrBu
	 cp3X59kfWMO2g==
Message-ID: <sashiko-outbox-290612@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for
 Intel 670p
To: "Peter Jung" <ptr1337@cachyos.org>, linux-nvme@lists.infradead.org
In-Reply-To: <20261228161632.188571-2-ptr1337@cachyos.org>
References: <20261228161632.188571-1-ptr1337@cachyos.org>
 <20261228161632.188571-2-ptr1337@cachyos.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 16:22:30 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvme-pci: inaccurate Fixes tag cites 2e8e30b3cf9f instead of
  v6.4 exposure
--

commit 652d92bbc2a3712f755885f8cff4635e2b61f350
Author: Peter Jung <ptr1337@cachyos.org>

> nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Intel 670p
>
> An Intel 670p (8086:f1aa, firmware 002C) logged AMD-Vi read faults
> after upgrading to 7.4. Limiting requests to 128 KiB stopped them.
>
> On a second 670p running a distribution kernel with a 256 KiB request
> limit, all 60 faults logged during 242,709 reads of 132 KiB came from
> requests with the PRP list at offset 0xf00 in a 4 KiB page. Each
> page-aligned read of this size fills the 256-byte list exactly.
>
> Align small descriptors to 512 bytes so the list cannot start at
> 0xf00. With this quirk set via nvme.quirks and the request limit
> unchanged, the same test logged no faults in 242,968 reads.
>
> Fixes: 2e8e30b3cf9f ("Revert "nvme-pci: clamp max_hw_sectors based on DMA=
 optimized limitation"")
> Link: https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8=
081114913
> Link: https://github.com/omacom/omarchy/issues/24182#issuecomment-7977169=
910
> Cc: stable@vger.kernel.org
> Signed-off-by: Peter Jung <ptr1337@cachyos.org>

[Severity: Low]
Should the Fixes tag cite da9619a30e73 ("dmapool: link blocks across pages")
instead of 2e8e30b3cf9f ("Revert "nvme-pci: clamp max_hw_sectors based on
DMA optimized limitation"")?

That revert only restored max_hw_sectors on IOMMU systems, whereas the
dmapool change made page offset 0xf00 allocatable for 256-byte blocks in
v6.4.  Because nvme_set_ctrl_limits() sets dma_alignment to 3, unaligned
128 KiB transfers can still span 33 pages and hit offset 0xf00 before v7.4.

Pairing a v7.4 Fixes tag with Cc: stable@vger.kernel.org restricts stable
backports to v7.4+, leaving affected v6.4+ LTS kernels without the quirk.
Either citing da9619a30e73 ("dmapool: link blocks across pages") or using
Cc: stable@vger.kernel.org # 6.4.x without a Fixes tag covers those kernels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228161632.1885=
71-1-ptr1337@cachyos.org?part=3D1

