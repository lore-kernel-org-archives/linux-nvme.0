Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46BE5606A322
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 17:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=25L0oKdz;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ZWPD/W/j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ysu5TdGFW4JgK+D2xoRPxp4xA8BS5ZEocj/4HU4XipY=; b=25L0oKdzhfuNAk6bMX5grThk9m
	FgcWhJrbYPk400YfUhouJJ087i0iZBfD7aZKkKbnvB3eH/39oQ0WuOl7E2dOdBh19az8V8F0BcAlo
	ZFYaSRLXLByGEFyItEGEJVrgsgdVWCpb+zh1Y7tEPkeWSjC/2JzrdMeA47r9fEJSFwHa1P9nT6Xrb
	ok9WmnyAiLLgSbqb8IKTECPwd1Kn+qVFTdb4CsLvR/SlROkmWtzz7GZpBjeTJq7ILhFYqwOk1pqGe
	RwBvnaphS49lFtk4UFChQLUc8VPe/gkbXKNKz3S5fNqeL1BqBGwpbGhZ21/+UG+RAgVFHKYQDFpfu
	evArEI4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdADd-00000008QWL-40qJ;
	Mon, 14 Dec 2026 17:52:13 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30] helo=mx0a-00082601.pphosted.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdADb-00000008QUX-15PS
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 17:52:12 +0000
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAi762027808
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 09:52:10 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=Ysu5TdGFW
	4JgK+D2xoRPxp4xA8BS5ZEocj/4HU4XipY=; b=ZWPD/W/j6gaOv7DML6WN3t8wv
	LLgyHnI11iPMl4OKVD776kSxO0IB477OlppjPfnf2wDKj4eLGEY2IjRIWPylW+GF
	EtyIHEwabCy2fQ4jjqRFuxcEOEeCFBbCkpvh49CQAjcNYZ9JTq2E6plT1mVu1O68
	8W3ZhGXqjT1s723gl6NvLWzxAiHXgcA3YbLI3xEuh0ND61j9Gzx0s4SD2ItPEp7Z
	y1g1flxT/IN8ik4cBJLtvjRdk8kiuVkeps3BNaw3Xb8W0EWIgjKJLWCrmH4mHako
	4Ks3OTSK21UAOYbPVChPynjgPLJ+n3Adr3pxo2vi9+iq6e4jM51jJRqAe8t9g==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jh2msaw5h-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 09:52:10 -0800 (PST)
Received: from twshared24185.03.snb2.facebook.com (2620:10d:c0a8:1c::1b) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 17:51:59 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 3A27E30AC43A8; Mon, 14 Dec 2026 09:51:54 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>
Subject: [PATCH 00/11] block: better user integrity handling
Date: Mon, 14 Dec 2026 09:51:41 -0800
Message-ID: <20261214175152.2978421-1-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Authority-Analysis: v=2.4 cv=GuPXaU1C c=1 sm=1 tr=0 ts=6b202cca cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=855S8uPTkML1Oy45N9_h:22 a=VwQbUJbxAAAA:8 a=1VrdPrCh1p2yfaVZWtcA:9
X-Proofpoint-GUID: 0wrUBtrfbWfLI2ZpKnpiMZG-cNN99LiN
X-Proofpoint-ORIG-GUID: 0wrUBtrfbWfLI2ZpKnpiMZG-cNN99LiN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX5gQ5Q79ADxmG
 1zSEKgSnD+RuUvhFR6o7jcsQUo1Q6VFdp1FMe5+KeFUN5up8Ar4h9Mm9rjmYHFliA9bXDfpNHi/
 Q96hfxa5LLz2qsHHJ32VZGwBOtJSqo0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX/r5b5C+ETeow
 cGLmhP5WukAYMuyxyivdxHCmHnoRNdUjYVKXDKCckot7wTCio0rE2lmNUP3hP6DXo06gv/NjAdv
 EzGft9oT5gVuqLUzM0uoSAqDFssIiD7LFZn0OpkKh6Wh0eRHL5FmCMNChPEjDoQ1XHnaEn+EEow
 +MA2pfNWb/V+PGo4b7s5zw0BgTKWmOwe1bDQ7KpPMXj+bGT9sBEfNTaGAE+UAY0M52M4Y238/cE
 HpWctyp2991c23y2xkYwSHikl7iyD5p8nkkntMja68FX/HV9FHiuDJF3lovzaEY63NA2vODpsvp
 K1zLMMnHVZ3vE5FtFVuz6b63vVaHB+lDF/xyyPmMVvUQiiyK/nrnMqwUcIo0KpPhFqOSG88TKpX
 cEPwGpSev2fmcZEkdAfWdoAz8kks29rWghRQTpXGPtbrA9USP8M6eN0FeclD2yd32gdxdfHlO++
 bnfbejEsTzPQVaenkqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_095211_416458_14ADEAB4 
X-CRM114-Status: GOOD (  18.91  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Keith Busch <kbusch@kernel.org>

I received a report that the kernel was returning E2BIG error for an
io_uring direct-io read command with userspace metadata. This was not
expected, so I looked more into it, and there ended up being a bit to
unpack here.

When a very large read/write attempts to map user metadata, the error is
returned if it needs more than 256 pages. With format 4k data + 64B
metadata, that ends up being any IO larger than 64MB. The same error can
also be returned if the total metadata size exceeds the max_hw_sectors
limit, but the bio can be built without considering that constraint as
it depends on splitting to those limits later.

Often the block layer's direct-io handler, __blkdev_direct_IO(), will
form smaller bio's than the entire request as it is likely the payload
won't fit in BIO_MAX_VECS segments either. But there are conditions
where you can get multi-page bvecs that could fit in the bio's bvec, or
io_uring registered buffers would supply their own.

Since we're trying to form the largest possible bio here, we need the
block layer direct-io to support forming smaller chained bio's since it
isn't compatible with the integrity mapping.

And with forming the largest bio in mind, I also noticed that we're too
aggressive at doing a copy buffer. It is cheaper to use the user data
directly and let the lower layer split the bio to limits later, as well
as avoiding potentially high order memory allocations in the IO path.

This series has the bio splitting know about the integrity segment
limit, so direct I/O can map the user pages and let each request carry
the metadata segments it can handle. Bouncing, however, remains for
passthrough, misaligned buffers, and ref tag remapping.

This also has block direct-io limit the iterator data to extract at most
what the integrity mapping can handle, so we won't see E2BIG errors
anymore.

While working on this, I found a few issues in the existing integrity
mapping, and those are the first three patches. Patches 2 and 3 fix
real bugs and are marked for stable:

 1. Passthrough requests only attach the integrity payload to the first
    bio, but the integrity walks don't stop there. Current drivers don't
    build a multi-bio request with metadata, so this is just hardening.
 2. The IOVA coalescing path checks the data gap mask for the integrity
    mapping too, so misaligned integrity segments in a merged request
    fail dma_iova_link() with a WARN and an I/O error.
 3. The nvme single metadata pointer path maps only the first integrity
    vector, but one segment can span several physically contiguous
    vectors, or several bios in a recounted cloned request.

The last two patches cache the integrity segment gaps in holes of
bio_integrity_payload, so the integrity mapping can use the IOVA path
again when its own segments are aligned.

Testing: QEMU nvme with 4k + 64B and 4k + 8B (PI type 3) formats,
separate metadata buffers, and intel-iommu in translated mode with
DMA-API debugging. io_uring O_DIRECT write/read round trips with
data and metadata verification, both with metadata SGLs and with them
masked off so max_integrity_segments is 1: 64MB normal and registered
buffers, a 257-page metadata buffer, misaligned metadata, and batches
of small writes that merge with packed, page-strided and misaligned
metadata layouts. All pass without warnings. On the base tree, the
misaligned merge cases hit the dma_iova_link() WARN and fail with I/O
errors.

Keith Busch (11):
  block: stop integrity walks at the end of the payload
  blk-mq-dma: don't coalesce integrity mappings
  nvme-pci: fall back to the DMA iterator for a multi-vector MPTR
    payload
  block: split bios to the integrity segment limit
  block: cache the integrity segment count
  block: remove blk_rq_count_integrity_sg
  block: don't bounce user integrity that can be split
  block: limit user integrity size only for passthrough
  block: cap direct I/O bios to the mappable integrity size
  block: cache the integrity segment gaps
  blk-mq-dma: coalesce aligned integrity mappings

 block/bio-integrity.c         | 119 +++++++++++++++++++++++++++++++++-
 block/blk-integrity.c         |  45 ++-----------
 block/blk-merge.c             |  19 +-----
 block/blk-mq-dma.c            |  52 ++++++++++++---
 block/blk-mq.c                |  10 +--
 block/blk.h                   |  54 ++++++++++++++-
 block/fops.c                  |  18 ++++-
 drivers/nvme/host/pci.c       |   5 +-
 include/linux/bio-integrity.h |  11 ++++
 include/linux/blk-integrity.h |   6 --
 10 files changed, 258 insertions(+), 81 deletions(-)


base-commit: 8339b7788786168e0c610e82128237297f40d060
--=20
2.52.1



