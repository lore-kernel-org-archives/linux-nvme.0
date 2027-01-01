Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E33D606A31F
	for <linux-nvme@archiver.kernel.org>; Fri,  1 Jan 2027 18:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1UmRhN8V;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=igak81as
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ts+GRgOp2U2eOprKyc0DbVSYM+0xyu3tii6Cdww+yLY=; b=1UmRhN8Vm4QW//ZESEphtTK4fL
	a+AqqCWzbaCCGPmQH6HrAL65hlFgNJqlbe+w6FBECagkmY12I9w9Pl/fvCzummlGvtpSs/Bu7EFhY
	xymi+JVnQMKxYICp4O8WTzVDExjYbKn5gXd0dHa3heQP3h08w07s+kMRdG5QmSPXbFyG2UWatxG1z
	/vN2tuMzbegIOOuAXLBUEcrSHnzmIopliz60TzIXqJ8mDl8m3BcIvJVwBzhrftIy+0nSeXJYaDDve
	Ap8G1zqD0u04NpoHYJgnnBMvY7BsnFGiCF/+S4PzOVJiBA+8cESFMfZfelMk8j0H9cmyHKOakLBpW
	buAOu96Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjhYj-00000001oO4-3NTh;
	Fri, 01 Jan 2027 18:41:01 +0000
Received: from out-211.mta0.migadu.com ([2001:41d0:1004:224b::d3])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjhYg-00000001oNe-1gqN
	for linux-nvme@lists.infradead.org;
	Fri, 01 Jan 2027 18:41:00 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=b9CksEzHq1kiPxl6r3upR5zz3B/ak+31hVoDuMF3Yng=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798828854; v=1; x=1799433654;
 b=igak81asJ1Nkgrdd7pn0kZ7az4jx3pzwrvnps/fuKCkKMDtL+OKt7GATU68a67i8zJKzQgpp
 KBs1WFaGL43QHAGMNmJ8B1wfzyXR7ZsvK6mLM1i0c9wqslZsjVM8bRAhdfGwFLrPPBH+HVyz7j2
 Woc6ekH7svKeAuGPSWlzj608=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 5537b56147eb3f88;
	Fri, 01 Jan 2027 18:40:53 +0000
X-Mizu-Trace-ID: 5537b56147eb3f88
X-Migadu-Flow: FLOW_OUT
From: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
To: hare@kernel.org,
	hch@lst.de,
	kbusch@kernel.org,
	kch@nvidia.com,
	sagi@grimberg.me
Cc: sreeraj.kurup@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-nvme@lists.infradead.org
Subject: [PATCH] nvmet: pci-epf: Check I/O SQE and CQE sizes
Date: Fri,  1 Jan 2027 18:40:04 +0000
Message-ID: <20270101184004.2177-1-sreeraj.kurup@linux.dev>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_104058_647451_AFEAC870 
X-CRM114-Status: GOOD (  10.28  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver uses fixed-size buffers to store NVMe commands and
completions.

Currently, it only checks whether the I/O SQE and CQE sizes are
smaller than the expected structure sizes. This allows larger
sizes, which can cause memory access outside the allocated
structures during queue entry transfers.

Check that the I/O SQE and CQE sizes exactly match the sizes of
struct nvme_command and struct nvme_completion.

This prevents out-of-bounds writes when transferring SQEs and
out-of-bounds reads when copying CQEs to the host.

Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
Signed-off-by: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
---
 drivers/nvme/target/pci-epf.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 1b763effc133..a111ac63ce8a 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -1864,14 +1864,14 @@ static int nvmet_pci_epf_enable_ctrl(struct nvmet_pci_epf_ctrl *ctrl)
 	ctrl->mps_mask = ctrl->mps - 1;
 
 	ctrl->io_sqes = 1UL << nvmet_cc_iosqes(ctrl->cc);
-	if (ctrl->io_sqes < sizeof(struct nvme_command)) {
+	if (ctrl->io_sqes != sizeof(struct nvme_command)) {
 		dev_err(ctrl->dev, "Unsupported I/O SQES %zu (need %zu)\n",
 			ctrl->io_sqes, sizeof(struct nvme_command));
 		goto err;
 	}
 
 	ctrl->io_cqes = 1UL << nvmet_cc_iocqes(ctrl->cc);
-	if (ctrl->io_cqes < sizeof(struct nvme_completion)) {
+	if (ctrl->io_cqes != sizeof(struct nvme_completion)) {
 		dev_err(ctrl->dev, "Unsupported I/O CQES %zu (need %zu)\n",
 			ctrl->io_cqes, sizeof(struct nvme_completion));
 		goto err;
-- 
2.55.0


