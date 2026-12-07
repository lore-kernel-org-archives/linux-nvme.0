Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C557C606A69F
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 14:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3LTaeueC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqBSiTN5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gyt8wVmj6XHM920yNDNubetmGnutFkCfQxH5E/rAtOw=; b=3LTaeueCY7PjwE
	2BMfKi7K73emXUu+i0IBxu4fuA1OVw9Zcj8P7XmaHJYye9IRKZIHp4qaJ4QzjA+82GzAkBc51Mvo9
	f58ahxJLvcSDm46ZL2+G/tLSLYT9t0aYninCMfG9PIpXPp9uUFnPT7w7gXUkiTA1OHUfGRkiQAHkn
	TwjgxmkXux6U6MwnQ+Oh7MC4jgTsQZVn8P4bIIF1DeiS8/LDJ5Nyv3ozOmQn5MnoUI9JD57VWBbBf
	yAHCpZmZC0OSSjRxFQbsso4DBkZjHIHaJ0kUdAjy6VVdtiG/QvTueCLmw9cW7jEm9XU8V/iZYwEB6
	xzzpWLcpUmcIKg+S98HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa6o-000000064MH-1vRu;
	Mon, 07 Dec 2026 14:54:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa6n-000000064LW-40zk
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 14:54:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 30EA4621DB;
	Mon,  7 Dec 2026 14:54:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 709E51F00AC6;
	Mon,  7 Dec 2026 14:54:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655268;
	bh=gyt8wVmj6XHM920yNDNubetmGnutFkCfQxH5E/rAtOw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IqBSiTN5TJxSaobeRe+eLFwCRD1Mk2y0VCF/3R/HdDhRcBffTh04I/tPathbgziSn
	 sv8dDApkbIpdypwPAknP1F0Z8OVoL4+qu6RfsZKoPx2me+bjZfsFwxkkkrUx3RO9x9
	 HSlyZC0mk5Rs5JDkAVUiBLwTgUif9twjIgTuhRx7ANldrQRU0TOsIA4IWOzFY5dgXw
	 u1lCdUuriNtT2GXNzX1hNIlFgP5aRRutaddj5aW5lZgBzo8sYv5K9fFvvSneIIdYV1
	 zaBuDaxPqD0pjcV6unynwZREA0rXja+2BGRiMUPpPfSRMCxNeq+YbZ5KLzRQCeM0G3
	 EGyxGxC9WHzaQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Rick Wertenbroek <rick.wertenbroek@gmail.com>,
	Le Moal <dlemoal@kernel.org>,
	linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 01/10] nvmet-pci-epf: Fix deadlock and use-after-free on failed read commands
Date: Mon,  7 Dec 2026 14:53:21 +0000
Message-ID: <20261207145416.3697979-2-lee@kernel.org>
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

nvmet_pci_epf_exec_iod_work() waits on iod->done whenever iod->data_len
is non-zero and iod->dma_dir == DMA_TO_DEVICE.  However,
nvmet_pci_epf_queue_response() completes and frees iod directly without
signalling iod->done whenever iod->status is non-zero, leaving
nvmet_pci_epf_exec_iod_work() blocked forever on a freed iod when a read
command fails after nvmet_req_init().

Remove the iod->status check from nvmet_pci_epf_queue_response() (failed
nvmet_req_init() calls already have iod->data_len == 0) and skip only
the data transfer in nvmet_pci_epf_exec_iod_work() when iod->status is
non-zero so execution falls through to nvmet_pci_epf_complete_iod().

Fixes: 746d0ac5a07d ("nvmet: pci-epf: Do not complete commands twice if nvmet_req_init() fails")
Closes: https://sashiko.dev/#/bug/linux-4a7ecd8b-3e40-4577-8454-a188f26fef21
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvme/target/pci-epf.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 32c149d60d1d..cd97f77d7d16 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -1248,10 +1248,10 @@ static void nvmet_pci_epf_queue_response(struct nvmet_req *req)
 	iod->status = le16_to_cpu(req->cqe->status) >> 1;
 
 	/*
-	 * If the command failed or we have no data to transfer, complete the
-	 * command immediately.
+	 * If we have no data to transfer to the host, complete the command
+	 * immediately.
 	 */
-	if (iod->status || !iod->data_len || iod->dma_dir != DMA_TO_DEVICE) {
+	if (!iod->data_len || iod->dma_dir != DMA_TO_DEVICE) {
 		nvmet_pci_epf_complete_iod(iod);
 		return;
 	}
@@ -1658,11 +1658,10 @@ static void nvmet_pci_epf_exec_iod_work(struct work_struct *work)
 
 	wait_for_completion(&iod->done);
 
-	if (iod->status != NVME_SC_SUCCESS)
-		return;
-
-	WARN_ON_ONCE(!iod->data_len || iod->dma_dir != DMA_TO_DEVICE);
-	nvmet_pci_epf_transfer_iod_data(iod);
+	if (iod->status == NVME_SC_SUCCESS) {
+		WARN_ON_ONCE(!iod->data_len || iod->dma_dir != DMA_TO_DEVICE);
+		nvmet_pci_epf_transfer_iod_data(iod);
+	}
 
 complete:
 	nvmet_pci_epf_complete_iod(iod);
-- 
2.56.1.915.g69d5ec7298-goog


