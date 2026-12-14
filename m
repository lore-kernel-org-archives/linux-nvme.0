Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D172606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 18:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fT6b2Cx8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8wqFsf8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TZMlpi7pIWEzZlPBrEkqyOBfTqOAPj9aIU8/Ie4sZsI=; b=fT6b2Cx8n6BFPn
	kBfwL4ZDgP2zpl1rQEV9QrgGo0WxxIkXWsUmMnUb8MGObEi+a8ZbPMUw4cKskDteU96rS7X6npbl7
	cFyhEeqg+ynFdIYY9W/i/ldCNyZJ5IX308saE7R/ZYyrKLt9o7wZT0flDvBn/poYylp/XdMduq9OY
	j97e2gWk79b+W0dG1IFuwC2Ej008QcspaTHG/X8vxicFItALBVh2TDTLdt4no7aUJ+9CQFWI+02el
	PwYqmn6rlpVN/Hd914fOTs4Z8uAQgpDfH/8KDPUgx4+yfhsgco5gXtyud8Hk2kzYEIQ2US4mrN0pl
	z5AREiMgbDPSx5XqMa7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAzT-00000008dir-176P;
	Mon, 14 Dec 2026 18:41:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAzS-00000008dic-3QOy
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 18:41:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 28A8F4161F;
	Mon, 14 Dec 2026 18:41:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB9991F00936;
	Mon, 14 Dec 2026 18:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273698;
	bh=TZMlpi7pIWEzZlPBrEkqyOBfTqOAPj9aIU8/Ie4sZsI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C8wqFsf84f0o3J5cPcHb2UVy6YWY/80mqYigsHhG1pPdb7wBwbkVatlzzpBTkZVr1
	 NXVmrFmbk3uufc2t7MQMnXDJKmURJbRqR74icJmqyN97MiDOMlv24Xi1Me5AWBbD7u
	 g78t/fL0VGjZmusyNCkq1O2EIZANtdis9jK8PKtXw+FIqp0q/Nz4Rbx6ZigNhO76+W
	 niVf82yHzoM8SAw0EOaSJK3QESzH/VIF4kzE5NtAwn1W5FqVSEB2VfXiHIEPmydcbw
	 w0LNruuxvrVvv/fZKnwexl5E0PRomWkcjRCogfrLOZDjIJjV0YRpXk6kc+y42MttwD
	 Jb45xL0Zs0XKQ==
Message-ID: <sashiko-outbox-269276@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/11] block: limit user integrity size only for
 passthrough
To: "Keith Busch" <kbusch@meta.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261214175152.2978421-9-kbusch@meta.com>
References: <20261214175152.2978421-1-kbusch@meta.com>
 <20261214175152.2978421-9-kbusch@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 18:41:37 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] block: bio_may_need_split() skips segment boundary check on
  integrity bvec
- [Medium] block: unbounded high-order kmalloc in
  bio_integrity_copy_user()
- [Medium] block: O(K * N) integrity segment rescan in
  __bio_integrity_max_split_bytes()
--

commit 2946da94036759f84accf8e988b2685247a12dca
Author: Keith Busch <kbusch@kernel.org>

block: limit user integrity size only for passthrough

This commit moves the queue_max_hw_sectors() check on user integrity
buffer length from bio_integrity_map_user() to
blk_rq_integrity_map_user(), so direct I/O can map user integrity
payloads for bios larger than a single request.

> diff --git a/block/bio-integrity.c b/block/bio-integrity.c
> index 11f0b49f51a92..20410b9176af9 100644
> --- a/block/bio-integrity.c
> +++ b/block/bio-integrity.c
> @@ -463,8 +463,6 @@ int bio_integrity_map_user(struct bio *bio, struct io=
v_iter *iter)
> =20
>  	if (bio_integrity(bio))
>  		return -EINVAL;
> -	if (bytes >> SECTOR_SHIFT > queue_max_hw_sectors(q))
> -		return -E2BIG;
> =20
>  	nr_vecs =3D iov_iter_npages(iter, BIO_MAX_VECS + 1);
>  	if (nr_vecs > BIO_MAX_VECS)

[Severity: High]
Can removing this limit trigger a scatterlist overflow and BUG_ON() in
blk_rq_map_integrity_sg() when bio_may_need_split() skips
segment-boundary checks on the integrity bvec?

block/blk.h:bio_may_need_split() {
    ...
	bip =3D bio_integrity(bio);
	if (!bip)
		return false;
	bv =3D __bvec_iter_bvec(bip->bip_vec, bip->bip_iter);
	return bip->bip_iter.bi_size > bv->bv_len - bip->bip_iter.bi_offset;
}

When bio_integrity_copy_user() puts a multi-page bounce buffer in
bip->bip_vec[0] (or bvec_from_pages() coalesces a compound folio), a
split remainder bio can have one data page while its integrity slice
crosses lim->seg_boundary_mask, so bio_may_need_split() returns false.

__bio_split_to_limits() then hardcodes bip->bip_nr_segs =3D 1, so
scsi_alloc_sgtables() uses the 1-entry inline protection scatterlist
and blk_rq_map_integrity_sg() overflows it and hits BUG_ON().  Checking
the integrity bvec against lim->max_fast_segment_size would avoid this.

[Severity: Medium]
Could bio_integrity_copy_user() now issue oversized contiguous
kmalloc() calls?

With only the BIO_MAX_VECS page cap remaining, direct I/O writes on
BLK_INTEGRITY_REF_TAG queues (which force copy =3D true) can pass up to
BIO_MAX_VECS * PAGE_SIZE bytes to kmalloc(len, GFP_KERNEL) without
__GFP_NOWARN or a multi-page fallback.

On configs with MAX_PAGE_ORDER < 8 (such as PPC64 with 64K pages at
order 7, where KMALLOC_MAX_SIZE is 8 MiB vs 16 MiB), len exceeds
KMALLOC_MAX_SIZE, triggering WARN_ON_ONCE_GFP() in
___kmalloc_large_node() and failing with -ENOMEM.

Even on 4 KiB systems, order-8 (1 MiB) contiguous allocations before
splitting can stall in reclaim/compaction or fail with -ENOMEM under
memory fragmentation.

[Severity: Medium]
Does splitting large direct I/O bios with user integrity now cause
O(K * N) rescanning in __bio_integrity_max_split_bytes()?

On each bio_split_rw() iteration, bio_split_io_at() calls
bio_integrity_max_split_bytes(bio) without passing max_bytes, and
bip_count_segs() walks single pages via bip_for_each_vec() until
++segs > max_segs.

When splitting by max_sectors (for example with a contiguous bounce
buffer or max_integrity_segments =3D=3D 0), bip_count_segs() rescans all
remaining integrity pages on every split (32,896 iterations instead of
256 for 256 pages).  Passing max_bytes to cap the walk would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214175152.2978=
421-1-kbusch@meta.com?part=3D8

