Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755A7606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 18:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qPKR/UD3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HdkW2re9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ztO4BxJeSjGFcCFGcHR7zEYP8ioLyAu7/2pDEkIIlTc=; b=qPKR/UD3zlUfHA
	g4jePw+VU1NS2Jem5eDxH8Hbn38Pd9sjX4YYcwOWFwVSuUDKMUDheqFVnxFlsCt0DsB3ODTDFUlQx
	j12RvrvKXI4RNyZAogqq0rhQNMfOC6cJOAOVWaoR+gFrgHzbRTft2rYZXff+WGXdX6r4QMpgVhCBe
	YY028PC16z5T3HUI9FCWNfHwfA4XsY8EY/dV/ewUXrcHGTwz0utRLz0UpuSgZjnGIkfXXDByeKoTo
	/6Nx0alffNXpM51Ow8SnfD9yzstpBt7Ul2e5vWI30gGiC05llt/ATV5QE8Yg0dnEgfQ+/Bn2Zc5WD
	xDp7mOuTlf28ba1B8yAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBH5-00000008g1L-2CsV;
	Mon, 14 Dec 2026 18:59:51 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBH3-00000008g1E-2PFV
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 18:59:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E247862375;
	Mon, 14 Dec 2026 18:59:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 857581F00936;
	Mon, 14 Dec 2026 18:59:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274788;
	bh=ztO4BxJeSjGFcCFGcHR7zEYP8ioLyAu7/2pDEkIIlTc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HdkW2re9avwELh3MsJ9YBMFzDlJixu+coDvYQhpv0e/wjMLtjt2FMX3Nl80qIIag+
	 vczb/ue36St9VA6ko89qQGjgme2ClsODwIpJuuI3nQWnhmR4dLs+gXquIMMGy9AO1+
	 lnV8DGNnkq494QjmoICvCGtyXE0uZ27kEAgxxhOrEacxvAocbb2t6nCwZdi959zb4Z
	 7VhqOMgmjDvTeOB+NDjsnSwhgRRm5hMjocEsOhd9RegQ5d3PXtc5Av+EIF0dD5M5tI
	 OL8F0P/ciYeGlS+/xb2fI3IwqYUKHRfc2rtuPIwXQlVzxRXlGYMOGC81i1pH1FMXPZ
	 T+sHpNro0JmkA==
Message-ID: <sashiko-outbox-269317@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/11] block: cache the integrity segment gaps
To: "Keith Busch" <kbusch@meta.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261214175152.2978421-11-kbusch@meta.com>
References: <20261214175152.2978421-1-kbusch@meta.com>
 <20261214175152.2978421-11-kbusch@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 18:59:48 +0000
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
- [High] block: bio_integrity_alloc_buf() ignores seg_boundary_mask
- [High] block: bip_set_single_seg() ignores segment size and boundary
  limits
--

commit 1ef7722a19eff3cfc256ad3380ba1b5846259faa
Author: Keith Busch <kbusch@kernel.org>

block: cache the integrity segment gaps

This commit adds bip_gap_bit and bip_tail_bit fields to
bio_integrity_payload and populates them while counting integrity
segments or when taking the single-segment fast paths.

> diff --git a/block/bio-integrity.c b/block/bio-integrity.c
> index d42ce58fbd13b..9bab78e8cb3b1 100644
> --- a/block/bio-integrity.c
> +++ b/block/bio-integrity.c
> @@ -88,8 +88,8 @@ void bio_integrity_alloc_buf(struct bio *bio, gfp_t gfp=
, bool zero_buffer)
>  	}
> =20
>  	bip->bip_vcnt =3D 1;
> -	bip->bip_nr_segs =3D 1;
>  	bip->bip_iter.bi_size =3D len;
> +	bip_set_single_seg(bip);
>  }

[Severity: High]
Can this undercount rq->nr_integrity_segments when the allocated
integrity buffer crosses lim->seg_boundary_mask?

blk_mq_submit_bio() calls bio_integrity_prep() -> bio_integrity_alloc_buf()
after __bio_split_to_limits(), so bip_count_segs() is never run on these
buffers.  max_integrity_io_size() only caps the buffer size to
min(lim->max_segment_size, BLK_INTEGRITY_MAX_SIZE) without accounting for
lim->seg_boundary_mask, so a multi-page buffer on a device with a smaller
dma_boundary (such as scsi_debug with dix=3D1 clustering=3D0, where
dma_boundary is PAGE_SIZE - 1) spans multiple hardware segments.

Because bip_set_single_seg() sets bip_nr_segs =3D 1, scsi_alloc_sgtables()
uses the 1-entry inline protection scatterlist and
blk_rq_map_integrity_sg() writes out of bounds past sgl[0] when
blk_map_iter_next() splits the buffer at seg_boundary_mask, before
crashing on BUG_ON(segments > rq->nr_integrity_segments).

[ ... ]

> diff --git a/block/blk.h b/block/blk.h
> index 51bfd8aeca0db..3af4fbee3d03b 100644
> --- a/block/blk.h
> +++ b/block/blk.h
> @@ -254,6 +254,22 @@ static inline unsigned int bio_split_alignment(struc=
t bio *bio,
>  	return lim->logical_block_size;
>  }
> =20
> +static inline unsigned int bvec_seg_gap(struct bio_vec *bvprv,
> +					struct bio_vec *bv)
> +{
> +	return bv->bv_offset | (bvprv->bv_offset + bvprv->bv_len);
> +}
> +
> +/* Integrity payloads in a single vector have one segment and no gaps */
> +static inline void bip_set_single_seg(struct bio_integrity_payload *bip)
> +{
> +	struct bio_vec bv =3D mp_bvec_iter_bvec(bip->bip_vec, bip->bip_iter);
> +
> +	bip->bip_nr_segs =3D 1;
> +	bip->bip_gap_bit =3D 0;
> +	bip->bip_tail_bit =3D ffs(bv.bv_offset + bv.bv_len);
> +}
> +
>  #ifdef CONFIG_BLK_DEV_INTEGRITY
>  void blk_flush_integrity(void);
>  void bio_integrity_free(struct bio *bio);
> @@ -485,7 +501,7 @@ static inline struct bio *__bio_split_to_limits(struc=
t bio *bio,
>  			return bio_split_rw(bio, lim, nr_segs);
>  		*nr_segs =3D 1;
>  		if (bio_integrity(bio))
> -			bio_integrity(bio)->bip_nr_segs =3D 1;
> +			bip_set_single_seg(bio_integrity(bio));
>  		return bio;
>  	case REQ_OP_ZONE_APPEND:
>  		return bio_split_zone_append(bio, lim, nr_segs);

[Severity: High]
Does __bio_split_to_limits() assume a single integrity bio_vec always fits
in one hardware segment?

bio_may_need_split() checks lim->max_fast_segment_size for the data
bio_vec, but for the integrity payload it only tests whether
bip->bip_iter.bi_size fits inside a single bio_vec.  A multi-page
integrity bio_vec (for example from a compound folio via
bio_integrity_map_iter() -> bvec_from_pages()) can exceed
lim->max_segment_size or cross lim->seg_boundary_mask and still take the
fast path into bip_set_single_seg().

On a SCSI DIX host, caching bip_nr_segs =3D 1 causes scsi_alloc_sgtables()
to allocate only the 1-entry inline protection scatterlist, so
blk_rq_map_integrity_sg() writes past sgl[0] into adjacent slab memory
before hitting BUG_ON(segments > rq->nr_integrity_segments).  Caching
bip_gap_bit =3D 0 also hides the internal segment split from DMA IOVA
coalescing checks.

Checking bv->bv_len + bv->bv_offset > lim->max_fast_segment_size for the
integrity bio_vec in bio_may_need_split() would route these bios through
the segment-counting path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214175152.2978=
421-1-kbusch@meta.com?part=3D10

