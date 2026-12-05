Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DE9606A32F
	for <linux-nvme@archiver.kernel.org>; Sat,  5 Dec 2026 11:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=00/AZD13;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TDtFijjh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fQb4ZJTt8TRMi6io/5ssdO/fZgdXTSOAYizToW0xrOU=; b=00/AZD13UbSr3Czk9cXxGYl9UZ
	TCjuYnSsnSPBG58lTAbNsgNnOswNcEQbCbIyV+SSjd9ctda+xW4IOaJzURLLc8GbtttRp9biIh74l
	RLhkTtPr7d9C4sbYUexX/SiJAMsOwKs2PMuw9OyYkkqZ5UutFdX2l1g0PaU0vjDnlxHJrHIv1ZSHj
	yRiTxIbIckMwWa6xTtdeak2TsIJCvhFbP9LP7HUgahOYaXSMf8oSGSbIRH3lYOZiEGRgTQIMOsPzG
	Q/FFikCSEpyIhciHHfFjWFdhh2Hy2nn1v62wTX4xdD7uykFZvFs1WJWW5apPifH52mzaUlpMAES8H
	y3EV81/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZoFU-00000002MvX-0YjP;
	Sat, 05 Dec 2026 11:48:16 +0000
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZoFQ-00000002Mug-16LA
	for linux-nvme@lists.infradead.org;
	Sat, 05 Dec 2026 11:48:14 +0000
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2f0634667aaso16784865ad.0
        for <linux-nvme@lists.infradead.org>; Sat, 05 Dec 2026 03:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1796471291; x=1797076091; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fQb4ZJTt8TRMi6io/5ssdO/fZgdXTSOAYizToW0xrOU=;
        b=TDtFijjhU803F07z5do7idCUQVfAg3UZj0kLnqJBq61M1iQhzS2VLmehlcpGJBQvSL
         PNJZaRU3RPw5N0g0BwBqHHPW7VvcRJ8zikGXiUM6837kzBPMLeiS6rhdo2kWNJyEuKHG
         q+Gf1BZhgwmIFV/n2VltHIipU29G3c9DAcJDtk190nbg75sSlvfejliQvWVYxv4/nLMC
         wEMY9/FBgCX26Vik6CydJ8+HT60YiDsItdORfOy/DHmMUZa2R6FiTh9LOzxBUI9pNFGu
         EJchH2OYoDEqpCmIRJSMq4s/mfsX1caWf37MOWEaq38eqavd+3x7dtGL+LBj0iOr8MCn
         Fxbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796471291; x=1797076091;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fQb4ZJTt8TRMi6io/5ssdO/fZgdXTSOAYizToW0xrOU=;
        b=XSC7W11TAHR1DXq3HavND946BImDfxebDYENKu2tRjl+I/iak2nDhLsfxR/bFdRpnA
         XsKHoE/EaoIz2blXhLf3FtaImVkonq9PdI7VZM1jS9xPPeNegQf2X3iTBut/FzvlvFfZ
         qnEmpwBCkA91XG65fH0C7UdAxLBp4yve9KcJnwc088OzoxZfrDyR9kgOg66e3X7h7r/D
         Yec344+9CW/Yf6Y12UswDZEGSk+KFad7vTzRarOxm+qpySkUjhoeHXoLwaCvbor+ZquC
         wvrKnddXIJ6We+A+vzUBlWQD7cmZ/pWV89Y5yIGhTHZz2kfUgSA69nkagFypm7GgUPx4
         wiGA==
X-Gm-Message-State: AB4q+uEsvYL13uCRLbCYDo/ZZ9jmA8x6b/3obRCXDI9lYSy3SKIvwdoY
	bgRXhH+XLC0sIj5roaQRbUx8dYg85hR5hUCrXhp6jXftK9xJaPIdniRGy1l9VssArkg=
X-Gm-Gg: AZFdTZfSQ8S/Na6bF4WGajRxPe07K2zX/GjdCUQU8k4rpE1gLp1uU9dsRM+UJ80bpve
	FuSI+Amfe2n2AqUvuczHw3u3XrToFDm5U21cWFoduj15ibXaD5mI4kEjAB3HCWUzuyudxFlOGzT
	v+C1sCFmmx47fBwrMh0urfFK5wlQJmF2p0iuztGSeSCLq3mpy29cAhkIcxj0wtqG+SGOdM7xJvD
	rcD8PP3gWpnQtk15EAgxLhj2fTK2WMGkA+8tES8NhD61hAF7/YF37AQw748dWWhYH2wdmzipjmT
	/3+fyQGR2npm6uHuWsHaVrDaQkpLg3xdyV+AL119QmT/jBrrUOmMar6cauHs18Hs42r/3IEAPVa
	9lPvI7aJaMEoaCNvhsgdrfek5AOGLR+fHQxqAj7PcPTKdbMFJOjfukVgAtjYWKOEyTiYrRRm/ed
	Qg5XqlIOg6l2lgUEZyJPvYPKSayvjqecvQcaYNYAOLzNESxXRyTCxEUwzD1/RBOEqRXlSUDhQ4t
	I5qGn65j36WjJk8Quow+PvyzPRhikZSlkuoladsRkFm938RXsPnfNWfxQfZjs6eIH66dGMiGy6W
	AthLb9C2LqBCDEc/N2FfQs3tgE/3dvTV4+PHoAFKyYYhCIpcz4YN4GenRn+J9H3ZKPdsa7IlmSh
	NM6QnnoOMHnRcUbqVNiU18c0wmd9BCW0xH40RQCH+osp0caRLxBGMIczHZw==
X-Received: by 2002:a17:903:17d0:b0:2ef:da34:7573 with SMTP id d9443c01a7336-2f19713309cmr57583455ad.13.1796471291156;
        Sat, 05 Dec 2026 03:48:11 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:2a2d:d831:3bb:e0ea])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1e21ba94csm16416805ad.41.2026.12.05.03.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:48:10 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: kbusch@kernel.org,
	hch@lst.de,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	axboe@kernel.dk,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6] nvme-tcp: do not refer to a timed-out request after completing it
Date: Sat,  5 Dec 2026 20:47:59 +0900
Message-ID: <20261205114759.3239590-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_034812_472183_4F7654BC 
X-CRM114-Status: GOOD (  22.01  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvme_tcp_error_recovery() reaches RESETTING only from NEW or LIVE, so a
command that times out while the controller is CONNECTING is completed in
place: nvme_tcp_complete_timed_out() stops the queue and ends the request,
freeing its bio.  The request is not taken away from the queue, and a
queue that never reached NVME_TCP_Q_LIVE - the one carrying a connect or
an in-band authentication command - is not stopped at all, so the send
references outlive the completion, a C2HData header leaves the receive
context aimed at the request, and nvme_find_rq() still resolves its
command id, nothing on this path having advanced the generation.

The send references alone suffice: the completion unblocks the reconnect,
the controller goes LIVE while this queue is still stopped, and the send
path walks the freed bio:

  BUG: KASAN: slab-use-after-free in nvme_tcp_try_send_data+0xb12/0xd10
  Read of size 8 at addr ffff888009432b70 by task kworker/0:1H/105

  Workqueue: nvme_tcp_wq nvme_tcp_io_work
  Call Trace:
   <TASK>
   dump_stack_lvl+0x53/0x70
   print_report+0xd0/0x640
   kasan_report+0xce/0x100
   nvme_tcp_try_send_data+0xb12/0xd10
   nvme_tcp_try_send+0x856/0x1140
   nvme_tcp_io_work+0x125/0x720
   process_one_work+0x6bb/0x1090
   worker_thread+0x45b/0xd10
   kthread+0x2c8/0x3b0
   ret_from_fork+0x36e/0x5a0
   ret_from_fork_asm+0x1a/0x30
   </TASK>

  Allocated by task 135:
   kasan_save_stack+0x33/0x60
   kasan_save_track+0x14/0x40
   __kasan_slab_alloc+0x6e/0x70
   kmem_cache_alloc_noprof+0x10e/0x340
   bio_alloc_bioset+0x214/0x1130
   blkdev_direct_IO+0xd6c/0x1900
   blkdev_write_iter+0x756/0xdc0
   vfs_write+0x5d2/0xcd0
   ksys_write+0xf7/0x1c0
   do_syscall_64+0xdf/0x4c0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  Freed by task 105:
   kasan_save_stack+0x33/0x60
   kasan_save_track+0x14/0x40
   kasan_save_free_info+0x3b/0x60
   __kasan_slab_free+0x57/0x80
   kmem_cache_free+0x1b8/0x380
   mempool_free+0xbd/0x110
   bio_free+0x1ab/0x250
   blk_update_request+0x229/0x10e0
   blk_mq_end_request+0x48/0x70
   nvme_tcp_timeout+0x7d3/0xc20
   blk_mq_handle_expired+0x256/0x420
   bt_iter+0x24b/0x340
   blk_mq_queue_tag_busy_iter+0x587/0x12a0
   blk_mq_timeout_work+0x39e/0x4e0
   process_one_work+0x6bb/0x1090
   worker_thread+0x45b/0xd10
   kthread+0x2c8/0x3b0
   ret_from_fork+0x36e/0x5a0
   ret_from_fork_asm+0x1a/0x30

Stopping the queue is not a fence: it keeps its data_ready callback, so
io_work is queued again right after the cancel, and nvme_tcp_poll() guards
only on the bit just cleared.  Retire the command id, drop the send
references and the receive context, and complete the request under
queue_lock, send_mutex and the socket lock, the order nvme_tcp_try_send()
already uses.  queue_lock is outermost because nvme_tcp_free_queue()
clears queue->sock under it and frees queue->pdu once it is dropped, so
the receive context is only read while the socket is there.  A retry is a
new dispatch through nvme_setup_cmd(), which recomputes the id.

nvme-rdma has the same timeout-completion shape - commit 0475a8dcbcee92
("nvme-rdma: fix timeout handler") is this handler's twin - and the same
latent issue; it is not exercised here and will be addressed in a
separate, rdma-tested patch.

Fixes: 236187c4ed19 ("nvme-tcp: fix timeout handler")
Fixes: e4fdb2b167ed ("nvme: increment request genctr on completion")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
Link: https://lore.kernel.org/linux-nvme/20261204135345.2994739-1-yhlee@isslab.korea.ac.kr/ [v5]

Changes since v5:

- One patch instead of two, and it touches one file: drivers/nvme/host/tcp.c.
  The helper the second patch used to call now ships with its only caller.
- The generation advance moved out of the shared fabrics helper into a static
  helper inside nvme-tcp, so nvmf_complete_timed_out_request() is mainline
  byte for byte, fabrics.h has no diff at all, and nvme-rdma, nvme-fc and
  nvmet-loop are untouched - rdma.o builds identical.  A timed-out command
  now advances the generation once rather than twice.
- Retire the command id, drop the send references, drop the receive context
  and complete the request now happen together under queue_lock, send_mutex
  and the socket lock; the explicit cancel_work_sync() is gone.
- nvme_tcp_drop_queue_ref() no longer takes send_mutex; the caller holds it
  and the helper asserts that.
- The socket is read under queue_lock rather than cached across two sleeping
  calls, and the receive context is left alone when the socket is already
  NULL, since nvme_tcp_free_queue() frees queue->pdu once that lock is
  dropped.
- Code comments cut back to two: the queue->pdu lifetime rule above the NULL
  socket guard, and the one-line note on why a single entry cannot be
  unlinked from a lockless list.  The reasoning that was duplicated in
  comments is in the changelog above.
- The full report is kept in the changelog rather than trimmed, as requested
  on v5.
- Fixes: names the handler (236187c4ed19) and the commit after which an
  abandoned id stopped self-invalidating (e4fdb2b167ed).  v5 named
  93ba75c90524, which only factored the shared helper out.

Earlier revisions:

v1: https://lore.kernel.org/linux-nvme/20261129031537.1993449-1-yhlee@isslab.korea.ac.kr/
v2: https://lore.kernel.org/linux-nvme/20261130104426.2140231-1-yhlee@isslab.korea.ac.kr/
v3: https://lore.kernel.org/linux-nvme/20261201113916.2322397-1-yhlee@isslab.korea.ac.kr/
v4: https://lore.kernel.org/linux-nvme/20261202131909.2556796-1-yhlee@isslab.korea.ac.kr/
v5: https://lore.kernel.org/linux-nvme/20261204135345.2994739-1-yhlee@isslab.korea.ac.kr/

Earlier completion-side proposals in this area:

[1] https://lore.kernel.org/linux-nvme/20261103-nvme-double-cmpl-uaf-blk-mq-v1-1-b10fea474423@igalia.com/
[2] https://lore.kernel.org/linux-nvme/20260913124053.86565-1-mateusz.nowicki@posteo.net/

 drivers/nvme/host/tcp.c | 66 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 64 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 62a594b8ab9bfa..41c98750253057 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -3031,13 +3031,75 @@ static void nvme_tcp_submit_async_event(struct nvme_ctrl *arg)
 	nvme_tcp_queue_request(&ctrl->async_req, true);
 }
 
+static void nvme_tcp_drop_queue_ref(struct nvme_tcp_request *req)
+{
+	struct nvme_tcp_queue *queue = req->queue;
+
+	lockdep_assert_held(&queue->send_mutex);
+
+	if (queue->request == req)
+		queue->request = NULL;
+
+	/* a single entry cannot be unlinked from a lockless list */
+	nvme_tcp_process_req_list(queue);
+	if (!list_empty(&req->entry))
+		list_del_init(&req->entry);
+	init_llist_node(&req->lentry);
+}
+
+static void nvme_tcp_drop_recv_ctx(struct nvme_tcp_request *req)
+{
+	struct nvme_tcp_queue *queue = req->queue;
+	struct nvme_tcp_data_pdu *pdu = (void *)queue->pdu;
+
+	if (nvme_tcp_recv_state(queue) == NVME_TCP_RECV_PDU)
+		return;
+
+	if (nvme_cid_to_rq(nvme_tcp_tagset(queue), pdu->command_id) !=
+	    blk_mq_rq_from_pdu(req))
+		return;
+
+	nvme_tcp_init_recv_ctx(queue);
+}
+
+static void nvme_tcp_retire_command_id(struct request *rq)
+{
+	struct nvme_request *nr = nvme_req(rq);
+
+	if (!(nr->ctrl->quirks & NVME_QUIRK_SKIP_CID_GEN))
+		nr->genctr++;
+}
+
 static void nvme_tcp_complete_timed_out(struct request *rq)
 {
 	struct nvme_tcp_request *req = blk_mq_rq_to_pdu(rq);
-	struct nvme_ctrl *ctrl = &req->queue->ctrl->ctrl;
+	struct nvme_tcp_queue *queue = req->queue;
+	struct nvme_ctrl *ctrl = &queue->ctrl->ctrl;
+	struct sock *sk;
+
+	nvme_tcp_stop_queue(ctrl, nvme_tcp_queue_id(queue));
 
-	nvme_tcp_stop_queue(ctrl, nvme_tcp_queue_id(req->queue));
+	mutex_lock(&queue->queue_lock);
+	mutex_lock(&queue->send_mutex);
+	sk = queue->sock ? queue->sock->sk : NULL;
+	if (sk)
+		lock_sock(sk);
+
+	if (blk_mq_request_started(rq) && !blk_mq_request_completed(rq))
+		nvme_tcp_retire_command_id(rq);
+	nvme_tcp_drop_queue_ref(req);
+	/*
+	 * nvme_tcp_free_queue() frees queue->pdu once it has dropped
+	 * queue_lock, so only read the receive context while sock is set.
+	 */
+	if (sk)
+		nvme_tcp_drop_recv_ctx(req);
 	nvmf_complete_timed_out_request(rq);
+
+	if (sk)
+		release_sock(sk);
+	mutex_unlock(&queue->send_mutex);
+	mutex_unlock(&queue->queue_lock);
 }
 
 static enum blk_eh_timer_return nvme_tcp_timeout(struct request *rq)
-- 
2.43.0


