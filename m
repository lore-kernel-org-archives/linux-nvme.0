Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0F9606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 03:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TK4wAxW2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WV58XpJT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Z/r9+qQJBY0AY/UH/hLRnOi4p7X8Mtziq7AFKawgIlY=; b=TK4wAxW27qY+m9
	3dYhCR6OItCSrHQlknC/HHGUpao+NwGsRsDJs411l/OrLkRe8Y9I2nGoUsOWCRenUQEPfrQYQlJOZ
	gAZys6rKskElzIoF6zlMXvhXP/IHXIptAoWCzRStIPA/DEBNRA6JH3KnNrkWh1gNGZnh798z1jGoq
	ClCTPc7CXAtnce4Wnu35uqbQtlrIlcTyjBj3tNudsLagBQwqtWaryrcyBtxU+d2Mn8AOatw+Jm8xQ
	LtYb9qtxeSjG97yqqx4VDZDn4mNcGHawVyj6dkjc1NnMPudBhHtX1dgpN5ds94XSpSc58YQ92zT1G
	CBGZXWMSyz/ujVefE6MA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfrG-0000000CIjy-1S0O;
	Wed, 16 Dec 2026 03:39:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfrF-0000000CIja-0JjP
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 03:39:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 750E444340;
	Wed, 16 Dec 2026 03:39:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 460291F00936;
	Wed, 16 Dec 2026 03:39:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392352;
	bh=Z/r9+qQJBY0AY/UH/hLRnOi4p7X8Mtziq7AFKawgIlY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WV58XpJTnt7RPcdYvbGY/xQSJfhi6IaO7kfvPx4w6rSuCtMERn55N0+az2WpLbr1T
	 pRfaqvljetrMycVDeK/+AlqounY5sVoXE4UJaCzpuNrR0YyPSZi1xKtW/rNkVmWM3m
	 VznPjaJWCDCTu3JaXC2rw151H+KS9hcextL9JDKeMVCNg8p67JY54CrZlV/jmtW1rh
	 Xj0e1W65sy7Y2DMnhGV2rS7uq1vgD2BXK+shyERJTQS0Yr0CwU9FMjzqgLND+Rrszn
	 T/AVZFFHRc/VWVLrlPS9p17VNEt+xiq3XhXjYkd5lnII9XyFXdzKRkFub1bscbpNzm
	 4Z/SnBA/LNTew==
Message-ID: <sashiko-outbox-271999@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet-rdma: avoid reading the command buffer after
 reposting it
To: "Ruozhu Li" <david.li@jaguarmicro.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261216032639.45932-1-david.li@jaguarmicro.com>
References: <20261216032639.45932-1-david.li@jaguarmicro.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 03:39:11 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvmet-rdma: missing Fixes trailer for
  nvmet_rdma_rw_ctx_destroy() bug fix
--

commit 84967eee4883dbcb58a8384b920d9d08842716f4
Author: Ruozhu Li <david.li@jaguarmicro.com>

> nvmet-rdma: avoid reading the command buffer after reposting it
>
> nvmet_rdma_queue_response() reposts the receive buffer before the
> RDMA RW context is destroyed. At that point the device owns the
> buffer and may overwrite it with a new command.
>
> However, nvmet_rdma_rw_ctx_destroy() still calls nvmet_data_dir()
> to determine the DMA direction from req->cmd. If the new command
> has the opposite direction, the DMA mapping and unmapping directions
> will differ, which can trigger the following warning with
> CONFIG_DMA_API_DEBUG=3Dy:
>
>     DMA-API: device driver frees DMA memory with different direction...
>     ...
>     Call trace:
>      check_unmap
>      debug_dma_unmap_sg
>      dma_unmap_sg_attrs
>      rdma_rw_unmap_sg
>      rdma_rw_ctx_destroy
>      nvmet_rdma_rw_ctx_destroy
>      nvmet_rdma_release_rsp
>      nvmet_rdma_send_done
>
> Cache the DMA direction in nvmet_rdma_rsp when initializing the RDMA
> RW context and reuse it when destroying the context.
>
> Signed-off-by: Ruozhu Li <david.li@jaguarmicro.com>

[Severity: Low]
This fixes a DMA-API bug present since the driver was introduced.  Should
this include:

  Fixes: 8f000cac6e7a ("nvmet-rdma: add a NVMe over Fabrics RDMA target dri=
ver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216032639.4593=
2-1-david.li@jaguarmicro.com?part=3D1

