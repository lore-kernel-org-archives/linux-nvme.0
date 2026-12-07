Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CCA606A33F
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 14:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yZlkoTbJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eXP8Co6z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8H1iJkZMCMSz9njT/Z/OwBLJg05rvvaaX6FH8HARD0s=; b=yZlkoTbJOtk8xc
	m1PfWTjLfh1bQYMreFamB0BT+MfJMe3Lofc4yiURsglNBxpGBkBunZlLjVp/yHB3lGGqSGBGDL+oq
	k16un4oORqNxY8RCyluQVQQ/F7CrpVVPQqNCkIpCGXnVLBUWbLpwvQhXD7B3nLjitzzjgNqXj0tDM
	RGkHsPDNbxocYH2anE/gwdPqhZUgQ64k0qtJPXK0KG7qNa6qB3Ynrfpme2GZcgKTpFi+7nsgCeJ13
	CmwKFwNM6WucMSbEfvekQxp/qIIzecBp8a1IY6edRXOVr34f1wfN/fvXV5mNMxjXVT3o/uddkOtZZ
	dy0aIG7bkA8kjL8y8dcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa7T-000000064kp-21I3;
	Mon, 07 Dec 2026 14:55:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa7R-000000064jQ-1Yi1
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 14:55:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CC713621F4;
	Mon,  7 Dec 2026 14:55:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB0281F00A13;
	Mon,  7 Dec 2026 14:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655308;
	bh=8H1iJkZMCMSz9njT/Z/OwBLJg05rvvaaX6FH8HARD0s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eXP8Co6z5rrbo3rp7ULsAwF4mr42h3Yk0/R3ue7kPKpH7ZjnfQX6tgBfWdADaYNsA
	 fyM8BOLzqdcRUXyR6a3Wxvb83pmF9RLKMjbIyclLQwE8rq9U2U2UkY4enYtHvpsVsP
	 +/tMFcUWW+D8yVmVMtAa2C2QgwiM0DXehHzb94rtK9TwVD2WDzEeglltU1PLvpb+bJ
	 ieBzkfBECpv+lrrGRMbF1QnpGAKZT4/xvtPLZ7MVlLrTzd9dXVdjeiX14c8rnzdJe0
	 O0m4/5+/f+6bRGuc1iFznK2OyevMqJk/vPEsxrL86KmFcy//CYkUdF1WmgG2E18Kl5
	 nEyHgf0i7+htA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Logan Gunthorpe <logang@deltatee.com>,
	Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 07/10] nvmet-passthru: Free request and run effects before completing
Date: Mon,  7 Dec 2026 14:53:27 +0000
Message-ID: <20261207145416.3697979-8-lee@kernel.org>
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

nvmet_passthru_execute_cmd_work() calls nvmet_req_complete() before
blk_mq_free_request() and nvme_passthru_end(), and
nvmet_passthru_req_done() calls nvmet_req_complete() before
blk_mq_free_request().  Once nvmet_req_complete() runs, the transport
can immediately free or reuse req (and req->cmd) and drop passthru->ref,
causing use-after-free in nvme_passthru_end() and blk_mq_free_request().

Free rq and run nvme_passthru_end() before calling nvmet_req_complete().

Fixes: c1fef73f793b ("nvmet: add passthru code to process commands")
Closes: https://sashiko.dev/#/bug/linux-edfb937b-2137-43a5-8064-6ec6c3085e5a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvme/target/passthru.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
index 6b67880c7bb2..438b536eef88 100644
--- a/drivers/nvme/target/passthru.c
+++ b/drivers/nvme/target/passthru.c
@@ -248,11 +248,12 @@ static void nvmet_passthru_execute_cmd_work(struct work_struct *w)
 		status = NVME_SC_INTERNAL;
 
 	req->cqe->result = nvme_req(rq)->result;
-	nvmet_req_complete(req, status);
 	blk_mq_free_request(rq);
 
 	if (effects)
 		nvme_passthru_end(ctrl, ns, effects, req->cmd, status);
+
+	nvmet_req_complete(req, status);
 }
 
 static enum rq_end_io_ret nvmet_passthru_req_done(struct request *rq,
@@ -260,10 +261,11 @@ static enum rq_end_io_ret nvmet_passthru_req_done(struct request *rq,
 						  const struct io_comp_batch *iob)
 {
 	struct nvmet_req *req = rq->end_io_data;
+	u16 status = nvme_req(rq)->status;
 
 	req->cqe->result = nvme_req(rq)->result;
-	nvmet_req_complete(req, nvme_req(rq)->status);
 	blk_mq_free_request(rq);
+	nvmet_req_complete(req, status);
 	return RQ_END_IO_NONE;
 }
 
-- 
2.56.1.915.g69d5ec7298-goog


