Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66346606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 16:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aZNBu4mN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5LVKfGu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gXeNBDOUf5nGbyaXj9EgIRk8e0rFBxms7fQuF3Kq40s=; b=aZNBu4mNBIEN4upM4JmAoKWlDr
	dSEFvYjnf7IKsgpzk+r2FfiupBib7OZbFwwXlpIcxgpz6jmZ0+oymaRoLqLrnX8/pAfzzuM/hI7/l
	wlmEK9dT67KqJ+7tVIeR/VyQtWGDYVDKBvEXxaoNJhDa8y7fcLeZAiiWy4SbuoU5In1kwVrfxr4QX
	BNqiJNqNmMKy314PkhwNPC4ZdGkq/Lu/qZrXzPNX6GR7KeZNpxFvag3BbZBeD/V/bVy0M0M4mOgHY
	A1jjxvjPVNwbqh/bmuiCYxgBAX5HpbvZnzrz1ADBFgHn/cOE6YGSg+6o0Ki1Mwyl6eLw4FjM7mrbK
	pkpE9T7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiE2Y-00000002bV8-2l71;
	Mon, 28 Dec 2026 16:57:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiE2W-00000002bUy-3Rt2
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 16:57:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4638940D94;
	Mon, 28 Dec 2026 16:57:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A2081F000D9;
	Mon, 28 Dec 2026 16:57:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798477060;
	bh=gXeNBDOUf5nGbyaXj9EgIRk8e0rFBxms7fQuF3Kq40s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=C5LVKfGutYoLdudm5hWz0ATTPsCJo3k1ycESnx+z7EVMcz28DoGiIwIzrZE2/j4Y8
	 raYvE3kvKQSSnRShqvOHEHEwsmp4IgjghYrh2SoFgKuRvr7dZBOS6R4Ac57Ptfafb0
	 gRzB/6/bv2t6tWdYTf8oo0hGRk0yhYf13gJ1YV9rg4SfbNJPKW9NgK57tTH1nLBWek
	 GFuvQ16MH4QYVoQeKciy2EB3dC7vscd6jwjKRgJYXoCnqMha1ucgkERZIi6f7rnqG6
	 xJW9wZYU8yhmFdlel+YIN+r9RoZh4xP5pcifr4GbbGPBAGzDLs0f3FubP18y2qVw1x
	 KVeo745RR5MXw==
Date: Mon, 28 Dec 2026 09:57:38 -0700
From: Keith Busch <kbusch@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Peter Jung <ptr1337@cachyos.org>, linux-nvme@lists.infradead.org
Subject: Re: [PATCH 1/4] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Intel
 670p
Message-ID: <azKVAqdRHUIdqkl6@kbusch-mbp>
References: <20261228161632.188571-1-ptr1337@cachyos.org>
 <20261228161632.188571-2-ptr1337@cachyos.org>
 <sashiko-outbox-290612@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-290612@kernel.org>
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 04:22:30PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] nvme-pci: inaccurate Fixes tag cites 2e8e30b3cf9f instead of
>   v6.4 exposure
> --
> 
> commit 652d92bbc2a3712f755885f8cff4635e2b61f350
> Author: Peter Jung <ptr1337@cachyos.org>
> 
> > nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Intel 670p
> >
> > An Intel 670p (8086:f1aa, firmware 002C) logged AMD-Vi read faults
> > after upgrading to 7.4. Limiting requests to 128 KiB stopped them.
> >
> > On a second 670p running a distribution kernel with a 256 KiB request
> > limit, all 60 faults logged during 242,709 reads of 132 KiB came from
> > requests with the PRP list at offset 0xf00 in a 4 KiB page. Each
> > page-aligned read of this size fills the 256-byte list exactly.
> >
> > Align small descriptors to 512 bytes so the list cannot start at
> > 0xf00. With this quirk set via nvme.quirks and the request limit
> > unchanged, the same test logged no faults in 242,968 reads.
> >
> > Fixes: 2e8e30b3cf9f ("Revert "nvme-pci: clamp max_hw_sectors based on DMA optimized limitation"")
> > Link: https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8081114913
> > Link: https://github.com/omacom/omarchy/issues/24182#issuecomment-7977169910
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Peter Jung <ptr1337@cachyos.org>
> 
> [Severity: Low]
> Should the Fixes tag cite da9619a30e73 ("dmapool: link blocks across pages")
> instead of 2e8e30b3cf9f ("Revert "nvme-pci: clamp max_hw_sectors based on
> DMA optimized limitation"")?

Not sure how you landed on the dmapool patch. That didn't change the
offsets the driver can get from its pool allocations. It just made it
more efficient to get the elements. The problem for these protocol
non-compliant devices goes back back to the beginning of this driver.

