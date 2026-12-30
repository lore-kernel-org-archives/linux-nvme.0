Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1671606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 17:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l/EiY50G;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHHRQrWG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Tg1zCgLVLFqJyb5zhWF9g+ohTsib2Fyk8UhijiuYcBI=; b=l/EiY50GjKFtKvltqqn0uEJFlQ
	afSNRGer6vOwaP9u7rMlP6Xv+Hi6uUVvI67m/thKdjA7n+VjfAMuarQR+aVY0CVDYrxG+jZj//Npo
	rq+jE550VTQofKXZi9DRtTVSfa+IpBDclK1V5tGzyrxrK7Lsqp/nRnh5hWWXEg/nsJNEz4XwdRtfQ
	0ksryPTggJBTrVH6WoaWky+9CF92QCmt87NumtEe7AxxdOhdUL67PJ1ktcukWu28WZ6c6Dud7drFp
	lIqNlN5cZ4IMdIgLJuQbHHYtQdqanaNSgtwzse43t64SZgLYviwkTWchGw+z5sDImqLuZglp5XWjm
	OPBvR6HA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xixQC-000000067c4-2cd5;
	Wed, 30 Dec 2026 17:25:08 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xixQB-000000067bi-1C9o
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 17:25:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8ADB360B51;
	Wed, 30 Dec 2026 17:25:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1C481F00934;
	Wed, 30 Dec 2026 17:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798651506;
	bh=Tg1zCgLVLFqJyb5zhWF9g+ohTsib2Fyk8UhijiuYcBI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZHHRQrWG1USccmFAGcoaJtJ11jGGFHwkchT1+7tE/OF/QRHS+GP1zFGILs3IR9xDR
	 1bRnShv4ZorIqPI8JsZny/oV2yezVegnuJxKitgwX6+jRMY6UVVgsebHh5BBlLQ+Id
	 6br+bHXJtTaZyYK09kBbca5nvfTZtYp1K+bjh8t31/ClwKRemrNXMer27P2c3VE31l
	 /VzKJ757GohTt0rjMZP0nFeOKS1KQlIUL+LREDQQbVFAntGSV4c1bop2gasoVLbM6U
	 d2HrVUZnJNci272PbuXhZpa93r5/C4ep280cwlAvFmGPl1Lsn4GzqmTcqG32OD9lOf
	 km9EnfNu30OrA==
Date: Wed, 30 Dec 2026 10:25:04 -0700
From: Keith Busch <kbusch@kernel.org>
To: Brian Witte <brianwitte@mailfence.com>
Cc: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston
 NV3 (2646:5025)
Message-ID: <azU-cEW-5RJ8btLm@kbusch-mbp>
References: <20261230033352.10149-1-brianwitte@mailfence.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230033352.10149-1-brianwitte@mailfence.com>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 04:34:05AM +0100, Brian Witte wrote:
> A Kingston NV3 with PCI ID 2646:5025 (KINGSTON SNV3S2000G, TC2201
> controller, firmware P3BR0A27) logged 580 page-aligned AMD-Vi
> IO_PAGE_FAULT events (flags=0x0000) across 16 of 24 boots on v7.4
> (68.4 hours), and none on v7.3 (4 boots) or v7.2 (31 boots). On a
> faulting boot, the fault address matched the exclusive end of a 4 KiB
> small NVMe descriptor pool page.
> 
> With nvme.quirks=2646:5025:dmapool_align_512 on the same v7.4 kernel,
> 4 boots totaling 9.8 hours (including a kernel build on the root
> filesystem) logged zero faults.
> 
> Add NVME_QUIRK_DMAPOOL_ALIGN_512 for 2646:5025 alongside the existing
> 2646:5028 Kingston NV3 entry.

Duplicate of this posting:

https://lore.kernel.org/linux-nvme/20261228161632.188571-4-ptr1337@cachyos.org/

But is there any chance anyone is reporting this protocol breakage to
the vendor? I think they really ought to know their devices are not
compliant as this is not just Linux problem at that point.

