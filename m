Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BE4606A32E
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 18:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mfg23iYw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpyC3dbS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xQEeIYkMx8SUBwQm7Hw9isi6xuihJnZjUXqelFuU58U=; b=Mfg23iYwwY7Iq+
	08LdcxAAHeB/PoWYP6UzfzYufrQGCkyvisF55ANr7x3EDnWCgP43/8hKG+lYlobbdbY7Wh0RIm/7o
	hBzB5xgBK/UHICsAGJu2g1b4AVihn6yXiuoKocIN50kV++83Zp81mfkT5hV6A/Oc2ojw9x1Awhp+/
	+9p8o0BfjzL9Yov1CivUOwQzEKbqrKLrGTlncOvu9MB6qPWSFMbuR+gaMOcvPDRWXTQ6WEbGSvDw7
	ZTPYTHGHFCnJfm1wjaSCzxPIPUcP6nrrtEmPPqBuzDi8lGHovgL5NjLGVCqLd0PBHxf0EBy5uPwpW
	Ti+8OBI/FeFkCxWW1pww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecsR-00000003Pp4-1VHd;
	Fri, 18 Dec 2026 18:40:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecsQ-00000003PoY-19d4
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 18:40:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C86674533D;
	Fri, 18 Dec 2026 18:40:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76B3F1F000DA;
	Fri, 18 Dec 2026 18:40:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619221;
	bh=xQEeIYkMx8SUBwQm7Hw9isi6xuihJnZjUXqelFuU58U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hpyC3dbS6/6P3MAwIi9DBuyAD4skYdLn0O5DafYfKT5LkP1VAgBIPjowC4zmlbJzN
	 +QP1TZN0Zz4xH65YaC3AjzSRSy/H9zwxnq6XTz+YtEQvNbndR3NKmJsS9pFCSGEcgk
	 xBYztGjrZa69LCTdS/beUt6aZDiPo2TCdI0ZfYxyZRNqElXyzNWRaGb+VuiYtRh0f8
	 30x9B95U2z+A6ARartBQTSEP+EZWQLT1uV/rX5KXhgZSRhqAn9KJv6DcrwbQmWZ8CN
	 ydfcgkVGPr70d4bWj41LIuxgf8davmjICuanICq1wGkkMESvLknfcSOieOQCocQ0HU
	 2DQzmNPkI8adg==
Message-ID: <sashiko-outbox-278414@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] nvmet: pci-epf: bound the SGL segment walk
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261218182803.61372-1-bugs@stellman-greene.com>
References: <20261218182803.61372-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:40:21 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvmet: pci-epf: ctrl->max_sgl_segments set to mdts bytes is
  excessive
--

commit 3275951d43f3e0546b00a88d0c1b108e4618d234
Author: Andrew Stellman <astellman@stellman-greene.com>

nvmet: pci-epf: bound the SGL segment walk

This commit adds a max_sgl_segments limit to struct nvmet_pci_epf_ctrl,
initialized to ctrl->mdts, and aborts nvmet_pci_epf_iod_parse_sgl_segments()
with NVME_SC_SGL_INVALID_COUNT when a segment chain exceeds that limit.

> diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
> index 1b763effc1332..ce25342a61b56 100644
> --- a/drivers/nvme/target/pci-epf.c
> +++ b/drivers/nvme/target/pci-epf.c

[ ... ]

> @@ -2036,6 +2044,8 @@ static int nvmet_pci_epf_create_ctrl(struct nvmet_p=
ci_epf *nvme_epf,
>  	mutex_init(&ctrl->irq_lock);
>  	ctrl->nvme_epf =3D nvme_epf;
>  	ctrl->mdts =3D nvme_epf->mdts_kb * SZ_1K;
> +	/* Allow one SGL segment per byte of the maximum transfer. */
> +	ctrl->max_sgl_segments =3D ctrl->mdts;
>  	INIT_DELAYED_WORK(&ctrl->poll_cc, nvmet_pci_epf_poll_cc_work);
>  	INIT_DELAYED_WORK(&ctrl->poll_sqs, nvmet_pci_epf_poll_sqs_work);

[Severity: Medium]
Is setting ctrl->max_sgl_segments to ctrl->mdts in bytes too large to
bound a self-referencing SGL segment effectively?

With the default mdts_kb, ctrl->max_sgl_segments is 524,288 on 4 KiB
pages and up to 33,554,432 on 64 KiB pages.  A self-referencing 16-byte
segment yields nr_sgls =3D=3D 0 on every fetch, so the loop runs for the
full limit.

Each iteration performs a synchronous PCIe DMA transfer or acquires
nvme_epf->mmio_lock for an MMIO transfer, which starves other queues
and blocks destroy_workqueue(sq->iod_wq) during controller disable or
PCI link-down.

For chains that carry data descriptors, nvmet_pci_epf_alloc_iod_data_segs()
also hits KMALLOC_MAX_SIZE in krealloc() well before ctrl->max_sgl_segments
is reached, causing quadratic tail zeroing in __do_krealloc() and failing
with NVME_SC_INTERNAL instead of NVME_SC_SGL_INVALID_COUNT.

Rejecting empty chained segments (nr_sgls =3D=3D 0) and capping
max_sgl_segments well within KMALLOC_MAX_SIZE /
sizeof(struct nvmet_pci_epf_segment) would address both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218182803.6137=
2-1-bugs@stellman-greene.com?part=3D1

