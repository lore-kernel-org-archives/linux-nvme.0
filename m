Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD8F606A31F
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 20:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uGlyIFc/;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=lRQVBEVr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sRmQ3bZ/g4EBJFqmGzPJ8PEOPZ8QyCPeMl6dUkSkpDs=; b=uGlyIFc/cZ0DkOAihnL2QXhga6
	3ZnqWqJfxG3mxzZiR1e0xEpE129vtVV2jPMA89ZHpDSSmq9qFoznEZqgrN9IYxT/C7RpY9UvIkDWK
	pqtcan9ZgVEFKsABoUFZKhA36MYfGRzp4wCKBWFf2vFQ0ETxG0u1pqjFM8g+cCZuqha0Hb7bcQ++F
	RUwooJJ7eWPeIMvUdw0itAuXvjJhV73ZstlNERBa2N9sGqc8MSDQcB3RxU0Xug9Mp36zUJY/PNptl
	0aRR6Rhz7gCOb+foQaf9XY9lf1ubL/bKHTUSbAG63vGr2nUC5vLKM9DukovPBTUVyPru4CnEx8CAE
	8N76DStQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xie79-00000004avw-49or;
	Tue, 29 Dec 2026 20:48:11 +0000
Received: from mail-43170.protonmail.ch ([185.70.43.170])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xie77-00000004avY-3z0G
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 20:48:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798577284; x=1798836484;
	bh=sRmQ3bZ/g4EBJFqmGzPJ8PEOPZ8QyCPeMl6dUkSkpDs=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=lRQVBEVrmuQUIqkmn63s5IFbEEl563t8bUOkDIC9lUSHnUXI+GxNYrWLWOgBv2Zep
	 B4tgOrRQYIOKZP+rXK02FRtDjlCO8ST8nLY1ds1pWKsoXsIh69fjzaSi4HpQTVzuIo
	 y3AXREI2cbHYUjgObUywq76niA85kdFXqiEwhAHdotp/GrE0kg4okIs8T0JWOXa1qq
	 M/YQ9q3I3RUHiVkqSyxYMSaH8r/suiVPiR06yNwX/M6dehZZVDedc2jzZPgKt+v0dt
	 8vgyUZ4q0AM1mWYML6li4fP2OSxPmr2egeFleW7pDH/hSWO//SPWEdTlUZxHW+dAL1
	 +Gcf+1cy0dUcQ==
X-Pm-Submission-Id: 4jzQJg0gwpz1DDrb
From: Miroslav Cimerman <mc@raidlab.org>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org
Subject: [PATCH] nvmet: retry a buffered request that was only partly completed
Date: Tue, 29 Dec 2026 20:47:53 +0000
Message-ID: <20261229204753.4136459-1-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_124810_642936_9186ACFC 
X-CRM114-Status: GOOD (  12.61  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With buffered_io, nvmet first tries a request with IOCB_NOWAIT. If only
the first part of a request is completed without waiting,
nvmet_file_submit_bvec() returns only the length of that part and it is
treated as an I/O error, even though the data and the storage are fine.

Retry the whole request without IOCB_NOWAIT in such a case, as with
-EAGAIN returned from nvmet_file_submit_bvec().

Found with FuzzyRAID, a fault injection tester for RAID.

Fixes: 50a909db36f2 ("nvmet: use IOCB_NOWAIT for file-ns buffered I/O")
Cc: stable@vger.kernel.org
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
To keep the patch simple, I handle writes here the same way as reads,
even though some redundant copying (or I/O in case of FUA) of the first
part can be done because of the retry.

Reproducer with nvme-loop. The disk is only read. Without the patch the
last read gets an I/O error, with the patch it works.

  disk=/dev/vda
  modprobe -a nvmet nvme-loop
  cd /sys/kernel/config/nvmet
  mkdir subsystems/t subsystems/t/namespaces/1 ports/1
  echo 1 > subsystems/t/attr_allow_any_host
  echo $disk > subsystems/t/namespaces/1/device_path
  echo 1 > subsystems/t/namespaces/1/buffered_io
  echo 1 > subsystems/t/namespaces/1/enable
  echo loop > ports/1/addr_trtype
  ln -s /sys/kernel/config/nvmet/subsystems/t ports/1/subsystems
  echo transport=loop,nqn=t > /dev/nvme-fabrics
  sleep 1
  echo 3 > /proc/sys/vm/drop_caches
  dd if=/dev/nvme0n1 of=/dev/null bs=4k skip=8 count=1 iflag=direct
  dd if=/dev/nvme0n1 of=/dev/null bs=32k skip=1 count=1 iflag=direct

I used an LLM for help with the root cause analysis, the patch and for
writing the non-FuzzyRAID reproducer.

 drivers/nvme/target/io-cmd-file.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/nvme/target/io-cmd-file.c b/drivers/nvme/target/io-cmd-file.c
index a2f89ff46229..2c8510aa66ae 100644
--- a/drivers/nvme/target/io-cmd-file.c
+++ b/drivers/nvme/target/io-cmd-file.c
@@ -193,6 +193,10 @@ static bool nvmet_file_execute_io(struct nvmet_req *req, int ki_flags)
 
 	ret = nvmet_file_submit_bvec(req, pos, bv_cnt, total_len, ki_flags);
 
+	/* Only a part was done without waiting. Retry the whole request. */
+	if ((ki_flags & IOCB_NOWAIT) && ret >= 0 && ret != total_len)
+		return false;
+
 	switch (ret) {
 	case -EIOCBQUEUED:
 		return true;

base-commit: 64e4446f19f661322bbf332b8f656e564fda1b18
-- 
2.53.0


