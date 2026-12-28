Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A70B0606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 16:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0GkGsF3f;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0Vprvwr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HyqyE2XeiEJe40hkhkFOD96Zx69rSW8AzBvUvRkSYA4=; b=0GkGsF3fh/SPeL
	/X6vUmdEhY9sfy3YZH0LV664xhm0V7W9yIv//1W3VaRrA4mivrHOUTDZmG89EsAF7FxddWqsalqnw
	h5+9TE/4w2tLurjvbk3CBONFs4HL07CuIy6DustVzQE7ydRf3/UbLyYwIkDkv7qqmgDwDFjfscyJL
	rKE9Tl80R0QKpqqd8c2yNJSBtCZSw+sNWaH4MGSvBF9AIzi6sTM6OROJuInzyRuVlpIhFimY0wMEU
	3/oOC1kK1Dbss6Lb/Hqbdwo5gomwyy7d3jqEzRmaaaKP2NOWS/syaaXB4YZOsZ5nSZp92lRsOgRDi
	HuspINi35MByy3er87+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDTn-00000002Z68-1TH7;
	Mon, 28 Dec 2026 16:21:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDTl-00000002Z5v-37su
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 16:21:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3DAA740FF4;
	Mon, 28 Dec 2026 16:21:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DB2A1F000DA;
	Mon, 28 Dec 2026 16:21:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798474905;
	bh=HyqyE2XeiEJe40hkhkFOD96Zx69rSW8AzBvUvRkSYA4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=M0VprvwrAq7zRm1RowlQ6S+k2mKNteUImkYZ1pz7xJ6OeTBzkQkpDyc5y/+y1VyES
	 qMqC1Bu9DxLMj4x4Jagt9BFCsoWn3O0KSmAz0OnUsDYp4uvJO7GyN1q3vZxu3ttXdC
	 hvnQv49xbvnX+jKdN/dugqnHG1gawRRmvwsBRIf2umCA5ZhzQXicTd6hzr6WtpkvMA
	 67O9Fu1LdBDRKVHpWBrEimF748wkWtyX0o879V75qXvELX2sCUDsGZ4LU0p22oUKEM
	 Z7F3LYD22th28M3FSn3QvrJHxBLfz3SzyNSgZrl6xkq/loEmGYZ1y2GPMIA9WYJarO
	 01FmOMlS/ORlA==
Message-ID: <sashiko-outbox-290610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for
 Kingston NV2
To: "Peter Jung" <ptr1337@cachyos.org>, linux-nvme@lists.infradead.org
In-Reply-To: <20261228161632.188571-3-ptr1337@cachyos.org>
References: <20261228161632.188571-1-ptr1337@cachyos.org>
 <20261228161632.188571-3-ptr1337@cachyos.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 16:21:44 +0000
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
- [Low] nvme-pci: Fixes tag cites max_hw_sectors revert instead of
  dmapool commit
--

commit 06e1b8d77f52b48e83447efec2ba63c73211a503
Author: Peter Jung <ptr1337@cachyos.org>

> nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV2
>
> A Kingston NV2 (2646:5017, firmware SBM02103) logged 164 AMD-Vi
> faults in five hours on 7.4. The maximum request size had increased
> from 128 KiB to 256 KiB since 7.3. On another NV2 with the same
> firmware, 1,500 random 132 KiB direct reads reproduced about ten
> faults per run.
>
> A page-aligned 132 KiB read fills a 256-byte PRP list. Align small
> descriptors to 512 bytes to keep such lists away from the end of
> the page. With dmapool_align_512 enabled, the first drive logged
> no faults during 1.7 TB of reads and 180 GB of writes, and the
> second no longer reproduced the faults with fio.
>
> Fixes: 2e8e30b3cf9f ("Revert "nvme-pci: clamp max_hw_sectors based on DMA=
 optimized limitation"")
> Reported-by: BadgyHedgehog <BadgyHedgehog@proton.me>
> Closes: https://lore.kernel.org/linux-nvme/z9X39ZW_RD7Ta0u5QaexrUpJr56-wE=
SoacLbT3UM3iCK2wHZxOF65ALfejyvBQrztAudXAPCdvW9NMGkKXg2hhIjhgtCSO3p1QZK64jmS=
Wo=3D@proton.me/
> Link: https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8=
059598070
> Cc: stable@vger.kernel.org
> Signed-off-by: Peter Jung <ptr1337@cachyos.org>

[Severity: Low]
Is the Fixes: tag citing the right commit here?

Commit 2e8e30b3cf9f ("Revert "nvme-pci: clamp max_hw_sectors based on DMA
optimized limitation"") only restored max_hw_sectors.  Even with the 128 KiB
clamp in place, a non-page-aligned 128 KiB transfer still needs 32 PRP entr=
ies
in nvme_pci_setup_data_prp() and fills a 256-byte small-pool block.

What made the end-of-page 256-byte dmapool block reachable was commit
da9619a30e73 ("dmapool: link blocks across pages").  Because this patch
carries Cc: stable@vger.kernel.org, citing the recent 7.4 revert would cause
older maintained stable branches to be skipped.

Should this use:

  Fixes: da9619a30e73 ("dmapool: link blocks across pages")

instead, or drop the Fixes: tag?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228161632.1885=
71-1-ptr1337@cachyos.org?part=3D2

