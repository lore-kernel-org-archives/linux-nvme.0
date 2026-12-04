Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCF8606A33A
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 13:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T4vzRPBo;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g1we5Q6h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DMb7xpFFVxc+wB/HKRpzQCLG9x6FQ39A/4VRAPz2ljA=; b=T4vzRPBoQE2t+O
	gtauXAwKG6RQdG1pjhaECDu/6/svv+515UYgLWhbKcxo4PW9nYAiA8+rj0zSuytsu+8IWXzTGOD9D
	dMqPB/zENIsqgcTmP3jQmcmRdRT32IuSaxBetCRD7rsuQqtSatxn9DGSToSOmnbNU+aCYAPab0HCw
	yBedEuqy0Qn5ZanAJqixtAEsd/g+qd7ekIS+V4+xkZgvbOBRu9Xa2rOgpZ1/C+89/RZ6NtbKl6N6o
	3TL1TmFVgQJboA8y1jGSMbzjBSZSJKTxiDpjyGVi5sYE6yOF1YVzB7y9I8CiNqlEv7oYHEBYpkDSf
	y7zGpcfhOmr4CmB2iQRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTjg-00000000UNY-48eI;
	Fri, 04 Dec 2026 13:54:04 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTjc-00000000UKw-1Ysl
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 13:54:01 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8a052aff9e9so429499b3a.0
        for <linux-nvme@lists.infradead.org>; Fri, 04 Dec 2026 05:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1796392440; x=1796997240; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DMb7xpFFVxc+wB/HKRpzQCLG9x6FQ39A/4VRAPz2ljA=;
        b=g1we5Q6hChtiuG8WtJuii+7ZIqUfLjLlUCvqZsbtukC9AzTJJFm3xxrKOM1xE5g0/Z
         c2jUZ7hEukWEyS5vBaiAsx1DKeL4DfX0FbHvMnmlITtmpHOJO4fdEZGKCWe6cZvin2iY
         f4WWqAloViVjKIQ9TZN+ato8wezg79gtTUgEYa1SP1ruf60gncGj7fb+JOvXoadsULJW
         hhu/RbkUmdkzjbC8tYuezvWTQVJWJGKDJPb0HPy7+cOUr4fMKx7ortvwJDvvhEz5KR7f
         bAcRC7GRRJEa8TKYkI+pzfeJBuQ4U4KVB1LIzxQzUta90qmnH5PGaW1KDErc+DWD13mm
         J0Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392440; x=1796997240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DMb7xpFFVxc+wB/HKRpzQCLG9x6FQ39A/4VRAPz2ljA=;
        b=iHJ7VR/PuuZ9i2jCIjiWKDmvY/9YdMfFSkPYEKF35j00EBonX/XAR99CIHXq78PkA0
         Owai/HkOaEYFftfABODrMQzdPRyZphMKwA9WMFUtfjS3UFKEtbHV0D53+h2D6wNur34Y
         DByoi692N8A5SRIP5zbjFuZiuUi8dgeGj/RFdy4gsE/H8VurgnEXew7muzUX/pJNHcxx
         ETqkvVmT/RfK2nuKfHZDvUHfNjw4ePjVtlIgVAUV270kQ1HequSwh1KY0IRT636fqvGH
         c2U/UUyRBxMgmyBSPmNtCJ595jUZeKiGKHcl5DMcZKZWBxy2F5ac2GilR/b6scuURuSM
         e97A==
X-Gm-Message-State: APuU4Z+7N6PAakN7uFqYbXLJ2ZeVZLB5Fg0wHjFLiqVCb2vWaWOjBX8v
	ZYtAMFGEaGjMZTfVhxyaNvGg3akBvHHZJ/jrXLx+CgpppU51CETN4+Mu6Xk4IvrCG+A=
X-Gm-Gg: AZFdTZfzQg6zpqS62rf68bAZe7hZh5bQ6I06RgmW9Z8khm3FzAP4pan7Z4+uln9VSsx
	yDhhwyNH7Z9p9gtvS/owtQs1NzLe4HipcY15ArQmMh3yEFpWlK2jgi9R0ihYOOim/QSFNCsFBuT
	XmYUdW97TejYxlRYwcLUKY+Ma7zbTiFxGD3rbT7eeinyVUjGMktOFsGWuvoZH2kuhSPbP93i2R0
	Asj8fY4ZTlaVxnQWqUXYsPhdxGVts+MvE4tob1NZqLdPvFZKUFyrS4uW3mA4V0b0kNYE9nlyvJr
	+9KfZCv0/AKtKOdzg6bvLGCfhj9/wi3HjhFpnq+GxsYzYx+Exi1hvyR5MYmRfjUozXVF9JLnHzh
	x2k2ykNOA5B0twi+Ld5GPmZqg6Vx20d+KZP+THPDb/4bqFFfW4KxmkoNpI3YfDWjjoRd/pLZMXv
	7QZn2vD2WaKsf62mGSjbQL+i5zeZSei5G8D4vjMxCVG31HWWWGM+gnrn5BG4yG2cweceN3G1ymy
	up2cG5G78iAob53RIFGFabmd0UR8YVbqk1OqrDxjpCeVAhuLH7MKhU3FiPflq1MH5kr6JsB8tCp
	xQJmCwoNojMTWLGy4+wpclAb9g+uwONvKrrYcInp3Rb1tiQci+vrzC8uScqY6fxc6Ou38iM5JyD
	dr2faM3oogx0iv0igc1jOaxcihCGF32JiLaN+rm6rDLPDnjlO4b1D+qUA8m4=
X-Received: by 2002:a05:6a00:39a3:b0:8b1:3137:d78b with SMTP id d2e1a72fcca58-8de2e3dca71mr1901923b3a.48.1796392439769;
        Fri, 04 Dec 2026 05:53:59 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:d140:cd17:6950:d2f5])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de121f3f95sm1611157b3a.11.2026.12.04.05.53.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:53:59 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/2] nvme-tcp: do not leave a timed-out request reachable from its queue
Date: Fri,  4 Dec 2026 22:53:45 +0900
Message-ID: <20261204135345.2994739-3-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204135345.2994739-1-yhlee@isslab.korea.ac.kr>
References: <20261204135345.2994739-1-yhlee@isslab.korea.ac.kr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_055400_497037_F68D895B 
X-CRM114-Status: GOOD (  19.15  )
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

nvme_tcp_error_recovery() can only move the controller to RESETTING from
NEW or LIVE, so a command that times out while it is CONNECTING is
completed in place: nvme_tcp_complete_timed_out() stops the queue and ends
the request, which frees its bio.  That does not take the request away
from the queue, and for a queue that never reached NVME_TCP_Q_LIVE - the
one carrying a connect or an in-band authentication command -
nvme_tcp_stop_queue_nowait() neither shuts the socket down nor cancels
io_work.  The send references, queue->request and the send_list and
req_list links, are dropped only by the send path; io_work may already
have resolved the command id; and a C2HData header leaves the receive
context aimed at this request, where nvme_tcp_recv_data() resolves it with
nvme_cid_to_rq() and no generation check.

The send references are enough on their own.  The completion releases the
reconnect's freeze wait and the controller goes LIVE while this queue is
still stopped, so it is dispatched to again and the send path walks the
freed bio:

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

So retire the request first: the command id, while the socket is still up;
then cancel_work_sync(), which lets a resolve already in flight finish;
then the send references under send_mutex; then the receive context and
the completion under the socket lock, which the receive path holds across
read_sock().  Retiring the id last does not work - the lock serialises the
receive path but does not order it, so an io_work armed after the cancel
can take it first and resolve with the generation still unchanged.

Fixes: 236187c4ed19 ("nvme-tcp: fix timeout handler")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
 drivers/nvme/host/tcp.c | 46 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 62a594b8ab9bfa..b89d763372b5c2 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -3031,13 +3031,59 @@ static void nvme_tcp_submit_async_event(struct nvme_ctrl *arg)
 	nvme_tcp_queue_request(&ctrl->async_req, true);
 }
 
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
+/* the data and digest paths resolve this id without a generation check */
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
 static void nvme_tcp_complete_timed_out(struct request *rq)
 {
 	struct nvme_tcp_request *req = blk_mq_rq_to_pdu(rq);
 	struct nvme_ctrl *ctrl = &req->queue->ctrl->ctrl;
+	struct sock *sk = req->queue->sock->sk;
+
+	if (blk_mq_request_started(rq) && !blk_mq_request_completed(rq))
+		nvmf_retire_timed_out_command(rq);
 
 	nvme_tcp_stop_queue(ctrl, nvme_tcp_queue_id(req->queue));
+
+	cancel_work_sync(&req->queue->io_work);
+	nvme_tcp_drop_queue_ref(req);
+
+	/* the receive path holds this across read_sock() */
+	lock_sock(sk);
+	nvme_tcp_drop_recv_ctx(req);
 	nvmf_complete_timed_out_request(rq);
+	release_sock(sk);
 }
 
 static enum blk_eh_timer_return nvme_tcp_timeout(struct request *rq)
-- 
2.43.0


