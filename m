Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1E8606A31F
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kKM8xa51;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=KP7N78Jb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vyHRDyr58YDi67gWXaHRDUcVcP8L7a8c+u5rKBfavhA=; b=kKM8xa51OaJv1D
	k0p2KA9Dg3ocS/W1Ayhxzqjp+qJhxs4YiKMAjWZPHY6Gr6ed+R5yySw+oGS3d25gGCvTy6E0HMTaE
	iB3zQ6fTuxn0cfOJ0h/QowKOQFxC8qfyH5vjwyXuZb8cE1GsOiEzo0X+YZaN60u1df/4gtIkNZZkS
	BFzkkkEpcK3FsUFWN4CpI86Pio5wYujaQPysfUHpC+l5p3o6YCI4xjsqgiekZ6wajuBlfQBdbyCXc
	ibHUHggJOlMzZIah9x9blD559BxJ+bonnYp3Fmt9CvYStmHHTFKAmPHWnGrs52pmyUqLhYs5NxtLi
	M++p5I18F6ffY8BpmXlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDv-0000000EPuT-36UQ;
	Thu, 24 Dec 2026 04:14:39 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDk-0000000EPdd-0YFO
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:14:32 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38abd922fc3so3910651eec.0
        for <linux-nvme@lists.infradead.org>; Wed, 23 Dec 2026 20:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085667; x=1798690467; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vyHRDyr58YDi67gWXaHRDUcVcP8L7a8c+u5rKBfavhA=;
        b=KP7N78Jb38PHfYNWFee345AD32t16NU9KFrJIGqMtAbzvuHZKRNNAQ57BkpPjQohbY
         6ZmAFsTznkb32NX2D2J1/IVasw/EBsVEqbVAm+XyDwQUwZad+wzPQpHO+9cQu5b7Himu
         t23TIx5281MuNtx/q8n7LvyiyJwN1rEO6JXELuUntt+7zHgsNwUolZc9tMpiIO7/HZIz
         teprvYhkv6Ja8J4yhrinPgxPAyBtQDbTfavRDYmJdnJ0nGizJrMnAXFsSy/GghXyBnWP
         ZG+RJOypRs6Dom6ojEV9utXxNJxdCUppwOm3mLGcKNnaskdDjOGzfNOzt+D/j7uy1KZt
         43dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085667; x=1798690467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vyHRDyr58YDi67gWXaHRDUcVcP8L7a8c+u5rKBfavhA=;
        b=OZJ33n4dONzFUwJqs4ejW4qEAVQ8KY6DEzhCZcuff1ktcA5NrNntZ2r4/Btdc7UPS7
         6v53h6R0S8YhU2ahN8vShLmWzXSASvjOQTrCSRL1H7QvRoIWGyozH9GPsxAHvCrO5Mlm
         i27HvuF+XKR4RkfKmJeAEWJboDrg6C+CH2zc/BI93WvWcfbd32/2WXhAXmHUFuuqRRN2
         giXF7H3nkhRElahJNLwx/Cjj5uq2ZuFhMsDBL9cD7G5CDxSlGhh9PGxXsPIfjG5fXNE+
         jBeJJGW4vpWbnF3pQwsUrWeMezlUWOTvYE33pbKqw4KqRIsCtCybR3WwHj4qXOUcbuvT
         eDog==
X-Forwarded-Encrypted: i=1; AL+hErFvBYk26mvyaCsPA6hi+4J1X9Bprdz5bMEVt+C1RnVRj/EDlq3pYJboc5qZyHamIBYY/WwiamjIFc8q@lists.infradead.org
X-Gm-Message-State: AB4q+uFP1Cc0wYV+WfynRi6dqy+/WMCNLgY2Qoozrw3SMWO/xJX5pQiq
	XS4ovpYDc97ojj468KF4h/nxhlP3vjBgOYjIV3iDJKfdoNQdn7IxOTECpYEm8NI/xk4=
X-Gm-Gg: AZFdTZducUTenTyPSeAjnitw8Zpex9rSObXACSJXhESuixeiRePyJUBY6/lRhPkwCaT
	Kcef7e+sloA8oygNNiyUws/3HdTJajmkIHD9XTvLJW4EtEm3FQssl0QFOIoK+A+vnMXbh5mHEHv
	kbhKXlqGeYrLNnUuRtGTsf3eZtSkWwbXopoKu7ZFlgUojyQuPXtbRyP5D1K2a1C3OOcTIpUH0WZ
	VsDTpn9TzEpMMyRTGMz7dDf4P5WHjk4b6B9IvUyNOMDUOlTV6I0CrOE9Zx1nD3MssQtlt/WFtW4
	72Z/rlPj5jc4qGjYdSLFtorHa+ZgHoY0KQO/GdVChSivcyTYIXFP03Cpih908448WyDwYvmRcR7
	56fQsekcEgl3u4XYm6arZa1sbmkKJ6NWdjj7MepvmbrSgqtvum/Db/1n5ClTD33n5sYqWHqh5NI
	KvR1GqPgGDlYPVwNFMZPjVckZbS4euKpfirh/vsDiUM7cIV0gx6eh3tQKbtHBrGCTQYmuV3J9py
	r+CKPEokL8mjdsNaiuy5ST+isETgLpLYtPRUf389zyGcBEjGcCK6cZ6ddtx/1RSJbr8nfMqboOD
	MVzZOI96SSiYU1ZvLCaiHVp1XEJrGPGa1kp92cldxC47qU21JUIdhlSCD3D7Yn6LumYfcBzDH9X
	otIw=
X-Received: by 2002:a05:7300:dc11:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-38b181e7552mr10789548eec.3.1798085667146;
        Wed, 23 Dec 2026 20:14:27 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:26 -0800 (PST)
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Dhaval Giani <dgiani@purestorage.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Mohamed Khalfella <mkhalfella@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 13/17] nvme-fc: perform error recovery directly from ioerr_work
Date: Wed, 23 Dec 2026 21:13:00 -0700
Message-ID: <20261224041350.4091690-14-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224041350.4091690-1-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_201428_370292_DB41426B 
X-CRM114-Status: GOOD (  25.29  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that nvme_fc_start_ioerr_recovery() moves the controller to
RESETTING before queueing ioerr_work, the nvme_reset_ctrl() call in
nvme_fc_error_recovery() fails with -EBUSY and no recovery runs.

Do the recovery in the work itself instead: stop the keep-alive and
the AEN submission, tear down the association so that any command a
core work item is waiting on is aborted at once, move to CONNECTING
and schedule a reconnect. If the CONNECTING transition fails the
controller is being deleted; the failure is logged and the delete path
finishes the job. This is how rdma and tcp structure their error
recovery too.

The work is only ever queued right after a successful transition to
RESETTING, so when it runs it owns the controller: a reset or a
firmware activation holding RESETTING cannot be in progress at the
same time, and the work does not need to re-check the state.

The reset used to run in reset_work, which nvme_do_delete_ctrl()
flushes before it tears the controller down. ioerr_work is not covered
by that, so add a ->stop_ctrl that flushes ioerr_work and then cancels
connect_work, as rdma and tcp do. nvme_stop_ctrl() runs before the
namespaces are removed, so a delete waits for the recovery to finish,
and a reconnect queued by it cannot run on a controller that is being
torn down. ioerr_work does not call nvme_stop_ctrl() itself, as that
would now make it flush itself; like the rdma and tcp error recovery
work it only stops the keep-alive and the AEN work.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
---
 drivers/nvme/host/fc.c | 64 ++++++++++++++++++------------------------
 1 file changed, 28 insertions(+), 36 deletions(-)

diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
index 2f2bd6371b3c..002a0f8d46a6 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -987,7 +987,8 @@ fc_dma_unmap_sg(struct device *dev, struct scatterlist *sg, int nents,
 static void nvme_fc_ctrl_put(struct nvme_fc_ctrl *);
 static int nvme_fc_ctrl_get(struct nvme_fc_ctrl *);
 
-static void nvme_fc_error_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg);
+static void nvme_fc_delete_association(struct nvme_fc_ctrl *ctrl);
+static void nvme_fc_reconnect_or_delete(struct nvme_fc_ctrl *ctrl, int status);
 
 static void
 __nvme_fc_finish_ls_req(struct nvmefc_ls_req_op *lsop)
@@ -1878,7 +1879,24 @@ nvme_fc_ctrl_ioerr_work(struct work_struct *work)
 	struct nvme_fc_ctrl *ctrl =
 			container_of(work, struct nvme_fc_ctrl, ioerr_work);
 
-	nvme_fc_error_recovery(ctrl, "transport detected io error");
+	nvme_stop_keep_alive(&ctrl->ctrl);
+	flush_work(&ctrl->ctrl.async_event_work);
+
+	/* will block while waiting for io to terminate */
+	nvme_fc_delete_association(ctrl);
+
+	/* Do not reconnect if controller is being deleted */
+	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_CONNECTING)) {
+		dev_err(ctrl->ctrl.device,
+			"NVME-FC{%d}: error_recovery: Couldn't change state "
+			"to CONNECTING\n", ctrl->cnum);
+		return;
+	}
+
+	if (ctrl->rport->remoteport.port_state == FC_OBJSTATE_ONLINE)
+		queue_delayed_work(nvme_wq, &ctrl->connect_work, 0);
+	else
+		nvme_fc_reconnect_or_delete(ctrl, -ENOTCONN);
 }
 
 /*
@@ -2418,6 +2436,13 @@ nvme_fc_ctrl_get(struct nvme_fc_ctrl *ctrl)
 	return kref_get_unless_zero(&ctrl->ref);
 }
 
+static void
+nvme_fc_stop_ctrl(struct nvme_ctrl *nctrl)
+{
+	flush_work(&to_fc_ctrl(nctrl)->ioerr_work);
+	cancel_delayed_work_sync(&to_fc_ctrl(nctrl)->connect_work);
+}
+
 /*
  * All accesses from nvme core layer done - can now free the
  * controller. Called after last nvme_put_ctrl() call
@@ -2526,39 +2551,6 @@ __nvme_fc_abort_outstanding_ios(struct nvme_fc_ctrl *ctrl, bool start_queues)
 		nvme_unquiesce_admin_queue(&ctrl->ctrl);
 }
 
-static void
-nvme_fc_error_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg)
-{
-	enum nvme_ctrl_state state = nvme_ctrl_state(&ctrl->ctrl);
-
-	/*
-	 * if an error (io timeout, etc) while (re)connecting, the remote
-	 * port requested terminating of the association (disconnect_ls)
-	 * or an error (timeout or abort) occurred on an io while creating
-	 * the controller.  Abort any ios on the association and let the
-	 * create_association error path resolve things.
-	 */
-	if (state == NVME_CTRL_CONNECTING) {
-		__nvme_fc_abort_outstanding_ios(ctrl, true);
-		dev_warn(ctrl->ctrl.device,
-			"NVME-FC{%d}: transport error during (re)connect\n",
-			ctrl->cnum);
-		return;
-	}
-
-	/* Otherwise, only proceed if in LIVE state - e.g. on first error */
-	if (state != NVME_CTRL_LIVE)
-		return;
-
-	dev_warn(ctrl->ctrl.device,
-		"NVME-FC{%d}: transport association event: %s\n",
-		ctrl->cnum, errmsg);
-	dev_warn(ctrl->ctrl.device,
-		"NVME-FC{%d}: resetting controller\n", ctrl->cnum);
-
-	nvme_reset_ctrl(&ctrl->ctrl);
-}
-
 static enum blk_eh_timer_return nvme_fc_timeout(struct request *rq)
 {
 	struct nvme_fc_fcp_op *op = blk_mq_rq_to_pdu(rq);
@@ -3406,7 +3398,6 @@ nvme_fc_reset_ctrl_work(struct work_struct *work)
 	}
 }
 
-
 static const struct nvme_ctrl_ops nvme_fc_ctrl_ops = {
 	.name			= "fc",
 	.module			= THIS_MODULE,
@@ -3419,6 +3410,7 @@ static const struct nvme_ctrl_ops nvme_fc_ctrl_ops = {
 	.submit_async_event	= nvme_fc_submit_async_event,
 	.delete_ctrl		= nvme_fc_delete_ctrl,
 	.get_address		= nvmf_get_address,
+	.stop_ctrl		= nvme_fc_stop_ctrl,
 	.get_virt_boundary	= nvmf_get_virt_boundary,
 };
 
-- 
2.56.1


