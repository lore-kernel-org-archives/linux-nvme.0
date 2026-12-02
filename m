Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74D0606A322
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 13:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xy0kdoRs;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DMfblw1l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rTxDLkOrMdGlYNbUnF85RGbaesso7oupOT8MqkUpoKA=; b=Xy0kdoRsm2NEPd
	MQYHwLbvNWTngFWOStGzu963XZqd/YfHs4XVr9/AT5gx7nPlcAuAwt9qh1fdEUmweunsTn5Q9bOWj
	AMsdRYdzwhu2Ig52kDQ9Jg1EbdBgXnxlxT9V9NIGMaalkfcs73wsBlsAHbL+23qMg9RofsOwv/X43
	tzWiKTbiA/1URhPel5Hj+75m+AeDjVwYPK3ryKvExN8Wbw4PkQgbSFGwX0MX/ii2rZIGiqdjnUDen
	2t8qMyd59AVU7NqPU05uoRn5g/0NIKjsZ4SsKjFy/HRtYAGlWtwrRdOchweQh7rw//MkZMqkWpOEl
	qeKYn3CJHWZvzs5hqf9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkF6-0000000BZU8-0CAb;
	Wed, 02 Dec 2026 13:19:28 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkF3-0000000BZT0-2GiJ
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 13:19:26 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-cde7e8abf9cso5288517a12.0
        for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 05:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1796217564; x=1796822364; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rTxDLkOrMdGlYNbUnF85RGbaesso7oupOT8MqkUpoKA=;
        b=DMfblw1lZp9L5lBR16eMrJMfC7II3gR83kQhE1DEoiF3FiefyeCGfG04hkTRPFNLNZ
         QlalN7wdMRbUPjp+v+JCUr1aYFUWNaiTMehwDvQOgqO5qkGV2B0HJGw+7sP78oVSvxD9
         u+m5pq8/SE/4FJdtfTWIbyBXcsLZhK/5aKVy7z03sQP49qai0M9sL6U5MFDis5+/1WC4
         NEKhkbeie69j40yL4kPV0e5INxW9S+4bKAOfH2SA9TIE7r6gMCxyKXfHwcBbgmXNL/MV
         cP1nRdrn49gvVp6RZpY7kmV8bpcEHRGAP/vheXXtIvj2dL5XwvJoHkU5LLV0OBbEMVot
         aKqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217564; x=1796822364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rTxDLkOrMdGlYNbUnF85RGbaesso7oupOT8MqkUpoKA=;
        b=y5RwSy7H6LJlfBJp6T1GaWgyWO996wUTjmrbqpEsACP6DNig9HEFg/cThuy9czCSPo
         oIZWWjFs+Lpqiln6+E3seT7BObW43KSGewVkl+J2/cxYucb1ucoDFuvocc3U/7tWn37c
         0+wE0FgffMGUvH2AkugKORmzJEXldiaAlapNX/sig2kaOYdmNy72wnwmjRgVtGour4Mx
         DaYv46XWeK2VbzkMbSSwVsOL+1Gs0arZhr1zikKu9F4td0zyWhqhd8pfBHtzdy9f+SqE
         9r+hCwj9UJ0oNGaozEBVRqbDhUpX5WOpuimcnwjD2JdAL/IbXUcMY+0MgxbgBxVfZtkm
         kkNw==
X-Gm-Message-State: APuU4Z9qHHo/ceNJ2MrUjl/sSsXjwblyJrTruy0xlAPAOAwdu8a30XAh
	NjfLKgXDr2a/Tv20wCpEgy1/A//BXIBRByh7tBA82qtywz6h2UMpUv1QlblnAGWKi7s=
X-Gm-Gg: AZFdTZfOoKJGevxTe9BCWcspibYv7fD8tGZY6X347qPz8MOtEl9x0JyE6HVvDqyU6rg
	IR18P/WM2h6KjqO0KiIK0bpy0AwoV02KzdS0aJX6tDyCKn2svZwRuA+PYKLX9lzSNAyzX3ZERd2
	XXXuzNP10iUg+Z6mgTVRyaEmFemH7R97bpETTeOBfwTOpZFuHuVbyRuXotghdIKn4suBA4FFOTC
	1D6QwMmODXO4g3tIIP95UzQCRn2+2ep8r9HtKImg3++fYlreIYfsVCARsUyPso+kA6ETOpPVUqS
	IiTnn+nIm3sRbzvCoKFPAdXKhguSFDsOUUYWZksINbZfUWCMBmiktxaeKqetYF+Q1ERbGLn62ZY
	im8FJQMu+gbEh9d/YjW9Mz0Nr1asfEdqVJ+ReW/KPUqT8a7/PQA2PUO9EZB2PSVsisRF35u7q7B
	tw6LLnGVUJSNn53ZBph7EXoLi8PGFLfn8LHwC5EKf0TFy5xZNTAMIgTV8DnUwHG163KChIBnCYr
	/hnIHaz6ClkwZ1QgMoGi84EKlzLizVSdXA/FJUHlni/DQCsPljJXxYBsjWpTe8nSSKQ/JHXN9eM
	d+H81Hx5snQGRirVRCiR+yr534nwZKkxdN2uPNwRURDHJ2PnE8ZyYkXi7rCA4Zi25djmzhBOKjC
	b9Lk6mohBgymL0HREU8adcHyL3Bez3VEMtUnVuw==
X-Received: by 2002:a17:90b:3148:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b41c8ffa9fmr42652141a91.17.1796217564314;
        Wed, 02 Dec 2026 05:19:24 -0800 (PST)
Received: from localhost.localdomain ([2406:5900:1044:110c:692b:79be:9ef5:6ca5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm64821740a91.3.2026.12.02.05.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:19:24 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/2] nvme-tcp: drop the queue's reference to a timed-out request
Date: Wed,  2 Dec 2026 22:19:08 +0900
Message-ID: <20261202131909.2556796-2-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202131909.2556796-1-yhlee@isslab.korea.ac.kr>
References: <20261202131909.2556796-1-yhlee@isslab.korea.ac.kr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_051925_601777_35026BF9 
X-CRM114-Status: GOOD (  23.17  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvme_tcp_error_recovery() can only move the controller to RESETTING from
NEW or LIVE, so a command that times out while the controller is
CONNECTING is completed in place instead: nvme_tcp_complete_timed_out()
stops the one queue the command was on and ends the request, which frees
its bio.

Stopping the queue cancels io_work but drops none of the queue's own
references to that request.  The queue refers to it as queue->request
while it is being sent, and through send_list or req_list while it waits
its turn; all three are dropped only by the send path, in
nvme_tcp_fetch_request() and nvme_tcp_done_send_req(), and stopping the
queue is what shuts that path down.

The same completion releases the reconnect's freeze wait, so the
controller goes LIVE while that queue is still stopped - NVME_TCP_Q_LIVE
is set only by nvme_tcp_start_queue(), which needs a new connect.
nvme_check_ready() looks at the controller state and not at the queue, so
blk-mq dispatches to the stopped queue, nvme_tcp_queue_request() arms
io_work, and the send path walks the freed bio:

  [   74.380132] BUG: KASAN: slab-use-after-free in nvme_tcp_try_send_data+0xb12/0xd10
  [   74.380204] Read of size 8 at addr ffff888009432b70 by task kworker/0:1H/105
  [   74.380213]
  [   74.380222] CPU: 0 UID: 0 PID: 105 Comm: kworker/0:1H Not tainted 7.4.0-rc4-N1SORC-00743-gb6be37eaaa07 #9 PREEMPT(lazy)
  [   74.380233] Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
  [   74.380240] Workqueue: nvme_tcp_wq nvme_tcp_io_work
  [   74.380256] Call Trace:
  [   74.380261]  <TASK>
  [   74.380266]  dump_stack_lvl+0x53/0x70
  [   74.380305]  print_report+0xd0/0x640
  [   74.380384]  kasan_report+0xce/0x100
  [   74.380405]  nvme_tcp_try_send_data+0xb12/0xd10
  [   74.380459]  nvme_tcp_try_send+0x856/0x1140
  [   74.380491]  nvme_tcp_io_work+0x125/0x720
  [   74.380520]  process_one_work+0x6bb/0x1090
  [   74.380577]  worker_thread+0x45b/0xd10
  [   74.380605]  kthread+0x2c8/0x3b0
  [   74.380635]  ret_from_fork+0x36e/0x5a0
  [   74.380683]  ret_from_fork_asm+0x1a/0x30
  [   74.380695]  </TASK>
  [   74.380698]
  [   74.380700] Allocated by task 135:
  [   74.380706]  kasan_save_stack+0x33/0x60
  [   74.380715]  kasan_save_track+0x14/0x40
  [   74.380724]  __kasan_slab_alloc+0x6e/0x70
  [   74.380732]  kmem_cache_alloc_noprof+0x10e/0x340
  [   74.380740]  bio_alloc_bioset+0x214/0x1130
  [   74.380759]  blkdev_direct_IO+0xd6c/0x1900
  [   74.380769]  blkdev_write_iter+0x756/0xdc0
  [   74.380778]  vfs_write+0x5d2/0xcd0
  [   74.380787]  ksys_write+0xf7/0x1c0
  [   74.380796]  do_syscall_64+0xdf/0x4c0
  [   74.380805]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
  [   74.380812]
  [   74.380814] Freed by task 105:
  [   74.380818]  kasan_save_stack+0x33/0x60
  [   74.380826]  kasan_save_track+0x14/0x40
  [   74.380835]  kasan_save_free_info+0x3b/0x60
  [   74.380842]  __kasan_slab_free+0x57/0x80
  [   74.380850]  kmem_cache_free+0x1b8/0x380
  [   74.380858]  mempool_free+0xbd/0x110
  [   74.380871]  bio_free+0x1ab/0x250
  [   74.380878]  blk_update_request+0x229/0x10e0
  [   74.380886]  blk_mq_end_request+0x48/0x70
  [   74.380894]  nvme_tcp_timeout+0x7d3/0xc20
  [   74.380902]  blk_mq_handle_expired+0x256/0x420
  [   74.380909]  bt_iter+0x24b/0x340
  [   74.380918]  blk_mq_queue_tag_busy_iter+0x587/0x12a0
  [   74.380928]  blk_mq_timeout_work+0x39e/0x4e0
  [   74.380935]  process_one_work+0x6bb/0x1090
  [   74.380943]  worker_thread+0x45b/0xd10
  [   74.380952]  kthread+0x2c8/0x3b0
  [   74.380958]  ret_from_fork+0x36e/0x5a0
  [   74.380964]  ret_from_fork_asm+0x1a/0x30

The queue still refers to the completed request after io_work fails,
so nvme_tcp_fail_request() ends it a second time:

  [   74.383642] Oops: general protection fault, probably for non-canonical address 0xdffffc000000001f: 0000 [#1] SMP KASAN NOPTI
  [   74.693982] KASAN: null-ptr-deref in range [0x00000000000000f8-0x00000000000000ff]
  [   74.703238] CPU: 0 UID: 0 PID: 105 Comm: kworker/0:1H Tainted: G    B               7.4.0-rc4-N1SORC-00743-gb6be37eaaa07 #9 PREEMPT(lazy)
  [   74.705263] Tainted: [B]=BAD_PAGE
  [   74.705896] Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
  [   74.707920] Workqueue: nvme_tcp_wq nvme_tcp_io_work
  [   74.708785] RIP: 0010:blk_mq_complete_request_remote+0xce/0x7d0
  [   74.712738] RSP: 0018:ffffc90000697a78 EFLAGS: 00010203
  [   74.713688] RAX: dffffc0000000000 RBX: ffff888009226740 RCX: 1ffffffff0c15b94
  [   74.715088] RDX: 000000000000001f RSI: 1ffff11001244d08 RDI: 00000000000000fe
  [   74.716498] RBP: 1ffff920000d2f53 R08: 0000000004208060 R09: 1ffff110012064f6
  [   74.717769] R10: ffffc900006975a7 R11: 0000000000000028 R12: 0000000000000000
  [   74.718971] R13: 00000000ffffffe0 R14: ffff8880090e002c R15: 1ffff920000d2f6c
  [   74.720109] FS:  0000000000000000(0000) GS:ffff88811dff1000(0000) knlGS:0000000000000000
  [   74.721514] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
  [   74.722599] CR2: 00000000059e5021 CR3: 0000000009354003 CR4: 0000000000770ef0
  [   74.723869] PKRU: 55555554
  [   74.724361] Call Trace:
  [   74.724801]  <TASK>
  [   74.726775]  nvme_tcp_try_send+0x618/0x1140
  [   74.728929]  nvme_tcp_io_work+0x125/0x720
  [   74.731636]  process_one_work+0x6bb/0x1090
  [   74.736361]  worker_thread+0x45b/0xd10
  [   74.738504]  kthread+0x2c8/0x3b0
  [   74.740811]  ret_from_fork+0x36e/0x5a0
  [   74.743691]  ret_from_fork_asm+0x1a/0x30
  [   74.744374]  </TASK>
  [   74.744840] ---[ end trace 0000000000000000 ]---

The controller is a remote peer.  A target that stops answering for
longer than the command timeout while the association is being
re-established reaches the state above - a LIVE controller dispatching to
a stopped queue - with no help from the host.  The queue is only left
referring to the completed request if the association also dies while
that request is being sent, so the window is narrow.

Drop the queue's references before completing the request.  The
nvme_tcp_stop_queue() call right above has already shut the socket down
and cancel_work_sync()ed io_work under the queue lock, so the only thing
left in the send path is a direct send from .queue_rq; take send_mutex
against that.  send_mutex is valid for as long as the controller is.
This closes the second completion too, which can only reach the request
through the same references.

Fixes: 236187c4ed19 ("nvme-tcp: fix timeout handler")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
 drivers/nvme/host/tcp.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 62a594b8ab9bfa..5320375d6f691f 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -3031,12 +3031,36 @@ static void nvme_tcp_submit_async_event(struct nvme_ctrl *arg)
 	nvme_tcp_queue_request(&ctrl->async_req, true);
 }
 
+/*
+ * Completing the request below frees its bio, but the queue can still refer to
+ * it - as queue->request, or linked on send_list or req_list - and only the
+ * send path drops those, which stopping the queue has just shut down.
+ */
+static void nvme_tcp_drop_queue_ref(struct nvme_tcp_request *req)
+{
+	struct nvme_tcp_queue *queue = req->queue;
+
+	mutex_lock(&queue->send_mutex);
+
+	if (queue->request == req)
+		queue->request = NULL;
+
+	/* a single entry cannot be unlinked from a lockless list */
+	nvme_tcp_process_req_list(queue);
+	if (!list_empty(&req->entry))
+		list_del_init(&req->entry);
+	init_llist_node(&req->lentry);
+
+	mutex_unlock(&queue->send_mutex);
+}
+
 static void nvme_tcp_complete_timed_out(struct request *rq)
 {
 	struct nvme_tcp_request *req = blk_mq_rq_to_pdu(rq);
 	struct nvme_ctrl *ctrl = &req->queue->ctrl->ctrl;
 
 	nvme_tcp_stop_queue(ctrl, nvme_tcp_queue_id(req->queue));
+	nvme_tcp_drop_queue_ref(req);
 	nvmf_complete_timed_out_request(rq);
 }
 
-- 
2.43.0


