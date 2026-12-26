Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD764606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 00:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TN9z9tbA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lf+HOOmq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PqoZslvUmPzD1ZJtjQG5w1F/SKk7d5nGd9q3aNZrMJU=; b=TN9z9tbARo/BOp
	C8OImPUE0J6v+gZQOaF8ySTnJjRpl0yCPtq9crI167tIoIC3nT05XH7nR2u3PWRE8uLv/OevWEiqG
	99nnA0gHyBS1/P63J+0Fz1zwV/dPNtTHeeX9ex1ugA6qLJmzMhuh3E+e2eZS9uHDpqZ68jHqN8cGO
	iYKc8spTMeCaF6ejDwUHaRox5AEtVeIspbnBTr8E0XOTq44Gpw+qNWSej5qfopA0Hsh0QswX/tpW3
	Gv20eKmvX95BeQCiDFwFfexE5pcW5YE1ddP1NPH1fYX9hibI5C/8gyPW3gdUVZsaWqM7CtASsfFUu
	ji1Cxqzp4Uo9TZzdlSlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFWC-0000000GqTt-1R3B;
	Sat, 26 Dec 2026 00:20:16 +0000
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFWA-0000000GqSw-0rH5
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 00:20:15 +0000
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f76bb5e893so29328045ad.2
        for <linux-nvme@lists.infradead.org>; Fri, 25 Dec 2026 16:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244413; x=1798849213; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PqoZslvUmPzD1ZJtjQG5w1F/SKk7d5nGd9q3aNZrMJU=;
        b=Lf+HOOmqneOZFDvXL1IMu7QfsRZ+K0Dwjh4OPzn2VZzTJB/Wc/bMsV6nZm7xl9wLsD
         C4OKySh5FIaOyu/AorYw6RObe60VVTZixEa2jBVTTRUoNDK0rzN0vW9nU7Kdh4ECHW5Q
         rw0DTFT9Pu16AYKg6zcj0v+w9na8HE6Am7jqLLOC0XEACQaIYG/kI8iQa3SIbMpB0yVI
         E8472JkMuqbpaWJbe0yZoxjKKdnKuZsMgxNRBM3hQtcLjyMef98Lx9y4DHVRosWjQ3i3
         A/93pBieKnO0aHxeczUxFdrLxENhEjgzeWZzFuw3+rDy6SStKU/HrNAoYCcbYbaZiU/s
         9DoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244413; x=1798849213;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PqoZslvUmPzD1ZJtjQG5w1F/SKk7d5nGd9q3aNZrMJU=;
        b=QBUMGC20BRMfXhnGte3gGVC24AY4Jqq9bi7F29XNf5SZCyA8BKjYfeWBcj0XghGd7U
         65SmtgKkcMTMX7jPKr62g5lnYWkvYWha+Uobig3utPEarf5TVb2BXwbSSlmCJa5z4GB8
         Yhvwe3nkOqiCWAlmkqttHIKou5A54XnVgZC4J2fGbYfaAMofkVRI0x0lZ883QbIVEo/D
         qU3QFmV9LHgr0R2dPmKUliswlVn38lprSo7FLII9V1bTJTvjxBkAM02PGbq+U11f7pmI
         rZFTM4w9ApAUOZe/nZ2tDyR5eJioCOnZ/z+f1fVXTYP5/Y4OccpZxUlajO3HENqCS4oQ
         4Riw==
X-Gm-Message-State: AB4q+uGxGjVWE5q4n1siyFnbkuiZWenCgOvSA9zlooXF5gpsBqrt620s
	qm3rhHeYDNIBLais6HaACR/4ZOLhywbqIr7XR55R9iLKFuGXpCVzsAQh
X-Gm-Gg: AZFdTZfVX7niYQsEzZ5qVAENjx0FIjevmyWinV6UVoclh0e3JCsNBS9xZDG938Zvmij
	P+MShG5RGlXKa6OBa2gxDTgotuDz0Um4LMZiNYsVyUytsTFnSULdM28btnBxRzYwHBVvUEh78xy
	g62LQ2fU2yHSKP6BQ72N+ZJYAmgw+zg+qpIalvnQ7o2Et41LUGhC1LtkJL2mN+k2Q2gjUYbO9fS
	n0ZO+2QrURSjLoUKbRIh4NuBEUoUAEOFDb0KwBALp3xkp1rDopxbIJtVZZE0aIjDh2vqxu+0G+J
	a3uU1RWhh3swCfbJKaiB+bPAcOItwm5ykCCODAXWZfP1DS7lLCXUADPSfWdgZIiUQUWFhm1c4O2
	QWF/zKv6879hDEdxCjku/9qZw9BZVBPj+U+iEX8/GtWUPm+HkB5BQ6lO5BQSQYv+Ef71pgv7OXE
	Ds/YuGGkxI+6Il07BmTyLp5ChB9X1Yn21C3JsNVzXKaoRzHQZwQv7KxB9wUFxSFahIB9rWA/HiX
	INLoaTFvMoSTMRaggK4Gm13qZmiLjxhIbJIeIkjhRuyTsxvQoAf9POpe4XNdiBNmp/mRTtiA/Wf
	AKbpA/zvz5x33+obyArjrug0ycO4N7tLPfvHWMmHnFrUkCh2/T++8xao2oNlFGBxYw1z4vTXOEA
	=
X-Received: by 2002:a17:902:ec86:b0:2ed:948:b68 with SMTP id d9443c01a7336-2f7722fccddmr110548835ad.9.1798244413035;
        Fri, 25 Dec 2026 16:20:13 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f741f30a02sm111115415ad.63.2026.12.25.16.20.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:20:12 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 1/2] nvme-tcp: reject unexpected async event completions
Date: Sat, 26 Dec 2026 08:20:05 +0800
Message-ID: <20261226002006.3608750-2-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261226002006.3608750-1-zong.carry@gmail.com>
References: <20261226002006.3608750-1-zong.carry@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_162014_257294_9195923B 
X-CRM114-Status: GOOD (  20.26  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The NVMe-TCP host driver embeds a single static async event request
(ctrl->async_req) per controller and submits it via
nvme_tcp_submit_async_event().  However, nvme_tcp_handle_comp() passes
every incoming completion with command_id == NVME_AQ_BLK_MQ_DEPTH on the
admin queue directly to nvme_complete_async_event() without checking
whether an async event request has actually been sent and is awaiting a
completion.

If a misbehaving or malicious target sends unsolicited or duplicate
async event completions, nvme_complete_async_event() schedules
ctrl->async_event_work repeatedly.  nvme_tcp_submit_async_event() then
reinitializes ctrl->async_req, re-runs init_llist_node() and
INIT_LIST_HEAD() on its list entries, and re-queues it while
ctrl->async_req is still linked on queue->req_list, queue->send_list, or
held in queue->request.  Because init_llist_node() sets lentry.next to
itself, llist_add() creates a self-loop in queue->req_list, causing
nvme_tcp_process_req_list() to loop forever calling list_add() on the
same entry (triggering repeated "list_add double add" warnings in
__list_add_valid_or_report() from nvme_tcp_try_send() /
nvme_tcp_io_work()) while holding queue->send_mutex, which permanently
hangs admin commands and nvme_tcp_stop_queue().

Track the async event request lifecycle with an atomic state
(NVME_TCP_AER_IDLE -> NVME_TCP_AER_SENDING -> NVME_TCP_AER_SENT):
- Initialize to IDLE in nvme_tcp_alloc_async_req() and when starting
  admin queue 0 in nvme_tcp_start_queue().
- Transition IDLE -> SENDING in nvme_tcp_submit_async_event() and ignore
  any duplicate submission attempt.
- Transition SENDING -> SENT in nvme_tcp_try_send_cmd_pdu() after
  nvme_tcp_done_send_req() clears queue->request (admin queue 0 is not
  polled, so TX and RX run sequentially in nvme_tcp_io_work()).
- Clear queue->request before nvme_tcp_fail_request() in
  nvme_tcp_try_send(), and reset the state back to IDLE in
  nvme_tcp_fail_request() when failing ctrl->async_req.
- In nvme_tcp_handle_comp(), require a SENT -> IDLE transition before
  calling nvme_complete_async_event(); otherwise log an error and return
  -EPROTO to trigger error recovery.

Fixes: 3f2304f8c6d6 ("nvme-tcp: add NVMe over TCP host driver")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 drivers/nvme/host/tcp.c | 41 +++++++++++++++++++++++++++++++++++------
 1 file changed, 35 insertions(+), 6 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 8bda8b3e7..6634af38a 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -193,6 +193,12 @@ struct nvme_tcp_queue_setup_ctx {
 	int			*err;
 };
 
+enum nvme_tcp_aer_state {
+	NVME_TCP_AER_IDLE = 0,
+	NVME_TCP_AER_SENDING,
+	NVME_TCP_AER_SENT,
+};
+
 struct nvme_tcp_ctrl {
 	/* read only in the hot path */
 	struct nvme_tcp_queue	*queues;
@@ -209,6 +215,7 @@ struct nvme_tcp_ctrl {
 	struct work_struct	err_work;
 	struct delayed_work	connect_work;
 	struct nvme_tcp_request async_req;
+	atomic_t		async_req_state;
 	u32			io_queues[HCTX_MAX_TYPES];
 	unsigned int		nr_allocated_queues;
 	struct net		*net;
@@ -794,11 +801,20 @@ static int nvme_tcp_handle_comp(struct nvme_tcp_queue *queue,
 	 * for them but rather special case them here.
 	 */
 	if (unlikely(nvme_is_aen_req(nvme_tcp_queue_id(queue),
-				     cqe->command_id)))
+				     cqe->command_id))) {
+		if (atomic_cmpxchg(&queue->ctrl->async_req_state,
+				   NVME_TCP_AER_SENT,
+				   NVME_TCP_AER_IDLE) != NVME_TCP_AER_SENT) {
+			dev_err(queue->ctrl->ctrl.device,
+				"queue %d: unexpected async event completion\n",
+				nvme_tcp_queue_id(queue));
+			return -EPROTO;
+		}
 		nvme_complete_async_event(&queue->ctrl->ctrl, cqe->status,
-				&cqe->result);
-	else
+					  &cqe->result);
+	} else {
 		ret = nvme_tcp_process_nvme_cqe(queue, cqe);
+	}
 
 	return ret;
 }
@@ -1246,6 +1262,8 @@ static void nvme_tcp_fail_request(struct nvme_tcp_request *req)
 	if (nvme_tcp_async_req(req)) {
 		union nvme_result res = {};
 
+		atomic_set_release(&req->queue->ctrl->async_req_state,
+				   NVME_TCP_AER_IDLE);
 		nvme_complete_async_event(&req->queue->ctrl->ctrl,
 				cpu_to_le16(NVME_SC_HOST_PATH_ERROR), &res);
 	} else {
@@ -1330,6 +1348,7 @@ static int nvme_tcp_try_send_cmd_pdu(struct nvme_tcp_request *req)
 	struct bio_vec bvec;
 	struct msghdr msg = { .msg_flags = MSG_DONTWAIT | MSG_SPLICE_PAGES, };
 	bool inline_data = nvme_tcp_has_inline_data(req);
+	bool is_async = nvme_tcp_async_req(req);
 	u8 hdgst = nvme_tcp_hdgst_len(queue);
 	int len = sizeof(*pdu) + hdgst - req->offset;
 	int ret;
@@ -1363,6 +1382,9 @@ static int nvme_tcp_try_send_cmd_pdu(struct nvme_tcp_request *req)
 				queue->snd_crc = NVME_TCP_CRC_SEED;
 		} else {
 			nvme_tcp_done_send_req(queue);
+			if (unlikely(is_async))
+				atomic_set_release(&queue->ctrl->async_req_state,
+						   NVME_TCP_AER_SENT);
 		}
 		return 1;
 	}
@@ -1451,8 +1473,8 @@ static int nvme_tcp_try_send(struct nvme_tcp_queue *queue)
 	if (unlikely(!queue->wr_enabled)) {
 		/* recovery can't start while connecting, so try again */
 		nvme_tcp_error_recovery(&queue->ctrl->ctrl);
-		nvme_tcp_fail_request(req);
 		nvme_tcp_done_send_req(queue);
+		nvme_tcp_fail_request(req);
 		return -EPIPE;
 	}
 
@@ -1495,8 +1517,8 @@ done:
 			WRITE_ONCE(queue->wr_enabled, false);
 			nvme_tcp_error_recovery(&queue->ctrl->ctrl);
 		}
-		nvme_tcp_fail_request(queue->request);
 		nvme_tcp_done_send_req(queue);
+		nvme_tcp_fail_request(req);
 	}
 out:
 	memalloc_noreclaim_restore(noreclaim_flag);
@@ -1623,6 +1645,7 @@ static int nvme_tcp_alloc_async_req(struct nvme_tcp_ctrl *ctrl)
 		return -ENOMEM;
 
 	async->queue = &ctrl->queues[0];
+	atomic_set(&ctrl->async_req_state, NVME_TCP_AER_IDLE);
 	return 0;
 }
 
@@ -2602,8 +2625,10 @@ static int nvme_tcp_start_queue(struct nvme_ctrl *nctrl, int idx)
 		/* expose io_cpu only once the driver has selected it */
 		nvme_tcp_add_queue_sysfs(queue);
 		ret = nvmf_connect_io_queue(nctrl, idx);
-	} else
+	} else {
+		atomic_set(&ctrl->async_req_state, NVME_TCP_AER_IDLE);
 		ret = nvmf_connect_admin_queue(nctrl);
+	}
 
 	if (!ret) {
 		set_bit(NVME_TCP_Q_LIVE, &queue->flags);
@@ -3247,6 +3272,10 @@ static void nvme_tcp_submit_async_event(struct nvme_ctrl *arg)
 	struct nvme_command *cmd = &pdu->cmd;
 	u8 hdgst = nvme_tcp_hdgst_len(queue);
 
+	if (atomic_cmpxchg(&ctrl->async_req_state, NVME_TCP_AER_IDLE,
+			   NVME_TCP_AER_SENDING) != NVME_TCP_AER_IDLE)
+		return;
+
 	memset(pdu, 0, sizeof(*pdu));
 	pdu->hdr.type = nvme_tcp_cmd;
 	if (queue->hdr_digest)
-- 
2.49.0


