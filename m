Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2390606A683
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 11:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DVDmLrAn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=evnRtdId
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EBhY4+DHH5UeGREpjf1aQwL6cgTznSZJdfcjdNw5Qwk=; b=DVDmLrAnyTw5qd
	of8V6kzSlx6IJrj/rM7uLRR0DbM3MMMAy/ood9Uec90BW1ppx7RVWwC1ayskfIcbCatw1sK7gy8cl
	1hzu/bV0zCC17+vq8F6oCDG7SDAHbrD7i34+nVm+pznNnlyMhlg+Y+i5dDQ4ap/eUtVQXac0tRY5M
	Mrq56FcTNvan1fsmZThHEISUyDU2KopfCZDTZwDJY9+fhW5PPL8e5Qj4oBgOhHH6v9hBrj6YbZqtE
	ayb2F1+Z6nXBp3qsJaeW60bcZNvtajiI7di7cBK1a+la44pFPBDtHH6TMD+1FzLFUSzRD0VmR7x31
	tRSIiIqWhNeB3iKeh+Hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVc4-00000003rmO-2OKA;
	Tue, 29 Dec 2026 11:43:32 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVc1-00000003rlB-2ljX
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 11:43:30 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3bca557f9adso616681a91.1
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 03:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544609; x=1799149409; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EBhY4+DHH5UeGREpjf1aQwL6cgTznSZJdfcjdNw5Qwk=;
        b=evnRtdIdk6626Ed6Ly4Af+XJWAb+oscITgnG0yhWEczgDqVdCVFJqDnnlt81uI+XUJ
         lRCPiE79fVmqrLecGYPKzGjwYTMI1TtBb5HguiIMdPL5O7KDdxmej6U2bNrfvl8jeV4h
         LAVTRW9UjXne57utOdczH/XT/q7DDC+DKak33Ta4s8G8VUXXovEJPemAQ16QB0Lu7sp+
         9A/8b7nzm8Srx2NkfFg8D5Z72q7dgCVQhnugJx952v3KT4XCPXj0fc54xeVoP3onX9Dp
         2zno+E8zrMtZOBmLD/71LqVJjfFj3qzSOioJJf1VeNhtp41z66rC7rty1kXj9mLnYRXX
         uTwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544609; x=1799149409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EBhY4+DHH5UeGREpjf1aQwL6cgTznSZJdfcjdNw5Qwk=;
        b=pczSTpRYStp9QZIdtCssjcvEXyOKd9gVnaUVMMjxb2o2+VL9KHkOd6wJ+1HpFHDYWs
         5ZxRBVu/0ZwwOeG8gA/0jUfe2l2rHGcnaLxz0b0PhWGGFN9XkrlYPqs7CNwr1EH8lHdv
         HtNxe4qlLMrB3jIiJhwFJBS3Dph6/9mpvjIZcsLZcnk6lzNGK3VEkiR1JwPn3eWtZLIE
         y4EeH2+ETym8GzFjOHhVqTfvDaVzZiO89obU09nI0blqZW18wQegPEKG2y76QgWrxGzM
         vuUoxQdXYkG9GthfhZqRSEZ4+Je0j5/8xwLYjKFcEh2Saf1CyLECibGRafPqDFqst2/s
         fPdQ==
X-Gm-Message-State: AB4q+uGTBHSNgfCNzaXWoHBQYw7Qiw4lRH7UV/iokl44HxhBZYVQE1Qj
	c2opJBKQhMUFK/I0yhlh/oSo4KvYeQ12JE1aG5WDwspvYgAoW001GtvMqkNO5x3D
X-Gm-Gg: AZFdTZdJpi4sRV11Gpj3rjeyP26kfWj/1vAvbpwHHeGAz5i2yPGe4BCLOA3Ns+/z82a
	YH8aTogxR1b+O/0phZ3hVd+F5csa73h+/MJ796UrYqcZB0SBuzxoEkAJu/KdoQZ6cTFXT8t/AwI
	uKidlrEbV+WPInyD/SefadoZjPSRK6uAU1zh4Pp1Lt8dWtyQ26B87XrH8eeI/AM7RHzVAWqboW7
	bmaLS1tE4k8sphBkj9xsAqRI1chElPXqMhTh200xAUvY5JIZdgoE9ah+BOUJW4rxzmdig9+L6JW
	IsHkAzBir0w+vyoURJv6vYkZT1matuAbokx/DcrA63FxFqm0WiaAvQvLB6aVyGN+9F359nMHBBf
	Lpi+RtwFgCtPVUx1X7EwWyR3ssO5/nYBinPmsGcfducolLgFcma1DyQcAMumm7rdRSMyyGBbjzz
	pApOP4SJclg0pbmG1BMum74CY3W9GDlubSLAgmItLgh9thjKDOYuy1QIIvPGVKv/8tc2PMZ7/li
	FnO/k5U4rHSVqH3fV9O0KKvRx17fFkq5sg906DgQoUbTzI08c97O2gYLYAsxwUbsr99yBkTt4N/
	ohDrSFDwZQCHLehzPgRp6PeSYS7dkUTLUSGeJDY4k5YmGRvZ7vDZfu+U74vLB8zLRoEXFnS7Uec
	=
X-Received: by 2002:a17:90a:1042:b0:3bb:c3bb:ce15 with SMTP id 98e67ed59e1d1-3bbc3bbd588mr11571671a91.20.1798544608469;
        Tue, 29 Dec 2026 03:43:28 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm8113895a91.4.2026.12.29.03.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:43:28 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 1/2] nvme-tcp: unquiesce admin queue on teardown and failed configure
Date: Tue, 29 Dec 2026 19:43:19 +0800
Message-ID: <20261229114320.694475-2-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261229114320.694475-1-zong.carry@gmail.com>
References: <20261229114320.694475-1-zong.carry@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_034329_701914_D2391747 
X-CRM114-Status: GOOD (  15.38  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit e7832cb48a65 ("nvme: make fabrics command run on a separate
request queue") moved nvme_unquiesce_admin_queue() inside
"if (remove)" in nvme_tcp_teardown_admin_queue() and added an explicit
nvme_unquiesce_admin_queue() only in nvme_tcp_error_recovery_work().
Later, commit 70a99574a79f ("nvme-tcp: add clean action for failed
reconnection") also added out_quiesce_queue in
nvme_tcp_configure_admin_queue() without unquiescing on exit.

As a result, ctrl->admin_q is left quiesced whenever:
1. nvme_reset_ctrl_work() calls nvme_tcp_teardown_ctrl(ctrl, false)
   and either fails to transition to NVME_CTRL_CONNECTING (because a
   concurrent controller deletion moved the state to NVME_CTRL_DELETING)
   or fails to reconnect before nvme_unquiesce_admin_queue() runs;
2. nvme_tcp_setup_ctrl(ctrl, false) fails and jumps to destroy_admin,
   which calls nvme_tcp_teardown_admin_queue(ctrl, false); or
3. nvme_tcp_configure_admin_queue() fails in nvme_init_ctrl_finish()
   and jumps to out_quiesce_queue (which for new == true also destroys
   the admin tag set while admin_q is still quiesced).

Because a quiesced queue never dispatches requests, blk_mq_start_request()
is never called for queued admin commands and their request timers never
start.  If nvme_scan_work (or another admin command user such as ANA
work) submits a synchronous admin command while admin_q is quiesced, it
blocks indefinitely in __nvme_submit_sync_cmd(), and concurrent
nvme_do_delete_ctrl() -> nvme_remove_namespaces() blocks indefinitely in
flush_work(&ctrl->scan_work) before reaching nvme_tcp_delete_ctrl().

Observed during fuzzing on Linux v7.4-rc5+ (d14d00a5fea1) across three
independent fault injection runs, with nvme_scan_work blocked in
__nvme_submit_sync_cmd() (from nvme_scan_work, nvme_clear_changed_ns_log,
and nvme_update_ns_info) while controller deletion waited in
nvme_remove_namespaces() <- nvme_do_delete_ctrl().

Preserve the invariant that admin_q is quiesced between
starting queue 0 and enabling the controller by quiescing admin_q just
before nvme_tcp_start_queue(ctrl, 0) in nvme_tcp_configure_admin_queue(),
and always unquiescing admin_q once queue 0 has been stopped and
nvme_cancel_admin_tagset() has completed -- both on the error paths of
nvme_tcp_configure_admin_queue() and unconditionally in
nvme_tcp_teardown_admin_queue().  With NVME_TCP_Q_LIVE cleared, any
subsequently dispatched admin command enters nvme_fail_nonready_command().
Synchronous admin commands carry REQ_FAILFAST_DRIVER, so during a reset
they now fail at once with a host path error instead of waiting for the
reconnect, as they already do during error recovery.  nvme_start_ctrl()
queues a new namespace scan once the controller is live again.  Drop the
now-redundant nvme_unquiesce_admin_queue() call in
nvme_tcp_error_recovery_work().

Fixes: e7832cb48a65 ("nvme: make fabrics command run on a separate request queue")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 drivers/nvme/host/tcp.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 8bda8b3e7bd2..a264b934bf8f 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -2885,6 +2885,7 @@ static int nvme_tcp_configure_admin_queue(struct nvme_ctrl *ctrl, bool new)
 			goto out_free_queue;
 	}
 
+	nvme_quiesce_admin_queue(ctrl);
 	error = nvme_tcp_start_queue(ctrl, 0);
 	if (error)
 		goto out_cleanup_tagset;
@@ -2911,6 +2912,7 @@ out_stop_queue:
 	nvme_tcp_stop_queue(ctrl, 0);
 	nvme_cancel_admin_tagset(ctrl);
 out_cleanup_tagset:
+	nvme_unquiesce_admin_queue(ctrl);
 	if (new)
 		nvme_remove_admin_tag_set(ctrl);
 out_free_queue:
@@ -2925,10 +2927,9 @@ static void nvme_tcp_teardown_admin_queue(struct nvme_ctrl *ctrl,
 	blk_sync_queue(ctrl->admin_q);
 	nvme_tcp_stop_queue(ctrl, 0);
 	nvme_cancel_admin_tagset(ctrl);
-	if (remove) {
-		nvme_unquiesce_admin_queue(ctrl);
+	nvme_unquiesce_admin_queue(ctrl);
+	if (remove)
 		nvme_remove_admin_tag_set(ctrl);
-	}
 	nvme_tcp_free_admin_queue(ctrl);
 	if (ctrl->tls_pskid) {
 		dev_dbg(ctrl->device, "Wipe negotiated TLS_PSK %08x\n",
@@ -3122,7 +3123,6 @@ static void nvme_tcp_error_recovery_work(struct work_struct *work)
 	/* unquiesce to fail fast pending requests */
 	nvme_unquiesce_io_queues(ctrl);
 	nvme_tcp_teardown_admin_queue(ctrl, false);
-	nvme_unquiesce_admin_queue(ctrl);
 	nvme_auth_stop(ctrl);
 
 	if (!nvme_change_ctrl_state(ctrl, NVME_CTRL_CONNECTING)) {

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.49.0


