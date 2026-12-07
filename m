Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0075606A689
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 14:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qMX7jLcw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jPysXwsz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EO5kGpdl89P5pA+B0W+ab4ob5qcTZS+fblX2DcLfojI=; b=qMX7jLcw+W04TV
	un/e+tv+fn0OlqRCrSDii9UBdVo2YpeA6rKHvdmuznJusuRlaHoGY1e/NBdLOqJbLAKJobRPmtUhf
	/ulSybx704ugTp//m4J75zLn2K+AEgNS0LVsD619QB49CL6chSbjPdHt7S46dEJBF/wNJtr7/zkaG
	dthjGL3dEHUMIkY5PMJzdShh+TsaFGwTH1kc6EzVnAq8ThPjZRvuX83D4Mj0jFAuICfw/cWe++RX6
	h1vxwxnFEaPiGvs25F5zixcswf48wDWsjyEw/cVj/29IvqstQJv9ZLV+oWXY3I8E93Gd9yukima20
	4L3m2gB3yLmk2ArwNs2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa7X-000000064n5-2gcs;
	Mon, 07 Dec 2026 14:55:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa7X-000000064mm-0HCm
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 14:55:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BDB12434E4;
	Mon,  7 Dec 2026 14:55:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3555F1F00A15;
	Mon,  7 Dec 2026 14:55:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655314;
	bh=EO5kGpdl89P5pA+B0W+ab4ob5qcTZS+fblX2DcLfojI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jPysXwszyr54vjB4X4sYgyBUFC+mx1h/SLEvLq7Q8M3tYre/jocKOQHfPpeZ0rutR
	 1aOckm7G2YU3mLqY5OZv7GKiRcEIFpfOSGvkOgIMk/tlDGk338JIzNgcVqv5IPMGC9
	 jhfIGRxX6fKdUDc25DCeHdRTzhgBWJkcZWOuxygmXaNKabRIHtflxlZvPQ/Jgq4HgI
	 B+HSx5P4rvHlDRCqYi+40o3mzI4fHpc4u3wFgKx+B/h9IdsjvFkRqaVHFphDzQzaGz
	 gbFyMeZAUY9xscGZiW2fkEjmjQDJLBPl0ITHspr4OywssvuRDpKi38iMFa7qh6SBwD
	 JS97lPwEamMmA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 08/10] nvmet-zns: Release bio before completing zone append request
Date: Mon,  7 Dec 2026 14:53:28 +0000
Message-ID: <20261207145416.3697979-9-lee@kernel.org>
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

nvmet_bdev_zone_append_bio_done() calls nvmet_req_complete() before
nvmet_req_bio_put().  The transport can free or reuse req and its
embedded inline_bio as soon as nvmet_req_complete() runs, causing a
use-after-free in nvmet_req_bio_put().

Save bio->bi_status and call nvmet_req_bio_put() before
nvmet_req_complete(), matching nvmet_bio_done().

Fixes: aaf2e048af27 ("nvmet: add ZBD over ZNS backend support")
Closes: https://sashiko.dev/#/bug/linux-26aa255a-7ec1-4018-9aa1-cc5794fc39c0
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvme/target/zns.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/zns.c b/drivers/nvme/target/zns.c
index 92f5c1435582..8a06113dc289 100644
--- a/drivers/nvme/target/zns.c
+++ b/drivers/nvme/target/zns.c
@@ -541,14 +541,15 @@ void nvmet_bdev_execute_zone_mgmt_send(struct nvmet_req *req)
 static void nvmet_bdev_zone_append_bio_done(struct bio *bio)
 {
 	struct nvmet_req *req = bio->bi_private;
+	blk_status_t blk_status = bio->bi_status;
 
-	if (bio->bi_status == BLK_STS_OK) {
+	if (blk_status == BLK_STS_OK) {
 		req->cqe->result.u64 =
 			nvmet_sect_to_lba(req->ns, bio->bi_iter.bi_sector);
 	}
 
-	nvmet_req_complete(req, blk_to_nvme_status(req, bio->bi_status));
 	nvmet_req_bio_put(req, bio);
+	nvmet_req_complete(req, blk_to_nvme_status(req, blk_status));
 }
 
 void nvmet_bdev_execute_zone_append(struct nvmet_req *req)
-- 
2.56.1.915.g69d5ec7298-goog


