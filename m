Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236E9606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 00:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G8nvGpUd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsckPRS0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MpaMJ8z3Li6Lx38T3m/q2N9x4zeBAGSls0/0Z4n+8CE=; b=G8nvGpUdQpGuDB
	sPu3EGOZn1/KB1wHLiOvnRW/smhx0CVJrunJeGkumhw1SGGEspkzcbhr9gaqGcmSGTVDCbzq2EuFn
	/hueCJPKla8ldItO5gonuVaBpQ5pxO3uqRboB9vbglYGHze3xfBBYsYk7w8bMXzPEm/DF4tn7aoRq
	d0VmnTMeIPaInG/IMpxyEkq/OvI/pDDXiLhuMUGv6EOCrPCDxL/SiU4WXS0YO/TayGH71784Zl8sg
	ZuqUfRWvext3qqlYr2Xu6bT7qBgbBN6gth08ZR6MyRSSPHgkY5fn0TpPUagUHfo22T0MzvpE2tV6L
	gsq63rP3kwcBVXMsmr+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFWE-0000000GqVM-2O1z;
	Sat, 26 Dec 2026 00:20:18 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFWC-0000000GqTO-0dCo
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 00:20:17 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso26653935ad.1
        for <linux-nvme@lists.infradead.org>; Fri, 25 Dec 2026 16:20:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244415; x=1798849215; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MpaMJ8z3Li6Lx38T3m/q2N9x4zeBAGSls0/0Z4n+8CE=;
        b=IsckPRS0ypcaVcgtxf5/3nqQARIwZlqc/01Wq/8KdQxAisjZuuFmKuLTHhDleQUtdJ
         QPCINQk6+qkE8HhbfTQb9C4oophekcoNPe1gHQbiE/goH0vXgctJFcQtoHa4ME8xFdeb
         06HTZdWAmXT7/5h6TfDBwDz6Eh0JVwodQb+Zp66p4bIsikjcGQidCSqBkwr64rYSdlLO
         Mpj6i6KXW+kmqMYHfPQUFzTNKfFifBTo8aGh+VCtL90uydbXdfO65MLtmpHIKiDKbJlw
         MYfbBSBjIMpoAbhMzDCSA0tWf07QQrFEE44Vit5iEAZBlyetXCzFRF/lSy6R+5rLDvYl
         wFSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244415; x=1798849215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MpaMJ8z3Li6Lx38T3m/q2N9x4zeBAGSls0/0Z4n+8CE=;
        b=ADgK4zU4KxHFcZICdB0e1O86vAs39v+l9ueERe8saRo6FY7q+WK+BFbU/7qcn7My6E
         yNIiOo6B5TvlIrOQsbuYjYlKE+A9eF+51336AzZXIfb5K5TtPzicr2130vpnnnsUl7PF
         vTfdP8nvBVjJK4wZcHr1X7Tk55XBMaJfoGHuBetIxA6I5bgK9/ViSLeacJ67iPbm06xJ
         AYvsJvi93GgEu5/G86YSDz5+Zc3sBKdmhrknpoHDIqoSep3ar8oMPHUkzq0e1xll94Oy
         m0AbA9V2Y3OWp99LZiZAte29GjLccOtIsbi0G+Xgy9SYHW4R/4CnfzjII16RnqbuFnu9
         ZqtA==
X-Gm-Message-State: AB4q+uG1xmcDztaDYR7X0EF3oe4B1paTHTJuNH/fYEMHFwyBdAnz/Q2t
	l/1b1l8JO/tpwhZeFDjmVg6EOYFdOE6Em4kEEVDsr3SFbM2y2iSufENjy3OZJxxv
X-Gm-Gg: AZFdTZdmgT3TQrUTFNDXh5LbV8B6hXlAdOZspSBaqaQ663AOaLSrTSezTtHGbnXm0BF
	0Yx+JPQbKuG59O0wyLm+EiuLnIf1PDsSK7xmTm2gDzKKWg98+CmNMsiSQerA0xcSUPmjpzQs7Xd
	90rQweWqv4JNqeJ6ioyFkxvcbpJTZIWxb16IsLCq7Q9WMgeQf18BKE61IwTh3wpKCtM24O+uurN
	11JY5kIyJt0ADEcQokLZbG+hLmL+HU6MUx/HYOWBf2K7sdd+S7/g9ctnLJ63RzPNhaWevyjegss
	BsJvBN7dDoex42vuFaTqD2Y60SfsgbD1nbqny3VG31ZVkf3T8SbMsD2Cd2so+qDmgdfgumjZNql
	xchRUT5x3H8sABAK/w+uie/pXOcwnRcZXU6jt6vGMc3JYWC1pcMTczZGKqB1UKz0sLS5FB5yvAd
	1cxbl3/lbOsFkPmLGjazz5wb0EF9ag33q3ifwLVQpefL+JI8VeBAfX3sYLcWRoTRwddCYCsC3TM
	KAUrpNKaxWKCj6Le2N8p3T2eXbbU4x2p/oxySCIEC112UoYQJWU0NqT+XoL5WsLA69yH8c0+yGe
	KG1Dfs1iZmrX/9+Q2sft+prMffppCD+PzCyMR+GylSaXOi5VHqxmKWOjxJvoXQDjEVpMZ6YRwF8
	=
X-Received: by 2002:a17:902:e752:b0:2f7:2798:1946 with SMTP id d9443c01a7336-2f77236eb11mr118440475ad.48.1798244415098;
        Fri, 25 Dec 2026 16:20:15 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f741f30a02sm111115415ad.63.2026.12.25.16.20.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:20:14 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 2/2] nvme-tcp: reject premature target responses and short writes
Date: Sat, 26 Dec 2026 08:20:06 +0800
Message-ID: <20261226002006.3608750-3-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261226002006.3608750-1-zong.carry@gmail.com>
References: <20261226002006.3608750-1-zong.carry@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_162016_203053_03DDF8DE 
X-CRM114-Status: GOOD (  26.44  )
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

In nvme_tcp_process_nvme_cqe(), the host driver completes a request as
soon as an NVMe completion PDU with a matching command_id arrives,
without verifying that the request is in flight and has finished being
transmitted on the TX path.  Likewise, nvme_tcp_handle_c2h_data() does
not check TX state, and nvme_tcp_handle_r2t() only checks req->lentry
and req->entry, missing a request currently held in queue->request or
queued before llist_add() in nvme_tcp_queue_rq().  In addition,
nvme_tcp_data_in_short() only checks REQ_OP_READ, so a write completed
with NVME_SC_SUCCESS before its data-out payload has been sent is
silently accepted.

If a misbehaving or malicious target sends a completion PDU while a
write (or other) request is still queued on queue->req_list /
queue->send_list or actively being transmitted in queue->request (for
example, sending an R2T followed immediately by a completion PDU before
the host sends the H2C data), nvme_tcp_try_recv() completes the request
and frees its bio/bvec array.  When nvme_tcp_io_work() next runs
nvme_tcp_try_send(), it accesses the freed req->iter.bvec, causing KASAN
slab-use-after-free in nvme_tcp_try_send(), iov_iter_single_seg_count(),
and iov_iter_bvec_advance(), wild memory access in _copy_from_iter(),
and general protection faults.

Serialize TX and RX on queue->send_mutex and track TX completion in
req->state:
- Hold queue->send_mutex across nvme_tcp_try_send() and
  nvme_tcp_try_recv() in nvme_tcp_io_work(), and take it non-blockingly
  via mutex_trylock() in nvme_tcp_poll() (preserving queue_lock ->
  send_mutex -> lock_sock lock ordering and avoiding busy-spinning in
  io_work when .queue_rq holds send_mutex).
- Add NVME_TCP_SEND_DONE to enum nvme_tcp_send_state, set it when a
  request finishes transmitting in nvme_tcp_try_send_cmd_pdu(),
  nvme_tcp_try_send_data(), or nvme_tcp_try_send_ddgst(), and record
  req->data_sent = req_data_len on the final data send so req->data_sent
  is always up to date (which also rejects spurious R2T PDUs after an
  inline or completed write).
- Publish NVME_TCP_SEND_CMD_PDU before nvme_start_request() exposes the
  request to nvme_find_rq(), and reset req->state before completing a
  request.
- Add nvme_tcp_req_tx_done() (checking blk_mq_request_started(),
  !blk_mq_request_completed(), and req->state == NVME_TCP_SEND_DONE) and
  reject premature completions (including early error completions while
  the host is still transmitting), C2HData PDUs, and R2T PDUs with
  -EPROTO to trigger controller error recovery.
- Add nvme_tcp_data_out_short() to reject successful REQ_OP_WRITE
  completions whose req->data_sent != req->data_len with -EPROTO.

Fixes: 3f2304f8c6d6 ("nvme-tcp: add NVMe over TCP host driver")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 drivers/nvme/host/tcp.c | 139 ++++++++++++++++++++++++++++------------
 1 file changed, 98 insertions(+), 41 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 6634af38a..66fa3533d 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -91,6 +91,7 @@ enum nvme_tcp_send_state {
 	NVME_TCP_SEND_H2C_PDU,
 	NVME_TCP_SEND_DATA,
 	NVME_TCP_SEND_DDGST,
+	NVME_TCP_SEND_DONE,
 };
 
 struct nvme_tcp_request {
@@ -716,6 +717,42 @@ static bool nvme_tcp_data_in_short(struct nvme_tcp_queue *queue,
 	return true;
 }
 
+/*
+ * NVMe has no short write: a write that completes successfully must
+ * have transmitted all of its data-out payload.
+ */
+static bool nvme_tcp_data_out_short(struct nvme_tcp_queue *queue,
+				    struct request *rq)
+{
+	struct nvme_tcp_request *req = blk_mq_rq_to_pdu(rq);
+
+	if (le16_to_cpu(req->status) >> 1)
+		return false;
+	if (req_op(rq) != REQ_OP_WRITE || !req->data_len)
+		return false;
+	if (likely(req->data_sent == req->data_len))
+		return false;
+
+	dev_err(queue->ctrl->ctrl.device,
+		"queue %d tag %#x short data-out: sent %zu of %u\n",
+		nvme_tcp_queue_id(queue), rq->tag,
+		req->data_sent, req->data_len);
+	return true;
+}
+
+static bool nvme_tcp_req_tx_done(struct request *rq)
+{
+	struct nvme_tcp_request *req = blk_mq_rq_to_pdu(rq);
+
+	if (unlikely(!blk_mq_request_started(rq) ||
+		     blk_mq_request_completed(rq)))
+		return false;
+
+	/* Pair with smp_wmb() in nvme_tcp_queue_rq(). */
+	smp_rmb();
+	return READ_ONCE(req->state) == NVME_TCP_SEND_DONE;
+}
+
 static int nvme_tcp_process_nvme_cqe(struct nvme_tcp_queue *queue,
 		struct nvme_completion *cqe)
 {
@@ -732,12 +769,21 @@ static int nvme_tcp_process_nvme_cqe(struct nvme_tcp_queue *queue,
 	}
 
 	req = blk_mq_rq_to_pdu(rq);
+	if (unlikely(!nvme_tcp_req_tx_done(rq))) {
+		dev_err(queue->ctrl->ctrl.device,
+			"queue %d tag %#x unexpected completion while sending\n",
+			nvme_tcp_queue_id(queue), rq->tag);
+		return -EPROTO;
+	}
+
 	if (req->status == cpu_to_le16(NVME_SC_SUCCESS))
 		req->status = cqe->status;
 
-	if (unlikely(nvme_tcp_data_in_short(queue, rq)))
+	if (unlikely(nvme_tcp_data_in_short(queue, rq) ||
+		     nvme_tcp_data_out_short(queue, rq)))
 		return -EPROTO;
 
+	WRITE_ONCE(req->state, NVME_TCP_SEND_CMD_PDU);
 	if (!nvme_try_complete_req(rq, req->status, cqe->result))
 		nvme_complete_rq(rq);
 	queue->nr_cqe++;
@@ -767,6 +813,13 @@ static int nvme_tcp_handle_c2h_data(struct nvme_tcp_queue *queue,
 	}
 
 	req = blk_mq_rq_to_pdu(rq);
+	if (unlikely(!nvme_tcp_req_tx_done(rq))) {
+		dev_err(queue->ctrl->ctrl.device,
+			"queue %d tag %#x unexpected c2hdata while sending\n",
+			nvme_tcp_queue_id(queue), rq->tag);
+		return -EPROTO;
+	}
+
 	if (!blk_rq_payload_bytes(rq) || !req->curr_bio || !req->data_len) {
 		dev_err(queue->ctrl->ctrl.device,
 			"queue %d tag %#x unexpected data\n",
@@ -828,7 +881,7 @@ static void nvme_tcp_setup_h2c_data_pdu(struct nvme_tcp_request *req)
 	u8 hdgst = nvme_tcp_hdgst_len(queue);
 	u8 ddgst = nvme_tcp_ddgst_len(queue);
 
-	req->state = NVME_TCP_SEND_H2C_PDU;
+	WRITE_ONCE(req->state, NVME_TCP_SEND_H2C_PDU);
 	req->offset = 0;
 	req->pdu_len = min(req->h2cdata_left, queue->maxh2cdata);
 	req->pdu_sent = 0;
@@ -884,6 +937,15 @@ static int nvme_tcp_handle_r2t(struct nvme_tcp_queue *queue,
 		return -EPROTO;
 	}
 
+	if (unlikely(!nvme_tcp_req_tx_done(rq) ||
+		     llist_on_list(&req->lentry) ||
+		     !list_empty(&req->entry))) {
+		dev_err(queue->ctrl->ctrl.device,
+			"req %d unexpected r2t while processing request\n",
+			rq->tag);
+		return -EPROTO;
+	}
+
 	if (unlikely(r2t_length > req->data_len - req->data_sent)) {
 		dev_err(queue->ctrl->ctrl.device,
 			"req %d r2t len %u exceeded data len %u (%zu sent)\n",
@@ -898,14 +960,6 @@ static int nvme_tcp_handle_r2t(struct nvme_tcp_queue *queue,
 		return -EPROTO;
 	}
 
-	if (llist_on_list(&req->lentry) ||
-	    !list_empty(&req->entry)) {
-		dev_err(queue->ctrl->ctrl.device,
-			"req %d unexpected r2t while processing request\n",
-			rq->tag);
-		return -EPROTO;
-	}
-
 	req->pdu_len = 0;
 	req->h2cdata_left = r2t_length;
 	req->h2cdata_offset = r2t_offset;
@@ -1097,6 +1151,7 @@ static int nvme_tcp_recv_data(struct nvme_tcp_queue *queue, struct sk_buff *skb,
 			if (pdu->hdr.flags & NVME_TCP_F_DATA_SUCCESS) {
 				if (unlikely(nvme_tcp_data_in_short(queue, rq)))
 					return -EPROTO;
+				WRITE_ONCE(req->state, NVME_TCP_SEND_CMD_PDU);
 				nvme_tcp_end_request(rq,
 						le16_to_cpu(req->status));
 				queue->nr_cqe++;
@@ -1148,6 +1203,7 @@ static int nvme_tcp_recv_ddgst(struct nvme_tcp_queue *queue,
 		if (unlikely(nvme_tcp_data_in_short(queue, rq)))
 			return -EPROTO;
 
+		WRITE_ONCE(req->state, NVME_TCP_SEND_CMD_PDU);
 		nvme_tcp_end_request(rq, le16_to_cpu(req->status));
 		queue->nr_cqe++;
 	}
@@ -1314,13 +1370,10 @@ static int nvme_tcp_try_send_data(struct nvme_tcp_request *req)
 			nvme_tcp_ddgst_update(&queue->snd_crc, page,
 					offset, ret);
 
-		/*
-		 * update the request iterator except for the last payload send
-		 * in the request where we don't want to modify it as we may
-		 * compete with the RX path completing the request.
-		 */
 		if (req_data_sent + ret < req_data_len)
 			nvme_tcp_advance_req(req, ret);
+		else
+			req->data_sent = req_data_len;
 
 		/* fully successful last send in current PDU */
 		if (last && ret == len) {
@@ -1329,11 +1382,11 @@ static int nvme_tcp_try_send_data(struct nvme_tcp_request *req)
 					nvme_tcp_ddgst_final(queue->snd_crc);
 				req->state = NVME_TCP_SEND_DDGST;
 				req->offset = 0;
+			} else if (h2cdata_left) {
+				nvme_tcp_setup_h2c_data_pdu(req);
 			} else {
-				if (h2cdata_left)
-					nvme_tcp_setup_h2c_data_pdu(req);
-				else
-					nvme_tcp_done_send_req(queue);
+				WRITE_ONCE(req->state, NVME_TCP_SEND_DONE);
+				nvme_tcp_done_send_req(queue);
 			}
 			return 1;
 		}
@@ -1381,6 +1434,7 @@ static int nvme_tcp_try_send_cmd_pdu(struct nvme_tcp_request *req)
 			if (queue->data_digest)
 				queue->snd_crc = NVME_TCP_CRC_SEED;
 		} else {
+			WRITE_ONCE(req->state, NVME_TCP_SEND_DONE);
 			nvme_tcp_done_send_req(queue);
 			if (unlikely(is_async))
 				atomic_set_release(&queue->ctrl->async_req_state,
@@ -1446,10 +1500,12 @@ static int nvme_tcp_try_send_ddgst(struct nvme_tcp_request *req)
 		return ret;
 
 	if (offset + ret == NVME_TCP_DIGEST_LENGTH) {
-		if (h2cdata_left)
+		if (h2cdata_left) {
 			nvme_tcp_setup_h2c_data_pdu(req);
-		else
+		} else {
+			WRITE_ONCE(req->state, NVME_TCP_SEND_DONE);
 			nvme_tcp_done_send_req(queue);
+		}
 		return 1;
 	}
 
@@ -1483,7 +1539,7 @@ static int nvme_tcp_try_send(struct nvme_tcp_queue *queue)
 		ret = nvme_tcp_try_send_cmd_pdu(req);
 		if (ret <= 0)
 			goto done;
-		if (!nvme_tcp_has_inline_data(req))
+		if (!queue->request)
 			goto out;
 	}
 
@@ -1497,6 +1553,8 @@ static int nvme_tcp_try_send(struct nvme_tcp_queue *queue)
 		ret = nvme_tcp_try_send_data(req);
 		if (ret <= 0)
 			goto done;
+		if (!queue->request)
+			goto out;
 	}
 
 	if (req->state == NVME_TCP_SEND_DDGST)
@@ -1585,32 +1643,26 @@ static void nvme_tcp_io_work(struct work_struct *w)
 
 	do {
 		bool pending = false;
-		bool got_send_mutex = false;
 		int result;
 
-		if (mutex_trylock(&queue->send_mutex)) {
-			got_send_mutex = true;
-			result = nvme_tcp_try_send(queue);
+		mutex_lock(&queue->send_mutex);
+		result = nvme_tcp_try_send(queue);
+		if (result > 0) {
+			pending = true;
+		} else if (unlikely(result < 0)) {
 			mutex_unlock(&queue->send_mutex);
-			if (result > 0)
-				pending = true;
-			else if (unlikely(result < 0))
-				break;
+			break;
 		}
 
 		result = nvme_tcp_try_recv(queue);
+		mutex_unlock(&queue->send_mutex);
 		if (result > 0)
 			pending = true;
 		else if (unlikely(result < 0))
 			return;
 
-		/*
-		 * did we get some space after spending time in recv?
-		 * Only check this if we could take send_mutex. Otherwise
-		 * the task holding it sends the requests and queues io_work
-		 * again after it releases the mutex.
-		 */
-		if (got_send_mutex && nvme_tcp_queue_has_pending(queue) &&
+		/* did we get some space after spending time in recv? */
+		if (nvme_tcp_queue_has_pending(queue) &&
 		    sk_stream_is_writeable(queue->sock->sk))
 			pending = true;
 
@@ -3379,7 +3431,7 @@ static blk_status_t nvme_tcp_setup_cmd_pdu(struct nvme_ns *ns,
 	if (ret)
 		return ret;
 
-	req->state = NVME_TCP_SEND_CMD_PDU;
+	WRITE_ONCE(req->state, NVME_TCP_SEND_CMD_PDU);
 	req->status = cpu_to_le16(NVME_SC_SUCCESS);
 	req->offset = 0;
 	req->data_sent = 0;
@@ -3456,6 +3508,8 @@ static blk_status_t nvme_tcp_queue_rq(struct blk_mq_hw_ctx *hctx,
 	if (unlikely(ret))
 		return ret;
 
+	/* Publish SEND_CMD_PDU before nvme_start_request() exposes rq. */
+	smp_wmb();
 	nvme_start_request(rq);
 
 	nvme_tcp_queue_request(req, bd->last);
@@ -3492,10 +3546,13 @@ static int nvme_tcp_poll(struct blk_mq_hw_ctx *hctx, struct io_comp_batch *iob)
 	set_bit(NVME_TCP_Q_POLLING, &queue->flags);
 	if (sk_can_busy_loop(sk) && skb_queue_empty_lockless(&sk->sk_receive_queue))
 		sk_busy_loop(sk, true);
-	ret = nvme_tcp_try_recv(queue);
+	if (mutex_trylock(&queue->send_mutex)) {
+		ret = nvme_tcp_try_recv(queue);
+		if (ret >= 0)
+			ret = queue->nr_cqe;
+		mutex_unlock(&queue->send_mutex);
+	}
 	clear_bit(NVME_TCP_Q_POLLING, &queue->flags);
-	if (ret >= 0)
-		ret = queue->nr_cqe;
 out_unlock:
 	mutex_unlock(&queue->queue_lock);
 	return ret;
-- 
2.49.0


