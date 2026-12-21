Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DCC606A31A
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 06:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tlWMZSfd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMk0o9PY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WwCeMb6PpYEvrblayjlZbV18zZ/pzewyziVE/+FGv/M=; b=tlWMZSfdbIz5te
	QhcXfjb9pg8wUDggtl1ShFjEt9fmZ3PiHKq4C+kFjWbH2mHH5gsAch2KmKPSaTTmXI4NBsThf8Vo1
	Xcnyx15S3BPd62MdB0is/DVj3nX9LFSM0Nb6pKi2AQvu28VEGEzpd7MQjQZokbJ8bF+C4BcG0GGap
	K8ro8v+IVjEzF0c0Ff8bHe0UDLjwj0kRIvkQzFwIv/uHkzMpSp7RTAJy1vOQ4gGT8MSbNPA+Bo0oQ
	czT7y0rLaEX1F/ENG3iXdV5zj89+cfQmMvOn1Hg+HgsSimbyg+smpLKvshaUAIEPJxISjJ1HwSfAQ
	e7klgIyhA/PlHM3gKAnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfX4X-00000007HvG-0V8G;
	Mon, 21 Dec 2026 06:40:37 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfX4V-00000007HvA-3571
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 06:40:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D47DB60D03;
	Mon, 21 Dec 2026 06:40:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77DC21F000D9;
	Mon, 21 Dec 2026 06:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835234;
	bh=WwCeMb6PpYEvrblayjlZbV18zZ/pzewyziVE/+FGv/M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jMk0o9PYxelNGUbRYZPs5o5b3S8sB886RHtJY4eFdUjOVw49mHhLKjG1P9UBvBfJI
	 A+XiOCI51Zot6aJwApsRD/SJldLlpaE1j0R02U04tm70qsiORUoVF6aw3IrJK1+RJY
	 oVQQRGJJcB9SmDkgqASQyuMT+5+Laro/AT4ZaUQDJDB3hQsOXeMfKkWJiDUS0qXA2Q
	 p7dYO2Z/FOlzCcy1v39gHW2Tb9awYUWz9A7te3jgXBJkZmZVjcw3r1ai7O5HFFnOkQ
	 DR8BNstKUibZst+5ykuMmSd9Vgm+S4Ko5uywGdcb3iMVd2XnYyXtVdCKWOt7GHVY8y
	 H6qgmgwdsKuiA==
Message-ID: <sashiko-outbox-281027@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] nvme-pci: free the host memory buffer on
 hibernation
To: =?utf-8?b?UmFtw7NuIEplc8O6cyBNaXJhbmRh?= <ramonjesusmiranda@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261221062203.33513-3-ramonjesusmiranda@gmail.com>
References: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
 <20261221062203.33513-3-ramonjesusmiranda@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 06:40:34 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvme-pci: nvme_simple_suspend() frees HMB forcing NOIO
  high-order realloc
--

commit 562f313f0afc5da3017a07b02c7b391a5420d276
Author: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

nvme-pci: free the host memory buffer on hibernation

This commit frees the host memory buffer and clears ndev->hmb in
nvme_simple_suspend() after disabling the controller so that a fresh
buffer is allocated on thaw and restore without NVME_HOST_MEM_RETURN.

> diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
> index 353e1acd95d25..3fb4fe7a59db4 100644
> --- a/drivers/nvme/host/pci.c
> +++ b/drivers/nvme/host/pci.c
> @@ -4303,8 +4303,23 @@ static int nvme_suspend(struct device *dev)
>  static int nvme_simple_suspend(struct device *dev)
>  {
>  	struct nvme_dev *ndev =3D pci_get_drvdata(to_pci_dev(dev));
> +	int ret;
> +
> +	ret =3D nvme_disable_prepare_reset(ndev, true);
> +	if (ret)
> +		return ret;
> =20
> -	return nvme_disable_prepare_reset(ndev, true);
> +	/*
> +	 * Free the host memory buffer, which the disabled controller no
> +	 * longer uses. Otherwise it is saved in the hibernation image and
> +	 * nvme_setup_host_mem() re-enables it after restore with
> +	 * NVME_HOST_MEM_RETURN, although its contents are those of snapshot
> +	 * time and the controller has used it, and the boot kernel's buffer,
> +	 * since then.
> +	 */
> +	nvme_free_host_mem(ndev);
> +	ndev->hmb =3D false;
> +	return 0;
>  }

[Severity: Medium]
Can freeing the host memory buffer in nvme_simple_suspend() cause HMB
reallocation on thaw and restore to stall in direct reclaim and shrink or
disable HMB on systems without an IOMMU (or with iommu=3Dpt)?

nvme_simple_suspend() runs on both .freeze and .poweroff, so freeing HMB
here forces nvme_reset_work() -> nvme_setup_host_mem() ->
nvme_alloc_host_mem() to reallocate it from scratch twice per hibernation
cycle.  Without IOMMU page merging, nvme_free_host_mem_multi() returns
the 4 MiB chunks to the shared MIGRATE_UNMOVABLE free lists.

Because nvme_simple_resume() queues nvme_reset_work() asynchronously,
concurrent allocations during thaw (while the hibernation image is still
pinned) or restore can split those freed 4 MiB blocks before
nvme_setup_host_mem() runs.  nvme_reset_work() wraps nvme_setup_host_mem()
in memalloc_noio_save(), and pm_restrict_gfp_mask() is also active during
hibernation, clearing __GFP_IO and disabling compaction.

In nvme_alloc_host_mem_multi(), each 4 MiB chunk is allocated with
GFP_KERNEL without __GFP_NORETRY, so a failing chunk stalls in synchronous
non-IO direct reclaim while NVMe namespace queues remain frozen.

The loop then breaks on the first failure, and nvme_alloc_host_mem()
accepts any partial size >=3D min without trying smaller chunks, permanently
shrinking HMB or leaving it disabled if min cannot be satisfied.

Could the driver avoid NVME_HOST_MEM_RETURN after restore by keeping the
boot-time HMB allocation and omitting the Memory Return flag on resume
instead of freeing and reallocating it?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221062203.3351=
3-1-ramonjesusmiranda@gmail.com?part=3D2

