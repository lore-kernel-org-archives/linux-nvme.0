Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F88606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 05:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=My+WW0+E;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RRk4Cnj6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tPlHpfDPOPLZXKehX4M77qaPiw1dAyJjNuXJwyGtIio=; b=My+WW0+ELvrIFik2K6tdjem4Ae
	l3am3LxVAYoppLExJiQYPk/BiqWblRU/OYyy4i50sXqZ+aWaXViD1IFL5bOD0QqUV7GFYSTQdG+DA
	CYMHrP27Uz1wp/asjsfVD6V3a4fW0E0jAdrA9Xten6XraBoK76hj7J84A7Aw5S++irX1wbJ942I8c
	4UsR8TtlzqLFYyWpqmJt0UQA6AlM5IZJiygJ2BFIwBIp0Z6/gkrBiz5VlgjZMfsV+A1SpyQ2t81NF
	Hyu+4EJnQxohGn0Tj8mPc+/WM2AoOfUecAf8aU/LmUcXoBi7sINnUEjmNSFWG/TjtP3IA4H+gzAh9
	vXCNVrSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhKgv-0000000H3fH-3YDd;
	Sat, 26 Dec 2026 05:51:41 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhKgs-0000000H3es-1u8t
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 05:51:39 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-38a2a394335so5177477eec.1
        for <linux-nvme@lists.infradead.org>; Fri, 25 Dec 2026 21:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798264297; x=1798869097; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tPlHpfDPOPLZXKehX4M77qaPiw1dAyJjNuXJwyGtIio=;
        b=RRk4Cnj6ItI8At9vHT/OypBnxSJU4HVTeHpJk/pcW++pfedMvcWW91pmAcMS6MJ+zs
         KgxRNqIh95F1pNsVOEPFhW+eYDx7YYJduLhIT8hFj1GwdLdvllwzNjcjeseQFeu8Osw8
         1kyVnK4BleJjit8RMGBekZgtudRvaJYxqohKNK1dng/PaudJWHhauk50IJzdUN1c9J6u
         EO6A/FEgFY3FS3eTGWc9dD2SO2skuolumj0HCbewyV0plhKi4MdsfhffQHrvxv9QtlrZ
         LYu/Lvg2aT6XGakdhiSXC4WrH81Cys3gb0FhVWoqUInrz8xM2sl6t/ai6PrgbepNqVq8
         3xcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798264297; x=1798869097;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tPlHpfDPOPLZXKehX4M77qaPiw1dAyJjNuXJwyGtIio=;
        b=WygfN26IhmY1tLQ7V4fGJ2Ka237RrmaT5TaCBmr8poACW+fqgrg8biQ+hLPy0iEb5k
         +Jp4r+4h9U6lp9Fdts4P8WjJdxFWAKUaC/wpmOwKJH1ykyqCbvKh7xw37AJpZ1EuDzaz
         Bgl03B8u/CYlCU1WDHOxrbR52oIxN3yWZ9Q9TTnM64E5teMBSErVoxCY5hbKWldElz2p
         eMz0zhq4vj51C2L2k26wA6zv2ZgG6lu0mnkxvR4AAV/b8zWhqfDxmUPHzPwKsKymdB6s
         ZlA7j+yFBw8seQGhoVJpwHu0hOtVHIQnNd67ZKOyEUnFTFnCu7VlVrG8hgH44rtxy5aW
         KWFg==
X-Forwarded-Encrypted: i=1; AL+hErHhTajGLYnf9mFJTZTrBtLvrNMnfamt20MgGsGO7pMMlLJzVgKwPfqmaEFTyag0J55DLD8Rfs9/0w0g@lists.infradead.org
X-Gm-Message-State: AB4q+uGfEzXv4/4mv3zfJE7REDBes8F1WivRWIH/8hPtWNcR91XO9ymV
	VkYRGj0nyq7tJvzZOMTKVILw44O5Epim/PuR3VVWFzljXtwcchHC0KWv
X-Gm-Gg: AZFdTZcRJnsNl+B5NbjJWyZ2LJsIS6TXpr60fRkYWLwmxRb50nDzfkZJ7JQykuzxmgL
	ziwJVOlBuZsK4QkjY6N/NGeNQsgEcbH7hKyY202lKQ+pVoHhiBAP6+Iz8AC7qJNPHWoir4+28Kr
	xbjR3pjD++9AKPctUvjC4oH8awZRvDECJ4qhcAPq5lsycvGFfaGZz55NZ+ajTaCR4CmAtrC4NNL
	b8sjRtTnWm1X95nrntAI2ui5haU12F+MKpGOnEgNOWobBuAgbTGCoB5GQKH3Qqc4/n4VzQj5z1m
	Z1o8O31cVA6Kwiu5mvTNOO609yQAiVXdBo5GB4alqYTmrROtyQrvFQqZwuOymiklQuAMY9RwlU5
	vq2Cz1fQHpWDiMiaUBWERnf73ABNKgynkVV5t3ulr0fml9/srSO4Dga8mksAqC3z/dCNNj2wSiZ
	FTEkRKA5i4+BObH58kTk4Fk2rJhjt5t25RavMubCRfXmarkefcNZ/B+nj0nFQsMPRRSfGCaxuaZ
	YYhfsnURN9dTib9c6wlHAfmdVDqvWUGXc936gRnhw1auyKOmqtovENTDLHohyK3we2EHRGuy6XY
	tkdGEVYJ8ueZNHCdK5UetTOQ9eDsfkLYRiLMQhsZUsH45rr7z8eqNjEbsdBRH+LrXMUyg+mf7A2
	qZMyOwG4AcrIjYWNOxvhZaI9W36cKFuk6bDHDf4N0vSBKcnlYC7nzbQ==
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-38b182a901cmr20327023eec.15.1798264297139;
        Fri, 25 Dec 2026 21:51:37 -0800 (PST)
Received: from greatness.localdomain ([117.196.249.78])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm26000035eec.12.2026.12.25.21.51.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:51:36 -0800 (PST)
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
To: hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com
Cc: kbusch@kernel.org,
	nilay@linux.ibm.com,
	zhangjiayi1014@gmail.com,
	linux-nvme@lists.infradead.org,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>
Subject: [PATCH] nvmet: fix hang when an AER runs during admin queue teardown
Date: Sat, 26 Dec 2026 05:51:19 +0000
Message-ID: <20261226055119.18189-1-soumyadipsaha1990@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_215138_604940_003BA9FC 
X-CRM114-Status: GOOD (  16.30  )
X-Spam-Score: -1.9 (-)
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvmet_sq_kill() completes the pending Async Event Requests of the
controller with nvmet_async_events_failall() and only then kills the
queue reference. An AER that already holds a queue reference, but is
executed after nvmet_async_events_failall(), is still added to
ctrl->async_event_cmds. Nothing completes it anymore, so its queue
reference is never dropped and nvmet_sq_destroy_killed() waits for
free_done forever:

  nvmet_sq_destroy_killed
  nvmet_sq_destroy
  nvme_loop_delete_ctrl_host

nvme-loop can hit this because nvme_loop_submit_async_event() takes the
queue reference and then leaves the execution to nvmet_wq.

Kill the queue reference first, and fail an AER in
nvmet_execute_async_event() if the reference is already dying. The check
is done under ctrl->lock, which nvmet_async_events_failall() takes as
well. An AER is therefore either added before the pending ones are
completed, or it sees the dying reference and is completed directly.

Fixes: a07b4970f464 ("nvmet: add a generic NVMe target")
Reported-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
Closes: https://lore.kernel.org/linux-nvme/20261222163222.277985-1-zhangjiayi1014@gmail.com/
Signed-off-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
---
Tested on nvme-7.5 (aa83af9da4f6) in an x86_64 virtme-ng guest with KASAN
and lockdep. Four threads connected to the discovery controller through
nvme-loop and deleted it again for 60 seconds. To make the race likely,
nvmet-wq was limited to one busy CPU at nice 19 through sysfs.

  without this patch: all 4 threads hung, after 185 connects in total
  with this patch:    no hang in 291 connects, no KASAN or lockdep report

Only nvme-loop was tested.

The state is not kept in the controller because the PCI endpoint driver
creates the admin queue again on the same controller when the host
re-enables it.

An AI assistant (Claude) helped with the analysis, the code, the test
script and the changelog.
---
 drivers/nvme/target/admin-cmd.c | 5 +++++
 drivers/nvme/target/core.c      | 3 ++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index f12d8309864..c8ea2af61bd 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -1593,6 +1593,11 @@ void nvmet_execute_async_event(struct nvmet_req *req)
 		return;
 
 	mutex_lock(&ctrl->lock);
+	if (percpu_ref_is_dying(&req->sq->ref)) {
+		mutex_unlock(&ctrl->lock);
+		nvmet_req_complete(req, NVME_SC_INTERNAL | NVME_STATUS_DNR);
+		return;
+	}
 	if (ctrl->nr_async_event_cmds >= NVMET_ASYNC_EVENTS) {
 		mutex_unlock(&ctrl->lock);
 		nvmet_req_complete(req, NVME_SC_ASYNC_LIMIT | NVME_STATUS_DNR);
diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index adbdc6f51a4..cceb448b608 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -1158,13 +1158,14 @@ void nvmet_sq_kill(struct nvmet_sq *sq)
 {
 	struct nvmet_ctrl *ctrl = sq->ctrl;
 
+	percpu_ref_kill_and_confirm(&sq->ref, nvmet_confirm_sq);
+
 	/*
 	 * If this is the admin queue, complete all AERs so that our
 	 * queue doesn't have outstanding requests on it.
 	 */
 	if (ctrl && ctrl->sqs && ctrl->sqs[0] == sq)
 		nvmet_async_events_failall(ctrl);
-	percpu_ref_kill_and_confirm(&sq->ref, nvmet_confirm_sq);
 }
 EXPORT_SYMBOL_GPL(nvmet_sq_kill);
 
-- 
2.53.0


