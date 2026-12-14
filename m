Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B543D606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 18:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1fvXjPLf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PqIQzKU/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7GjdIXC5gdduMEpryot//y9G4wvjZ3OtXi1r0yltQoM=; b=1fvXjPLfJv+V5z
	g7CfgjBzIz5/W7XYq2YPYUR40L086faTCr9wutppZF2vbHeyUj889PtZP1yoQITqsC5iDxZouvnTE
	0Apk1Nbx6an6fKY94jQxOVqXF36eqIWe57uW6QHQZhQ74y3mVvj3zPSdiuoV0qIqGyJZTNcqUr3lE
	p5XtT69JBqYoxo7lmOi9rV0Wl5hA1LFJjJJ0bieweBfE0m4tGNVJKxTn26DbFYdL78AtGawq+oC03
	pwZI/WylDQ1X2fWHvQiigefBomjvnjZEF7VtD/BFCt3quuLjW0DDEljdcMFHjI/KXOSRBw2rkbyjM
	5B1+TPuVX+GJlSIzUgMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdB7y-00000008efQ-1q1w;
	Mon, 14 Dec 2026 18:50:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdB7w-00000008ees-1G14
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 18:50:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 67FEB60E5E;
	Mon, 14 Dec 2026 18:50:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A7451F01564;
	Mon, 14 Dec 2026 18:50:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274223;
	bh=7GjdIXC5gdduMEpryot//y9G4wvjZ3OtXi1r0yltQoM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PqIQzKU/ecyoGvSVW5OWWPJqyR9D35IOtindxIbwy2tRh21rETLu6z5jELW7urXFZ
	 a82d1puR7gcVZAw0I71Ops8uuo2+rFT6sJpB0OZgo0DCHdQuxrZXFoxjHlG7JC2zEv
	 s8RjDXz2u5n6z+nkiERyvviZ6UkVPG902QzzgZ+VMEeVMBUwz7d1+W58ICY24I8I8I
	 X0jsHBNJlJvzfuTS/R2CkEgn6padViMQyD3uffHIW07ot5yaCjkNIXuu9poGpLsCmH
	 neKxoXnR8kUp/9T07HQuRyT0dDOVe5MiELgBauDioXGzNW7XLxRhazGGvk6b6ASAEe
	 cdlfsFoNfkCJw==
Message-ID: <sashiko-outbox-269298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/11] block: cap direct I/O bios to the mappable
 integrity size
To: "Keith Busch" <kbusch@meta.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261214175152.2978421-10-kbusch@meta.com>
References: <20261214175152.2978421-1-kbusch@meta.com>
 <20261214175152.2978421-10-kbusch@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 18:50:22 +0000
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] block: unsynchronized integrity limit reads in
  bio_integrity_max_map_bytes()
- [Medium] block: cap in __blkdev_direct_IO() ignores DMA and zone write
  alignment
- [Medium] block: bio_integrity_max_map_bytes() ignores KMALLOC_MAX_SIZE
  limit
- [Low] block: missing Fixes trailer for user metadata bio capping bug
  fix
--

commit 46031158f5e3ed3b389b5e577bca5b5a8a643676
Author: Keith Busch <kbusch@kernel.org>

> block: cap direct I/O bios to the mappable integrity size
>
> bio_integrity_map_user() can map at most BIO_MAX_VECS pages of user
> integrity, which a large direct I/O can exceed with registered buffers
> or multi-page bvecs. Limit each bio to the data whose integrity fits.
>
> A capped bvec or dma-buf bio no longer consumes the whole iterator, and
> bio_iov_vecs_to_alloc() returns 0 for those, so end the submission loop
> on an empty iterator instead.
>
> Signed-off-by: Keith Busch <kbusch@kernel.org>

[Severity: Low]
This looks like a bug fix for user metadata direct I/O handling.  Should
this include:

  Fixes: 3d8b5a22d404 ("block: add support to pass user meta buffer")

> diff --git a/block/bio-integrity.c b/block/bio-integrity.c
> index 20410b9176af9..d42ce58fbd13b 100644
> --- a/block/bio-integrity.c
> +++ b/block/bio-integrity.c
> @@ -551,6 +551,25 @@ static void bio_uio_meta_to_bip(struct bio *bio, str=
uct uio_meta *meta)
>  	bip->app_tag =3D meta->app_tag;
>  }
> =20
> +/*
> + * Largest data length whose metadata fits in what bio_integrity_map_use=
r()
> + * can map from the current position of @meta.
> + */
> +unsigned int bio_integrity_max_map_bytes(struct block_device *bdev,
> +		struct uio_meta *meta)
> +{
> +	struct blk_integrity *bi =3D blk_get_integrity(bdev->bd_disk);
> +	size_t bytes;
> +
> +	if (!bi || !bi->metadata_size || !iter_is_ubuf(&meta->iter))
> +		return BIO_MAX_SIZE;
> +
> +	bytes =3D BIO_MAX_VECS * PAGE_SIZE -
> +		offset_in_page(meta->iter.ubuf + meta->iter.iov_offset);

[Severity: Medium]
Can bytes exceed KMALLOC_MAX_SIZE when bio_integrity_copy_user() bounces
the metadata buffer?

bio_integrity_copy_user() allocates the bounce buffer with
kmalloc(len, GFP_KERNEL) without __GFP_NOWARN.  On configs where
MAX_PAGE_ORDER < 8 (such as 32-bit powerpc or sh with 64 KiB pages),
KMALLOC_MAX_SIZE is 4 MiB while BIO_MAX_VECS * PAGE_SIZE is 16 MiB.

A large direct I/O hitting the bounce path then triggers WARN_ON_ONCE in
___kmalloc_large_node() and fails with -ENOMEM instead of splitting into
smaller bios.  Clamping bytes to KMALLOC_MAX_SIZE here would avoid that.

> +	return min_t(u64, (u64)(bytes / bi->metadata_size) << bi->interval_exp,
> +		     BIO_MAX_SIZE);
> +}

[Severity: Medium]
Can a concurrent queue_limits_commit_update() race with the plain reads of
bi->metadata_size and bi->interval_exp here?

__blkdev_direct_IO() calls bio_integrity_max_map_bytes() before
submit_bio(), so neither q->limits_lock nor q->q_usage_counter protects
it.  A live limits update (such as dm_table_set_restrictions() or
nvme_update_ns_info_block()) overwrites q->limits with a plain struct copy:

CPU0                              CPU1
__blkdev_direct_IO()
  bio_integrity_max_map_bytes()
    if (!bi->metadata_size)
                                  dm_table_set_restrictions()
                                    queue_limits_commit_update()
                                      q->limits =3D *lim; /* metadata_size=
=3D0 */
    bytes / bi->metadata_size     <-- divide by zero

If the compiler reloads bi->metadata_size for the division after it is
cleared, this causes a divide-by-zero oops, and a torn read of
metadata_size and interval_exp can compute the wrong cap.  Reading both
once with READ_ONCE() and testing the local copy avoids the race.

> diff --git a/block/fops.c b/block/fops.c
> index da7a7c54d9fd3..9ac63fe95e2ab 100644
> --- a/block/fops.c
> +++ b/block/fops.c

[ ... ]

> @@ -233,7 +235,19 @@ static ssize_t __blkdev_direct_IO(struct kiocb *iocb=
, struct iov_iter *iter,
>  		bio->bi_end_io =3D blkdev_bio_end_io;
>  		bio->bi_ioprio =3D iocb->ki_ioprio;
> =20
> +		/* Cap the bio so its metadata can be mapped */
> +		if (iocb->ki_flags & IOCB_HAS_METADATA) {
> +			size_t len =3D round_down(bio_integrity_max_map_bytes(
> +					bdev, iocb->private),
> +					bdev_logical_block_size(bdev));
> +
> +			if (iov_iter_count(iter) > len) {
> +				shorted =3D iov_iter_count(iter) - len;
> +				iov_iter_truncate(iter, len);
> +			}
> +		}
>  		ret =3D blkdev_iov_iter_get_pages(bio, iter, bdev);
> +		iov_iter_reexpand(iter, iov_iter_count(iter) + shorted);

[Severity: Medium]
Does rounding len down only to bdev_logical_block_size(bdev) violate
bdev_dma_alignment(bdev) when the DMA alignment is larger?

On an integrity-capable device with 512-byte logical blocks and 4 KiB DMA
alignment (such as ublk with UBLK_PARAM_TYPE_DMA_ALIGN),
bio_integrity_max_map_bytes() can return a length that is not 4 KiB-aligned
(for example with metadata_size =3D 24 or an unaligned metadata buffer).

Truncating iter to that len causes blkdev_iov_iter_get_pages() ->
iov_iter_extract_bvecs() to reject a valid, aligned ITER_UBUF direct I/O
with -EINVAL, and for multi-bio iterators like ITER_BVEC can fail the
second bio after the first was already submitted.

Similarly, on zoned devices where zone_write_granularity exceeds
logical_block_size (such as 512e ZBC drives), rounding only to
logical_block_size splits sequential writes at sub-zone_write_granularity
boundaries.

Rounding len down to the maximum of bdev_logical_block_size(bdev),
bdev_dma_alignment(bdev) + 1, and (for writes on zoned devices)
bdev_zone_write_granularity(bdev) should keep each bio aligned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214175152.2978=
421-1-kbusch@meta.com?part=3D9

