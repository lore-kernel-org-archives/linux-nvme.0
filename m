Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841F3606A325
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 11:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RaTUD0nW;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=c8r/B0yM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nJvoLjFd9Y6OcqpK7VpH+GoIsupCSi0CbG4Zy+6Dpq0=; b=RaTUD0nWGmgw+B
	aKwdgIaYPALz5JE0GCrrvOR3ic9I1sxtlOrlLtUyx/4lYKxLmSL3+TNan/IzSlKaHvFbAnMeXcsHq
	92ZgOnL9k4LnzdJ3BfCodWvca96GTTOXwdFK+W7Z3kFfI4akb8RGZxvCoFfo2oPhtLW4Z8dPHDh9a
	lCdCxMSK3pgQ8qalqCPlfHAcuFT4XEDZtTLJBT2T+Oreltst/wB/zulHNGeBVjveqySKuBG9FSBWV
	TRH5HrcELl0GBoYSU2P6J+zKanXr039dSNL/JqTKz47NMoACh7wrWSxTm7JdmHWw1c8yxoX/BceAU
	qqSGdA7uYQFffgcoo4mA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYizP-0000000BOWY-0OrW;
	Wed, 02 Dec 2026 11:59:11 +0000
Received: from out30-101.freemail.mail.aliyun.com ([115.124.30.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYizL-0000000BOTZ-3phE
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 11:59:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796212745; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=nJvoLjFd9Y6OcqpK7VpH+GoIsupCSi0CbG4Zy+6Dpq0=;
	b=c8r/B0yM2Uc7uPegKK7NXDtEuNiXAH8QFzwYeoJLYGYkCg8PlBRmQx1TsH8h9id42lOLoWGfSncp1ZKZRBd7xI1JMZ076XzhycmfA0H/5HDCfL+4g8jDnJ0qxDCuVpLTfHGxB3Xy2t0Do3zYO2aIONocc7Br10c8e6OFy1WPbQU=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGAcYwo_1796212744;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XGAcYwo_1796212744 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 19:59:04 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v2 3/5] nvmet: complete the passthru request after applying command effects
Date: Wed,  2 Dec 2026 19:58:54 +0800
Message-ID: <20261202115856.2235187-4-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261202115856.2235187-1-kanie@linux.alibaba.com>
References: <20261202115856.2235187-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_035908_108904_70570523 
X-CRM114-Status: GOOD (  15.07  )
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

nvmet_passthru_execute_cmd_work() completes the target request before
applying the command effects. With the loop transport the nvmet_req is
embedded in the host request's pdu, and completing it lets the submitter
free that request, so the subsequent nvme_passthru_end() read of
req->cmd is a use-after-free. Completing early also drops the passthru
reference that keeps the backend controller alive across
nvme_passthru_end().

Apply the effects before completing the target request. The backend
request is still freed first, so it is idle before nvme_passthru_end()
flushes scan_work and the reset deadlock does not return.

Fixes: bc8fb906b0ff9 ("nvme: handle effects after freeing the request")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---

Reproduced in a QEMU/KVM guest with nvme-loop and nvmet passthru to a
QEMU nvme backend. Identify Controller takes the passthru work path
(use_workqueue) with non-zero command effects, so nvme_passthru_end()
runs after nvmet_req_complete(). A TEST-ONLY msleep after completion
(not part of this patch) widens the window.

Address tracking shows the host loop request, whose pdu embeds the
nvmet_req, is freed by the submitter ~0.6ms after the completion wakes
it, while the work reads req->cmd ~100ms later (stale opcode returned).
This is a use-after-free. KASAN does not print a splat for this access
in the test kernel (a known module-side detection gap, also seen
elsewhere); the free/read ordering of the same object is the evidence.

Patched: the effects are applied and req->cmd is read before
nvmet_req_complete(), so the request is still alive; the backend
request is freed first to keep the reset deadlock fix intact.

Regression: identify and I/O over loop passthru work, and eight rounds
of backend controller reset concurrent with passthru identify complete
without deadlock or use-after-free.

Changes since v1:
- Apply the effects before completing the target request instead of
  snapshotting req->cmd onto the stack. This also keeps the passthru
  reference alive across nvme_passthru_end(), avoiding a use-after-free
  on the backend controller (Sashiko).
 drivers/nvme/target/passthru.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
index 2d1aeb84637c..26d16f4e0df2 100644
--- a/drivers/nvme/target/passthru.c
+++ b/drivers/nvme/target/passthru.c
@@ -253,11 +253,19 @@ static void nvmet_passthru_execute_cmd_work(struct work_struct *w)
 		status = NVME_SC_INTERNAL;
 
 	req->cqe->result = nvme_req(rq)->result;
-	nvmet_req_complete(req, status);
 	blk_mq_free_request(rq);
 
+	/*
+	 * Apply the command effects before completing the target request:
+	 * nvmet_req_complete() may free req (the loop transport embeds it in
+	 * the host request pdu) and drops the passthru reference keeping ctrl
+	 * alive. Free the backend request first so it is idle before
+	 * nvme_passthru_end() flushes scan_work, or a concurrent reset of ctrl
+	 * deadlocks.
+	 */
 	if (effects)
 		nvme_passthru_end(ctrl, ns, effects, req->cmd, status);
+	nvmet_req_complete(req, status);
 }
 
 static enum rq_end_io_ret nvmet_passthru_req_done(struct request *rq,
-- 
2.43.7


