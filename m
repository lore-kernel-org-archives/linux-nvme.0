Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C9C4606A337
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 06:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hTSb1tss;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=puytQUBY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=q9vP0stD6dzSRxbGWiSjw35cUrVCd7in6MpbSyDFgXc=; b=hTSb1tss/rZbQNrebkS/ENJZDp
	hZ30AeDyNgyEDKD9brO4XOfT5a+kP/KrTyWH7/X80DKyT/+XSbFcia76+lr+YMzdQtPb21b8MZEFb
	lIukJrzNmPtflytADN7zRENKjj5g8ofx1GaBbT5lnl5+LBvMlhTroiRCmxOUg75VJgluFhvktgTHh
	HT7/5BKa5EGsUsl4UWU92YR/Md307jvu7QORe39YOEBfkohaIEiWWds4MldfFs8Fr1DikJj01N7Rc
	bXrvBXLiUqn40rO+OcsjIQkDJs0sriehxhXC60gV2y5fAtb66X2qeXpaiUb1C0d51GWQUrKI1h4Vn
	pYxWeh4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHWr-00000006oz9-0ebH;
	Tue, 01 Dec 2026 06:39:53 +0000
Received: from m16.mail.126.com ([220.197.31.7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHWm-00000006oxO-2NhE
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 06:39:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=q9vP0stD6dzSRxbGWiSjw35cUrVCd7in6MpbSyDFgXc=;
	b=puytQUBYEnzwhdswSVTRKEuBzOk1qbi6ZMQhhqjy3jdNxlGdWGW/JOkk8uLNhq
	lqUrUsBmQINQ5kI0wxh7zrHkEb9eiMd0zep6X93zT+EyV1+fMQn2r2WPUR1SZ2W/
	YLmyK3IxDmW3I4ymqujt2ci3JS3klI9T9F3NfQpq4c9XI=
From: Bilal Hashim <AeeSec@126.com>
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Pavel Begunkov <asml.silence@gmail.com>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH] nvme-pci: validate dmabuf size and sg_table bounds in
 nvme_dma_buf_io_map()
Date: Tue, 01 Dec 2026 14:39:11 +0800
Message-ID: <179610715173.42980.4278125034253504647@126.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wDnxwSMaw5r4ER3EQ--.25738S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw45CrWDWrWfCr4ktF48Crg_yoW5XFy7pF
	4fXr12yrWSqr17JayrAwsxJ3Z0y3yfKF18ur43Kws09w4Utry5XFnFgFyFyFyDCF4kXFyF
	yFWDtrn8uFW5AF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j8nYwUUUUU=
X-CM-SenderInfo: 5dhh2vbf6rjloofrz/xtbBnxBd92sOa5ApBgAA3U
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_223949_003510_9451EA20 
X-CRM114-Status: GOOD (  13.52  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In nvme_dma_buf_io_map():

1. ctx->dmabuf->size (size_t) is divided by NVME_CTRL_PAGE_SIZE and
   stored into a 32-bit unsigned nr_entries without checking for zero or
   overflow, and nvme_rq_setup_dmabuf_map() indexes the buffer via the
   32-bit bio->bi_iter.bi_offset. Reject empty dma-bufs or dma-bufs
   larger than UINT_MAX.
2. When populating map->dma_list[] from the scatter-gather table, there
   is no bounds check against nr_entries. If the sg_table total DMA
   length exceeds nr_entries * NVME_CTRL_PAGE_SIZE, map->dma_list[i++]
   overflows the allocated buffer. Conversely, if the sg_table total DMA
   length is smaller than nr_entries * NVME_CTRL_PAGE_SIZE, trailing
   entries in map->dma_list[] remain uninitialized (kvmalloc_flex() does
   not zero-initialize) and could be programmed as arbitrary NVMe DMA
   addresses.

Validate ctx->dmabuf->size before computing nr_entries, bounds-check
each write into map->dma_list[], and verify that the entire dma_list was
populated.

Found by manual code inspection.

Signed-off-by: Bilal Hashim <AeeSec@126.com>
---
 drivers/nvme/host/pci-dmabuf.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/pci-dmabuf.c b/drivers/nvme/host/pci-dmabuf.c
index 161e4ff..3bba66d 100644
--- a/drivers/nvme/host/pci-dmabuf.c
+++ b/drivers/nvme/host/pci-dmabuf.c
@@ -22,20 +22,23 @@ static const struct dma_buf_attach_ops nvme_dmabuf_importer_ops = {
 
 static struct dma_buf_io_map *nvme_dma_buf_io_map(struct dma_buf_io_ctx *ctx)
 {
-	unsigned nr_entries = ctx->dmabuf->size / NVME_CTRL_PAGE_SIZE;
 	struct nvme_dma_buf_io_ctx *nvme_ctx = ctx->dev_priv;
 	struct dma_buf_attachment *attach = nvme_ctx->attach;
 	unsigned long tmp, i = 0;
 	struct nvme_dmabuf_map *map;
 	struct scatterlist *sg;
 	struct sg_table *sgt;
+	unsigned int nr_entries;
 	int ret;
 
 	dma_resv_assert_held(ctx->dmabuf->resv);
 
-	if (ctx->dmabuf->size % NVME_CTRL_PAGE_SIZE)
+	if (!ctx->dmabuf->size || ctx->dmabuf->size > UINT_MAX ||
+	    ctx->dmabuf->size % NVME_CTRL_PAGE_SIZE)
 		return ERR_PTR(-EINVAL);
 
+	nr_entries = ctx->dmabuf->size / NVME_CTRL_PAGE_SIZE;
+
 	map = kvmalloc_flex(*map, dma_list, nr_entries);
 	if (!map)
 		return ERR_PTR(-ENOMEM);
@@ -58,12 +61,21 @@ static struct dma_buf_io_map *nvme_dma_buf_io_map(struct dma_buf_io_ctx *ctx)
 			goto err;
 		}
 		while (sg_len) {
+			if (i >= nr_entries) {
+				ret = -EINVAL;
+				goto err;
+			}
 			map->dma_list[i++] = dma_addr;
 			dma_addr += NVME_CTRL_PAGE_SIZE;
 			sg_len -= NVME_CTRL_PAGE_SIZE;
 		}
 	}
 
+	if (i != nr_entries) {
+		ret = -EINVAL;
+		goto err;
+	}
+
 	ret = dma_buf_io_init_map(ctx, &map->base, sgt);
 	if (ret)
 		goto err;


