Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4492B606A31A
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 17:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jIiXrEds;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUz+2u9K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OTOwErb0TUKYogYaKYthjSW8FuePIXS93FDTN/VDx7M=; b=jIiXrEdsUrn0tF
	OgpsyUxTJlQYWwwMngFuepl3B7LSWO2SSMXE0Sly3KHHCcsKucNd/pnvPu6rwgqVExtGhi1yEF7Re
	ExvBM3scSuv02ly/4iauJuypuVfIZaFjeIl8u/Si+rfDzHRWDk6dk08130ihUwgwbzmkEVDqcX4Jg
	kDFGQP7Iy7hFeUi5QUUgNWjqyfp8kiXwRk1QTuWDly4vpZUFcuKCWSztBpVv0cMjO0ydj0k8PI0Eg
	X7itO3J3mb88VgF4gA1pPRZ/6H8IqAL4iJ++O9v1lM5jJsqJYS0QoRXrix4qzxrRvvNQxllYuZ6ST
	sKTRuIAoo8zPEPP05NHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfKLY-00000006aKY-3pmH;
	Sun, 20 Dec 2026 17:05:20 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfKLX-00000006aKS-3zX6
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 17:05:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9BD5343BF5;
	Sun, 20 Dec 2026 17:05:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DFA01F000DA;
	Sun, 20 Dec 2026 17:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797786318;
	bh=OTOwErb0TUKYogYaKYthjSW8FuePIXS93FDTN/VDx7M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LUz+2u9KChIMtXMXATVvvOHy0Tpx+tSepk7fO1RU3rb7RSNWDw8WHtuxK9v2WElWs
	 1rM8rdyVknE5jwmhuow6BPMUbkKurFu3Q90KvPtv29dvkXXNh4vfAj1biNmQN1ZrXx
	 pSX2dgfz0BUhKa5nC4qF7XsRJ6asSUSHb0DemArhSM0c165EGsdIOKs0XqPNi9+gw1
	 Ty99CAscqauAcP4YvVR8jzOyj4vsKacEzvOx5Q0MtCkgIWzPicn1rTgVdYjhYYYwIS
	 QiSBsczgcEQn3/6TcH3r6t6TyhVFAyRA6t7PTGsrukgW5Rpu5DeZ3vFkbVlU1lWl82
	 UaucToWebFxCw==
Message-ID: <sashiko-outbox-280540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] nvmet: use vfs_getattr_nosec() for the size and
 block size of file-ns
To: "Chung-Wei Lan" <zwwe1f@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261221-nvmet-file-blksize-v3-1-zwwe1f@gmail.com>
References: <20261221-nvmet-file-blksize-v3-1-zwwe1f@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 17:05:18 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] nvmet: unconditional stat.blksize breaks file-ns LBADS ABI
- [Medium] nvmet: nvmet_file_ns_revalidate() silently drops getattr
  errors
- [Medium] nvmet: blocking getattr in Identify NS stalls transport
  workers
- [Low] nvmet: subsys->lock held across blocking getattr in
  revalidate_size
--

commit 3066f48c3847d96383dcdb2ae20ee02b40b0aa47
Author: Chung-Wei Lan <zwwe1f@gmail.com>

nvmet: use vfs_getattr_nosec() for the size and block size of file-ns

This commit switches the NVMe target file backend from reading inode
fields directly to calling vfs_getattr_nosec() for namespace size and
block size, while keeping bdev_nr_bytes() for block devices with
buffered_io.

> diff --git a/drivers/nvme/target/io-cmd-file.c b/drivers/nvme/target/io-c=
md-file.c
> index b9d221eeef575..bd9c3266d3b73 100644
> --- a/drivers/nvme/target/io-cmd-file.c
> +++ b/drivers/nvme/target/io-cmd-file.c
> @@ -13,9 +13,30 @@
> =20
>  #define NVMET_MIN_MPOOL_OBJ		16
> =20
> +/*
> + * Ask the file system for the size and block size rather than reading t=
hem
> + * from the inode: overlayfs, for one, leaves i_blkbits at 0.  getattr r=
eports
> + * the size of the device node for a block device used with buffered_io,=
 so
> + * take its size from the block device.
> + */
> +static int nvmet_file_ns_getattr(struct nvmet_ns *ns, struct kstat *stat)
> +{
> +	int ret;
> +
> +	ret =3D vfs_getattr_nosec(&ns->file->f_path, stat, STATX_SIZE, 0);
> +	if (ret)
> +		return ret;
> +	if (S_ISBLK(stat->mode))
> +		stat->size =3D bdev_nr_bytes(file_bdev(ns->file));
> +	return 0;
> +}

[Severity: Medium]
Can calling vfs_getattr_nosec() with query_flags 0 stall transport
workers during Identify Namespace?

nvmet_execute_identify_ns() calls nvmet_ns_revalidate() synchronously on
the transport execution worker.  Even without AT_STATX_FORCE_SYNC,
query_flags 0 still triggers blocking network or FUSE RPCs once cached
attributes expire or STATX_SIZE is invalidated (for example,
nfs_getattr() -> __nfs_revalidate_inode()).

On nvmet-rdma, all admin queues share comp_vector 0 on a pooled
IB_POLL_WORKQUEUE CQ with vector-0 I/O queues, so a slow getattr
head-of-line blocks unrelated admin and I/O queues.  On nvmet-tcp, it
blocks nvmet_tcp_io_work(), which can starve Keep-Alive and trigger KATO
disconnects.  Passing AT_STATX_DONT_SYNC on the Identify path or
offloading revalidation to nvmet_wq would avoid stalling transport
workers.

>  void nvmet_file_ns_revalidate(struct nvmet_ns *ns)
>  {
> -	ns->size =3D i_size_read(ns->file->f_mapping->host);
> +	struct kstat stat;
> +
> +	if (!nvmet_file_ns_getattr(ns, &stat))
> +		ns->size =3D stat.size;
>  }

[Severity: Medium]
Should nvmet_file_ns_revalidate() propagate or report errors from
nvmet_file_ns_getattr() instead of dropping them?

Unlike i_size_read(), vfs_getattr_nosec() can fail (for example with
-EIO or -ESTALE on a network or FUSE filesystem).  Because
nvmet_ns_revalidate() returns oldsize !=3D ns->size, leaving ns->size
unchanged makes a failure indistinguishable from an unchanged size:
nvmet_ns_revalidate_size_store() returns success to userspace, and
nvmet_execute_identify_ns() silently reports the stale cached size.

[Severity: Low]
Does calling vfs_getattr_nosec() from nvmet_file_ns_revalidate() extend
the hold time of ns->subsys->lock in nvmet_ns_revalidate_size_store()?

nvmet_ns_revalidate_size_store() holds subsys->lock across
nvmet_ns_revalidate(), which previously only ran non-blocking
i_size_read().  If a namespace is backed by a stalled network or FUSE
filesystem, holding subsys->lock across the blocking getattr RPC stalls
controller connects, teardowns, and AENs on other namespaces in the same
subsystem.

[ ... ]

> @@ -47,14 +69,16 @@ int nvmet_file_ns_enable(struct nvmet_ns *ns)
>  		return ret;
>  	}
> =20
> -	nvmet_file_ns_revalidate(ns);
> +	ret =3D nvmet_file_ns_getattr(ns, &stat);
> +	if (ret)
> +		goto err;
> +	ns->size =3D stat.size;
> =20
>  	/*
> -	 * i_blkbits can be greater than the universally accepted upper bound,
> -	 * so make sure we export a sane namespace lba_shift.
> +	 * The block size can be greater than the universally accepted upper
> +	 * bound, so make sure we export a sane namespace lba_shift.
>  	 */
> -	ns->blksize_shift =3D min_t(u8,
> -			file_inode(ns->file)->i_blkbits, 12);
> +	ns->blksize_shift =3D min(blksize_bits(stat.blksize), 12U);

[Severity: High]
Does unconditionally switching blksize_shift to
blksize_bits(stat.blksize) break the host-visible LBADS geometry for
existing namespaces?

ns->blksize_shift is exported directly as id->lbaf[0].ds and scales
id->nsze in nvmet_execute_identify_ns(), while stat.blksize is a
preferred I/O size hint that differs from i_blkbits on existing
backends:

- Block devices with buffered_io=3D1 previously used the devtmpfs inode's
  i_blkbits (clamped to 12, 4 KiB).  On this tree, bdev_statx() sets
  stat->blksize =3D bdev_io_min(bdev) unconditionally, which drops a
  512-byte-sector device from LBADS 12 to 9 (and later flips 4K-aligned
  devices back to 12 once e7efca27aa9d ("bdev: do not report a statx
  block size below the block size") is merged).
- Backing files on 1K/2K-block XFS (xfs_stat_blksize() returns at least
  PAGE_SIZE) or vfat/exfat (cluster size) silently increase LBADS to 12.

Changing the logical block size of an existing persistent namespace
breaks GPT partition tables and sector-size-dependent filesystems across
a kernel upgrade, and truncates trailing bytes below the new LBA size
when LBADS grows.  The commit message also states that block devices
only fall below 4k when their size is not a multiple of 4k, which does
not match bdev_statx() on this baseline tree.  Falling back to
blksize_bits(stat.blksize) only when file_inode(ns->file)->i_blkbits is
zero would fix overlayfs without changing LBADS for existing backends.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-nvmet-file=
-blksize-v3-1-zwwe1f@gmail.com?part=3D1

