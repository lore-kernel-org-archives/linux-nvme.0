Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06F6606A325
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 03:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RI3fmymj;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=yrV9Cn8/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JfzzfYUsj9lQA9KxEoo6gLLTze3sodw854RAu5JuiSs=; b=RI3fmymjOvotnj
	A9877vAYSLdUp8ZcSUbvmdofPWD970R5f5EkaS8v13HmWEzdaduRYREju2vm9EAf/RixQEomXjp3h
	johriMUgHk6rLXsiL5SbwpWLwpIasZCiK/Svdqxsxx8hSt8Z+yu9P9gHcqcEk8W7gcunAdkQECWPu
	O0QQ1KY1LqIbfyv1fDyS/xUj4s3F71c14H5K22aTvBlmy0IS9uxYW4S7TELTjOQYzdYAIhGHOJAkU
	H2WS4Z/YIxb2P/4I0uhJkVZvLIfzTbBX9+44TuI4kCyg5JmeFLLeiMEg4D7du5EKT40MwNGGcaer/
	iel3u03xl2l8Pf//TqpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbJR-0000000A7lb-0hU4;
	Wed, 02 Dec 2026 03:47:21 +0000
Received: from out30-110.freemail.mail.aliyun.com ([115.124.30.110])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbJN-0000000A7jA-2gyg
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 03:47:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796183235; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=JfzzfYUsj9lQA9KxEoo6gLLTze3sodw854RAu5JuiSs=;
	b=yrV9Cn8/tDOfFU+zBmHORtQPyFZtRwobbS6KnmqgpWxTknOeaiQ6xb8U392eHSE9H+T1O8n3opbvojKdVaLY2fqAC5RSk4zwDYmRKd5f1PHVP9QTIV1PMyj5cqEXfiUCz7AGKgYkL7tiwEBnpGtvS3z8g7BqORfsyzKcdhdFmDU=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R901e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam011083073210;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XG6F2g9_1796183234;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XG6F2g9_1796183234 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 11:47:15 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH 3/4] nvmet: snapshot the passthru command before completing the request
Date: Wed,  2 Dec 2026 11:47:06 +0800
Message-ID: <20261202034707.3844378-4-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261202034707.3844378-1-kanie@linux.alibaba.com>
References: <20261202034707.3844378-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_194717_880869_A643115F 
X-CRM114-Status: GOOD (  15.65  )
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

nvmet_passthru_execute_cmd_work() reads req->cmd in nvme_passthru_end()
after nvmet_req_complete(). With the loop transport the nvmet_req is
embedded in the host request's pdu, and the submitter can free that
request as soon as the completion wakes it, racing the work's
post-completion read of req->cmd into a use-after-free.

The effects handling cannot simply move before completion: completing
first is what avoids deadlocking against a concurrent reset that
quiesces the admin queue while the scan work flush is pending. Copy
the command onto the stack before completion and pass the copy to
nvme_passthru_end() instead.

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

Patched: the command is snapshotted onto the stack before completion
and nvme_passthru_end() uses the copy; after completion only the stack
copy is read and the freed request is no longer dereferenced.

The effects handling stays after completion on purpose: moving it
before completion reintroduces the reset deadlock fixed by commit
bc8fb906b0ff9.

Regression without the injection: identify and I/O over loop passthru
work, no use-after-free.
 drivers/nvme/target/passthru.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
index 2d1aeb84637c..4ed3929011dd 100644
--- a/drivers/nvme/target/passthru.c
+++ b/drivers/nvme/target/passthru.c
@@ -231,6 +231,7 @@ static void nvmet_passthru_execute_cmd_work(struct work_struct *w)
 	struct request *rq = req->p.rq;
 	struct nvme_ctrl *ctrl = nvme_req(rq)->ctrl;
 	struct nvme_ns *ns = rq->q->queuedata;
+	struct nvme_command cmd;
 	u32 effects;
 	int status;
 
@@ -252,12 +253,19 @@ static void nvmet_passthru_execute_cmd_work(struct work_struct *w)
 	} else if (status < 0)
 		status = NVME_SC_INTERNAL;
 
+	/*
+	 * nvmet_req_complete() may free req synchronously (e.g. the loop
+	 * transport), so snapshot the command for nvme_passthru_end(),
+	 * which must run after completion to avoid deadlocking against a
+	 * concurrent reset.
+	 */
+	cmd = *req->cmd;
 	req->cqe->result = nvme_req(rq)->result;
 	nvmet_req_complete(req, status);
 	blk_mq_free_request(rq);
 
 	if (effects)
-		nvme_passthru_end(ctrl, ns, effects, req->cmd, status);
+		nvme_passthru_end(ctrl, ns, effects, &cmd, status);
 }
 
 static enum rq_end_io_ret nvmet_passthru_req_done(struct request *rq,
-- 
2.43.7


