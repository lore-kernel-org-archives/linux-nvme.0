Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FBC606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 12:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pKgtqr2N;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E/fW52Uv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=m0yFHbB/6yWKVGxoyKXwpghK1P7FBZyUVoAwmJnYRm4=; b=pKgtqr2NWtABGOwf2cS+85ePmS
	nlWqFQKw7sDnJcDaTIU77G5tT8Gv8PZ9j59xYhZaTJW6y5FyUXqeMjxmfxUI/rkOZdBdbub+Z5tqe
	Ak/LGBkNarJenTLrHZS0UgcUw8Aw43S1D2hrQSyg4NGSDY5LEAqXPtqzfbwjhz9g8FWDsf+4l2D/2
	Z09z4UY19wYbE5bXDKmaUcLFV6KaPBp3SCObofO4QBY/F7UjPrSD2KDHLPIlbvw+SAbf2l+qGvIfP
	Bgf4jgfi5TBiHQyc6S54IB/haKjlCXsQmTpz5bPl9pOtfAODa3DBdBV2es6hkfLAVwQ1pLfLgkKBO
	KiBtE3Cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMPl-000000033fW-2agA;
	Sat, 12 Dec 2026 12:41:25 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMPh-000000033eg-0lNj
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 12:41:23 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so157731a91.0
        for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 04:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1797079279; x=1797684079; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m0yFHbB/6yWKVGxoyKXwpghK1P7FBZyUVoAwmJnYRm4=;
        b=E/fW52UvnACrpI5tG/IfP14syIKUUMLXoQVeOH3XmgpMTkEOedNeCWMZ/zrm5Qerwq
         hkG61pAZcYKFHjkmVV65JcvRcXX/pRHdQg4/fv3kINURySPHGQDGoM6Rt8iR9kk9EvJH
         9YL/WTGvG5kXJjUwAjfwigBgNgstlkY6tGaxy+xb/wPL79TMNNzMYn1CFh0nX6cVXwdY
         OI5uuMXBUgYAfM+nrAl5t5DCiEbCLfVySBtn3kfWRmQDo9C79GyK/R7l8oPm54up/VaY
         PCGZ+PpK+JFNsgrdar6Y2zGsAwG2SFwr5LmFUsAdtZg5s1A78gYFtrzJlrRphRD+D/a3
         Q11g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079279; x=1797684079;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m0yFHbB/6yWKVGxoyKXwpghK1P7FBZyUVoAwmJnYRm4=;
        b=UFcnPwGAdjES7pCwQLmKOM7kdn2KidK8EDIR0oc97XVtC2it5PyKNS2fu5mtsnYQRr
         7en92JJkagMaBOfHnwDFoxzBJ/S0JqoP+JKdfaXKzGVQa97UD3ZAEYmj7drUgS+r/HPU
         wHmbaYup26Q18iR4fYPwGHvXeJcSOPx93BrMebOZJoFN6rAPFCqAMP8TZDfdkEbBeg6b
         Vu4RPokcT0gH+bGItkRZvwzdPY2P4bQ4BdR6YLU6+xwokq2fBzlNelb3BsRIxQj68UZP
         c1L3YnfB9jSHPsoTBBG+X1rasvDawwU2jEjg4XUTqMMlgCY8WYhuPJmMRyu1SdJjM6hw
         2NVQ==
X-Gm-Message-State: AB4q+uHMPLMWC48BlaKSOfV6l9l8/2ERM5LI2TWQkyEGL8WrPhY7rt16
	+NZtC8LuMqbw9pqq6LgxPJX05MUc8lKCwaC6jij8b1Lx009fPY5b1qhhapHo/2OYOOg=
X-Gm-Gg: AZFdTZcpU2aJ8vLuMRf2+erxrYuaYgMLaPFzg9HVrzJU0F7/dCyxJvgG0ziuVb7t35/
	ye6YTsEEyxFvU36xSVRiBCCWZ5LEeC11RCQJVHOuwE/eqIoxjyehzgjb//r37K4LJGQ0lbz7sAu
	5EcYXstMTDBUrE7rlqrnUpdzYpgIWyFPegtInBtHUsCAU6wiurFYmlrEiLBdCi7ofLJ6DvLb/HE
	jn41/B9DjBhcNcFVJkShRyIsTNwgG4vVYX0pQQcEen92OnvD8cyru+4ObtthmwbF7cQcFTK5bo2
	AOjqFN1cgefLgpFW3HEMO8LkaPUQjEnoEk/BbNQJ65wxhrBQEVFk6xJFyuw5khvSqJ3zDkHUX7V
	X3vdvywhxLjT9pzGLNDVe+tFpNxLfxVmCpKK5NY2Otwqrs/JrzhqV2mYlOgbO01QCaPuGifj28p
	Lx7HjN/5MCDODrvphVFVSJT0vFkH+xQy5fTmcX6NtTKoh1fZn8QU+R04cWBzvSRyNpprF+3JJi3
	Tg4jTHMCSZVTow/qtOz9oszz4vV3x9kkEK/QkqmTg5xqptECbNuz0av1l4xc07f1NlodAq+K3fE
	538ySo+WIkRbtKP9/L6P0IgmVPMvIJfEmQDTF7I86yG8AFje1imVkRttAn3pSbjomvh8CFUFkZb
	vyvAMu3iib52X/wIu+lepCPBpR7X3GyXaPEL/bw==
X-Received: by 2002:a17:90b:3f43:b0:3b7:e593:a19c with SMTP id 98e67ed59e1d1-3b8ea004255mr547528a91.37.1797079279049;
        Sat, 12 Dec 2026 04:41:19 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:c5d0:1cb6:12ad:926d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf343cfesm8085321a91.3.2026.12.12.04.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:41:18 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: kbusch@kernel.org,
	hch@lst.de,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	axboe@kernel.dk,
	linux-kernel@vger.kernel.org
Subject: [PATCH v12] nvme-tcp: stop a queue that never went live
Date: Sat, 12 Dec 2026 21:41:10 +0900
Message-ID: <20261212124110.355936-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_044121_334078_90567E6D 
X-CRM114-Status: GOOD (  26.43  )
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
  Read of size 8 at addr ffff888008afbf78 by task kworker/0:1H/119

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

  Allocated by task 43:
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

  Freed by task 0:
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

  The buggy address belongs to the object at ffff888008afbf00
   which belongs to the cache bio-184 of size 184
  The buggy address is located 120 bytes inside of
   freed 184-byte region [ffff888008afbf00, ffff888008afbfb8)

  The buggy address belongs to the physical page:
  page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x8afb
  flags: 0x100000000000000(node=0|zone=1)
  page_type: f5(slab)
  raw: 0100000000000000 ffff888008a57a00 dead000000000122 0000000000000000
  raw: 0000000000000000 0000000000100010 00000000f5000000 0000000000000000
  page dumped because: kasan: bad access detected

  Memory state around the buggy address:
   ffff888008afbe00: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
   ffff888008afbe80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
  >ffff888008afbf00: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                                                                  ^
   ffff888008afbf80: fb fb fb fb fb fb fb fc fc fc fc fc fc fc fc fc
   ffff888008afc000: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  ==================================================================

Keep the queue's started state separately from NVME_TCP_Q_LIVE: set it
in nvme_tcp_start_queue() before the connect command goes out, and run
__nvme_tcp_stop_queue() on a test_and_clear of it, so that the socket is
shut down and io_work cancelled whether or not the queue ever went live.
The connect's success then sets NVME_TCP_Q_LIVE under queue_lock only if
the started bit survived, so that a queue a handler has just stopped is
not raised.

The stop also has to make the two paths it cannot cancel let go. It
clears rd_enabled under the socket lock, which the poll path holds while
it receives, and it flushes send_mutex after clearing the started bit,
which pairs with the started test that the inline send in
nvme_tcp_queue_request() now does while holding that mutex: either the
send runs first and the stop waits for it, or it finds the queue
stopped. io_work and nvme_tcp_queue_rq() bail out on a stopped queue,
the latter with nvme_host_path_error(), so that a retried authentication
command is not linked onto it and the controller can still reconnect.
nvme_tcp_free_queue() cancels io_work once more: the tag set is already
cancelled by the time it runs, so that is the last point where a
dispatch that raced the stop, or an async event on the admin queue, can
have queued it again.

Finally, sync connect_q and fabrics_q before the queues they dispatch to
are freed. Those are the queues the connect and authentication commands
run on, and nvme_cancel_admin_tagset() and nvme_cancel_tagset() wait for
the completions but not for the timeout work itself, which dereferences
queue->sock while it stops the queue.

Fixes: 236187c4ed19 ("nvme-tcp: fix timeout handler")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
Changes since v10:

- Retitled.  v10 was "nvme-tcp: do not use a timed-out request after
  completing it".

- Different fix.  v10 unlinked the timed-out request from the queue and
  taught the send and receive paths to step over it.  This version
  instead makes the stop that nvme_tcp_complete_timed_out() already
  does work on a queue that never went live, so there is nothing left
  for those paths to step over: the socket is down, io_work is
  cancelled and no sender is inside the queue by the time the request
  is completed.  The request itself is completed exactly as before.

- Dropped Fixes: e4fdb2b167ed ("nvme: increment request genctr on
  completion").  That tag went with v10's early retire of the command
  id, which this version does not do.

- Based on nvme-7.4.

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

 drivers/nvme/host/tcp.c | 51 ++++++++++++++++++++++++++++++++++++-----
 1 file changed, 45 insertions(+), 6 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 8a5040b3cb7ac8..1d227fbe0d5aa4 100644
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
@@ -2368,9 +2388,16 @@ static int nvme_tcp_start_queue(struct nvme_ctrl *nctrl, int idx)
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
+		if (test_and_clear_bit(NVME_TCP_Q_STARTED, &queue->flags))
 			__nvme_tcp_stop_queue(queue);
 		dev_err(nctrl->device,
 			"failed to connect queue: %d ret=%d\n", idx, ret);
@@ -2405,6 +2432,9 @@ static void nvme_tcp_stop_io_queues(struct nvme_ctrl *ctrl)
 		nvme_tcp_stop_queue_nowait(ctrl, i);
 	for (i = 1; i < ctrl->queue_count; i++)
 		nvme_tcp_wait_queue(ctrl, i);
+	/* no timeout handler is left for the queues the connects ran on */
+	if (ctrl->connect_q)
+		blk_sync_queue(ctrl->connect_q);
 }
 
 static int nvme_tcp_alloc_admin_queue(struct nvme_ctrl *ctrl)
@@ -2520,10 +2550,12 @@ static int nvme_tcp_setup_io_queues(struct nvme_ctrl *ctrl, unsigned int first,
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
@@ -2673,6 +2705,9 @@ static int nvme_tcp_configure_admin_queue(struct nvme_ctrl *ctrl, bool new)
 	nvme_tcp_stop_queue(ctrl, 0);
 	nvme_cancel_admin_tagset(ctrl);
 out_cleanup_tagset:
+	/* no timeout handler is left for the queue the connect ran on */
+	if (ctrl->fabrics_q)
+		blk_sync_queue(ctrl->fabrics_q);
 	if (new)
 		nvme_remove_admin_tag_set(ctrl);
 out_free_queue:
@@ -2685,6 +2720,8 @@ static void nvme_tcp_teardown_admin_queue(struct nvme_ctrl *ctrl,
 {
 	nvme_quiesce_admin_queue(ctrl);
 	blk_sync_queue(ctrl->admin_q);
+	if (ctrl->fabrics_q)
+		blk_sync_queue(ctrl->fabrics_q);
 	nvme_tcp_stop_queue(ctrl, 0);
 	nvme_cancel_admin_tagset(ctrl);
 	if (remove) {
@@ -3174,6 +3211,8 @@ static blk_status_t nvme_tcp_queue_rq(struct blk_mq_hw_ctx *hctx,
 
 	if (!nvme_check_ready(&queue->ctrl->ctrl, rq, queue_ready))
 		return nvme_fail_nonready_command(&queue->ctrl->ctrl, rq);
+	if (unlikely(!test_bit(NVME_TCP_Q_STARTED, &queue->flags)))
+		return nvme_host_path_error(rq);
 
 	ret = nvme_tcp_setup_cmd_pdu(ns, rq);
 	if (unlikely(ret))
-- 
2.43.0


