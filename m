Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E6F60A2604
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 11:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VB16caZw;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BMkDdhLm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9EUhOKvM/w5Pn6wViWJYyZc9FgR/M4XiNI2ig7bPc+o=; b=VB16caZwHzo7bsaguhNx2ZkFh2
	FcjBudV/iW8bXsxAqVn/h7RPy0zOopTEChwMTgmsCiOoK/csT9Tre1U7f14brJSgvgNQBLkugih4f
	hiZ6AizcGzBSf5Uz0RvbO1ZgGCagRiJ+1ol2rIHhou1SI+fk1sjlndbztIxT3f41yT0Ocw2LezQu0
	nD/kh3EwAdxTX9k2XXF9LFxNeSLmygWJ4fifNstkc0CBH19A1pZllbQayC9hMMf9pU2sHX5uzzzCK
	MlHPYC6KyYb1+DYSU5wIFiImfDhVWQU8DMxBEjRCkfhwCjU9Bpgd3xLHJdlx6Ak+XNBfravwf2teV
	nFHb3JiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWZf-00000002Imj-150e;
	Fri, 18 Dec 2026 11:56:35 +0000
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWZa-00000002Ilp-3avm
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 11:56:33 +0000
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f56d1a2401so4482145ad.2
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 03:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1797594989; x=1798199789; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9EUhOKvM/w5Pn6wViWJYyZc9FgR/M4XiNI2ig7bPc+o=;
        b=BMkDdhLmfHigxWYtpzEUCX+LxXlrwGAwg0YiuWFDTvlGCo/HsVz2bFUteXzVhupyMV
         zEqldxMV3c/iTueOL8KWGEd5jG8BArAQI+ArANUWvxxFajr5CqSwI9vYYjW7VgumkP+R
         N4UKPHoalqukyEMMHV5O/LE1lq/G8qjBLMU/taFNbyCtrbcJYHfWMi1s4XyvF3zLQ5Pc
         IzjPaBtLccsSQgG2L21TNlKGckrNVtS3zx3ZI83PgO2jshcM4IXk1wzChe0kNtVbO5kA
         Wm/BotxdOfkUOGL5Y4AG/XZBrr/eaGn8KE11BklIibiPrJTu2OrnnV9zuUN/DMm6bbqq
         r63Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594989; x=1798199789;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9EUhOKvM/w5Pn6wViWJYyZc9FgR/M4XiNI2ig7bPc+o=;
        b=pOsjZ5XR28xhhsn2z6mcNEj+3Y9FgjYqEQjTqmUfaktpuDlYcym6FfuOVmvq0C3mQ3
         7ybJ8DkkHqtJMvCAoV2wh4JCWHQBWU87upRqtKZyYnwAYMNZ0sf/tOfY563o4jbMHzfI
         2vGDxObOm4LiPlewAYxZ3iahkS7LbqaPDsYRMe10Ox4h4F+3D0NLPn4C9PhOFGmIgOdv
         ga82eB37RUYtUa2uy5fMn6AFS2F8FpDlyKqFOtGRQJQe/tDr9KMEE4368W13o6tcjYZM
         BI346bMU6lLjXUdnA/dK59gdX0Aazot4xhg20fNzeJS/BwbtFWqEduj+ejL8dWsHsOS4
         EJ+Q==
X-Gm-Message-State: AB4q+uFfgDjEj6A31cA+zpQ/stCRbB7BoKqk9Cg7fIG22BkNW9ywfHdb
	dc8bj53tMUXW1SldCNn3nwls97CmSI64QMpIjeSYrGmY2u4qitqlgw8Qwj85PeU7jzZD6ymNaCx
	DCXrlfSY=
X-Gm-Gg: AZFdTZf6dE9F9OuHk9uyDOlNzPnkfE8ARrMcnS8mi3B05fE3EUXE3t4JaYuLw7Ytx2G
	JI1+/rTal3vVEItcRUR6B873oHn0si6ECHvKyYsLwOdICKiCKmOeGhiN/tpmBkUxrZ9wFkXr+lJ
	IyIX9PLaZ/eNhMCl0sXWlofAkaC2HlDCXxCRnCx6baJP1XJFDm0+9l4Yimk7kc61DfWBVqk9Z2v
	2lDZaHIcGbPVx7SnhZjoXJWYbxrBiQ3GmsFv7RVz382oBrtbjzPwP2k6ewrfI5OvwOQ37kYP1TD
	fZclJRup80esDLHdF7vguQQoT5uwG42yUG2aEb89ayzwlPAlXrGjzvGkKC36O66xgWfvViDls4z
	u1O+HkE6L0W/yOymcblmBRdi5zzTltrX9lqb0II/Ne+/I/yfu5/nLIk9aFCsoV3zoKru2lLSoqz
	SSTj0Z41abPB2GGT76ZbPe0tL94aBd7kJZCd0y9PvYfblTg9nYWgID1DZxBkQyTlZKnKws+kPFc
	Wjh+HJNeNNJqYYW3gIEIS5dg1Sl2qiBERywK3hJVz0CYlYi7u812o/6gbRNu2O1xRmp+v0UxxG2
	BERiRvCggObSDGLdvsfHdxbjFOErzkfTQb7V349x3eaXimB3yb4SEXMRaoLCXhVc/7iKo3vg9dI
	CRJKhtksvKpqdGgiKRvGrzf1MKQGZrMVHb+3ss90fnvaBQpGTZ1PVnmBLC0nEwXH5J5pJC+byUQ
	4lcEqA
X-Received: by 2002:a17:902:e74d:b0:2f5:64dc:6a88 with SMTP id d9443c01a7336-2f56b546fcdmr17766335ad.23.1797594988630;
        Fri, 18 Dec 2026 03:56:28 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:1cfb:def1:920c:6c9e])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm96243415ad.39.2026.12.18.03.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:28 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: kbusch@kernel.org,
	hch@lst.de,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	axboe@kernel.dk,
	linux-kernel@vger.kernel.org
Subject: [PATCH v14] nvme-tcp: stop a queue that never went live
Date: Fri, 18 Dec 2026 20:56:19 +0900
Message-ID: <20261218115619.1417516-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035630_968121_8B71012E 
X-CRM114-Status: GOOD (  19.32  )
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

nvme_tcp_complete_timed_out() stops the queue before it completes a
timed out request, but nvme_tcp_stop_queue_nowait() only stops a queue
that is LIVE.  When the connect or authentication command of a queue
that never went live times out, the socket callbacks and io_work stay
active while completing the request frees the bio holding its payload,
and io_work can then send from the freed bio:

  BUG: KASAN: slab-use-after-free in nvme_tcp_try_send_data+0xc0a/0xf80
  Workqueue: nvme_tcp_wq nvme_tcp_io_work
   nvme_tcp_try_send_data+0xc0a/0xf80
   nvme_tcp_try_send+0x955/0x1060
   nvme_tcp_io_work+0x2e2/0xa30

Track whether a queue was started separately from NVME_TCP_Q_LIVE and
stop it based on that, so that a queue that never went live is shut
down as well.  io_work, the inline send and ->queue_rq() check the new
bit, and the teardown paths sync connect_q and fabrics_q so that no
timeout handler outlives the queue.

Fixes: 236187c4ed19 ("nvme-tcp: fix timeout handler")
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
Changes since v13:
- Shortened the commit log, as Christoph asked.
- Rebased onto nvme-7.5: NVME_TCP_Q_STARTED is bit 6 there, and the
  cancel_work_sync() in nvme_tcp_free_queue() follows the io_cpu
  accounting added by 524994430562.  No functional change.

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
Link: https://lore.kernel.org/linux-nvme/20261212145611.420840-1-yhlee@isslab.korea.ac.kr/ # v13

The full report:

  ==================================================================
  BUG: KASAN: slab-use-after-free in nvme_tcp_try_send_data+0xbfc/0xfe0
  Read of size 8 at addr ffff888008abbe78 by task kworker/0:1H/118

  Workqueue: nvme_tcp_wq nvme_tcp_io_work
  Call Trace:
   <TASK>
   dump_stack_lvl+0x66/0xa0
   print_report+0xd0/0x630
   ? nvme_tcp_try_send_data+0xbfc/0xfe0
   ? __virt_addr_valid+0x209/0x3f0
   ? nvme_tcp_try_send_data+0xbfc/0xfe0
   kasan_report+0xe4/0x120
   ? nvme_tcp_try_send_data+0xbfc/0xfe0
   nvme_tcp_try_send_data+0xbfc/0xfe0
   ? lock_release+0xc6/0x280
   ? __pfx_nvme_tcp_try_send_data+0x10/0x10
   ? _mutex_trylock_nest_lock+0x172/0x310
   nvme_tcp_try_send+0x8c0/0x14b0
   nvme_tcp_io_work+0x2e2/0xa30
   ? __pfx_nvme_tcp_io_work+0x10/0x10
   ? lock_release+0xc6/0x280
   process_one_work+0x917/0x1c40
   ? __pfx_process_one_work+0x10/0x10
   ? lock_acquire+0x18d/0x300
   ? lock_is_held_type+0x8f/0x100
   ? __pfx_nvme_tcp_io_work+0x10/0x10
   worker_thread+0x528/0xeb0
   ? trace_hardirqs_on+0x18/0x160
   ? __kthread_parkme+0xac/0x1f0
   ? __pfx_worker_thread+0x10/0x10
   kthread+0x300/0x400
   ? __pfx_kthread+0x10/0x10
   ret_from_fork+0x52e/0x780
   ? __pfx_ret_from_fork+0x10/0x10
   ? __switch_to+0x572/0xdd0
   ? __pfx_kthread+0x10/0x10
   ret_from_fork_asm+0x1a/0x30
   </TASK>

  Allocated by task 36:
   kasan_save_stack+0x33/0x60
   kasan_save_track+0x14/0x30
   __kasan_slab_alloc+0x6e/0x70
   kmem_cache_alloc_noprof+0x1ca/0x530
   bio_alloc_bioset+0x85e/0x1140
   blk_rq_map_kern+0x3e1/0x700
   __nvme_submit_sync_cmd+0xf1/0x320
   nvmf_connect_io_queue+0x1c7/0x410
   nvme_tcp_start_queue+0x8aa/0x1120
   nvme_tcp_setup_queue_async+0x10f/0x180
   async_run_entry_fn+0x8d/0x370
   process_one_work+0x917/0x1c40
   worker_thread+0x528/0xeb0
   kthread+0x300/0x400
   ret_from_fork+0x52e/0x780
   ret_from_fork_asm+0x1a/0x30

  Freed by task 33:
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
   __irq_exit_rcu+0x153/0x1e0
   irq_exit_rcu+0x9/0x20
   sysvec_apic_timer_interrupt+0x6b/0x80
   asm_sysvec_apic_timer_interrupt+0x1a/0x20

  The buggy address belongs to the object at ffff888008abbe00
   which belongs to the cache bio-184 of size 184
  The buggy address is located 120 bytes inside of
   freed 184-byte region [ffff888008abbe00, ffff888008abbeb8)

  The buggy address belongs to the physical page:
  page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x8abb
  flags: 0x100000000000000(node=0|zone=1)
  page_type: f5(slab)
  raw: 0100000000000000 ffff8880088e5b40 dead000000000122 0000000000000000
  raw: 0000000000000000 0000000000100010 00000000f5000000 0000000000000000
  page dumped because: kasan: bad access detected

  Memory state around the buggy address:
   ffff888008abbd00: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
   ffff888008abbd80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
  >ffff888008abbe00: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                                                                  ^
   ffff888008abbe80: fb fb fb fb fb fb fb fc fc fc fc fc fc fc fc fc
   ffff888008abbf00: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
  ==================================================================

 drivers/nvme/host/tcp.c | 62 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 56 insertions(+), 6 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 66adac88081727..7a6db35e873561 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -119,6 +119,7 @@ enum nvme_tcp_queue_flags {
 	NVME_TCP_Q_IO_CPU_SET	= 3,
 	NVME_TCP_Q_IO_CPU_USER	= 4,
 	NVME_TCP_Q_POLLED	= 5,
+	NVME_TCP_Q_STARTED	= 6,
 };
 
 #define NVME_TCP_OPT_NR_QUEUES(opts) ((opts)->nr_io_queues + \
@@ -476,7 +477,8 @@ static inline void nvme_tcp_queue_request(struct nvme_tcp_request *req,
 	    nvme_tcp_queue_io_cpu(queue) == raw_smp_processor_id() &&
 	    !nvme_tcp_queue_tls(queue) &&
 	    empty && mutex_trylock(&queue->send_mutex)) {
-		nvme_tcp_send_all(queue);
+		if (test_bit(NVME_TCP_Q_STARTED, &queue->flags))
+			nvme_tcp_send_all(queue);
 		mutex_unlock(&queue->send_mutex);
 	}
 
@@ -1531,6 +1533,9 @@ static void nvme_tcp_io_work(struct work_struct *w)
 		container_of(w, struct nvme_tcp_queue, io_work);
 	unsigned long deadline = jiffies + msecs_to_jiffies(1);
 
+	if (!test_bit(NVME_TCP_Q_STARTED, &queue->flags))
+		return;
+
 	do {
 		bool pending = false;
 		bool got_send_mutex = false;
@@ -1618,6 +1623,9 @@ static void nvme_tcp_free_queue(struct nvme_ctrl *nctrl, int qid)
 		nvme_tcp_cpu_queues[nvme_tcp_queue_io_cpu(queue)]--;
 	spin_unlock(&nvme_tcp_cpu_queues_lock);
 
+	/* the last possible io_work: the tag set is already cancelled here */
+	cancel_work_sync(&queue->io_work);
+
 	page_frag_cache_drain(&queue->pf_cache);
 
 	/**
@@ -2416,9 +2424,18 @@ static void nvme_tcp_restore_sock_ops(struct nvme_tcp_queue *queue)
 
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
@@ -2435,7 +2452,9 @@ static void nvme_tcp_stop_queue_nowait(struct nvme_ctrl *nctrl, int qid)
 	spin_unlock(&nvme_tcp_cpu_queues_lock);
 
 	mutex_lock(&queue->queue_lock);
-	if (test_and_clear_bit(NVME_TCP_Q_LIVE, &queue->flags))
+	clear_bit(NVME_TCP_Q_LIVE, &queue->flags);
+	if (test_bit(NVME_TCP_Q_ALLOCATED, &queue->flags) &&
+	    test_and_clear_bit(NVME_TCP_Q_STARTED, &queue->flags))
 		__nvme_tcp_stop_queue(queue);
 	/* Stopping the queue will disable TLS */
 	queue->tls_enabled = false;
@@ -2493,6 +2512,7 @@ static int nvme_tcp_start_queue(struct nvme_ctrl *nctrl, int idx)
 	WRITE_ONCE(queue->wr_enabled, true);
 	nvme_tcp_init_recv_ctx(queue);
 	nvme_tcp_setup_sock_ops(queue);
+	set_bit(NVME_TCP_Q_STARTED, &queue->flags);
 
 	if (idx) {
 		nvme_tcp_set_queue_io_cpu(queue);
@@ -2503,10 +2523,19 @@ static int nvme_tcp_start_queue(struct nvme_ctrl *nctrl, int idx)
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
@@ -2655,10 +2684,12 @@ static int nvme_tcp_setup_io_queues(struct nvme_ctrl *ctrl, unsigned int first,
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
@@ -2758,6 +2789,8 @@ static int nvme_tcp_configure_io_queues(struct nvme_ctrl *ctrl, bool new)
 	nvme_tcp_stop_io_queues(ctrl);
 out_cleanup_connect_q:
 	nvme_cancel_tagset(ctrl);
+	if (ctrl->connect_q)
+		blk_sync_queue(ctrl->connect_q);
 	if (new)
 		nvme_remove_io_tag_set(ctrl);
 out_free_io_queues:
@@ -2808,6 +2841,9 @@ static int nvme_tcp_configure_admin_queue(struct nvme_ctrl *ctrl, bool new)
 	nvme_tcp_stop_queue(ctrl, 0);
 	nvme_cancel_admin_tagset(ctrl);
 out_cleanup_tagset:
+	/* no timeout handler is left for the queue the connect ran on */
+	if (ctrl->fabrics_q)
+		blk_sync_queue(ctrl->fabrics_q);
 	if (new)
 		nvme_remove_admin_tag_set(ctrl);
 out_free_queue:
@@ -2822,6 +2858,9 @@ static void nvme_tcp_teardown_admin_queue(struct nvme_ctrl *ctrl,
 	blk_sync_queue(ctrl->admin_q);
 	nvme_tcp_stop_queue(ctrl, 0);
 	nvme_cancel_admin_tagset(ctrl);
+	/* no timeout handler is left for the queue the connect ran on */
+	if (ctrl->fabrics_q)
+		blk_sync_queue(ctrl->fabrics_q);
 	if (remove) {
 		nvme_unquiesce_admin_queue(ctrl);
 		nvme_remove_admin_tag_set(ctrl);
@@ -2843,6 +2882,9 @@ static void nvme_tcp_teardown_io_queues(struct nvme_ctrl *ctrl,
 	nvme_sync_io_queues(ctrl);
 	nvme_tcp_stop_io_queues(ctrl);
 	nvme_cancel_tagset(ctrl);
+	/* no timeout handler is left for the queues the connects ran on */
+	if (ctrl->connect_q)
+		blk_sync_queue(ctrl->connect_q);
 	if (remove) {
 		nvme_unquiesce_io_queues(ctrl);
 		nvme_remove_io_tag_set(ctrl);
@@ -2967,6 +3009,8 @@ static int nvme_tcp_setup_ctrl(struct nvme_ctrl *ctrl, bool new)
 		nvme_sync_io_queues(ctrl);
 		nvme_tcp_stop_io_queues(ctrl);
 		nvme_cancel_tagset(ctrl);
+		if (ctrl->connect_q)
+			blk_sync_queue(ctrl->connect_q);
 		if (new)
 			nvme_remove_io_tag_set(ctrl);
 		nvme_tcp_free_io_queues(ctrl);
@@ -3324,6 +3368,12 @@ static blk_status_t nvme_tcp_queue_rq(struct blk_mq_hw_ctx *hctx,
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


