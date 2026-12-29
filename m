Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04585606A68B
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 11:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JFyrFqAD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFzh2Vgo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=j3JF95+shS7uwXfEYkai0hCAezrwc+07Fg8gilVjUOc=; b=JFyrFqADDT+BFi
	z9qui1UarD9oxYORWpyqPc3cdgii4zNhmLJJ75Zm/lRz4yqjtL3LlxvNCUzU7WuSmf/GBQxPC2LMy
	QfAOUrskl8m2M4DGa+jXYK2E1BbFKWzYTPK1wLubmsqJbhV2O1/ZTwx5phJ3TOtwZVPlrmzyROMfy
	BHYZrS9POCza6gU49TD38vJIrkkFPobSgD5gdE5F1PZowpFXPOvPF1CEQbE+geXvCGuhvg/oC8l4e
	xQBohsaP213O/xXynpVP5UMjV4ATJzWAyY+tYaKeKgn99YqYuVL2k6NhGX2ugo4L5Dh0hon6gV43W
	uOo7ffGPpsaAfplUL/YA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVc6-00000003rnZ-2s6X;
	Tue, 29 Dec 2026 11:43:34 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVc3-00000003rlh-3fbL
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 11:43:33 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so2836114b3a.2
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 03:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544611; x=1799149411; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j3JF95+shS7uwXfEYkai0hCAezrwc+07Fg8gilVjUOc=;
        b=JFzh2VgonUQIS2JfQcbiAEq7TYdTTjYlbdCrQg4QG3iYd0gkN4glIbhleGJlxuW0rx
         ekUMBIwNeY+GFMWvXmU68G/nz7d4AuAx0yDhvB7mfDEObvuzY9l8NvzMpQTCye5U1Q7e
         5Jut0d7PKTElxzmUESJgS68+6tSC4v7iPNEBCJOay8OZwKTkDnzx4qAI96frmWrvuLsj
         IW95VIkWB7IzLhBt2UO4Fv+rVboNth/pYlaMtc7IAdLTJsjSIpyn42bNvpsrVXxzIexj
         S3WjSz5EZNJyNm6jQMG6Juwc3XpC2tU701YrdYQtM4XV7/CB3n90kNhsoy3zjqC7HhXf
         /rXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544611; x=1799149411;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j3JF95+shS7uwXfEYkai0hCAezrwc+07Fg8gilVjUOc=;
        b=VATHHbA7q7f7jwSdT3Vj9RvSkfO5yAApdNbaeMSDa/eeLBhKVIOCzDJV/ApuwbLmAo
         53WwhNjxmooLvESvdUxLuQ1dwn0SaT7vYy2ObqQYX/As5gvSiHt2ri6MO+lTMsytaK39
         PLLFxOYVMlYd8Vj3mlUn75o4lFtQ7yRCcP61qAz/GPNhRFIJL8MtTs6VZVumLIA9eaQ6
         p/VuJljwgB+5k6Li23sn9QSrNbKO4WJLoWyXxeuVo9vx2zTxHm2Dn/g3R65THXnF+rPj
         ZPWenEXg/i7CQOw9MguS1hZQ3NcJwpIOlwsofANSk+NU66oaweevTKWbDNRMA/+6qjwG
         WIwg==
X-Gm-Message-State: AB4q+uFtM4EkSFZgFkwqpzHQPWISBzbM6UbY27S8EHjYXZr4ZgeBVmw2
	t9vleoDy7JWqjX8DjEweuZX9tTa9Jp8gDCAdOMOLBU0jtDsMAH+3N9JjEGVJ+U1y
X-Gm-Gg: AZFdTZc6bnOrE0MGQDj/T/8u3QgWAS3uyrkxBvQiQaS9i6CGYa80+xHjtaBKtEXBkav
	xCgQ8jODaeyNqNxzdOuVGrrLo3X2l6fsjUA6wn1zBvv+7bz9Y1dW3TVIw485s3+cqImQ+MS2Vjz
	KWSuafzLAVM+n2PVHUT9T/yx/IIkmqAOUmfI73Vjqz0meR2KAKwGL1keO1z2E/bMGobeaHautOT
	k3UY98yB1Sn8aRbgbN+5zKv4WZ3eNcV4blxHPQrgTU6iQcP7TwZENKgzPz6RSAKc30ObFpEAQLP
	pu5AHPGuXZ5l/0oayxCx9YOc+SQyr5iNKh6ScZs/qWvDft5jZIK/WeIOg9NcPQO5P5+GsT/Vn0Q
	DM35R0NhB4pCqJhs4s7cVA98sqi7YySOBjYD7oA1BK/7gZzc5wf0Pnod4iGiXTRCvWuN49XEWgm
	q1J+s96ufzHRshDm5L5rsOWPVCS+cvQIr6xqBA5dfEDVknlZxNbDq60wD5yk9O+xFu0nZFx7Z8o
	FaKINoFN+MZr+kMReJvQml3Y6RmDWS3Ks6YKyKsFuoLCA0sAnbORhRVFkN83tYDDD+6eVE3C0uw
	vWYCu0pKuyFAAZMFvK0ShV25cphsEPNgKtx33GlHBmTnw5L79WdiolGfn63/hs3Mp/wai+4+I9Y
	=
X-Received: by 2002:a17:90b:3ec5:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3bbbb7dc339mr19335349a91.60.1798544610681;
        Tue, 29 Dec 2026 03:43:30 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm8113895a91.4.2026.12.29.03.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:43:30 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 2/2] nvme-rdma: unquiesce admin queue on teardown and failed configure
Date: Tue, 29 Dec 2026 19:43:20 +0800
Message-ID: <20261229114320.694475-3-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261229114320.694475-1-zong.carry@gmail.com>
References: <20261229114320.694475-1-zong.carry@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_034331_913913_B802AE58 
X-CRM114-Status: GOOD (  13.35  )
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

Like nvme-tcp, commit e7832cb48a65 ("nvme: make fabrics command run on
a separate request queue") moved nvme_unquiesce_admin_queue() inside
"if (remove)" in nvme_rdma_teardown_admin_queue() and added an explicit
nvme_unquiesce_admin_queue() only in nvme_rdma_error_recovery_work().
Commit 958dc1d32c80 ("nvme-rdma: add clean action for failed
reconnection") similarly added out_quiesce_queue in
nvme_rdma_configure_admin_queue() without unquiescing on exit.

If nvme_rdma_reset_ctrl_work() calls nvme_rdma_shutdown_ctrl(ctrl, false)
and loses the state transition to controller deletion or fails to
reconnect, or if nvme_rdma_setup_ctrl(ctrl, false) fails via
destroy_admin or nvme_rdma_configure_admin_queue() fails via
out_quiesce_queue, ctrl->admin_q remains quiesced.  Any synchronous
admin command queued by nvme_scan_work or ANA work then never starts or
times out, deadlocking nvme_do_delete_ctrl() in nvme_stop_ctrl() or
nvme_remove_namespaces() -> flush_work(&ctrl->scan_work).  When
new == true and nvme_init_ctrl_finish() fails, out_quiesce_queue also
calls nvme_remove_admin_tag_set() while admin_q is still quiesced.

Quiesce admin_q just before nvme_rdma_start_queue(ctrl, 0) so no admin
command can be issued before nvme_enable_ctrl(), and always unquiesce
admin_q after stopping queue 0 and calling nvme_cancel_admin_tagset()
in both nvme_rdma_configure_admin_queue()'s error path and
nvme_rdma_teardown_admin_queue().  Drop the now-redundant
nvme_unquiesce_admin_queue() call in nvme_rdma_error_recovery_work().

Fixes: e7832cb48a65 ("nvme: make fabrics command run on a separate request queue")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 drivers/nvme/host/rdma.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/host/rdma.c b/drivers/nvme/host/rdma.c
index c45e45dec287..cd5b5fcd8461 100644
--- a/drivers/nvme/host/rdma.c
+++ b/drivers/nvme/host/rdma.c
@@ -827,6 +827,7 @@ static int nvme_rdma_configure_admin_queue(struct nvme_rdma_ctrl *ctrl,
 
 	}
 
+	nvme_quiesce_admin_queue(&ctrl->ctrl);
 	error = nvme_rdma_start_queue(ctrl, 0);
 	if (error)
 		goto out_remove_admin_tag_set;
@@ -857,6 +858,7 @@ out_stop_queue:
 	nvme_rdma_stop_queue(&ctrl->queues[0]);
 	nvme_cancel_admin_tagset(&ctrl->ctrl);
 out_remove_admin_tag_set:
+	nvme_unquiesce_admin_queue(&ctrl->ctrl);
 	if (new)
 		nvme_remove_admin_tag_set(&ctrl->ctrl);
 out_free_async_qe:
@@ -959,10 +961,9 @@ static void nvme_rdma_teardown_admin_queue(struct nvme_rdma_ctrl *ctrl,
 	blk_sync_queue(ctrl->ctrl.admin_q);
 	nvme_rdma_stop_queue(&ctrl->queues[0]);
 	nvme_cancel_admin_tagset(&ctrl->ctrl);
-	if (remove) {
-		nvme_unquiesce_admin_queue(&ctrl->ctrl);
+	nvme_unquiesce_admin_queue(&ctrl->ctrl);
+	if (remove)
 		nvme_remove_admin_tag_set(&ctrl->ctrl);
-	}
 	nvme_rdma_destroy_admin_queue(ctrl);
 }
 
@@ -1157,7 +1158,6 @@ static void nvme_rdma_error_recovery_work(struct work_struct *work)
 	nvme_rdma_teardown_io_queues(ctrl, false);
 	nvme_unquiesce_io_queues(&ctrl->ctrl);
 	nvme_rdma_teardown_admin_queue(ctrl, false);
-	nvme_unquiesce_admin_queue(&ctrl->ctrl);
 	nvme_auth_stop(&ctrl->ctrl);
 
 	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_CONNECTING)) {
-- 
2.49.0


