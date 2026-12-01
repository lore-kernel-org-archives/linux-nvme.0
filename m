Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 010F6606A31A
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 11:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ylE4y8h2;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hs01t+pA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gRBtnsu3mb5k76icswJDeNdVmiQFX0kJ+GNgiqK7xA8=; b=ylE4y8h2X9xCWI
	t24UapDO7zgFffhOxaXBE4hUDWf+n/oZASY5WrLslGWr5mJEubB254DqT1pvmhlTdaFYYTtP0SggF
	5a0u5d3ObrjRD9i0xgZpJAGaA1DMpocCPMJfuSl+V6PzW9zMWpkWzSNVvqyyNbIxAQuBOoSjlXHm8
	jjZIw10WSnjDUWrR3SydTDSK3i0NbsNfI+OWzQVAC+0zqZ7NDjgVUbTwMfiSvetm5B5D+dZXTF6e8
	IUmMgEfXPh4fmZvW8lAqDXtH9Xr72FAS5YorheD8dT6P5C+46FkURWfOaAmtEPoKSfPfBgb9PUqyu
	G5ilbYj5AMS1+cMOsuug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMCq-00000007d7M-1cYL;
	Tue, 01 Dec 2026 11:39:32 +0000
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMCm-00000007d6U-1CrR
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 11:39:30 +0000
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso5671363a91.3
        for <linux-nvme@lists.infradead.org>; Tue, 01 Dec 2026 03:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1796125167; x=1796729967; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gRBtnsu3mb5k76icswJDeNdVmiQFX0kJ+GNgiqK7xA8=;
        b=hs01t+pAOQeczdtD7H9RuPXCCcmyFehncrZM7aznXFexijxMcPzQdKDLdEFdu9cebQ
         PSP92bMYp23CjgTM/Zd1XC+w5vNAOVicngTHtlMwQi32fi7+RpGe6hktXZmuvxM+18N8
         DCN1V58anZwYMmXtTrWvi6fArnA/jXxLzDLEAd+n2h4xtptzSKh+if1fPwCrP/BXGrr3
         Uer5ok8x+Ayq32EI4p/ncsWLSPWER50sO8W8n03LP1HZ93k4m8lhUmEtHrHWj7eP5ih8
         4OHCvBESwEC0tFNdBRkDTYsLtJ34FB4oc5Vwp6U03HiGV8jtRH+h4+umsDeIIYf95hwj
         D9tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125167; x=1796729967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gRBtnsu3mb5k76icswJDeNdVmiQFX0kJ+GNgiqK7xA8=;
        b=FmUzHv8GBdST18Siv0OxKBh4CFi+AMGIUjxYZLG369DnHnuEQ3P3UsTjYWmSrK7brk
         WxMASw1eJId7BqCiFf/1dFYhNvxNUuy90x/8K2ce+F/rU9twD6cSfquK+wZgvrSLE9B6
         6TfQsf2Hm7zQOtEjRWb/ulUHEr03zYlSmBVtAm5oq4iXYwzO6gJxV9SMIz0hJYFKO1tt
         yJGvMQX1xqqX5T/lVzLHfhnCy9U6A97u35LdikAFEEuE8rzfMoCPrYEtKjI0jfTXLLJj
         LAnLLmCTQC6wxsgpMo5CjHvfGPCTuIaQ02rAhwed1OngW81JCpJsjQHqT11GHh67/FcF
         KSoA==
X-Gm-Message-State: APuU4Z8Gtg1g6v4BkAoQ9dMHR9chYkNPh1abtI8UrFE97Rm9UIRTjhFC
	AMiePZ0xzrhfktfIW5C6ZEKRhhkcbaP5XBIucAsBV/lVH8k8vkv0LGciO6qJJxyYsJ8=
X-Gm-Gg: AZFdTZeVV/SNT5F3DgUE/295o3fUov9SYtDw8LqOW4bDAIK0DkrPIGgR2ndm68LN7/V
	V4KWic8HLEFn1xc2Kz0+Mwnt8311FSTyR6L9N5Fz5eCv5UmoR/AOLlGVzCJHz/7dmGh4pkp2ob3
	/ySlG5C3kawccwFfOaJXDCJM2TX/scWFPVSQiSKxylqCoGEgWakFvF+XGOjqD9lvyr+11AW/NrV
	wun7Rl0QU9qAWZOuedyaOHR3oZnlc3JyKCefjyXLFDX7dMh6oOydHLngKD4AWad4mPghZwOPo+Q
	yxkTjHJuoJu18xFY2u0uZs8iJa2RnEzJQfdEaDJG6c1OWOT/SD8i/dC5AeNbwlG5INvhOrxDPdg
	96MkVgXydOYoHJhX6oor1Qm2WaFW65jcwrPcAMPdUOF7dCQeHCGZQN4SCrO2XMdGrlu3Gwz9Asl
	BzQF1Jx11o9FwWZ5o/rPWCN3qZMvWZjLe+Tb9AoUM6KMt7Y13FXPrQjqVO3+dFqPtcwM/iAwv19
	+AfVqifRJTRGpUXhQ5L4dopIqcKzytweICQdFM0GLmLUkns9nB9xUnEiBE34odN1efrGohZNLq6
	eLQAPTYuaFJBz6IrHTIiOoUXxgNa4q1NQyWvfmGlcE1nr/s+KCwh9dP9qzOH9JaX6L+W1pvBbDD
	qZmwEPvpYk1n1yLuQE3SFzWa3RkYA8EUw17cFkA==
X-Received: by 2002:a17:90b:3d92:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b41c8de8d7mr32792643a91.18.1796125166661;
        Tue, 01 Dec 2026 03:39:26 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:1c6a:9ff2:e8ec:1ba8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b50234fb25sm14224364a91.2.2026.12.01.03.39.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:39:26 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] nvme-tcp: do not refer to a timed-out request after completing it
Date: Tue,  1 Dec 2026 20:39:16 +0900
Message-ID: <20261201113916.2322397-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130104426.2140231-1-yhlee@isslab.korea.ac.kr>
References: <20261130104426.2140231-1-yhlee@isslab.korea.ac.kr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_033928_440353_13A0AA79 
X-CRM114-Status: GOOD (  31.04  )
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

When a command times out while the controller is not LIVE, error
recovery is not an option: nvme_tcp_error_recovery() can only move the
controller to RESETTING from NEW or LIVE, so from CONNECTING it returns
without doing anything and no teardown runs.  nvme_tcp_timeout()
therefore completes the command itself.  nvme_tcp_complete_timed_out()
stops the one queue the command was on and ends the request, which
frees its bio.

Stopping the queue cancels io_work, but it does not drop the queue's
own references to that request.  The queue refers to a request as
queue->request while it is being sent, and through its send_list or
req_list while the request waits its turn.  All three are dropped only
by the send path itself, in nvme_tcp_fetch_request() and
nvme_tcp_done_send_req(), and stopping the queue is what shuts that
path down, so the references outlive the completion.

The same completion releases the reconnect's freeze wait, so the
controller is switched to LIVE while that queue is still stopped:
NVME_TCP_Q_LIVE is set only by nvme_tcp_start_queue(), which needs a
new connect.  nvme_check_ready() lets a command through as soon as the
controller state is LIVE without looking at the queue, so blk-mq
dispatches to the stopped queue, nvme_tcp_queue_request() arms io_work
again, and the send path walks the bio that was freed:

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
re-established is enough to reach the state above - a LIVE controller
dispatching to a stopped queue - with no help from the host; that much
was measured with a namespace whose completions were delayed past the
timeout.  The queue is only left referring to the completed request if
the association also dies while that request is being sent, which had
to be forced to reproduce it, so the window is narrow.  Both halves
are on the wire side of the host.

The queue's send references are not the only way back to the request.
nvmf_complete_timed_out_request() ends it with
blk_mq_complete_request(), which does not go through
nvme_try_complete_req() - the only place the host advances
nvme_req(rq)->genctr - so the command id of the completed request is
still live in the tagset and still resolves.  nvme_find_rq() accepts
it on the generation alone and nvme_cid_to_rq() checks nothing at all,
and the receive side is still open: SHUT_RD does not discard what the
socket has already received, the read_sock() path does not look at the
shutdown state, and nvme_tcp_io_work() calls nvme_tcp_try_recv()
without testing whether the queue is live, unlike nvme_tcp_poll().  The
dispatch above arms can therefore hand bytes that arrived before the
stop to nvme_tcp_recv_skb(), which resolves them back onto the request
that was just completed - a second completion from
nvme_tcp_process_nvme_cqe(), or a write into the freed bio from
nvme_tcp_recv_data().  That route has not been reproduced as a crash:
holding bytes unread past the stop also makes the reconnect's freeze
wait expire, so the controller never reaches LIVE and nothing is
dispatched to the stopped queue.  That the command id still resolves to
the completed request was measured directly, through both lookups.

Drop the queue's send references to the request before completing it.
The nvme_tcp_stop_queue() call right above has already shut the socket
down and cancel_work_sync()ed io_work under the queue lock, so the only
thing left that can be in the send path is a direct send from
.queue_rq; take send_mutex against that.  send_mutex is initialized in
nvme_tcp_init_queue() and destroyed in nvme_tcp_exit_queue(), so it is
valid for as long as the controller is.

And stop receiving on a queue that is being stopped, by clearing
rd_enabled in __nvme_tcp_stop_queue() - the flag nvme_tcp_recv_skb()
already tests - next to the shutdown and the cancel_work_sync() it
belongs with, so that no command id is resolved against a request the
caller is about to end.  nvme_tcp_start_queue() sets the flag again,
next to nvme_tcp_init_recv_ctx(), on the next connect, so the two are
paired and a live queue is untouched.

Clearing it there rather than in nvme_tcp_stop_queue_nowait() leaves
one case open deliberately.  A queue that never reached
NVME_TCP_Q_LIVE is not stopped at all - __nvme_tcp_stop_queue() is not
called for it - so its receive stays on.  The only commands on such a
queue are the fabrics Connect and, where in-band authentication is
negotiated, the auth exchange, which runs inside
nvmf_connect_admin_queue() before the queue is made live.  The auth
commands carry NVME_SUBMIT_RETRY and nvme_check_ready() admits them on
a connecting controller, so they are re-dispatched to that same queue,
whose socket is still healthy precisely because nothing shut it down.
Turning the receive off there would drop the reply to every retry and
fail a connect that recovers today.  That is not a prediction.  An
earlier form of this change cleared the flag in
nvme_tcp_stop_queue_nowait(), outside the NVME_TCP_Q_LIVE test, and
carrying this audit further onto the queues that never go live showed
what that costs: with one authentication reply abandoned by the
target, the connect took three full command timeouts and then failed
outright, where the same test without the change recovers on the first
timeout and comes up authenticated.  Clearing the flag in the teardown
instead keeps that recovery and still covers every queue that was ever
live.

What the open case leaves behind is a state, not a demonstrated
use-after-free, and it is worth being plain about which.  Under the
stimulus that holds bytes unread past the stop, 27 of the 46 timeout
completions in a run still end on a queue that is allowed to read
them, and all 27 are the fabrics Connect of a queue that never went
live.  Across every run measured without this change - 710 such
completions - no receive ever resolved a command id onto a request
that was no longer in flight, and KASAN stayed quiet.  Connect is
answered by a capsule response that carries no data, so
nvme_tcp_recv_data(), the only place that writes through the bio the
completion freed, cannot be reached for it; a second completion is
the worst that is left.  When the connect does give up,
nvme_tcp_start_queue()'s own error path calls __nvme_tcp_stop_queue(),
measured 1.673 ms after the completion, and the clear above runs
there too.

Fixes: 236187c4ed19 ("nvme-tcp: fix timeout handler")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
Changes since v2:
- v2 cleared queue->rd_enabled in nvme_tcp_stop_queue_nowait(), outside
  the NVME_TCP_Q_LIVE test, so it also applied to a queue that had
  never been live.  A queue in that state is where in-band
  authentication runs, and auth commands are retried onto it, so v2
  dropped the reply to every retry and turned a connect that recovers
  on one command timeout into three timeouts and a failure.  Measured
  on the same kernel with one authentication reply abandoned by the
  target: without the patch and with v1, one timeout, 10.1 s,
  authenticated, connect returns 0; with v2, three timeouts, 30.2 s,
  authentication failed, connect returns 1 and no device appears.
- v3 moves that clear into __nvme_tcp_stop_queue(), next to the socket
  shutdown and cancel_work_sync() it belongs with, which is inside the
  NVME_TCP_Q_LIVE test.  Authentication recovers again - one timeout,
  10.1 s, authenticated, connect returns 0 - and the receive side is
  still closed for every queue that was ever live: with the stimulus
  that holds an I/O queue's socket through a reconnect, the state v2
  removed goes from 128 of 128 timeout completions to 0, as it did
  under v2.
- The case now left open is described in the changelog above, with what
  was measured for it.
- nvme_tcp_drop_queue_ref() and the send-side half of the fix are
  unchanged from v1 and v2.
- Rebased on 7cd8495c0f16; checkpatch --strict clean; 54 of 54
  functional checks pass across mainline, 7.3.6 and 6.12.118 with and
  without the patch.

 drivers/nvme/host/tcp.c | 46 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 62a594b8ab9bfa..db73adbb1a4700 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -2283,6 +2283,18 @@ static void nvme_tcp_restore_sock_ops(struct nvme_tcp_queue *queue)
 
 static void __nvme_tcp_stop_queue(struct nvme_tcp_queue *queue)
 {
+	/*
+	 * Stop receiving before the socket goes down.  SHUT_RD below does
+	 * not discard what the socket has already received, and the receive
+	 * path nvme-tcp uses - read_sock() - does not look at the shutdown
+	 * state, so residual bytes stay readable; rd_enabled is what keeps
+	 * nvme_tcp_recv_skb() from consuming them.  Clearing it before the
+	 * cancel_work_sync() below means neither the io_work that is running
+	 * now nor one armed while this runs can resolve a command id against
+	 * a request the caller is about to end.  nvme_tcp_start_queue() sets
+	 * it again, next to the receive context, on the next connect.
+	 */
+	queue->rd_enabled = false;
 	kernel_sock_shutdown(queue->sock, SHUT_RDWR);
 	nvme_tcp_restore_sock_ops(queue);
 	cancel_work_sync(&queue->io_work);
@@ -3031,12 +3043,46 @@ static void nvme_tcp_submit_async_event(struct nvme_ctrl *arg)
 	nvme_tcp_queue_request(&ctrl->async_req, true);
 }
 
+/*
+ * The timeout handler below completes the request itself, which ends it and
+ * frees its bio.  The queue the request was being sent on can still hold a
+ * reference to it: as queue->request if a send was in progress, or linked on
+ * the queue's send_list or req_list if it was waiting its turn.  Stopping the
+ * queue cancels io_work but drops none of those references, and nothing else
+ * drops them either - only the send path does, and that is what was just shut
+ * down.  If the queue is handed work again the send path picks the request up
+ * and walks the bio this completion is about to free.
+ *
+ * Drop the queue's references to the request before completing it.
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
+	/*
+	 * req_list is a lockless list, so a single entry cannot be removed
+	 * from it; splice it onto send_list first, as the send path does.
+	 */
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


