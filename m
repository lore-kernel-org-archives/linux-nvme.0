Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE1F1606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 18:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QpAjM6xg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2xHzw1l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JMR1WgnYCGIT7C/EBMay19ETyrYptxlSNdJlpP8Qvao=; b=QpAjM6xgAMenSM
	X+VNkV+XOSSox9MFR5/0h+EK1+Mcvazvv58adFZmX9g8JpFM8u2lJbqiop+VPVzPlxCxvNtZgU3AO
	/9Q7yiPPjhztLFHppntYajc5+aQntJLWKG97gECYXHVXLzlH37uTrSY8gS7IPcWntslcrWxbTg0HK
	ixrd9n/GsuVTtoeKK0Ta3vYLe7KYVDO2VR7YuwfNRGkXBu/hrHTusMs155Mt+9tnCfNhSpUQP+4vd
	qBp2JF5EjwjrdktObmoOlQ/e4gVcvC0Xcks5N5vp5koaisOKBSKSRBtYQtungj/0w7EsBKsfiXIJ/
	VykrdKkL+obwy0AkrJeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdB7m-00000008ed3-1ICX;
	Mon, 14 Dec 2026 18:50:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdB7k-00000008ecx-1aUX
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 18:50:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 241E944699;
	Mon, 14 Dec 2026 18:50:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBC361F01564;
	Mon, 14 Dec 2026 18:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274212;
	bh=JMR1WgnYCGIT7C/EBMay19ETyrYptxlSNdJlpP8Qvao=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O2xHzw1lYsVd4WWXCXrA2IuxQ/dCAsblVGMQUiTCam6h/SnRYBx5RgzCB/eYrGNTb
	 j76vQ6N6jx1aD1vpNmepstIAeI2dJUWnncBrVhePtDtXFNLhXgfiDHEIWhWdrJezEK
	 IgrzYJsgDK/ec6QRhbYuwd4Qex336h7Z8A8lza/6gPvlkkOilphkkvfrYoZnCT+vaq
	 C0Mx++laQZrvajYFgTdub8z1ZOowWvEiZPQoA4sh2SxmdbfcGObu5tLCCCQ5nRE+2s
	 VVZFZc2KurvTSyDwnAFqlpYv+wVRv3LnGVk3k3XDEFMlXx1fVjdJSOMhirHumNbYiV
	 mtWhljVXrGlMg==
Message-ID: <sashiko-outbox-269297@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/11] block: split bios to the integrity segment limit
To: "Keith Busch" <kbusch@meta.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261214175152.2978421-5-kbusch@meta.com>
References: <20261214175152.2978421-1-kbusch@meta.com>
 <20261214175152.2978421-5-kbusch@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 18:50:11 +0000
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

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] block: bip_count_segs() undercounts multi-page integrity DMA
  segments
- [High] block: zero integrity split limit bypasses dmabuf split in
  bio_split_io_at()
- [High] block: bip_count_segs() omits get_max_segment_size() segment
  splitting
- [High] block: bio_may_need_split() omits max_fast_segment_size check
  for integrity
- [Medium] block: divide-by-zero in __bio_integrity_max_split_bytes() on
  zero metadata
- [Medium] block: quadratic bip_count_segs() rescan across data-split
  integrity bios
- [Medium] block: NULL bip->bip_vec dereference in bio_may_need_split()
- [Medium] block: mid-tuple split in __bio_integrity_max_split_bytes()
  fails remainder
- [Medium] block: race and divide-by-zero in
  __bio_integrity_max_split_bytes()
--

commit b9ca4e8ce4606034f13a8c5bc453fa16ca0479e0
Author: Keith Busch <kbusch@kernel.org>

block: split bios to the integrity segment limit

This commit adds integrity segment counting via bip_count_segs() and
clamps the bio split size in bio_split_io_at() so that the integrity
payload fits within queue_max_integrity_segments().  It also extends
bio_may_need_split() to trigger splitting when an integrity payload spans
multiple vectors.

> diff --git a/block/bio-integrity.c b/block/bio-integrity.c
> index aaea5802ecd5d..7a3d57f67c564 100644
> --- a/block/bio-integrity.c
> +++ b/block/bio-integrity.c
> @@ -365,6 +365,60 @@ static unsigned int bvec_from_pages(struct bio_vec *=
bvec, struct page **pages,
>  	return nr_bvecs;
>  }
> =20
> +/* Returns true if @iv starts a new integrity segment after @ivprv */
> +static bool bip_new_segment(struct request_queue *q, struct bio_vec *ivp=
rv,
> +		struct bio_vec *iv, unsigned int seg_size)
> +{
> +	return !biovec_phys_mergeable(q, ivprv, iv) ||
> +		seg_size + iv->bv_len > queue_max_segment_size(q);
> +}
> +
> +/*
> + * Count the integrity segments of @bip, stopping once @max_segs is exce=
eded.
> + * @bytes returns the payload length covered by the first @max_segs segm=
ents.
> + */
> +static unsigned int bip_count_segs(struct request_queue *q,
> +		struct bio_integrity_payload *bip, unsigned int max_segs,
> +		unsigned int *bytes)
> +{
> +	unsigned int segs =3D 0, seg_size =3D 0, len =3D 0;
> +	struct bio_vec iv, ivprv;
> +	struct bvec_iter iter;
> +
> +	bip_for_each_vec(iv, bip, iter) {
> +		if (segs && !bip_new_segment(q, &ivprv, &iv, seg_size)) {
> +			seg_size +=3D iv.bv_len;
> +		} else {
> +			if (++segs > max_segs)
> +				break;
> +			seg_size =3D iv.bv_len;
> +		}
> +		len +=3D iv.bv_len;
> +		ivprv =3D iv;
> +	}
> +	if (bytes)
> +		*bytes =3D len;
> +	return segs;
> +}

[Severity: High]
Can bip_count_segs() undercount integrity segments compared to
blk_map_iter_next() when multi-page bio_vecs span a max_segment_size
boundary?

bip_for_each_vec() iterates at single-page granularity and partially
merges pages from the next multi-page bio_vec until max_segment_size is
reached.  blk_map_iter_next() fetches whole multi-page bio_vecs via
mp_bvec_iter_bvec() and refuses to partially merge when
bv.bv_len + next.bv_len > max_size:

block/blk-mq-dma.c:blk_map_iter_next() {
	...
		next =3D mp_bvec_iter_bvec(iter->bvecs, iter->iter);
		if (bv.bv_len + next.bv_len > max_size ||
		    !biovec_phys_mergeable(req->q, &bv, &next))
			break;
	...
}

With three physically contiguous folios of 60 KiB, 8 KiB, and 60 KiB from
bvec_from_pages() and a 64 KiB max_segment_size, bip_count_segs() splits
the 8 KiB bvec and counts 2 segments, while blk_map_iter_next() emits 3.
On a queue with max_integrity_segments =3D=3D 2, this skips splitting and
overflows the scatterlist before hitting BUG_ON in
blk_rq_map_integrity_sg().

[Severity: High]
Does bip_count_segs() also undercount segments when PAGE_SIZE is larger
than max_segment_size or seg_boundary_mask + 1?

bip_for_each_vec() yields single-page chunks up to PAGE_SIZE, and each
chunk increments segs by at most one without calling
get_max_segment_size().  Because BLK_MIN_SEGMENT_SIZE is 4096, a 16 KiB
or 64 KiB PAGE_SIZE kernel can have max_segment_size or
seg_boundary_mask + 1 smaller than PAGE_SIZE.

blk_map_iter_next() splits each vector with get_max_segment_size(), so it
emits more DMA segments than bip_count_segs() counted.  That skips
required splitting and overflows driver scatterlists in
blk_rq_map_integrity_sg(), hitting BUG_ON.

> +/*
> + * Largest data length of @bio whose integrity payload fits in the queue=
's
> + * integrity segment limit.
> + */
> +unsigned int __bio_integrity_max_split_bytes(struct bio *bio)
> +{
> +	struct bio_integrity_payload *bip =3D bio_integrity(bio);
> +	struct request_queue *q =3D bdev_get_queue(bio->bi_bdev);
> +	unsigned int max_segs =3D queue_max_integrity_segments(q) ?: UINT_MAX;
> +	struct blk_integrity *bi =3D &q->limits.integrity;
> +	unsigned int segs, bytes;
> +
> +	segs =3D bip_count_segs(q, bip, max_segs, &bytes);
> +	if (segs <=3D max_segs)
> +		return UINT_MAX;
> +	return (bytes / bi->metadata_size) << bi->interval_exp;
> +}

[Severity: Medium]
Can bytes / bi->metadata_size divide by zero if a concurrent queue limits
update clears metadata_size after integrity is attached?

__blkdev_direct_IO() attaches bio->bi_integrity via
bio_integrity_map_iter() before submit_bio() enters the queue, and NVMe
keeps lim->max_integrity_segments non-zero even after reformatting a
namespace to a non-PI format:

CPU0                                CPU1
__blkdev_direct_IO()
  bio_integrity_map_iter()
                                    nvme_update_ns_info_block()
                                      queue_limits_commit_update_frozen()
                                        q->limits.integrity.metadata_size =
=3D 0
  submit_bio()
    ...
      __bio_integrity_max_split_bytes()
        bytes / bi->metadata_size   <-- divide-by-zero

Guarding against !bi->metadata_size avoids the kernel oops.

[Severity: Medium]
What happens when a segment boundary falls mid-tuple and
__bio_integrity_max_split_bytes() rounds bytes down by bi->metadata_size?

bvec_from_pages() and bio_integrity_alloc_buf() coalesce contiguous folio
or kmalloc pages into a single multi-page bvec without enforcing
seg_boundary_mask, while bip_count_segs() splits segments at internal
seg_boundary_mask boundaries via bip_for_each_vec() and
biovec_phys_mergeable().

On a queue with max_integrity_segments =3D=3D 1,
seg_boundary_mask =3D=3D PAGE_SIZE - 1, and 24-byte metadata_size, a
12288-byte buffer in one folio stops at 4096 bytes.
__bio_integrity_max_split_bytes() returns 4080 metadata bytes (170
sectors), bio_submit_split() submits that prefix to hardware, and the
remainder starts with only 16 bytes before the same boundary.

On resubmission, (16 / 24) << 9 yields 0 and bio_split_io_at() fails the
remainder with -EINVAL, leaving a torn write on storage.

[Severity: Medium]
Is reading q->limits in __bio_integrity_max_split_bytes() safe when
called before submit_bio() acquires q->q_usage_counter?

xfs_zone_alloc_and_submit() attaches integrity via
fs_bio_integrity_generate() and then calls iomap_split_ioend() ->
bio_split_rw_at() -> bio_split_io_at() before entering the request queue:

CPU0                                CPU1
xfs_zone_alloc_and_submit()
  fs_bio_integrity_generate()
  iomap_split_ioend()
    bio_split_rw_at()
      __bio_integrity_max_split_bytes()
        reads q->limits.*           queue_limits_commit_update_frozen()
                                      q->limits =3D *lim  <-- data race
        bytes / bi->metadata_size   <-- divide-by-zero if cleared

Because q->q_usage_counter is not held, freezing the queue does not block
iomap_split_ioend(), so plain reads of q->limits race with the struct
copy q->limits =3D *lim and can also observe metadata_size =3D=3D 0.  Readi=
ng
READ_ONCE(bi->metadata_size) and returning 0 when zero prevents the
divide-by-zero.

> diff --git a/block/blk-merge.c b/block/blk-merge.c
> index 6d21091ee9a7a..3a1aa45e6930f 100644
> --- a/block/blk-merge.c
> +++ b/block/blk-merge.c
> @@ -382,6 +382,8 @@ int bio_split_io_at(struct bio *bio, const struct que=
ue_limits *lim,
>  		len_align_mask |=3D (bc->bc_key->crypto_cfg.data_unit_size - 1);
>  	}
> =20
> +	max_bytes =3D min(max_bytes, bio_integrity_max_split_bytes(bio));
> +
>  	if (op_is_dmabuf(bio->bi_opf)) {
>  		int ret;

[Severity: High]
If bio_integrity_max_split_bytes(bio) returns 0, does a REQ_DMABUF bio
bypass splitting altogether?

When the first max_segs integrity segments cover fewer than
bi->metadata_size bytes (or the 32-bit shift overflows to 0), max_bytes
becomes 0.  bio_split_io_at_dmabuf() then computes bytes =3D 0 and returns
bytes (0), which the caller's "if (!ret) goto out;" treats as no split
needed instead of returning -EINVAL.

The unsplit REQ_DMABUF bio then reaches the driver with more than
max_integrity_segments, triggering BUG_ON in blk_rq_map_integrity_sg() or
a truncated single-MPTR metadata mapping in nvme_pci_setup_meta_iter().

[Severity: Medium]
Can calling bio_integrity_max_split_bytes(bio) without passing max_bytes
cause quadratic O(K * M) rescans on the submission hot path?

When a bio with M integrity bvecs (up to BIO_MAX_VECS) is split into K
sub-bios by data limits on a queue with large max_integrity_segments,
segs never exceeds max_segs.  Each split iteration therefore walks all
remaining integrity vectors instead of stopping at the integrity length
corresponding to max_bytes.

Bounding bip_count_segs() by the metadata bytes covering max_bytes would
keep the total traversal linear.

> diff --git a/block/blk.h b/block/blk.h
> index a6bc24c83135c..da95ab3acf3c4 100644
> --- a/block/blk.h
> +++ b/block/blk.h
[ ... ]
> @@ -425,7 +437,15 @@ static inline bool bio_may_need_split(struct bio *bi=
o,
>  		return true;
>  	if ((bv->bv_offset | bv->bv_len) & lim->dma_alignment)
>  		return true;
> -	return bv->bv_len + bv->bv_offset > lim->max_fast_segment_size;
> +	if (bv->bv_len + bv->bv_offset > lim->max_fast_segment_size)
> +		return true;
> +
> +	/* integrity payload may exceed max_integrity_segments */
> +	bip =3D bio_integrity(bio);
> +	if (!bip)
> +		return false;
> +	bv =3D __bvec_iter_bvec(bip->bip_vec, bip->bip_iter);
> +	return bip->bip_iter.bi_size > bv->bv_len - bip->bip_iter.bi_offset;
>  }

[Severity: High]
Should bio_may_need_split() also check
bv->bv_len + bv->bv_offset > lim->max_fast_segment_size for the integrity
vector?

bvec_from_pages() merges contiguous pages of a compound folio into a
single bip->bip_vec[0] without checking seg_boundary_mask or
max_segment_size.  A single-bvec integrity payload straddling a segment
boundary passes the bi_size check above, skips bio_split_rw(), and
reaches the driver unsplit, hitting BUG_ON in blk_rq_map_integrity_sg()
or truncating metadata DMA in nvme_pci_setup_meta_iter().

[Severity: Medium]
Can __bvec_iter_bvec(bip->bip_vec, bip->bip_iter) dereference a NULL
bip->bip_vec here?

Unlike bio->bi_io_vec earlier in bio_may_need_split(), bip->bip_vec is
not checked for NULL.  Because bio_integrity_map_iter() runs before
submit_bio() acquires q->q_usage_counter, a concurrent limits update
clearing metadata_size can leave integrity_bytes =3D=3D 0:

CPU0                                CPU1
__blkdev_direct_IO()
  bio_integrity_map_iter()
    blk_get_integrity()
                                    queue_limits_commit_update_frozen()
                                      q->limits.integrity.metadata_size =3D=
 0
    bio_integrity_bytes() -> 0
    bio_integrity_init(..., 0)
      bip->bip_vec =3D NULL
      bio->bi_integrity =3D bip
  submit_bio()
    bio_may_need_split()
      bv->bv_len                    <-- NULL pointer dereference

Checking !bip->bip_vec (or !bip->bip_iter.bi_size) before dereferencing
bv avoids the kernel oops.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214175152.2978=
421-1-kbusch@meta.com?part=3D4

