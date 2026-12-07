Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7135606A686
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 14:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X0qIIBXe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmTC8YXY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Lhn0YLPdY/7gMrS4y8fF3wus+DIyPBXvUJOFHp7jqbM=; b=X0qIIBXepZtPdl
	94sxk+TYwnQyfGnEbjDfdBCWfpXZr+LU4K/pAG8VTfxWeuf/01xC4NElfZByEkYQqfcFVUz5PxjVm
	dVWaKt8/o+aS9Y36WgtoMvaQUa5a0uDYQvLdDQbKNdtSVnJqGHXULs4kGJDlEM78bHlfI9Z7+qiUr
	bir2Ycz1t8EfU4k7TuB4CHSemOI2k7BmIW0yNu/E56kEScoY1f+rScpF6EAs+Kr1GQ9bU56xt/oF7
	cMcVfM16ZbRwGw4Ot3YgMnGfYRZRYL5IXvr4q+LirDavVm8o57tW9f+/jPAWCNxngC2TwI4SGB/Hj
	ZrdsLj6y2SsJFBHwyQxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa6v-000000064PF-2OEc;
	Mon, 07 Dec 2026 14:54:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa6u-000000064Oo-1wR0
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 14:54:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E152F6219D;
	Mon,  7 Dec 2026 14:54:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B342F1F00936;
	Mon,  7 Dec 2026 14:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655275;
	bh=Lhn0YLPdY/7gMrS4y8fF3wus+DIyPBXvUJOFHp7jqbM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gmTC8YXY+8Ujdat7p1W6gs4pnnd7WCBe4isTY8MVRTIms4rx9tkvTrh/L9fuuPPZm
	 BYLU6GpR6Nrn/FA1h6Xj8RD0sqYidx/jamB9qhTIQaGLnZSnkeNBFp2yUK3dCZ44PC
	 HcDcqcZiiX05VCdtIzwYgkmxyyH3LbYkglb2aV8gJj9T+nSY7OeiYLDGe5uk7wlK0n
	 9SebxId6sDCxA5Zs3uWiXsV4w+KXajWF4MSB3v7rJW9ykV9tM00daUydg809hMKv+q
	 b1JCOWnQm0W4Zb5qGb84FAIQGkP0Mdqm/eu8hpqZQv0iWci769PEaR0VRFU8Ndh5uO
	 TUbwjPimKriHQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Rick Wertenbroek <rick.wertenbroek@gmail.com>,
	Le Moal <dlemoal@kernel.org>,
	Keith Busch <kbusch@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 02/10] nvmet-pci-epf: Handle ring wrap-around in CQ full check
Date: Mon,  7 Dec 2026 14:53:22 +0000
Message-ID: <20261207145416.3697979-3-lee@kernel.org>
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

nvmet_pci_epf_cq_work() tests cq->head == cq->tail + 1 to detect a full
completion queue.  When cq->tail is at cq->depth - 1 and cq->head is 0,
the check fails to detect wrap-around, allowing memcpy_toio() to
overwrite an unconsumed completion queue entry.

Use (cq->tail + 1) % cq->depth when checking whether the completion
queue is full.

Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
Closes: https://sashiko.dev/#/bug/linux-73e81766-2ff4-47c0-b6ab-aac7fdf1f66b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvme/target/pci-epf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index cd97f77d7d16..1732a3f8e516 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -1772,7 +1772,7 @@ static void nvmet_pci_epf_cq_work(struct work_struct *work)
 
 		/* Check that the CQ is not full. */
 		cq->head = nvmet_pci_epf_bar_read32(ctrl, cq->db);
-		if (cq->head == cq->tail + 1) {
+		if (cq->head == (cq->tail + 1) % cq->depth) {
 			ret = -EAGAIN;
 			break;
 		}
-- 
2.56.1.915.g69d5ec7298-goog


