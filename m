Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360C0606A68F
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jLcBWDZs;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=PW6goMGh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XkMcIyrjIoHrcRVECcO1bcDir+70ye25aSdt30xEJ0o=; b=jLcBWDZsMt20Kb
	BB9iSPq74Xnv2pEv2N26kNwtsDc6OOP8qpCZhxvFH15bidabaoyPsVuY1kS14oNhhy6LiwS01uv6A
	Bk/eSFlE+HpoN9u09dR0PL2STVU6MSichbipbVlRRp4PXGk45HAzvBQJWS+aU2KjQ6Ci7BesF8Dhx
	ckpgXioAsEl2CG1/npurtz/Nc8ya+qGUJyVNkQ5rtk0PhXXCQyEUwKRglyvoup87UxDIz8vSy1ETq
	Np8qgdfhorUsI5F+eKnQ8NUQUt0knO+57JQm2gCx+IveYh9b0cPFte4rPCh+b6j1qyO1dIIZUEp6R
	P61jvYjvpiG7prfgGGTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDq-0000000EPlN-21Y3;
	Thu, 24 Dec 2026 04:14:34 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDh-0000000EPZm-1Pry
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:14:26 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-38a3a7cb097so4854271eec.0
        for <linux-nvme@lists.infradead.org>; Wed, 23 Dec 2026 20:14:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085665; x=1798690465; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XkMcIyrjIoHrcRVECcO1bcDir+70ye25aSdt30xEJ0o=;
        b=PW6goMGh+VDxPuLrOcMb6c/UbxS0NB00KSWnQ4c9VZieYvk5zrMcqBr63CAkxk6QkH
         WNqIjbbV8I9oFEjcTXNn5XtwAcrxdnfYKfGrps5uW+MQxMvUPDNivVbVGnwDHIYF61ww
         sqCyRQ6dzq8G9qOiZiPp6llIuxamEQ63A9XpBb7HYz1QdZu5YbwKIx2RpeJ2ua0cgHk+
         2DCgMBvSXw19Rs0t8MD2aGGr51p0YQwpFyyfYdQ7qfkwirHqUrx4toVPWGEBfoDHFIPC
         YWqzHRHFoz5rVd8w2tU+CVwiAJFtVil1OzR/oDB+70oNsJDEtqcK8zU89XeqDvhKqj0m
         c1HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085665; x=1798690465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XkMcIyrjIoHrcRVECcO1bcDir+70ye25aSdt30xEJ0o=;
        b=oT1THMoAAKbrER7r36UVeqZQ7ENZRRS5mZHzKt2xs792mShfKQ3IfipkvxgQKDLLPj
         YAhGohePfGI9MSxfBGxKsEwQ7KuG18hIZLU6dJoaieVyaYpeIu5cakvYYHUL74JjEK1z
         liroPK1fJL5UJgXQWxqraHeQm2ZsGqg07vHQfB5JTe3eaZ+3KmmZRk7KnPmGcTLFm+RM
         WhPbpR3f7PDkTJW9IC93cG8vFwMMG3xe9F3ZT/jwjqrI+bpwqHXRo5++nR7eDV7ksgOr
         C8qc/69rLj+K7rry8vP1xR/DccdqtUZDh6hLUNa20Zq70ZW3uSdTplUpxPCTGgo3LwEK
         p6xQ==
X-Forwarded-Encrypted: i=1; AL+hErGJI+NrV+w56WnDl+JIRjZxEi3f8pNr9DFgIEgtdKd/U7C7Kqk5thNhtFaXyzESiFOX+MySkvJNJwad@lists.infradead.org
X-Gm-Message-State: AB4q+uEtk4v6gkhB116ezCVHDilNEE6TOLLivaN6+hvmtQo4conVASoT
	VCWBdiHrRF0K0Fl3ABqtZtmp1KYIXHI+XjhGhxIuuAgJXapnt5UFcEojx+UNr1HeWzo=
X-Gm-Gg: AZFdTZcW0N/CthIrrsuXilAqKXrTsC6UC/S5+T/6+ZQKW/WwYegqPwbWdIKkZThOpoJ
	VXh2fR6uwriMhS4LG1NLQz3OfsXjnOb/DRwmWTZoVntV+TjxK85FuLCvDxCeafE+xHtlGGz7YLW
	yQKLkgT65L2LhRwwQu+MP+LZ6usydHCESPcjuTybhrCWumi8I7b+3um348P7k5S6Km4VZuxh6aV
	BFWvAmXcffH6bqCrpbLRIQYOEV39zmZ/gWWl/WfFvWRyVFtMDvnrLykQY4jKNVReDW7B+6hApfS
	AO4YHmCvVWdbmwxpc35PBKGTJ+z/UFLG6aK/PsXQnhiWpu303O6SfjExg/kSiywC9EVy20MiQ2b
	nlFP7BBXmbMkhSIVwnq1QcRmvNeiwFCMgIZQ1RMc4SA4Xb+v6SOzLerOBwJIXQF9MyJYjOGKV4V
	Ka6Rzj+GTPQPxEnieOEWctuN9C4bkJA2WBUDbtjB8L4YZCgZfAx01KuCUzG8F/4o59g510MK6my
	S5ibI1YtLB4K8vL75ppSD24pOovtP+TNqk/+LAob1kdkX+mlRrX/PZ2qJZUb9b7johq0KyHyTxc
	WizT5e6BU2Al5tuzwb1cPWz//zlAnDF1Rcw6duYRBvVutO4JF2quTlBeuIcbD79L3CoObF/HnWx
	P4+Y=
X-Received: by 2002:a05:7301:1691:b0:38a:a854:b6fb with SMTP id 5a478bee46e88-38b2787ec1bmr10255135eec.10.1798085664353;
        Wed, 23 Dec 2026 20:14:24 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:24 -0800 (PST)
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
Subject: [PATCH v8 10/17] nvme-tcp: Use CCR to recover controller that hits an error
Date: Wed, 23 Dec 2026 21:12:57 -0700
Message-ID: <20261224041350.4091690-11-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224041350.4091690-1-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_201425_406246_1203EB82 
X-CRM114-Status: GOOD (  19.07  )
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

A LIVE controller that hits an error now moves to FENCING instead of
RESETTING. ctrl->fencing_work attempts CCR to terminate inflight IOs.
Regardless of the success or failure of the CCR operation, the
controller then moves to RESETTING to continue error recovery.

A request that times out while the controller is FENCING is not
completed. Its timer is rearmed, since inflight requests must not be
retried before the fence is over. nvme_tcp_stop_ctrl() flushes
fencing_work, so deleting a controller that is fencing waits for the
fence to finish.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/host/tcp.c | 44 +++++++++++++++++++++++++++++++++--------
 1 file changed, 36 insertions(+), 8 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 66adac880817..3ae6bad7b49e 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -199,6 +199,7 @@ struct nvme_tcp_ctrl {
 	struct sockaddr_storage src_addr;
 	struct nvme_ctrl	ctrl;
 
+	struct work_struct	fencing_work;
 	struct work_struct	err_work;
 	struct delayed_work	connect_work;
 	struct nvme_tcp_request async_req;
@@ -672,11 +673,11 @@ static void nvme_tcp_init_recv_ctx(struct nvme_tcp_queue *queue)
 
 static void nvme_tcp_error_recovery(struct nvme_ctrl *ctrl)
 {
-	if (!nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
+	if (!nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCING))
 		return;
 
-	dev_warn(ctrl->device, "starting error recovery\n");
-	queue_work(nvme_reset_wq, &to_tcp_ctrl(ctrl)->err_work);
+	dev_warn(ctrl->device, "starting controller fencing\n");
+	queue_work(nvme_wq, &to_tcp_ctrl(ctrl)->fencing_work);
 }
 
 /*
@@ -3005,6 +3006,26 @@ static void nvme_tcp_reconnect_ctrl_work(struct work_struct *work)
 	nvme_tcp_reconnect_or_remove(ctrl, ret);
 }
 
+static void nvme_tcp_fencing_work(struct work_struct *work)
+{
+	struct nvme_tcp_ctrl *tcp_ctrl = container_of(work,
+			struct nvme_tcp_ctrl, fencing_work);
+	struct nvme_ctrl *ctrl = &tcp_ctrl->ctrl;
+	unsigned long rem;
+
+	/* Skip fencing if the controller has been deleted */
+	if (nvme_ctrl_state(ctrl) != NVME_CTRL_FENCING)
+		return;
+
+	rem = nvme_fence_ctrl(ctrl);
+	if (rem)
+		dev_info(ctrl->device, "CCR failed, starting error recovery\n");
+
+	nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED);
+	if (nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
+		queue_work(nvme_reset_wq, &tcp_ctrl->err_work);
+}
+
 static void nvme_tcp_error_recovery_work(struct work_struct *work)
 {
 	struct nvme_tcp_ctrl *tcp_ctrl = container_of(work,
@@ -3045,6 +3066,7 @@ static void nvme_tcp_teardown_ctrl(struct nvme_ctrl *ctrl, bool shutdown)
 static void nvme_tcp_delete_ctrl(struct nvme_ctrl *ctrl)
 {
 	nvme_tcp_teardown_ctrl(ctrl, true);
+	cancel_work_sync(&to_tcp_ctrl(ctrl)->fencing_work);
 }
 
 static void nvme_reset_ctrl_work(struct work_struct *work)
@@ -3080,6 +3102,7 @@ static void nvme_reset_ctrl_work(struct work_struct *work)
 
 static void nvme_tcp_stop_ctrl(struct nvme_ctrl *ctrl)
 {
+	flush_work(&to_tcp_ctrl(ctrl)->fencing_work);
 	flush_work(&to_tcp_ctrl(ctrl)->err_work);
 	cancel_delayed_work_sync(&to_tcp_ctrl(ctrl)->connect_work);
 }
@@ -3182,17 +3205,19 @@ static enum blk_eh_timer_return nvme_tcp_timeout(struct request *rq)
 	struct nvme_tcp_cmd_pdu *pdu = nvme_tcp_req_cmd_pdu(req);
 	struct nvme_command *cmd = &pdu->cmd;
 	int qid = nvme_tcp_queue_id(req->queue);
+	enum nvme_ctrl_state state;
 
 	dev_warn(ctrl->device,
 		 "I/O tag %d (%04x) type %d opcode %#x (%s) QID %d timeout\n",
 		 rq->tag, nvme_cid(rq), pdu->hdr.type, cmd->common.opcode,
 		 nvme_fabrics_opcode_str(qid, cmd), qid);
 
-	if (nvme_ctrl_state(ctrl) != NVME_CTRL_LIVE) {
+	state = nvme_ctrl_state(ctrl);
+	if (state != NVME_CTRL_LIVE && state != NVME_CTRL_FENCING) {
 		/*
-		 * If we are resetting, connecting or deleting we should
-		 * complete immediately because we may block controller
-		 * teardown or setup sequence
+		 * If fencing has finished or we are resetting, connecting,
+		 * or deleting we should complete immediately because we may
+		 * block controller teardown or setup sequence
 		 * - ctrl disable/shutdown fabrics requests
 		 * - connect requests
 		 * - initialization admin requests
@@ -3208,7 +3233,9 @@ static enum blk_eh_timer_return nvme_tcp_timeout(struct request *rq)
 
 	/*
 	 * LIVE state should trigger the normal error recovery which will
-	 * handle completing this request.
+	 * handle completing this request. In FENCING state the request must
+	 * not be completed before fencing has finished, so just rearm the
+	 * timer and let the error recovery pick it up.
 	 */
 	nvme_tcp_error_recovery(ctrl);
 	return BLK_EH_RESET_TIMER;
@@ -3459,6 +3486,7 @@ static struct nvme_tcp_ctrl *nvme_tcp_alloc_ctrl(struct device *dev,
 
 	INIT_DELAYED_WORK(&ctrl->connect_work,
 			nvme_tcp_reconnect_ctrl_work);
+	INIT_WORK(&ctrl->fencing_work, nvme_tcp_fencing_work);
 	INIT_WORK(&ctrl->err_work, nvme_tcp_error_recovery_work);
 	INIT_WORK(&ctrl->ctrl.reset_work, nvme_reset_ctrl_work);
 
-- 
2.56.1


