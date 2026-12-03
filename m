Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 693D7606A32C
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 15:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=scKHBKVs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJjVjQeI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mtaeUxRh3cwUxneW8w7kDHmejLpaybT1j9tlqYPr54U=; b=scKHBKVs9qPnslZHbBTI1jdJ4g
	bQ8H9PpklUMWFGsJf2svd12gqaGKiYmDY9GoBulXPfY712gJVfeiTkKE46yAEmZtbfx3abDmQVKyP
	1Yfykle4rnS2287/CfVI2bLRXXsvHeHgb0hY+7JrEPTZB8bnTvTcLLD0wBfF9iODpTG6qUFk4RkLw
	IaGtDjd6lYLXl2CDlFNJtnfPbd38VWEh/4R0oDcxZr+vVMH27nPIu2GCwaLSKJEjxzL2WzOqvx4kZ
	ZZn5LTKDBYPr7WK0tDF1Md2MI1qBmiNpG0d2R8zREiOe6offY16IQIB3jA2Jhi56+V9ZL6aAoHgku
	GyDg4cGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ92x-0000000FCGP-3EYp;
	Thu, 03 Dec 2026 15:48:35 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ92w-0000000FCGG-2AZe
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 15:48:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A75AC61249;
	Thu,  3 Dec 2026 15:48:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 201171F000C1;
	Thu,  3 Dec 2026 15:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796312913;
	bh=mtaeUxRh3cwUxneW8w7kDHmejLpaybT1j9tlqYPr54U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BJjVjQeIEdJulwj91F8fW1MFoXqa2QM3IRM3D9jcOWU21EGi3/8YdeBXkdQGtz54w
	 T7hlqHFIj+DEFZEDOyWVineuVj1QnrhjTD1GhPq9hAyCo3zcQD4LrwyNNDu10Zo2E0
	 TWgR8wcq7yXtXKVcfDgRhUogPFRSmcOAg+4hyuP16lMN3FZimf1oWNYjpt5B+x1DrN
	 I4m7U/UNUc5qVZTqcqPG2NQDjpJWj491jeIVfkbi4lzmJ2bVSujJ7awZIpIL6IJTag
	 tiWmSaSaEHl+djLvan4Uy+Ai4J0goiG/2o9dLSDC3T4d6BkxiMTzM3dpryO5qRH6Q0
	 Dkajj1Iy2DChQ==
Date: Thu, 3 Dec 2026 08:48:31 -0700
From: Keith Busch <kbusch@kernel.org>
To: Fengnan <changfengnan@bytedance.com>
Cc: Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@meta.com>,
	linux-nvme@lists.infradead.org, linux-pci@vger.kernel.org,
	tglx@kernel.org, namjain@linux.microsoft.com
Subject: Re: [RFC PATCH 0/3] nvme-pci: dynamic interrupt moderation
Message-ID: <axGPT_fnLZ7VjT4Q@kbusch-mbp>
References: <20261013223543.395054-1-kbusch@meta.com>
 <16e8bc03-42c2-4bc8-bce9-dab49aad66b8@bytedance.com>
 <20261028150712.GA16374@lst.de>
 <auIRf1QATQjVDtkH@kbusch-mbp>
 <d9210bcdf73fbe1ac8b6ec132865609a3ed68688.9ea1a2e5.340e.41d7.bbaa.69129ddcead9@bytedance.com>
 <8d42a690-79f7-4431-bffb-73decfc97dad@bytedance.com>
 <e5de8bb4-6605-47f0-98f0-d7246602e566@bytedance.com>
 <20261203080045.GB29002@lst.de>
 <c41a71ff-1011-4049-a674-25a083045266@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <c41a71ff-1011-4049-a674-25a083045266@bytedance.com>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 04:14:36PM +0800, Fengnan wrote:
> For me, I hope Keith will choose a direction: DIM or non-DIM, and then
> I´ll move forward in that direction. DIM is fine with me, too.

Sorry for the slow response on this.

Let's forget DIM. The DIM one mostly worked around it rather than fully
committed to using it. Maybe it could be made more flexible for this
driver to use it, but let's not wait on that.

I think we need to move the hybrid irq/poll handling into a generic
library, so this isn't nvme-private. The idea is a timer-driven irq_poll
helper. I have something on top of the disable_irq_noflush() series,
with nvme-pci built on your non-DIM version. I'm just trying to reserve
some test equipment to run it on right now, I'll post it once confirmed
to be working.

