Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09CA1606A31A
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 11:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uLjw3qdi;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=eZ5ZZdsl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c6lAKlFE/17M1OxE48N8LiPDPo5eMbVOwFtph447DDE=; b=uLjw3qdiZglCsH
	yb63OPjlwUZHR8K1zyfDX26KgcqYrFeJi2EyIIM1zetQgYd2ykeT5UbDsyh5crOdN3rP2b4M3+dYh
	eNz+UCoVldmmtxpSBEh3nfi/ruOSav9wm5uJedWMRAqBWq+QtTN46cVNmphNJEfxxDTaGOXBv+zgQ
	9VepXCA0cQM4oqQmN0wHLp78LzY5NzZ1YtowCVgUiVN8KXQ5h1b+TpV5rP3RXVa6PjjNXcUDAh2b5
	bWz6RxpVeB5MTXXApdW1cm7k+3ZMYGPG9f/4lxEcC9RjsHF+tFSwFGIobTu7FCJkDV1iRXuELDyRm
	550BBz/naacN7XGEOYNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMQq-00000007fHw-2YFh;
	Tue, 01 Dec 2026 11:54:00 +0000
Received: from out30-118.freemail.mail.aliyun.com ([115.124.30.118])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMQn-00000007fEI-01UG
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 11:53:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796126034; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=c6lAKlFE/17M1OxE48N8LiPDPo5eMbVOwFtph447DDE=;
	b=eZ5ZZdslWv+STcE4TpxSykWuPVUtV5XdObrF6pjBssFytq6nYatvrJC44jJvzk/ta9G8tC5UPxaRTXO74O5h2NmP0dMyX7m1rWrj5E8/C7aN1HleNyZyQK2DxLDuGZt9FQn6nNegSFJnQEW4ZHqRyQmhUmwpr59+A4O/3s2ZuA8=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R641e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XG-M2Aj_1796126032;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XG-M2Aj_1796126032 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 19:53:52 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH 3/4] nvmet-fc: clear the DMA address of the fod that failed mapping
Date: Tue,  1 Dec 2026 19:53:44 +0800
Message-ID: <20261201115345.2349875-4-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261201115345.2349875-1-kanie@linux.alibaba.com>
References: <20261201115345.2349875-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_035357_417569_7438DEA9 
X-CRM114-Status: GOOD (  12.99  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When fc_dma_map_single() fails for one fod, nvmet_fc_prep_fcp_iodlist()
unmaps the preceding entries and clears their rspdma, but leaves the
DMA error value in the failing fod itself. The queue is still set up,
and nvmet_fc_destroy_fcp_iodlist() walks the whole fod array, so the
non-zero error value passes the "if (fod->rspdma)" check and is handed
to dma_unmap_single().

Clear rspdma on the failing fod as well.

Fixes: c53432030d86 ("nvme-fabrics: Add target support for FC transport")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---

Reproduced in a QEMU/KVM guest with nvme-fcloop and a test kernel
built with CONFIG_DMA_API_DEBUG=y. A TEST-ONLY injection in the test
tree (not part of this patch) fails the DMA mapping of the 4th fod in
nvmet_fc_prep_fcp_iodlist(). Because fcloop registers the target port
with dev=NULL, which turns the fc_dma_* wrappers into no-ops, the
injection also passes a real device with a 64-bit dma_mask so the
bogus unmap reaches the DMA API.

Unpatched: disconnect frees the queue and dma_unmap_single() is called
with DMA_MAPPING_ERROR; DMA-API reports "device driver tries to free
an invalid DMA memory address" (check_unmap). Patched, same injection:
the failing fod's rspdma is 0 at destroy time and error_count stays 0.
The connection stays live and IO passes in both cases, as the failing
fod is only removed from the free list.

Regression without the injection: fcloop connect, IO and disconnect
pass with no DMA-API errors.
 drivers/nvme/target/fc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/nvme/target/fc.c b/drivers/nvme/target/fc.c
index 4f4b30f5df573..42f8b17dee07b 100644
--- a/drivers/nvme/target/fc.c
+++ b/drivers/nvme/target/fc.c
@@ -635,6 +635,7 @@ nvmet_fc_prep_fcp_iodlist(struct nvmet_fc_tgtport *tgtport,
 		fod->rspdma = fc_dma_map_single(tgtport->dev, &fod->rspiubuf,
 					sizeof(fod->rspiubuf), DMA_TO_DEVICE);
 		if (fc_dma_mapping_error(tgtport->dev, fod->rspdma)) {
+			fod->rspdma = 0;
 			list_del(&fod->fcp_list);
 			for (fod--, i--; i >= 0; fod--, i--) {
 				fc_dma_unmap_single(tgtport->dev, fod->rspdma,
-- 
2.43.7


