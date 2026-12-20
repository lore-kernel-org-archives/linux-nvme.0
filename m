Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D59606A31A
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 17:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hLiezBwc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mi6f+qLl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oB5ZEs7Bt8lymN4g7sBGari2iBVe1eWX6Bu1lexy2uE=; b=hLiezBwc+dUjBN
	JAtik9CDs6od9dJQWd51CChD3IXxYisvUB8n7BGEzOlqMRG+WNat7U+5q7rEABE+5MlVE89Aqn6iv
	W7ITTuwMDGozIeHYJU+UdAK4t5LMaESARjAzjVgLQe3dYkyMHSDZ/5cSWmy7jviJXN91iLfztOPPy
	uLsHzw8K5v/dyO9e/ghTasvedm6MX7cRLhK7ysSIS9uHWk8WXaNsFhX8eTzrhMnICy3frpsDvmGim
	229PQd/5jJ18wjObTbUGuFULM8b9U/+kx4DUal2VH2aa1MXECIwC94fQzF8360UOVShSzz5hvwx7+
	kzxT657QtcyxjR1irqlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfKJJ-00000006aEW-2qss;
	Sun, 20 Dec 2026 17:03:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfKJI-00000006aEO-0tJF
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 17:03:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0C73360E0E;
	Sun, 20 Dec 2026 17:02:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A63711F000D9;
	Sun, 20 Dec 2026 17:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797786178;
	bh=oB5ZEs7Bt8lymN4g7sBGari2iBVe1eWX6Bu1lexy2uE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mi6f+qLlMuNZ63Aq3BTuSjz37MAONVX7Z2UohxavX9JtaKPyt6JTheGcxTwZjmN0o
	 UM+27/L5VA+6no/3f5qCoCR2zPe+hbMClVyVtYQeWJI+bsKP2qebZsReTLy+/FC9x1
	 EwjBIgSyhX8ILCidfmDq87Yf8wY3iWqJ8XMQr+14P1VmhmAcosci0Y0o+lYYBf9ETx
	 u+HVvUO0E8ATEAnos+NbGe6GJpN9yp0PdayB0H/thNp2MjQ6uxF5PPt7T7NnXmY0j0
	 UXI+iYhy8/X/Noo0Opxo/RC+YZzAgOQGRRh4hAqf1L9afFH4xjCKvA3h8UhampsRwz
	 h8WNa94IGsykw==
Message-ID: <sashiko-outbox-280538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH blktests] nvme/085: test a file namespace on overlayfs
To: "Chung-Wei Lan" <zwwe1f@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261221-blktests-nvme-085-v1-1-zwwe1f@gmail.com>
References: <20261221-blktests-nvme-085-v1-1-zwwe1f@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 17:02:58 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] nvme/085: requires() omits tmpfs check before test() mounts
  tmpfs
- [Low] nvme/085: unchecked mount/truncate and missing error or signal
  unmount cleanup
--

commit 3e76bbcc77d5c4fb7b6f6e420060c5cd6612eb49
Author: Chung-Wei Lan <zwwe1f@gmail.com>

nvme/085: test a file namespace on overlayfs

This commit adds the nvme/085 blktest, which backs an NVMe-oF file
namespace with a file on overlayfs and verifies that the host exposes the
namespace with the expected size and logical block size.

> diff --git a/tests/nvme/085 b/tests/nvme/085
> new file mode 100755
> index 0000000000000..8151cdc287846
> --- /dev/null
> +++ b/tests/nvme/085
> @@ -0,0 +1,84 @@

[ ... ]

> +requires() {
> +	_nvme_requires
> +	_have_driver overlay
> +	_require_nvme_trtype_is_fabrics
> +	_require_kernel_nvme_target
> +}

[Severity: Low]
Should requires() also check for tmpfs support before test() mounts tmpfs?

Overlayfs does not select or depend on tmpfs in Kconfig, so on a kernel
built with overlayfs enabled and tmpfs disabled, requires() passes and
test() fails at mount instead of skipping cleanly.

[ ... ]

> +	mount -t tmpfs tmpfs "${dir}/rw"
> +	mkdir "${dir}/rw/lower" "${dir}/rw/upper" "${dir}/rw/work"
> +	mount -t overlay overlay \
> +		-o "lowerdir=3D${dir}/rw/lower,upperdir=3D${dir}/rw/upper,workdir=3D${=
dir}/rw/work" \
> +		"${dir}/merged"
> +	file=3D"${dir}/merged/img"
> +	truncate -s "${NVME_IMG_SIZE}" "${file}"

[ ... ]

> +	umount "${dir}/merged" "${dir}/rw"

[Severity: Low]
Should test() check the exit status of the mount, mkdir, and truncate
calls and unwind earlier mounts on failure?

Without error checks, a failed overlay mount lets test() continue on the
underlying temporary directory, configure the NVMe target against a
non-overlayfs file, and then call umount on an unmounted path.  Similarly,
if truncate fails, stat leaves fsize and bs empty while the test still
sets up the target.

There is also no trap to unmount "${dir}/merged" and "${dir}/rw" if the
test is interrupted or exits early, which leaves both mounts active and
prevents cleanup of the temporary directory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-blktests-n=
vme-085-v1-1-zwwe1f@gmail.com?part=3D1

