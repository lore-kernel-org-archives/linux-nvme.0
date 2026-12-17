Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC3360A2610
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 17:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fFbceu5k;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bh8mJMwS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ifH4guxMnwziAmQjqav7JyMZGK4yvz8fAWs3bj1F+xM=; b=fFbceu5kxv/TtA
	YDuxREruxtrDuW236NZKeUnggljuHbKGlGuovMXJfFIIqTIL0PNohb2Wa6rFgLTYGb11EVV6jR1Bg
	vKwvdQLlc6HsibkIyMKzNrfGlQooiKzYbE9K+4Nw3XSkBoS/69mV3Ysev45U3Xo9oZlQCZg8i1EMZ
	YA8i1+HpB2cYVvYeNV/fvyfiuN0bIRp0BtOHLlHY6soNx3QyE5ZBcOHCLC3BPX3JIPJ3T63U6Ru4b
	8oE98F8Oyu8ip/jZGgLDogicJ3f/K+hGbKxRLP1292rHkG4Olp+SxZEzqe0bvslZXmwLZ/DG8so0Z
	Ve9sXlI/nvvEPyCn26Kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeF0w-0000000HVsQ-47i3;
	Thu, 17 Dec 2026 17:11:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeF0t-0000000HVs3-3WkG
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 17:11:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5A87445E2A;
	Thu, 17 Dec 2026 17:11:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B19F1F00AE8;
	Thu, 17 Dec 2026 17:11:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527491;
	bh=ifH4guxMnwziAmQjqav7JyMZGK4yvz8fAWs3bj1F+xM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Bh8mJMwSfhZID+Yw4/wN8tz9kSLRul22vssrubxGhJraiFwGg0zRQJffGMryOkT1o
	 nUMlR9wkmi/ekhLyPvkkZLxcEzOCjqb9SO8+G9CZYq/MyoMM/kWeR7qy4PIxB4Lu1G
	 O21Ju+Lcrfj8CCL0ECbQn43RjtwHWCj6D2cHe8StaMV0dAiZ2nPyywQTIqIUW2d6eI
	 89rW7LW/YcMUaWDznenW4PSCiPBugvZdVgdM3rD6Q/rhtY+g4GD1PJ7k0y5eDiu8RL
	 6koq/bAcxOdS3sYy/2ya3T7kvnSkvS6Nt+Ok6htTh/6dOyG0tUIBIpQlbQJGXYoqH9
	 2awbiuvV+dXXA==
Message-ID: <sashiko-outbox-275738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/11] block: split bios to the integrity segment
 limit
To: "Keith Busch" <kbusch@meta.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261217162413.3308252-5-kbusch@meta.com>
References: <20261217162413.3308252-1-kbusch@meta.com>
 <20261217162413.3308252-5-kbusch@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 17:11:30 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] block: missing metadata_size check in
  __bio_integrity_max_split_bytes()
- [Medium] block: quadratic integrity vector rescanning in
  bio_split_io_at()
- [Medium] block: mid-tuple split in __bio_integrity_max_split_bytes()
  fails remainder
- [Medium] block: unlocked metadata_size reload in
  __bio_integrity_max_split_bytes()
- [Medium] block: missing NULL bip_vec check in bio_may_need_split()
- [Low] block: unclamped iter.bi_size in bip_count_segs() rejects valid
  merges
--

commit 7bbb4d577af6215d29bfe005f93f41157dabe22f
Author: Keith Busch <kbusch@kernel.org>

block: split bios to the integrity segment limit

This commit adds bip_count_segs() and __bio_integrity_max_split_bytes() to
cap bio split sizes to what fits within queue_max_integrity_segments(), and
updates bio_may_need_split() to check the integrity payload before taking
the single-segment fast path.

> diff --git a/block/bio-integrity.c b/block/bio-integrity.c
> index d3df726e0f088..2a93ae92005a6 100644
> --- a/block/bio-integrity.c
> +++ b/block/bio-integrity.c
> @@ -365,6 +365,68 @@ static unsigned int bvec_from_pages(struct bio_vec *=
bvec, struct page **pages,
>  	return nr_bvecs;
>  }
> =20
> +/*
> + * Count the integrity segments of @bip, stopping once @max_segs is exce=
eded
> + * or @max_len bytes are covered.
> + * @bytes returns the payload length covered by the first @max_segs segm=
ents.
> + */
> +static unsigned int bip_count_segs(struct request_queue *q,
> +		struct bio_integrity_payload *bip, unsigned int max_segs,
> +		unsigned int max_len, unsigned int *bytes)
> +{
> +	unsigned int segs =3D 0, len =3D 0, max_size;
> +	struct bvec_iter iter =3D bip->bip_iter;
> +	struct bio_vec seg, next;
> +
> +	/* build the segments the same way blk_map_iter_next() maps them */
> +	while (iter.bi_size && len < max_len) {
> +		seg =3D mp_bvec_iter_bvec(bip->bip_vec, iter);
> +		max_size =3D get_max_segment_size(&q->limits, bvec_phys(&seg),
> +						UINT_MAX);
> +		seg.bv_len =3D min(seg.bv_len, max_size);
> +		bvec_iter_advance_single(bip->bip_vec, &iter, seg.bv_len);
> +
> +		while (iter.bi_size && !iter.bi_offset) {
> +			next =3D mp_bvec_iter_bvec(bip->bip_vec, iter);
> +			if (seg.bv_len + next.bv_len > max_size ||
> +			    !biovec_phys_mergeable(q, &seg, &next))
> +				break;

[Severity: Low]
Can leaving iter.bi_size unclamped to max_len reject valid physical merges =
in
bip_count_segs()?

When max_len is smaller than bip->bip_iter.bi_size, mp_bvec_iter_bvec()
returns the full remaining length of next, including bytes past max_len that
bio_integrity_trim() would trim off.  If a physically contiguous multi-page
vector extends past max_len across max_segment_size or seg_boundary_mask,
the merge check fails and triggers an unnecessary extra split.

Clamping iter.bi_size =3D min(iter.bi_size, max_len) at the start of
bip_count_segs() keeps merging aligned with the trimmed range.

[ ... ]

> +unsigned int __bio_integrity_max_split_bytes(struct bio *bio,
> +		unsigned int max_bytes)
> +{
> +	struct bio_integrity_payload *bip =3D bio_integrity(bio);
> +	struct request_queue *q =3D bdev_get_queue(bio->bi_bdev);
> +	unsigned int max_segs =3D queue_max_integrity_segments(q) ?: UINT_MAX;
> +	struct blk_integrity *bi =3D &q->limits.integrity;
> +	unsigned int segs, bytes;
> +
> +	segs =3D bip_count_segs(q, bip, max_segs,
> +			bio_integrity_bytes(bi, max_bytes >> SECTOR_SHIFT),
> +			&bytes);

[Severity: Medium]
Can __bio_integrity_max_split_bytes() call bio_integrity_bytes() after a
concurrent queue limits update clears q->limits.integrity?

CPU0                                  CPU1
__blkdev_direct_IO()
  bio_integrity_map_iter()
                                      nvme_init_integrity()
                                        memset(bi, 0, sizeof(*bi))
                                      queue_limits_commit_update_frozen()
submit_bio()
  ...
    __bio_integrity_max_split_bytes()
      bio_integrity_bytes()
        sectors >> (0 - 9)  <-- negative shift (UBSAN)

Integrity payloads are attached before submit_bio() / bio_queue_enter(), so=
 a
format change that clears metadata_size and interval_exp to 0 can commit
before splitting runs.  Because blk_validate_integrity_limits() returns ear=
ly
when !bi->metadata_size, bi->interval_exp stays 0 and
bio_integrity_intervals() shifts right by -9, triggering undefined behavior.
Checking !bi->metadata_size before calling bio_integrity_bytes() avoids thi=
s.

> +	if (segs <=3D max_segs)
> +		return UINT_MAX;
> +	return min_t(u64, (u64)(bytes / bi->metadata_size) << bi->interval_exp,
> +		     UINT_MAX);
> +}

[Severity: Medium]
Can rounding bytes down by bi->metadata_size here cause a torn I/O when a
segment boundary falls mid-tuple?

bip_count_segs() splits multi-page integrity bio_vecs at seg_boundary_mask
and max_segment_size boundaries, which bvec_from_pages() and
bio_integrity_alloc_buf() do not enforce.  On a queue such as ublk configur=
ed
with max_integrity_segments =3D 1, seg_boundary_mask =3D PAGE_SIZE - 1, and
metadata_size =3D 24, a multi-page metadata buffer splits at the first page
boundary: the first pass rounds 4096 down to 4080 bytes (170 sectors) and
bio_submit_split() submits that prefix to hardware.

The remainder then starts with only 16 bytes before the same boundary, so
resubmission computes (16 / 24) << 9 =3D 0 and fails the remainder with -EI=
NVAL
in bio_split_io_at(), leaving a partial write persisted.

[Severity: Medium]
Can reloading bi->metadata_size without READ_ONCE() divide by zero when
__bio_integrity_max_split_bytes() runs before queue entry?

CPU0                                  CPU1
xfs_zone_alloc_and_submit()
  fs_bio_integrity_generate()
  iomap_split_ioend()
    ...
      __bio_integrity_max_split_bytes()
        bio_integrity_bytes()
        bip_count_segs()
                                      queue_limits_commit_update_frozen()
                                        q->limits =3D *lim;
        bytes / bi->metadata_size  <-- divide-by-zero oops

Because iomap_split_ioend() calls bio_split_rw_at() before submit_bio() /
bio_queue_enter(), q->q_usage_counter is not held and a queue freeze does n=
ot
block it against q->limits =3D *lim.  If a concurrent limits update clears
metadata_size to 0 after bio_integrity_bytes() reads a non-zero value,
reloading bi->metadata_size for the division triggers a divide-by-zero oops.
Reading metadata_size once with READ_ONCE() and checking for zero prevents
this.

> diff --git a/block/blk-merge.c b/block/blk-merge.c
> index 6d21091ee9a7a..c5be4bd7e0ed4 100644
> --- a/block/blk-merge.c
> +++ b/block/blk-merge.c

[ ... ]

> @@ -382,6 +384,9 @@ int bio_split_io_at(struct bio *bio, const struct que=
ue_limits *lim,
>  		len_align_mask |=3D (bc->bc_key->crypto_cfg.data_unit_size - 1);
>  	}
> =20
> +	max_bytes =3D min(max_bytes,
> +			bio_integrity_max_split_bytes(bio, max_bytes));
> +

[Severity: Medium]
Does calling bio_integrity_max_split_bytes() with the full max_bytes before
walking the data bvecs cause quadratic integrity rescanning across
data-driven splits?

When a multi-vector integrity bio splits repeatedly on data-side constraints
such as bvec_gap_to_prev() virtual boundary gaps or lim->max_segments <
max_integrity_segments, each resubmitted remainder re-enters
bio_split_io_at() and rescans up to min(remaining_bip_segs, max_segs)
integrity vectors in bip_count_segs() before the data loop splits off the
next small prefix.  On a 256-vector bio splitting per vector, this turns O(=
N)
submission work into O(N^2) (~32,896 integrity segment evaluations instead =
of
256).

Bounding the integrity scan by the data length accepted by the data loop
would restore O(N) total scanning.

> diff --git a/block/blk.h b/block/blk.h
> index 851a1baf902bc..d36c0188cdc88 100644
> --- a/block/blk.h
> +++ b/block/blk.h

[ ... ]

> @@ -425,6 +440,16 @@ static inline bool bio_may_need_split(struct bio *bi=
o,
>  		return true;
>  	if ((bv->bv_offset | bv->bv_len) & lim->dma_alignment)
>  		return true;
> +	if (bv->bv_len + bv->bv_offset > lim->max_fast_segment_size)
> +		return true;
> +
> +	/* integrity payload may exceed max_integrity_segments */
> +	bip =3D bio_integrity(bio);
> +	if (!bip)
> +		return false;
> +	bv =3D __bvec_iter_bvec(bip->bip_vec, bip->bip_iter);
> +	if (bip->bip_iter.bi_size > bv->bv_len - bip->bip_iter.bi_offset)
> +		return true;
>  	return bv->bv_len + bv->bv_offset > lim->max_fast_segment_size;
>  }

[Severity: Medium]
Can bio_may_need_split() dereference a NULL bip->bip_vec?

CPU0                                  CPU1
__blkdev_direct_IO()
  bio_integrity_map_iter()
    blk_get_integrity()
                                      queue_limits_commit_update()
                                        /* metadata_size =3D 0 */
    bio_integrity_bytes()  /* 0 */
    bio_integrity_map_user()
      bio_integrity_init(..., 0)
        /* bip->bip_vec =3D NULL */
submit_bio()
  ...
    bio_may_need_split()
      bv->bv_len  <-- NULL pointer dereference

Because __blkdev_direct_IO() calls bio_integrity_map_iter() before
submit_bio() / bio_queue_enter(), a concurrent limits update clearing
metadata_size to 0 (or raising interval_exp above the bio size) causes
bio_integrity_bytes() to return 0.  bio_integrity_map_iter() does not reject
0 bytes, so bio_integrity_init() sets REQ_INTEGRITY while leaving
bip->bip_vec NULL.

Unlike the !bio->bi_io_vec check above, bio_may_need_split() does not check
!bip->bip_vec or !bip->bip_iter.bi_size before reading bv->bv_len, triggeri=
ng
a NULL pointer dereference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217162413.3308=
252-1-kbusch@meta.com?part=3D4

