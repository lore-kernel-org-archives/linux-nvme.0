Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48D35606A339
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 17:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QbERny43;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CshkFUnL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dYuNdjQgOLyugPM9egUBmQ265B05Yu7QP04NRTRCP2s=; b=QbERny435u6QU2
	I+Yeukb4kV6Yyxlu5jLEyRUNbRljPeODjOyhL4AClPaWMvU4sNG1+InTxQdkN7rOBXA8MlZ0/viiK
	km1ITsL7DncYaUt0XA+aqpgi6yPRXMAs+/6wvU0uve8KoBiovmUdb6IZzbq8eGJuez6iYUeWa4V9L
	Pvt9zSFi8iUMxAdDbD1JB+l64OrVLSYh4ha/HX8xWIIQMgbjhq6IvTHYw6r9jok/UY671P/phBFF5
	psoHWrJnJ05bIXC17ZUF8ad0WV08nYBHanx+JoYkcmg+Kug9hTaUNYPEYizkUskAxuUwyf53bficM
	twvf04Y8lpZmv8HT241w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeF2G-0000000HWDg-49fc;
	Thu, 17 Dec 2026 17:12:56 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeF2E-0000000HWCs-1OPa
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 17:12:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0AF824246F;
	Thu, 17 Dec 2026 17:12:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFCBA1F000DC;
	Thu, 17 Dec 2026 17:12:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527573;
	bh=dYuNdjQgOLyugPM9egUBmQ265B05Yu7QP04NRTRCP2s=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CshkFUnLFIMIRyPOcFl5jFuuBw+UvHuUt/FmWQSFm3qkqKMe60VA1v8cyn3JXa1R2
	 teyAtL02+sCApFMojiDUsJ6HNdMRHIz9G6QUsLS8oXyC0uqfHbWgAXURSD56RKGsqR
	 awHsbjMhh728DEOWJoTVZLL7Fad1JCesGLP+f2nbeEae0Ve5vzvME4PdqpPGn8Czcx
	 C+IgjPet9CDb8tQCnX98jlHzaVFfblNYZJKcnXu5ojcc/xztpVPsH0XaA8ok/LMv+g
	 k2Nwlh8+BH+CcoaDSyTkWGkxDPvGdUHe/FnlE9llDnVs6E9H9ZW2WI5aR01sMkk+0f
	 9GRFAtg/OqnMQ==
Message-ID: <sashiko-outbox-275741@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/11] block: cap direct I/O bios to the mappable
 integrity size
To: "Keith Busch" <kbusch@meta.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261217162413.3308252-10-kbusch@meta.com>
References: <20261217162413.3308252-1-kbusch@meta.com>
 <20261217162413.3308252-10-kbusch@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 17:12:53 +0000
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
- [Medium] block: unchecked zero length after round_down() in
  __blkdev_direct_IO()
- [Medium] block: unlocked torn read of integrity limits in
  bio_integrity_max_map_bytes()
--

commit e5d3894a2d07719a35243997a1db35b366c08ad2
Author: Keith Busch <kbusch@kernel.org>

block: cap direct I/O bios to the mappable integrity size

This commit caps direct I/O bios in __blkdev_direct_IO() to the maximum
data length whose user integrity metadata fits in bio_integrity_map_user(),
and terminates the submission loop when the iterator is empty.

> diff --git a/block/bio-integrity.c b/block/bio-integrity.c
> index 7722431825de2..fb23245d9beb0 100644
> --- a/block/bio-integrity.c
> +++ b/block/bio-integrity.c
> @@ -560,6 +560,26 @@ static void bio_uio_meta_to_bip(struct bio *bio, str=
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
> +	unsigned int ms =3D bi ? READ_ONCE(bi->metadata_size) : 0;
> +	size_t bytes;
> +
> +	if (!ms || !iter_is_ubuf(&meta->iter))
> +		return BIO_MAX_SIZE;
> +
> +	bytes =3D min_t(size_t, BIO_MAX_VECS * PAGE_SIZE -
> +			offset_in_page(meta->iter.ubuf + meta->iter.iov_offset),
> +		      BLK_INTEGRITY_MAX_SIZE);
> +	return min_t(u64, (u64)(bytes / ms) << bi->interval_exp, BIO_MAX_SIZE);
> +}

[Severity: Medium]
Can bio_integrity_max_map_bytes() observe a torn read between
bi->metadata_size and bi->interval_exp?

__blkdev_direct_IO() calls bio_integrity_max_map_bytes() before
submit_bio() enters the queue and without holding q->limits_lock.  A
concurrent disk revalidation or format change can freeze the queue and
update q->limits via non-atomic struct assignment between the two loads:

CPU0                                 CPU1
__blkdev_direct_IO()                 nvme_update_ns_info_block()
  bio_integrity_max_map_bytes()        queue_limits_commit_update()
    ms =3D READ_ONCE(bi->metadata_size)
                                         q->limits =3D *lim
    ... << bi->interval_exp  <-- torn read against ms

If integrity is cleared between the loads, interval_exp is read as 0 and
the cap can round down to 0 in __blkdev_direct_IO().  If the format grows
metadata_size and interval_exp, pairing the old ms with the new
interval_exp defeats the cap and fails the I/O with -E2BIG.

> diff --git a/block/fops.c b/block/fops.c
> index 0a5b6922b5eeb..b13b252c96ee8 100644
> --- a/block/fops.c
> +++ b/block/fops.c

[ ... ]

> @@ -233,7 +235,20 @@ static ssize_t __blkdev_direct_IO(struct kiocb *iocb=
, struct iov_iter *iter,
>  		bio->bi_end_io =3D blkdev_bio_end_io;
>  		bio->bi_ioprio =3D iocb->ki_ioprio;
> =20
> +		/* Cap the bio so its metadata can be mapped */
> +		if (iocb->ki_flags & IOCB_HAS_METADATA) {
> +			unsigned int align =3D max(bdev_dma_alignment(bdev) + 1,
> +				bio_split_alignment(bio, bdev_limits(bdev)));
> +			size_t len =3D round_down(bio_integrity_max_map_bytes(
> +					bdev, iocb->private), align);
> +
> +			if (iov_iter_count(iter) > len) {
> +				shorted =3D iov_iter_count(iter) - len;
> +				iov_iter_truncate(iter, len);
> +			}
> +		}
>  		ret =3D blkdev_iov_iter_get_pages(bio, iter, bdev);
> +		iov_iter_reexpand(iter, iov_iter_count(iter) + shorted);

[Severity: Medium]
Can len become 0 after round_down(), causing __blkdev_direct_IO() to loop
forever?

On a zoned device with integrity enabled, sd_zbc_read_zones() sets
zone_write_granularity to physical_block_size (up to 128 MiB), so align
can exceed bio_integrity_max_map_bytes() and round len down to 0.

With iter truncated to 0 on ITER_BVEC or ITER_DMABUF_MAP,
bio_iov_iter_get_pages() succeeds with a 0-byte bio and
iov_iter_reexpand() restores the original non-zero count.  The loop then
allocates and submits empty bios forever, exhausting memory.

On ITER_UBUF or ITER_IOVEC iterators, this returns -EFAULT instead of
-EINVAL.  Checking for !len and failing with -EINVAL, as bio_split_io_at()
does, would avoid zero-progress iterations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217162413.3308=
252-1-kbusch@meta.com?part=3D9

