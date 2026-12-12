Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F4C606A329
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 14:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FyVNJ/xd;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=V2Gur7Ve
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9ugjr5mAraEU1cfakRIn+Dfkbh3k8ri2PJfX+DoHksU=; b=FyVNJ/xdhWphL2pLih4CLcySbR
	Vo++4jBiRCRe/v+p44Hu+6NfCkzY8tlKJNYi98CDPcJmh+Cu87S45aSpSjCuozueVL19UTKyNLvfJ
	fN92p7gARs0YcGZESzrkKQ1xN18D0gM7T2Oh/lDLe/i+HhfgWP1V3Jqsj7MvhqUT5NdScKK6GJEnB
	yWZEGu5UydbtD1oNKGQ8s3OqnlXktFPm6ecAFM+X9scZ9MXLocqPh9qHIWcbQeKtFhOXgW1NxpuwY
	PEveCqDZCX/+kgqKNWm/osogveJZNXG6jpBBvj1700O09spAT+I1rk3o1MypXr+bvKS4Sea88mUwI
	4ZD0w2eA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcOWR-00000003Cu9-23o5;
	Sat, 12 Dec 2026 14:56:27 +0000
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcOWN-00000003Ctl-0gq8
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 14:56:25 +0000
Received: by mail-pf1-x432.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so948420b3a.0
        for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 06:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1797087382; x=1797692182; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ugjr5mAraEU1cfakRIn+Dfkbh3k8ri2PJfX+DoHksU=;
        b=V2Gur7VePRZKCTiWxpECmb9yYZAfBAnUkcQ8N6SpamvDp1u62ANbAX9UU1TfdSVVHG
         biTjqTfXbYu01v8JLw6r5J2Bu3zCP/4Jq9EA0jxScBjA8ROamrO2hwXPc+W7tuy6EibQ
         RC0L3icaybk59lWaaNtC62uTaYbf6faphNFAxiBnzStwPIWO6xOP9VZ8xvgV3e0rfL1P
         DY6oF7wcvHLRx9/BVwUf2dn+hFtyiC3VRmDSxJ8Euixx3SF7C/IeRrgdErZvmqCbhtAQ
         NZGC90DTniHAHyJg/Xjw//S22oVeRQ+mqmF1Un91JyFASk48coCZs+nc75apRxCX8IvF
         zD4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087382; x=1797692182;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ugjr5mAraEU1cfakRIn+Dfkbh3k8ri2PJfX+DoHksU=;
        b=cutc+8JDjtR80emuuZdhVDRPhhuuX/R24K//i8aKkR3HnikMsVQghI9XKsnrKiuPur
         ltALJNrdVo6HTM6/Gz1/zYdp2/U6yba8Q0L5XI9L1a/StWYRUCc87VcNMfYlU57R0It5
         Bq8vXUR3JaSua+xamz6qVX5AWBdh7AVOyWSwx2gohPbM/ND6fJYRKrcwiY1rxINKBuBZ
         9dlPCoh+C70vBRlzhSjUBfJIosdUfK6Fr7dSpRRruxc096rS0bOGyicT60IQAzpYD46N
         3UuDJnWpchgizXPGmJPiRt5QbQ2eJv4JEQdHb/C8Y6ge0QW/WWZ29wmXVRiyJRExbN30
         ONtQ==
X-Gm-Message-State: AB4q+uGHqrCnSkhAC+uM+idbVWY1rjVCQHQNl58EAziqRHNjK6x9yqK4
	p3ozQQA8buIXRegUTgf+yoYC0j9jCopSiwy118/msZr4SFMVFPyGNvPUFZO6nNMZgDs=
X-Gm-Gg: AZFdTZelzIsJn47cWz/KhTvsr99eCPrCfcIaP3VIzxDcgoaZpAIBLQY8wgvOYDqaZzd
	4ZeTKO7qSooFfzLg+2xEyN9lAALATSlK3lPUiz3/zSm8+hqBGiE15mKteuSonhTtIi6KUOVVKkP
	+5yGy2BPNPZDvsMym6KI1IKSbf1FY5aXA6r8kZ6HOjsC9ueEKtZzGYEx0sxZie0rWZ8ee7aGazT
	GsBvA/8eCuDsnrqx+4LoG3KYRz4ALphRNmOH3ge4cd7llQCFxXwZECDiAWUQoMFMlETLTmNKrDN
	dSfMmER8twsI29uIbsQdKHMTF3w9kESz/R6o2GMteOwgP0SlGhsKj796+N/7QiGvTIuqNVcpwgk
	YG2ExE8bnAbOnkhw6r3HqLhfeKnxj92WCeBxEejxu59EvhODyzxOpEknsqr7etDl5MvcQ3jcIB+
	2oSVYMenDgW7wtTwraaqmu/anfS+N5u17i4W4IODaL64dd8nMh7hxxkAwSQ9U1pngeB/Dlx7gJh
	y2tCoXpVo5Ak+PkZtihEm0uHc+dmhVQjBtfJUX3/mMuV2reYLZZ/Cxf40IH6n+KKxxKhyeK0qAt
	Ju0+9xatYTfYB3nUalnykvqdTfsVmjv8SMUe88pdUMKcXLjbEfZKST9ZYGsD05WZdiyr5W28vOF
	uQfLt7viG5wIRTYWjSxB+Hawn49QRXytbj3KYTQ==
X-Received: by 2002:a17:90a:1096:b0:3b8:a67f:995e with SMTP id 98e67ed59e1d1-3b8e9d2c24bmr603797a91.1.1797087381805;
        Sat, 12 Dec 2026 06:56:21 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:c5d0:1cb6:12ad:926d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf08f1f9sm8822041a91.14.2026.12.12.06.56.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:56:20 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: kbusch@kernel.org,
	hch@lst.de,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	axboe@kernel.dk,
	linux-kernel@vger.kernel.org
Subject: [PATCH v13] nvme-tcp: stop a queue that never went live
Date: Sat, 12 Dec 2026 23:56:11 +0900
Message-ID: <20261212145611.420840-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_065623_341915_F42253D9 
X-CRM114-Status: GOOD (  26.32  )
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

A command that times out while the controller is not LIVE, such as a
connect or an authentication command on a queue that never went live, is
completed in place by nvme_tcp_complete_timed_out(). It stops the queue
first, so that nothing in the driver still refers to the request by the
time it is completed.

That stop does nothing on such a queue. nvme_tcp_stop_queue_nowait()
only calls __nvme_tcp_stop_queue() under
test_and_clear_bit(NVME_TCP_Q_LIVE), so for a queue whose own connect is
the command that timed out, the socket stays open, data_ready and
write_space stay installed, io_work is not cancelled, and queue->request
still points at the half-sent command.

Completing the request frees the bio that blk_rq_map_kern() made for
that command's inline payload: blk_mq_end_request() returns it to the
bio mempool while queue->request still points at the command and its
iterator still points into that bio. The queue is only shut down
afterwards, from nvme_tcp_start_queue()'s failure path, so anything that
wakes io_work in between sends from freed memory:

  ==================================================================
  BUG: KASAN: slab-use-after-free in nvme_tcp_try_send_data+0xc0a/0xf80
  Read of size 8 at addr ffff888008ba0678 by task kworker/0:0H/10

  Workqueue: nvme_tcp_wq nvme_tcp_io_work
  Call Trace:
   <TASK>
   dump_stack_lvl+0x66/0xa0
   print_report+0xd0/0x630
   ? nvme_tcp_try_send_data+0xc0a/0xf80
   ? __virt_addr_valid+0x209/0x3f0
   ? nvme_tcp_try_send_data+0xc0a/0xf80
   kasan_report+0xe4/0x120
   ? nvme_tcp_try_send_data+0xc0a/0xf80
   nvme_tcp_try_send_data+0xc0a/0xf80
   ? __pfx_nvme_tcp_try_send_data+0x10/0x10
   ? nvme_tcp_io_work+0x2d6/0xa30
   ? look_up_lock_class+0x59/0x130
   nvme_tcp_try_send+0x955/0x1060
   ? _mutex_trylock_nest_lock+0x172/0x310
   ? nvme_tcp_io_work+0x2d6/0xa30
   ? __pfx_nvme_tcp_try_send+0x10/0x10
   ? __lock_acquire+0x56d/0x1ac0
   nvme_tcp_io_work+0x2e2/0xa30
   ? __pfx_nvme_tcp_io_work+0x10/0x10
   ? lock_release+0xc6/0x280
   process_one_work+0x917/0x1c40
   ? __pfx_process_one_work+0x10/0x10
   ? lock_acquire+0x18d/0x300
   ? lock_is_held_type+0x8f/0x100
   ? __pfx_nvme_tcp_io_work+0x10/0x10
   worker_thread+0x528/0xeb0
   ? __pfx_worker_thread+0x10/0x10
   kthread+0x300/0x400
   ? __pfx_kthread+0x10/0x10
   ret_from_fork+0x52e/0x780
   ? __pfx_ret_from_fork+0x10/0x10
   ? __switch_to+0x572/0xdd0
   ? __pfx_kthread+0x10/0x10
   ret_from_fork_asm+0x1a/0x30
   </TASK>

  Allocated by task 55:
   kasan_save_stack+0x33/0x60
   kasan_save_track+0x14/0x30
   __kasan_slab_alloc+0x6e/0x70
   kmem_cache_alloc_noprof+0x1ca/0x530
   bio_alloc_bioset+0x85e/0x1140
   blk_rq_map_kern+0x3e1/0x700
   __nvme_submit_sync_cmd+0xf1/0x320
   nvmf_connect_io_queue+0x1c7/0x410
   nvme_tcp_start_queue+0x76b/0xe40
   nvme_tcp_setup_queue_async+0x118/0x190
   async_run_entry_fn+0x8d/0x370
   process_one_work+0x917/0x1c40
   worker_thread+0x528/0xeb0
   kthread+0x300/0x400
   ret_from_fork+0x52e/0x780
   ret_from_fork_asm+0x1a/0x30

  Freed by task 32:
   kasan_save_stack+0x33/0x60
   kasan_save_track+0x14/0x30
   kasan_save_free_info+0x3b/0x60
   __kasan_slab_free+0x43/0x70
   slab_free_after_rcu_debug+0xd1/0x210
   rcu_core+0x6b1/0x1e00
   handle_softirqs+0x1ff/0x8e0
   __irq_exit_rcu+0x153/0x1e0
   irq_exit_rcu+0x9/0x20
   sysvec_apic_timer_interrupt+0x6b/0x80
   asm_sysvec_apic_timer_interrupt+0x1a/0x20

  Last potentially related work creation:
   kasan_save_stack+0x33/0x60
   kasan_record_aux_stack+0x8c/0xa0
   kmem_cache_free+0x109/0x520
   mempool_free+0xbd/0x110
   blk_update_request+0x25c/0x1100
   blk_mq_end_request+0x54/0x4c0
   blk_complete_reqs+0xa4/0xe0
   handle_softirqs+0x1ff/0x8e0
   run_ksoftirqd+0x2c/0x50
   smpboot_thread_fn+0x2f9/0x890
   kthread+0x300/0x400
   ret_from_fork+0x52e/0x780
   ret_from_fork_asm+0x1a/0x30

  The buggy address belongs to the object at ffff888008ba0600
   which belongs to the cache bio-184 of size 184
  The buggy address is located 120 bytes inside of
   freed 184-byte region [ffff888008ba0600, ffff888008ba06b8)

  The buggy address belongs to the physical page:
  page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x8ba0
  flags: 0x100000000000000(node=0|zone=1)
  page_type: f5(slab)
  raw: 0100000000000000 ffff8880088e0a00 dead000000000100 dead000000000122
  raw: 0000000000000000 0000000000100010 00000000f5000000 0000000000000000
  page dumped because: kasan: bad access detected

  Memory state around the buggy address:
   ffff888008ba0500: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
   ffff888008ba0580: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
  >ffff888008ba0600: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                                                                  ^
   ffff888008ba0680: fb fb fb fb fb fb fb fc fc fc fc fc fc fc fc fc
   ffff888008ba0700: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
  ==================================================================

Keep the queue's started state separately from NVME_TCP_Q_LIVE: set it
in nvme_tcp_start_queue() before the connect goes out, and stop the
queue on a test_and_clear of it under queue_lock. The socket is then
shut down and io_work cancelled once, live or not, and the connect's
success sets NVME_TCP_Q_LIVE under queue_lock only if the started bit
survived.

The stop clears rd_enabled under the socket lock the poll path holds,
and flushes send_mutex, under which the inline send now tests the
started bit. io_work and nvme_tcp_queue_rq() bail out on a stopped
queue, so a retried authentication command is not linked onto it.

The dispatch bails out after nvme_setup_cmd() has run, because
nvme_host_path_error() completes the request and only that call has
cleared what a previous user of the tag left in it. It also starts error
recovery, or such a queue is never noticed; the reset is only allowed
from NVME_CTRL_LIVE, so it is a no-op while connecting.

nvme_tcp_free_queue() cancels io_work once more, and connect_q and
fabrics_q are synced, both between the tag set cancel and the queue
free: the cancel waits for the completions, not for the timeout work
that dereferences queue->sock, and a command dispatched before the
cancel could rearm the timer.

Fixes: 236187c4ed19 ("nvme-tcp: fix timeout handler")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
Changes since v12:

- The dispatch gate in nvme_tcp_queue_rq() moved below
  nvme_tcp_setup_cmd_pdu(), so that nvme_setup_cmd() has cleared the
  request before nvme_host_path_error() completes it.

- connect_q and fabrics_q are synced after the tag set is cancelled
  rather than before it, and the connect_q sync moved out of
  nvme_tcp_stop_io_queues() to each of its callers.

- nvme_tcp_start_queue()'s failure path clears the started bit and stops
  the queue under queue_lock, as the other stop path already did.

- The dispatch gate starts error recovery, so that a queue a timeout
  stopped while it was connecting is reconnected rather than left dead
  on a live controller.

Link: https://lore.kernel.org/linux-nvme/20261129031537.1993449-1-yhlee@isslab.korea.ac.kr/ # v1
Link: https://lore.kernel.org/linux-nvme/20261130104426.2140231-1-yhlee@isslab.korea.ac.kr/ # v2
Link: https://lore.kernel.org/linux-nvme/20261201113916.2322397-1-yhlee@isslab.korea.ac.kr/ # v3
Link: https://lore.kernel.org/linux-nvme/20261202131909.2556796-1-yhlee@isslab.korea.ac.kr/ # v4 (cover letter)
Link: https://lore.kernel.org/linux-nvme/20261204135345.2994739-1-yhlee@isslab.korea.ac.kr/ # v5 (cover letter)
Link: https://lore.kernel.org/linux-nvme/20261205114759.3239590-1-yhlee@isslab.korea.ac.kr/ # v6
Link: https://lore.kernel.org/linux-nvme/20261205230458.3354447-1-yhlee@isslab.korea.ac.kr/ # v7
Link: https://lore.kernel.org/linux-nvme/20261207135741.3649557-1-yhlee@isslab.korea.ac.kr/ # v8
Link: https://lore.kernel.org/linux-nvme/20261209113902.3999512-1-yhlee@isslab.korea.ac.kr/ # v9
Link: https://lore.kernel.org/linux-nvme/20261211115455.152292-1-yhlee@isslab.korea.ac.kr/ # v10
Link: https://lore.kernel.org/linux-nvme/20261212124110.355936-1-yhlee@isslab.korea.ac.kr/ # v12

 drivers/nvme/host/tcp.c | 62 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 56 insertions(+), 6 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 8a5040b3cb7ac8..dc3bffc6c7865f 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -124,6 +124,7 @@ enum nvme_tcp_queue_flags {
 	NVME_TCP_Q_POLLING	= 2,
 	NVME_TCP_Q_IO_CPU_SET	= 3,
 	NVME_TCP_Q_TLS_RECORD	= 4,
+	NVME_TCP_Q_STARTED	= 5,
 };
 
 #define NVME_TCP_OPT_NR_QUEUES(opts) ((opts)->nr_io_queues + \
@@ -463,7 +464,8 @@ static inline void nvme_tcp_queue_request(struct nvme_tcp_request *req,
 	if (queue->io_cpu == raw_smp_processor_id() &&
 	    !nvme_tcp_queue_tls(queue) &&
 	    empty && mutex_trylock(&queue->send_mutex)) {
-		nvme_tcp_send_all(queue);
+		if (test_bit(NVME_TCP_Q_STARTED, &queue->flags))
+			nvme_tcp_send_all(queue);
 		mutex_unlock(&queue->send_mutex);
 	}
 
@@ -1509,6 +1511,9 @@ static void nvme_tcp_io_work(struct work_struct *w)
 		container_of(w, struct nvme_tcp_queue, io_work);
 	unsigned long deadline = jiffies + msecs_to_jiffies(1);
 
+	if (!test_bit(NVME_TCP_Q_STARTED, &queue->flags))
+		return;
+
 	do {
 		bool pending = false;
 		bool got_send_mutex = false;
@@ -1582,6 +1587,9 @@ static void nvme_tcp_free_queue(struct nvme_ctrl *nctrl, int qid)
 	if (!test_and_clear_bit(NVME_TCP_Q_ALLOCATED, &queue->flags))
 		return;
 
+	/* the last possible io_work: the tag set is already cancelled here */
+	cancel_work_sync(&queue->io_work);
+
 	page_frag_cache_drain(&queue->pf_cache);
 
 	/**
@@ -2283,9 +2291,18 @@ static void nvme_tcp_restore_sock_ops(struct nvme_tcp_queue *queue)
 
 static void __nvme_tcp_stop_queue(struct nvme_tcp_queue *queue)
 {
+	struct sock *sk = queue->sock->sk;
+
 	kernel_sock_shutdown(queue->sock, SHUT_RDWR);
 	nvme_tcp_restore_sock_ops(queue);
+	/* a receive already inside the socket lock sees this on its way out */
+	lock_sock(sk);
+	queue->rd_enabled = false;
+	release_sock(sk);
 	cancel_work_sync(&queue->io_work);
+	/* a send that started before the started bit was cleared ends here */
+	mutex_lock(&queue->send_mutex);
+	mutex_unlock(&queue->send_mutex);
 }
 
 static void nvme_tcp_stop_queue_nowait(struct nvme_ctrl *nctrl, int qid)
@@ -2303,7 +2320,9 @@ static void nvme_tcp_stop_queue_nowait(struct nvme_ctrl *nctrl, int qid)
 	}
 
 	mutex_lock(&queue->queue_lock);
-	if (test_and_clear_bit(NVME_TCP_Q_LIVE, &queue->flags))
+	clear_bit(NVME_TCP_Q_LIVE, &queue->flags);
+	if (test_bit(NVME_TCP_Q_ALLOCATED, &queue->flags) &&
+	    test_and_clear_bit(NVME_TCP_Q_STARTED, &queue->flags))
 		__nvme_tcp_stop_queue(queue);
 	/* Stopping the queue will disable TLS */
 	queue->tls_enabled = false;
@@ -2360,6 +2379,7 @@ static int nvme_tcp_start_queue(struct nvme_ctrl *nctrl, int idx)
 	queue->rd_enabled = true;
 	nvme_tcp_init_recv_ctx(queue);
 	nvme_tcp_setup_sock_ops(queue);
+	set_bit(NVME_TCP_Q_STARTED, &queue->flags);
 
 	if (idx) {
 		nvme_tcp_set_queue_io_cpu(queue);
@@ -2368,10 +2388,19 @@ static int nvme_tcp_start_queue(struct nvme_ctrl *nctrl, int idx)
 		ret = nvmf_connect_admin_queue(nctrl);
 
 	if (!ret) {
-		set_bit(NVME_TCP_Q_LIVE, &queue->flags);
-	} else {
-		if (test_bit(NVME_TCP_Q_ALLOCATED, &queue->flags))
+		mutex_lock(&queue->queue_lock);
+		/* a timeout may have stopped the queue while it connected */
+		if (test_bit(NVME_TCP_Q_STARTED, &queue->flags))
+			set_bit(NVME_TCP_Q_LIVE, &queue->flags);
+		else
+			ret = -ECONNRESET;
+		mutex_unlock(&queue->queue_lock);
+	}
+	if (ret) {
+		mutex_lock(&queue->queue_lock);
+		if (test_and_clear_bit(NVME_TCP_Q_STARTED, &queue->flags))
 			__nvme_tcp_stop_queue(queue);
+		mutex_unlock(&queue->queue_lock);
 		dev_err(nctrl->device,
 			"failed to connect queue: %d ret=%d\n", idx, ret);
 	}
@@ -2520,10 +2549,12 @@ static int nvme_tcp_setup_io_queues(struct nvme_ctrl *ctrl, unsigned int first,
 	return 0;
 
 out_free_queues:
+	if (ctrl->connect_q)
+		blk_sync_queue(ctrl->connect_q);
 	for (i = first; i < last; i++) {
 		struct nvme_tcp_queue *queue = &to_tcp_ctrl(ctrl)->queues[i];
 
-		if (test_bit(NVME_TCP_Q_LIVE, &queue->flags))
+		if (test_bit(NVME_TCP_Q_STARTED, &queue->flags))
 			nvme_tcp_stop_queue(ctrl, i);
 		if (test_bit(NVME_TCP_Q_ALLOCATED, &queue->flags))
 			nvme_tcp_free_queue(ctrl, i);
@@ -2623,6 +2654,8 @@ static int nvme_tcp_configure_io_queues(struct nvme_ctrl *ctrl, bool new)
 	nvme_tcp_stop_io_queues(ctrl);
 out_cleanup_connect_q:
 	nvme_cancel_tagset(ctrl);
+	if (ctrl->connect_q)
+		blk_sync_queue(ctrl->connect_q);
 	if (new)
 		nvme_remove_io_tag_set(ctrl);
 out_free_io_queues:
@@ -2673,6 +2706,9 @@ static int nvme_tcp_configure_admin_queue(struct nvme_ctrl *ctrl, bool new)
 	nvme_tcp_stop_queue(ctrl, 0);
 	nvme_cancel_admin_tagset(ctrl);
 out_cleanup_tagset:
+	/* no timeout handler is left for the queue the connect ran on */
+	if (ctrl->fabrics_q)
+		blk_sync_queue(ctrl->fabrics_q);
 	if (new)
 		nvme_remove_admin_tag_set(ctrl);
 out_free_queue:
@@ -2687,6 +2723,9 @@ static void nvme_tcp_teardown_admin_queue(struct nvme_ctrl *ctrl,
 	blk_sync_queue(ctrl->admin_q);
 	nvme_tcp_stop_queue(ctrl, 0);
 	nvme_cancel_admin_tagset(ctrl);
+	/* no timeout handler is left for the queue the connect ran on */
+	if (ctrl->fabrics_q)
+		blk_sync_queue(ctrl->fabrics_q);
 	if (remove) {
 		nvme_unquiesce_admin_queue(ctrl);
 		nvme_remove_admin_tag_set(ctrl);
@@ -2708,6 +2747,9 @@ static void nvme_tcp_teardown_io_queues(struct nvme_ctrl *ctrl,
 	nvme_sync_io_queues(ctrl);
 	nvme_tcp_stop_io_queues(ctrl);
 	nvme_cancel_tagset(ctrl);
+	/* no timeout handler is left for the queues the connects ran on */
+	if (ctrl->connect_q)
+		blk_sync_queue(ctrl->connect_q);
 	if (remove) {
 		nvme_unquiesce_io_queues(ctrl);
 		nvme_remove_io_tag_set(ctrl);
@@ -2832,6 +2874,8 @@ static int nvme_tcp_setup_ctrl(struct nvme_ctrl *ctrl, bool new)
 		nvme_sync_io_queues(ctrl);
 		nvme_tcp_stop_io_queues(ctrl);
 		nvme_cancel_tagset(ctrl);
+		if (ctrl->connect_q)
+			blk_sync_queue(ctrl->connect_q);
 		if (new)
 			nvme_remove_io_tag_set(ctrl);
 		nvme_tcp_free_io_queues(ctrl);
@@ -3179,6 +3223,12 @@ static blk_status_t nvme_tcp_queue_rq(struct blk_mq_hw_ctx *hctx,
 	if (unlikely(ret))
 		return ret;
 
+	/* the setup cleared the request; nothing else will revive the queue */
+	if (unlikely(!test_bit(NVME_TCP_Q_STARTED, &queue->flags))) {
+		nvme_tcp_error_recovery(&queue->ctrl->ctrl);
+		return nvme_host_path_error(rq);
+	}
+
 	nvme_start_request(rq);
 
 	nvme_tcp_queue_request(req, bd->last);
-- 
2.43.0


