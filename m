Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8AB606A68D
	for <linux-nvme@archiver.kernel.org>; Wed, 23 Dec 2026 07:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DTdMeIgH;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HEoXeLcQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BVsiwO1iqX37CZhKyeVPTO9n+igz1q6WuzVjWbDli2o=; b=DTdMeIgHra9xVbaot3S643y7gn
	c/jWf2PG1vER0SnNTcugqmm2ZGz9tKJPXKR26+DCdAtVq+7pEKAxDUdR4TvL4cWmLtauzJ8chsvV0
	LJs+rZCsIKp5G9HM+Agd/Z6Z/7YwrQ2RST5afSDJSMFfQgQgPPXlWpTSMUOx1Ul7flse5GJq9D8FO
	hlcX1ReXI7q/UsyxHO5moPoMZn9ROqwrF+SdfjrtUXWI+2BAE8tbYOGgYFqZcjiSPaJO3QT3jyHLE
	XxNZO8pHorx2Sv3stJFLjgwILCgJR5B3I8GoJsNUKOMwSQhGGRcI3LHmfsFJZG+OQfFrkKvsmSICU
	JsuDy9pA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGMu-0000000Cewo-1651;
	Wed, 23 Dec 2026 07:02:36 +0000
Received: from m16.mail.163.com ([220.197.31.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGMr-0000000CewB-2jdS
	for linux-nvme@lists.infradead.org;
	Wed, 23 Dec 2026 07:02:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=BV
	siwO1iqX37CZhKyeVPTO9n+igz1q6WuzVjWbDli2o=; b=HEoXeLcQa2B8tw24wx
	TvZzbslQ7O/VMcMrX1C8dtRTUWpZcOIpQvBLlSqC2rOfme+YsVtACHcETU2yuMR0
	4ijU7Fu7NhB4pNGZKbfEP6r1CpRa1A10LRjAARUoAlm3kNZpWBYHpHMY+9a5XAfb
	V5uE+Yth2c3DWAeR1Oa4+1jLc=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3n_rzcStr5SNIRw--.55314S2;
	Wed, 23 Dec 2026 15:02:12 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linux-nvme@lists.infradead.org
Cc: hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com
Subject: [PATCH v2] nvmet: validate DSM ranges in backend handlers
Date: Wed, 23 Dec 2026 07:02:11 +0000
Message-Id: <20261223070211.727825-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3n_rzcStr5SNIRw--.55314S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFyDAr4kJF1xtw48WrWrGrg_yoW5Jr1xpF
	n8uaykZrZ7GFWktw43AayUAFyrJw4v9Fyqv34Sqwn3XF4YqrWkJFn8ta4a9F9xKF1UWFyY
	vF4jvrW2vr4rKFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jY_M3UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RQ-TWsrcfTYUwAA3Z
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_230234_444298_35AFA8A9 
X-CRM114-Status: UNSURE (   9.96  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Dataset Management command's nr field is zero-based, and the target
supports at most 256 ranges. The file and block-device backends currently
pass larger counts to their DSM handlers, allowing one command to make the
backend process far more descriptors than the protocol limit.

Validate nr in each DSM backend handler before checking the payload length or
walking the range list. Keep nr=255, which represents 256 ranges, valid; reject
nr=256 and larger with INVALID_FIELD and DNR.

Fixes: a07b4970f464 ("nvmet: add a generic NVMe target")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Changes in v2:
- Move the range-count check out of nvmet_parse_io_cmd() and into both DSM backend handlers.

Tested: Full x86_64 bzImage build. QEMU NVMe/TCP accepted 256 ranges (nr=255) and rejected 257 (nr=256) and 262,144 ranges with INVALID_FIELD|DNR.

 drivers/nvme/target/io-cmd-bdev.c | 5 +++++
 drivers/nvme/target/io-cmd-file.c | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/drivers/nvme/target/io-cmd-bdev.c b/drivers/nvme/target/io-cmd-bdev.c
index 72618dced1914..6874535f6c5ff 100644
--- a/drivers/nvme/target/io-cmd-bdev.c
+++ b/drivers/nvme/target/io-cmd-bdev.c
@@ -411,6 +411,11 @@ static void nvmet_bdev_execute_discard(struct nvmet_req *req)
 
 static void nvmet_bdev_execute_dsm(struct nvmet_req *req)
 {
+	if (unlikely(le32_to_cpu(req->cmd->dsm.nr) >= NVME_DSM_MAX_RANGES)) {
+		req->error_loc = offsetof(struct nvme_dsm_cmd, nr);
+		nvmet_req_complete(req, NVME_SC_INVALID_FIELD | NVME_STATUS_DNR);
+		return;
+	}
 	if (!nvmet_check_data_len_lte(req, nvmet_dsm_len(req)))
 		return;
 
diff --git a/drivers/nvme/target/io-cmd-file.c b/drivers/nvme/target/io-cmd-file.c
index f3bec4073e136..b31b08aaba204 100644
--- a/drivers/nvme/target/io-cmd-file.c
+++ b/drivers/nvme/target/io-cmd-file.c
@@ -353,6 +353,11 @@ static void nvmet_file_dsm_work(struct work_struct *w)
 
 static void nvmet_file_execute_dsm(struct nvmet_req *req)
 {
+	if (unlikely(le32_to_cpu(req->cmd->dsm.nr) >= NVME_DSM_MAX_RANGES)) {
+		req->error_loc = offsetof(struct nvme_dsm_cmd, nr);
+		nvmet_req_complete(req, NVME_SC_INVALID_FIELD | NVME_STATUS_DNR);
+		return;
+	}
 	if (!nvmet_check_data_len_lte(req, nvmet_dsm_len(req)))
 		return;
 	INIT_WORK(&req->f.work, nvmet_file_dsm_work);


