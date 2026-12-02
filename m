Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB25606A334
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 09:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JFpM0DA6;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=nnBFLfSP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Unsubscribe-Post:
	List-Owner; bh=83gnoZlsub+xit1SHC59JaSv2Ecu2FcYOKtMFuRYNV0=; b=JFpM0DA6tya08O
	bQqdcNCkURZd034TLSOf2bKZhB0eL3tXMmt6EPXIfULtAg7DL/2Wp+YQlHCx3RxFQDT/ZuZuVvmSt
	rknqWsA982HuMj54h2qw9aRXXDMOecWVIMpGrsnzdvr5TAFTIJDjgIoOLfi3RGqX9GaZHV4mbzE+Y
	mKBXBtB75jLLYxayfkebXNJjiIIYRLtL5LxpFhEndyJctUmQmLDd+Xk4Fz7hz9p3p/E2kjrE9R1t4
	6EopdIaM8bYvUKwzomQN5ZTWnikYYeURxdXJaD1LINMfLBt+sc+N7g9XGPYIW1LmCiZf3iPgbl/Ya
	+tXaKw5G85jKc/XHCJ/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgng-0000000AslB-3fK9;
	Wed, 02 Dec 2026 09:38:56 +0000
Received: from mailout3.samsung.com ([203.254.224.33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgnc-0000000Asht-1A0p
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 09:38:55 +0000
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261202093843epoutp03015cc5574ac4552a38b0d36cd1963589~tZlDRS_P31882218822epoutp036
	for <linux-nvme@lists.infradead.org>; Wed,  2 Dec 2026 09:38:43 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261202093843epoutp03015cc5574ac4552a38b0d36cd1963589~tZlDRS_P31882218822epoutp036
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796204323;
	bh=83gnoZlsub+xit1SHC59JaSv2Ecu2FcYOKtMFuRYNV0=;
	h=From:To:Cc:Subject:Date:References:From;
	b=nnBFLfSP02C6RgT4g/Z4S2p4pbcjflIn5p7YJEcwQwXzrAVyezKbAuxyf15GuuAlB
	 gAtvs/iYsNXFkDvt0MY2DYbWmpItic7VHLUcAcO0BWiYRGg2Sien26MAkqlEpUuK4Z
	 C0mpJfJNVlBt/DrlB3cd3WbqZU6aN9NiIiywj7gA=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPS id
	20261202093842epcas5p4b1e368530984a0a50a1dffff3cbb1645~tZlCbtz9Q2480924809epcas5p4d;
	Wed,  2 Dec 2026 09:38:42 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.89]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jfXkn5g91z6B9m7; Wed,  2 Dec
	2026 09:38:41 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261202085206epcas5p325a4bd8c613e503530309907b0ca8cff~tY8VzQuh22449624496epcas5p3l;
	Wed,  2 Dec 2026 08:52:06 +0000 (GMT)
Received: from localhost.localdomain (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261202085204epsmtip19c93841f46e75192d2d79f55a0870db2~tY8UhpgTj1497214972epsmtip1G;
	Wed,  2 Dec 2026 08:52:04 +0000 (GMT)
From: Anuj Gupta <anuj20.g@samsung.com>
To: axboe@kernel.dk, asml.silence@gmail.com, kbusch@kernel.org, hch@lst.de,
	sagi@grimberg.me
Cc: io-uring@vger.kernel.org, linux-nvme@lists.infradead.org,
	linux-block@vger.kernel.org, joshi.k@samsung.com, anuj20.g@samsung.com
Subject: [PATCH v5 0/4] dma-buf backed NVMe passthrough I/O
Date: Wed,  2 Dec 2026 14:21:02 +0530
Message-Id: <20261202085106.2566419-1-anuj20.g@samsung.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261202085206epcas5p325a4bd8c613e503530309907b0ca8cff
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261202085206epcas5p325a4bd8c613e503530309907b0ca8cff
References: <CGME20261202085206epcas5p325a4bd8c613e503530309907b0ca8cff@epcas5p3.samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_013853_768771_36A21CEB 
X-CRM114-Status: GOOD (  13.10  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for dma-buf registered buffers in NVMe
uring_cmd passthrough.

Patch 1 adds import flags to io_import_reg_buf(). Patch 2 adds
io_uring_cmd_import_fixed_dmabuf(), so uring_cmd can users opt in to
dma-buf by calling it. Patch 3 lets the block layer map dma-buf
iterators for passthrough, and patch 4 enables it for the NVMe namespace
character device.

Tested with this liburing test:
https://github.com/anuj7781/liburing/tree/rw-dmabuf-pt

Changes since v4:
- add io_uring_cmd_import_fixed_dmabuf() instead of adding an import
  flags argument to io_uring_cmd_import_fixed() (Jens)

v4: https://lore.kernel.org/linux-block/20261119095615.1840522-1-anuj20.g@samsung.com/

Changes since v3:
- rebase on current for-next; no functional changes

v3: https://lore.kernel.org/linux-block/20261030014540.3065403-1-anuj1072538@gmail.com/

Changes since v2:
- return -EOPNOTSUPP when the controller has no dma-buf support (Pavel)

v2: https://lore.kernel.org/linux-block/20261022144501.2478417-1-anuj1072538@gmail.com/

Changes since v1:
- split into io_uring, block and nvme patches (Christoph)
- pass import flags to io_import_reg_buf() and
  io_uring_cmd_import_fixed(), and make callers opt in to dma-buf
  (Christoph, Pavel)
- add io_uring_cmd_hw_done(), so nvme no longer handles the dma-buf
  map (Pavel)
- warn if task_work is queued with a dma-buf map attached (Pavel)
- make the -EREMOTEIO conversion explicit and comment it (Christoph)
- refuse dma-bufs larger than 4GiB on the character device

v1: https://lore.kernel.org/linux-nvme/20261016103453.1129150-1-anuj1072538@gmail.com/

Anuj Gupta (4):
  io_uring/rsrc: pass import flags to io_import_reg_buf()
  io_uring/uring_cmd: support dma-buf registered buffers
  block: map dma-buf iterators in blk_rq_map_user_iov()
  nvme: support dma-buf registered buffers for passthrough

 block/blk-map.c              | 15 +++++++++++-
 drivers/nvme/host/core.c     | 16 +++++++++++++
 drivers/nvme/host/ioctl.c    |  4 ++--
 include/linux/io_uring/cmd.h | 18 +++++++++++++++
 io_uring/net.c               |  6 ++---
 io_uring/rsrc.c              |  6 ++---
 io_uring/rsrc.h              | 13 +++--------
 io_uring/rw.c                |  5 ++--
 io_uring/uring_cmd.c         | 44 +++++++++++++++++++++++++++++++++++-
 9 files changed, 105 insertions(+), 22 deletions(-)

-- 
2.25.1


