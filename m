Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983DF606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 13:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4j8QEbT3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=YwfGb2aj;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ze15gbaD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jaxEm6A2Lz3Z1LvSzEmhrov7ju9LzNrxeWicKFrJCug=; b=4j8QEbT3Z11j5U
	qEo39S3osR4KACxzB+UoCxCkuXLwoUbpqwiwWo3C7CC6OWGIjTl83U+NFAGWIGsVZ/fi6aJP9rE5G
	w/7QqLfFUdPn6Y5ztcdKGOV6Ppp/0kOcHAFkzaDwhvjCD5i6xbw2id7hb6H3X4hXMUwrcR1vFeG9B
	YSeLx1rwcVto+kZ1eT5HMTPWCFrRgZ46uVxnZc9vnv4zL1FiXH82/Xu4fvlnIwgg0LpP0Tqm+WT2L
	uPkwGmYcoyD2QbHGRxVI9LfFw8m5Dgz/YrVqK9omUfFHGjXUuYzi5w4vWe6zhFuQDCHTG2AQ52KTy
	kjzH8GPdyGK3W7ChbplA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkFD-0000000BZWo-1FMm;
	Wed, 02 Dec 2026 13:19:35 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkFC-0000000BZWc-1Xkz
	for linux-nvme@bombadil.infradead.org;
	Wed, 02 Dec 2026 13:19:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=jaxEm6A2Lz3Z1LvSzEmhrov7ju9LzNrxeWicKFrJCug=; b=YwfGb2ajgxbhlOcRyWwh8wWuoK
	eqpQ0JnWlHULmLxDd+BLcqcEprDjgRcS2gcC5BgS9H3A5UOts7ptH/xbGV9xavobAD25Rk3kM34of
	2o+Nv0F7lRRlbvzzN1tgZEd2v0lfjgnR5FGt0KK724A7+/f1A1WjKpvGwdRucPYJg6odU12h+El5r
	uOOA8gRBSG4ZyyEmEr5zmxga8s9BLxam0dkJFlirdqE238nct3IzJGOjghlgB0Wl+RF5MVZAQUIoL
	E2CGsrra/zr4+veGL9KjVJcxHCnhWY+IgJKWRJDWqRDG1CXKBGOkBbCEecbF3x/ivZNKzO0ebfBce
	GqbjMkmg==;
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkF8-0000000CJG2-20UT
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 13:19:33 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-cde84cb8803so4014738a12.1
        for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 05:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1796217567; x=1796822367; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jaxEm6A2Lz3Z1LvSzEmhrov7ju9LzNrxeWicKFrJCug=;
        b=Ze15gbaDavAtNhCTMIdkG9pfJWBTgwdtZUy+u896YrCdA68gQs6gBSdLg20weshmz6
         TlUORQl2BvotFJKjj4oDgwYcOiirOVDt6EkwwkOd4lXsNH6BBF7+e8BJyrOr4ltXZmPr
         8WlqX02YjwBeLnSZl/KyXNsFyE5zg7OruNMDNKTHHbqoFCbRe+RQHjsl507sytlHEKnc
         NkwFXZvqpiq8CeulSMANDJF1TJ3Pq27/bYtS6bTroQaCWIpz9z5F6zarN4bun5OMeC6P
         csKDR1apaVbVUCbuDZ7g0ztDh2RiLZNZQCs4FSnUs9+RPRImBzefvenARsUP4HMsMh1+
         fatQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217567; x=1796822367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jaxEm6A2Lz3Z1LvSzEmhrov7ju9LzNrxeWicKFrJCug=;
        b=tUo8QYnM67R6wGRfgJ6S10aIgA3fToaVQf8sx7tm+M8fkweyyFNqcIomqrOgfwxJ7k
         Aiak2ObHtq2AeW6YrmGBK1yLDywRSe5MvawvmSEzaiE4nvBWNsm9dX5JmV6sF5hzeVWr
         NvsbvEo9XNzWVAkIhlG9oTjp0zAQ72j3P4VXqOKtz/MggjM78NV5+1rPlsmUOiWIHwiF
         7fwHPAMyMtBhoEx0qE6nzea7s0TkkAFINSJ8im8Zu7bXsB3Avm5lx22dPkvN7OEvr9vj
         I8L/lNVblqLVsYWtlb8921Jm5LRkNkREvxSfvnaGlpQwIwPBdjB95G/+VuyDFwYO+ii1
         XLNQ==
X-Gm-Message-State: APuU4Z8d1k65rYb/g9fRjoIuJPq0SRMtUo1t/11P5EkEatWiWlavjK5Q
	gAArQVnb/nK30VkX4sd7HM/APw66kN52adIgqFYucOJM3PaRpf19JxYzlBy9sRkBBbc=
X-Gm-Gg: AZFdTZcbXr6rQVQkX0ROBIl8E2YuofuvVP3GgxQFKu686h5ctFs+5BUB7BGd/1zlYsa
	jLXnGv1/0TNQp15gkWRPQdaF0moOI3klFhRmaDo9AmTmlDucJIqGGaovxfl0d+bxusz5ySwgsaw
	ykKcQsYZFWIqDrUaM5PF4p963uZ1+vBm8kGL0HpZKTUmkjN0wUcTUPszbW552rVSt1gG9KfQic3
	dr1XRx1PiD5pBzrsUs94/BMqFwYyrGZ90QxIlyePG6XfWZAKUUTH2eFwosD8e8do+0uYTSj9VEp
	8oSHjPIkiIQDNsYsbqTCHpgW7cfWGV4qxj/E/AIl6FnpxA5WHSmwVBnVjMumlHzi/WLKASfMmRr
	dFaAhLQvJfmkylv7AiPlMYcRTk/oMPLe9q8arXAVDUQwlpcNUb9cKvmRzTwQ+941ZelpNcojfRt
	wr4Tc7f3Tnc0Z7O+hDK9LaxYDkUC10AD183mi96zyygWEzNnbmUf/S8mzvJ/Iz3PFoTuy8V51wL
	7sEAB1puztKEXPDkQyTVgVQYX1fC4TiDftRN18pThj8lMVaXtQf7OohApd/4B5wLNubB6vycjie
	+gXbYnslOUwrp1NWjlkLDgCPx8oucFL/WdvK7dRslKsYXBAPWWCj8VBRv2wIpuQ9/EFj8aWE3Vw
	j3fCtpMfBg39gnsJ4q8ypnfyUoKlu55HWaJOL2Q==
X-Received: by 2002:a17:90a:e7d0:b0:3ac:929e:691 with SMTP id 98e67ed59e1d1-3b41c8d5a52mr38628593a91.17.1796217566697;
        Wed, 02 Dec 2026 05:19:26 -0800 (PST)
Received: from localhost.localdomain ([2406:5900:1044:110c:692b:79be:9ef5:6ca5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm64821740a91.3.2026.12.02.05.19.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:19:26 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/2] nvme-fabrics: do not leave a timed-out command's id resolvable
Date: Wed,  2 Dec 2026 22:19:09 +0900
Message-ID: <20261202131909.2556796-3-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202131909.2556796-1-yhlee@isslab.korea.ac.kr>
References: <20261202131909.2556796-1-yhlee@isslab.korea.ac.kr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_131930_675980_4B079386 
X-CRM114-Status: GOOD (  25.50  )
X-Spam-Score: 0.9 (/)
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

nvmf_complete_timed_out_request() ends the request with
blk_mq_complete_request() and not through nvme_try_complete_req(), which
is the only place the host advances the generation counter that
nvme_find_rq() checks against an incoming command id.  The id goes back
to the tagset while the controller may still answer it, so the next PDU
the transport receives for that id resolves onto a request that is no
longer in flight.

Stopping the queue first is not a barrier.  SHUT_RD does not discard what
the socket has already received, and read_sock() does not look at the
shutdown state.  A queue that never went live is not stopped at all:
in-band authentication runs inside nvmf_connect_admin_queue() before
NVME_TCP_Q_LIVE is set, and nvme_tcp_stop_queue_nowait() reaches
__nvme_tcp_stop_queue() only if test_and_clear_bit(NVME_TCP_Q_LIVE)
succeeds, so such a queue keeps a healthy socket and a running io_work
until the next connect attempt.

One response for the abandoned id is enough.  With the preceding patch
applied, a capsule response for it resolves onto the request and
completes it a second time:

  [   16.906252] Oops: general protection fault, probably for non-canonical address 0xdffffc0000000031: 0000 [#1] SMP KASAN NOPTI
  [   16.916384] KASAN: null-ptr-deref in range [0x0000000000000188-0x000000000000018f]
  [   16.917528] CPU: 1 UID: 0 PID: 26 Comm: kworker/1:0H Not tainted 7.4.0-rc4-N1SKR3-00743-g4236649415e0-dirty #37 PREEMPT(lazy)
  [   16.919364] Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
  [   16.921368] Workqueue: nvme_tcp_wq nvme_tcp_io_work
  [   16.922203] RIP: 0010:blk_mq_complete_request_remote+0xce/0x800
  [   16.923119] Code: c1 ea 03 80 3c 02 00 0f 85 05 06 00 00 48 b8 00 00 00 00 00 fc ff df 4c 8b 63 10 49 8d bc 24 8e 01 00 00 48 89 fa 48 c1 ea 03 <0f> b6 14 02 48 89 f8 83 e0 07 83 c0 01 38 d0 7c 08 84 d2 0f 85 61
  [   16.925806] RSP: 0018:ffffc900001bf7c8 EFLAGS: 00010203
  [   16.926596] RAX: dffffc0000000000 RBX: ffff88800b8cc000 RCX: 1ffff11001719821
  [   16.927735] RDX: 0000000000000031 RSI: ffff88800b8cc000 RDI: 000000000000018e
  [   16.928856] RBP: 1ffff92000037efd R08: 0000000000000001 R09: 0000000000000000
  [   16.929917] R10: ffffc900001bf65f R11: 0000000000008000 R12: 0000000000000000
  [   16.930980] R13: dffffc0000000000 R14: ffff88800bae7000 R15: 0000000000000018
  [   16.932048] FS:  0000000000000000(0000) GS:ffff88811d763000(0000) knlGS:0000000000000000
  [   16.933266] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
  [   16.934127] CR2: 00000000004474b0 CR3: 000000000985c002 CR4: 0000000000770ef0
  [   16.935201] PKRU: 55555554
  [   16.935621] Call Trace:
  [   16.936009]  <TASK>
  [   16.936352]  ? __asan_memcpy+0x3c/0x60
  [   16.936953]  ? __pfx_blk_mq_complete_request_remote+0x10/0x10
  [   16.937818]  nvme_tcp_recv_skb+0x7f8/0x60b0
  [   16.938551]  ? __pfx_nvme_tcp_recv_skb+0x10/0x10
  [   16.939200]  __tcp_read_sock+0x1ab/0x810
  [   16.939727]  ? __pfx_nvme_tcp_recv_skb+0x10/0x10
  [   16.940340]  ? __pfx___tcp_read_sock+0x10/0x10
  [   16.940930]  ? __local_bh_enable_ip+0xa7/0x120
  [   16.941523]  ? lockdep_hardirqs_on_prepare+0xdc/0x190
  [   16.942182]  nvme_tcp_try_recv+0x15f/0x520
  [   16.942723]  ? __pfx_nvme_tcp_try_recv+0x10/0x10
  [   16.943374]  ? reacquire_held_locks+0xdd/0x200
  [   16.944013]  nvme_tcp_io_work+0x320/0x730
  [   16.944630]  ? __pfx_nvme_tcp_io_work+0x10/0x10
  [   16.945281]  ? lock_release+0xc6/0x280
  [   16.945808]  process_one_work+0x8d0/0x1b50
  [   16.946390]  ? __pfx_process_one_work+0x10/0x10
  [   16.947020]  ? lock_acquire+0x18d/0x300
  [   16.947560]  ? lock_is_held_type+0x8f/0x100
  [   16.948109]  ? __pfx_nvme_tcp_io_work+0x10/0x10
  [   16.948711]  worker_thread+0x528/0xeb0
  [   16.949217]  ? __pfx_worker_thread+0x10/0x10
  [   16.949780]  kthread+0x300/0x400
  [   16.950220]  ? __pfx_kthread+0x10/0x10
  [   16.950720]  ret_from_fork+0x52e/0x780
  [   16.951254]  ? __pfx_ret_from_fork+0x10/0x10
  [   16.951859]  ? __switch_to+0x572/0xdd0
  [   16.952399]  ? __pfx_kthread+0x10/0x10
  [   16.952937]  ret_from_fork_asm+0x1a/0x30
  [   16.953549]  </TASK>
  [   16.953960] ---[ end trace 0000000000000000 ]---

With this patch the same response is refused instead:

  nvme nvme0: request 0x0 genctr mismatch (got 0x0 expected 0x1)
  nvme nvme0: got bad cqe.command_id 0x0 on queue 0

Three receive paths resolve a command id through nvme_find_rq(): the
capsule response above, nvme_tcp_handle_r2t() and
nvme_tcp_handle_c2h_data().  The R2T one needs nothing unusual on the
wire.  nvme_tcp_try_send_data() deliberately does not advance
req->data_sent on a request's last payload send, because that would race
the receive path completing it, so a fabrics command whose payload goes
out in a single send still has data_sent == 0 with data_len == 1024 after
it has been sent in full, and a stale R2T at offset 0 for the full length
passes both of nvme_tcp_handle_r2t()'s length checks.  The request goes
back on req_list and the send path walks the bio the completion freed.

No conforming target answers a command twice or sends an unsolicited R2T,
so each of these was reproduced by making the target send that one PDU.
The controller is a remote peer; nothing on the host has to cooperate.

Advance the generation where the host gives up, under the same quirk test
nvme_try_complete_req() uses.  A retry is a new dispatch through
nvme_setup_cmd(), which recomputes cmd->common.command_id from the
current generation, so retries are unaffected - including the in-band
authentication retries on a queue that never went live, which still
recover in one command timeout.

What this does not cover: a controller with NVME_QUIRK_SKIP_CID_GEN gets
no generation at all, but nvme_try_complete_req() skips those too and the
quirk is set only for PCIe devices, which do not reach this helper.  The
generation is four bits wide, so sixteen completions of the same tag
bring it around; that bound is pre-existing.  And nvme_cid_to_rq(), used
by nvme_tcp_recv_data(), still checks nothing - it is only reachable once
nvme_tcp_handle_c2h_data() has accepted the PDU, which is the check this
restores.

nvme-rdma reaches the same helper from nvme_rdma_complete_timed_out() in
the same state, so the advance applies there too; that was read from the
source, while everything measured here was measured on nvme-tcp.

Fixes: 93ba75c90524 ("nvme-fabrics: add a request timeout helper")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
 drivers/nvme/host/fabrics.h | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/fabrics.h b/drivers/nvme/host/fabrics.h
index caf5503d083329..2e3a4a5af2d44b 100644
--- a/drivers/nvme/host/fabrics.h
+++ b/drivers/nvme/host/fabrics.h
@@ -202,10 +202,19 @@ static inline char *nvmf_ctrl_subsysnqn(struct nvme_ctrl *ctrl)
 	return ctrl->subsys->subnqn;
 }
 
+/*
+ * This does not go through nvme_try_complete_req(), so advance the generation
+ * here: otherwise nvme_find_rq() keeps resolving the abandoned command id onto
+ * a request that is no longer in flight.
+ */
 static inline void nvmf_complete_timed_out_request(struct request *rq)
 {
 	if (blk_mq_request_started(rq) && !blk_mq_request_completed(rq)) {
-		nvme_req(rq)->status = NVME_SC_HOST_ABORTED_CMD;
+		struct nvme_request *nr = nvme_req(rq);
+
+		if (!(nr->ctrl->quirks & NVME_QUIRK_SKIP_CID_GEN))
+			nr->genctr++;
+		nr->status = NVME_SC_HOST_ABORTED_CMD;
 		blk_mq_complete_request(rq);
 	}
 }
-- 
2.43.0


