Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6E4606A69F
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 14:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=do304hpa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ovj/Py3Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2CYX3V7orDSHwgDhVG58g61GTEnZSmwcJUPPGIuU0K4=; b=do304hpaYO+x0+
	/9veFV8DrjKcnx9DDSjysewJ4FnYx9lne4EWiCw3ZqDSFVR9/3o/N5LP3E07zspi61MpaXtVwCk+o
	uhXCsY7bAlYjW5rJoJ76OUEUW0FAuadA4UoBREufcwgIfrz6dCHCsNKB7hxjUZxV13dPAgofm51BK
	0dp5muz7T+P88GJtJe4FTh4sD2cRUmbh56xVaRuM8BYDLiiI5gi5TFfs3gCIcoGCS4K/qCimJkVnY
	7AqMRyQMv3Ovgqi8Ye5VvZvBdx/zM3W+rWqdgJrBnJgn+X7ujW1RdH/8ablZvEoCMaD03rRMY7rAR
	/qGzPFB54vH87JqKIJig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa72-000000064SI-2s1p;
	Mon, 07 Dec 2026 14:54:44 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa71-000000064Rd-1riX
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 14:54:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DE3D3621AD;
	Mon,  7 Dec 2026 14:54:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D8531F00936;
	Mon,  7 Dec 2026 14:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655282;
	bh=2CYX3V7orDSHwgDhVG58g61GTEnZSmwcJUPPGIuU0K4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ovj/Py3ZnO/kbx7HXy1P1Ool1H4Uta0TwAKPtPdULv5PBFrJ4ht3X0ci6zND7AO+K
	 wCvXZIpIvjRWzaGNr/HcqkgJaOt0Fbxebm6afJOS4qwN98gLNWEQZN7MWLm1w8+xIE
	 5gX++7cGR1xI4q94LSnhHNZB3KUrEsJ0nBDP7uAuueUotWQw8lQmV91sMtGTRHUg7O
	 tLKmpnWJn1zyMGHcqgPrRL5NTFcF07gJbG5Kn2WD5C2yCk9fqjr/NDS3NLqHY8obwb
	 JVydz3dnIGa0PY9LwcE8edwaS/TOzA7qAug/V87TqRmLKk/x/4qtLHTRuyErWCI2tZ
	 6L352xOyIA1bg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Jay Freyensee <james_p_freyensee@linux.intel.com>,
	Johannes Thumshirn <jthumshirn@suse.de>,
	James Smart <jsmart2021@gmail.com>,
	linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 03/10] nvmet-fc: Preserve SG count and handle DMA map failure in alloc_tgt_pgs
Date: Mon,  7 Dec 2026 14:53:23 +0000
Message-ID: <20261207145416.3697979-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207145416.3697979-1-lee@kernel.org>
References: <20261207145416.3697979-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvmet_fc_alloc_tgt_pgs() overwrites fod->data_sg_cnt with the return
value of fc_dma_map_sg().  Both fc_dma_unmap_sg() and target backends
expect the original CPU scatterlist entry count nent rather than the
IOMMU-coalesced count.  In addition, when fc_dma_map_sg() fails and
returns 0, the error is ignored and the allocated scatterlist is leaked.

Check the return value of fc_dma_map_sg(), free the scatterlist on
failure, and keep fod->data_sg_cnt set to nent.

Fixes: c53432030d86 ("nvme-fabrics: Add target support for FC transport")
Closes: https://sashiko.dev/#/bug/linux-889bf776-c221-4785-b491-3f60434425f4
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvme/target/fc.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/target/fc.c b/drivers/nvme/target/fc.c
index 2b7dc3f03912..8530c18054f4 100644
--- a/drivers/nvme/target/fc.c
+++ b/drivers/nvme/target/fc.c
@@ -2104,12 +2104,16 @@ nvmet_fc_alloc_tgt_pgs(struct nvmet_fc_fcp_iod *fod)
 	if (!sg)
 		goto out;
 
+	/* note: write from initiator perspective */
+	if (!fc_dma_map_sg(fod->tgtport->dev, sg, nent,
+			   fod->io_dir == NVMET_FCP_WRITE ?
+				DMA_FROM_DEVICE : DMA_TO_DEVICE)) {
+		sgl_free(sg);
+		goto out;
+	}
+
 	fod->data_sg = sg;
 	fod->data_sg_cnt = nent;
-	fod->data_sg_cnt = fc_dma_map_sg(fod->tgtport->dev, sg, nent,
-				((fod->io_dir == NVMET_FCP_WRITE) ?
-					DMA_FROM_DEVICE : DMA_TO_DEVICE));
-				/* note: write from initiator perspective */
 	fod->next_sg = fod->data_sg;
 
 	return 0;
-- 
2.56.1.915.g69d5ec7298-goog


