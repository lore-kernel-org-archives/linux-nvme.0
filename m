Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F84606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  5 Dec 2026 23:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cuREOU6+;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=msUAlQLp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=c6CTl602X2c8Qe66/9WL7zgVP4cGtCoBzcwQnxEsIwU=; b=cuREOU6+w5/IXb2rjzKD2TWl+e
	RnJDDibVEbnB0VNKJoxKv/u/6TlHDkHU/YrD3wBcIaDuvG3+cb07Myb+vSgkwjD9FLVuX9U03cIi/
	9FOsY1XDpv4KJ5lNeBgfeYVH0x/NJyHhDh/rSo1JHgoDteWPEhHRyN3rv9qFL0hLmLfQ0L+s3CkyP
	hhp62pcKJvVtis95VDZ32d/rskysBpK/aqyXtBsrvpam/72cwSsOzRNAzWHO2Z6Qd9d8Y6LmR3qkA
	CfYGE5AGQvvJrEVCPKewHzHk3ekROzawJyiA1QNCgrIZlNGMLpqG/LlV1Q4NZJQAfNiBLOcRLVeaI
	AjDKc67A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZyoi-00000002yVq-2Q2A;
	Sat, 05 Dec 2026 23:05:20 +0000
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZyoZ-00000002yVM-3ioC
	for linux-nvme@lists.infradead.org;
	Sat, 05 Dec 2026 23:05:15 +0000
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so1395030b3a.1
        for <linux-nvme@lists.infradead.org>; Sat, 05 Dec 2026 15:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1796511910; x=1797116710; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c6CTl602X2c8Qe66/9WL7zgVP4cGtCoBzcwQnxEsIwU=;
        b=msUAlQLpxccIwQbB+KZTmgrRvFUTwP1jb+xPg4HxXoJk4TCx3PZBU6ubyZp1+H60H0
         cgsQnA95TkXSxzoQ4AvpJ6OHFTpFwCbIDr/i7tva6dLiYoCIKWw5rGmfT5OsbBTsngg3
         ptYv+qfa5DFPyutU6EsQ02ykpKSs/Bq7NJRqHs8G3gfJo17MgAW7tHBdrGfFZyifK6HE
         siP+m0hoTxIu9EEgImjyF5cblx3g8ufCDWLiQ1GWJcEP3YiVbw+isZ87ldSK5BTHSijL
         +DqeA8wMVd1i86EITKRBfZp+VUdKECKcDc/gzztz09vEW+7469OOCBoTjZ6D8txgMsgs
         CGIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796511910; x=1797116710;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c6CTl602X2c8Qe66/9WL7zgVP4cGtCoBzcwQnxEsIwU=;
        b=v7dAxjeBM2eWBpNEwcUYWboElO3K7SxgAvBgp7DdQmdNSd4WUwWkKDW3X3wvZTJkM7
         ddRThW5xMWJFUrF9AnHS4PwAu6z+H7BvVTQdBb4EH050SCOlXpWyXcoHhhz1ng69L/78
         WfDbGMIQi3vhm0h/7O+zA1K4BsmTFzJO9RnaUxnbtgQoBq+ETGir35JyBis73IwSnfxo
         5XHIHz+GjWMeG9/Uv4fKWnT2zgCXFGbD0WiPcAUqJxIHWFSUgAi3hB/1GBLOwyusWgtp
         HV3n7S1sMorxFrbhxnP1pHADfq73fD/1WtnphxWEZAQBLgwPyfJHFhbyovZ8YStENdfg
         5o0g==
X-Gm-Message-State: AB4q+uF8iMtuorekgfMQL9D9BbjcXUd5VvX9tS4nMohmbBy28dCpNti2
	pezz+f4axhT/lmod7/sltIGJykGj7+vln8CeohZ8bBoQKfbbr1qizpjX6QkX7tqB3+Ulop7e62X
	BPq4Sv+k=
X-Gm-Gg: AZFdTZf72tsAYYbovwHbLwtxE39H0uoYcEyPgevIBSiyTY5dX7R74sF0Q8OHa7klgsc
	PDJgO/YGCL1AvZ2jgBsO/CesC08KHED9TAvqm+8ijw1hJUCcBk68e/CW4dg8CGwKMZh8T3A9nhT
	f7Z5ekoBY4vEtBN4xnZVs/RA+dCoHg27ibUbdHFFh102Aw0NUwsu8c4pRf/E49qbJ4KCMVHCRxw
	jmCgri3ZcCCO6g+XbFszJOffZWONmoBL91uBCQ/u5e1B9MKfo02FiLaPPR+tYXQE1p+JFbl5osW
	NYA1iw+ZsCCtlO6lHhTmkTvS6+qhFC3/870zPumLk+905QX2TMocKQJhnIOidPnEEIYOZdxI3Yt
	sQTWpdhfupqsN44UjlNs8hn9GWP4RR9Hc7QxhIbmXfLJ98eX5lYWeT9eacN77jKtQwE56+PA62g
	E1uUwkbKjcwL8EXhv8Ggnfd8v7za3oIMVKbOcFoC3fKmwcCL6L250Dl1EGIHJGg5KRCCODX3Q/7
	hDhssUerIJcsXS2hi9ZlKS8vitVDq6XOGY+xdzIVInfyts4sr8nIHAxJ7tA4PuH8/FTIkWJR5lG
	3boBQKvNmx8qrb4pRlliIltqFIwZ0vOi9MiydrvAMGZRmVruf953R5q89vu4jYefGBj2NtdDUYH
	czQrKxpRFtPHfCg5NEn4S9a1er9/JnjCEGUHJTg==
X-Received: by 2002:a17:90b:5710:b0:3b5:8f72:e476 with SMTP id 98e67ed59e1d1-3b5e061903dmr3650846a91.15.1796511909828;
        Sat, 05 Dec 2026 15:05:09 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:2f93:baae:e059:a7cc])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm16191469a91.7.2026.12.05.15.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:05:08 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: kbusch@kernel.org,
	hch@lst.de,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	axboe@kernel.dk,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7] nvme-tcp: do not refer to a timed-out request after completing it
Date: Sun,  6 Dec 2026 08:04:58 +0900
Message-ID: <20261205230458.3354447-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_150512_037282_BB712355 
X-CRM114-Status: GOOD (  20.64  )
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
place: nvme_tcp_complete_timed_out() ends the request and frees its bio
but leaves the queue referring to it.  The send references outlive the
completion, a C2HData header leaves the receive context aimed at the
request, and nvme_find_rq() still resolves its command id, as nothing
here advances the generation.  The send references alone suffice - the
completion unblocks the reconnect, the controller goes LIVE with this
queue stopped, and the send path walks the freed bio:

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

Stopping the queue does not help: nvme_tcp_stop_queue_nowait() reaches
__nvme_tcp_stop_queue() only inside test_and_clear_bit(NVME_TCP_Q_LIVE),
so for a queue that never went live - the one carrying a connect or an
in-band authentication command - nothing is shut down, restored or
cancelled.  Retire the command id, drop the send references and the
receive context and complete the request under queue_lock, send_mutex and
the socket lock, the order nvme_tcp_try_send() uses, touching the socket,
the receive buffer and the send lists only while NVME_TCP_Q_ALLOCATED is
set, and requeue io_work afterwards as the send path expects of whoever
drops send_mutex.  A retry is a new dispatch through nvme_setup_cmd(),
which recomputes the id.

nvme-rdma has the same shape - commit 0475a8dcbcee92 ("nvme-rdma: fix
timeout handler") is this handler's twin - and will be addressed in a
separate, rdma-tested patch.

Fixes: 236187c4ed19 ("nvme-tcp: fix timeout handler")
Fixes: e4fdb2b167ed ("nvme: increment request genctr on completion")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
Link: https://lore.kernel.org/linux-nvme/20261205114759.3239590-1-yhlee@isslab.korea.ac.kr/ [v6]

Changes since v6:

- The socket, the receive buffer and the send lists are now touched only
  while NVME_TCP_Q_ALLOCATED is set, read under queue_lock, so the handler
  cannot overlap nvme_tcp_free_queue() or nvme_tcp_alloc_queue() on the same
  queue.  nvme_tcp_alloc_queue() swaps all three without that lock and sets
  the bit last; nvme_tcp_free_queue() clears it before taking the lock.  A
  non-NULL queue->sock is not enough: during a reallocation the new socket is
  installed while the old receive buffer is still the freed one.
- Dropped the init_llist_node() the drop path had added.  It is redundant:
  nvme_tcp_fetch_request() reinitialises the node every time it picks the
  request up, and nvme_tcp_init_request() does so once per tag.
- io_work is requeued when the queue still has work after the drop, which is
  what the send path expects of whoever releases send_mutex.
- Corrected the stop-queue description in the commit message; the incorrect
  nvme_tcp_poll() sentence is gone.

Earlier revisions:

v1: https://lore.kernel.org/linux-nvme/20261129031537.1993449-1-yhlee@isslab.korea.ac.kr/
v2: https://lore.kernel.org/linux-nvme/20261130104426.2140231-1-yhlee@isslab.korea.ac.kr/
v3: https://lore.kernel.org/linux-nvme/20261201113916.2322397-1-yhlee@isslab.korea.ac.kr/
v4: https://lore.kernel.org/linux-nvme/20261202131909.2556796-1-yhlee@isslab.korea.ac.kr/
v5: https://lore.kernel.org/linux-nvme/20261204135345.2994739-1-yhlee@isslab.korea.ac.kr/
v6: https://lore.kernel.org/linux-nvme/20261205114759.3239590-1-yhlee@isslab.korea.ac.kr/

Earlier completion-side proposals in this area:

[1] https://lore.kernel.org/linux-nvme/20261103-nvme-double-cmpl-uaf-blk-mq-v1-1-b10fea474423@igalia.com/
[2] https://lore.kernel.org/linux-nvme/20260913124053.86565-1-mateusz.nowicki@posteo.net/

 drivers/nvme/host/tcp.c | 72 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 70 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 62a594b8ab9bfa..293e63cd0a17be 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -3031,13 +3031,81 @@ static void nvme_tcp_submit_async_event(struct nvme_ctrl *arg)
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
+	struct sock *sk = NULL;
 
-	nvme_tcp_stop_queue(ctrl, nvme_tcp_queue_id(req->queue));
+	nvme_tcp_stop_queue(ctrl, nvme_tcp_queue_id(queue));
+
+	mutex_lock(&queue->queue_lock);
+	mutex_lock(&queue->send_mutex);
+	/*
+	 * nvme_tcp_alloc_queue() installs the socket and the buffers without
+	 * this lock and sets the bit last; nvme_tcp_free_queue() clears it first.
+	 */
+	if (test_bit(NVME_TCP_Q_ALLOCATED, &queue->flags)) {
+		sk = queue->sock->sk;
+		lock_sock(sk);
+	}
+
+	if (blk_mq_request_started(rq) && !blk_mq_request_completed(rq))
+		nvme_tcp_retire_command_id(rq);
+	if (sk) {
+		nvme_tcp_drop_queue_ref(req);
+		nvme_tcp_drop_recv_ctx(req);
+	}
 	nvmf_complete_timed_out_request(rq);
+
+	if (sk) {
+		release_sock(sk);
+		/* the send path leaves requeueing to whoever drops send_mutex */
+		if (nvme_tcp_queue_has_pending(queue))
+			queue_work_on(queue->io_cpu, nvme_tcp_wq,
+				      &queue->io_work);
+	}
+	mutex_unlock(&queue->send_mutex);
+	mutex_unlock(&queue->queue_lock);
 }
 
 static enum blk_eh_timer_return nvme_tcp_timeout(struct request *rq)
-- 
2.43.0


