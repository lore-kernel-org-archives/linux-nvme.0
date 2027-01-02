Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910E8606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 13:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=plM0ffID;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rsQt74v1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YZc/1v099hS5vAwTC7B9j0c5ae7QvygObdFWPB8h+lI=; b=plM0ffID4aEI5neYg+Tht4izgZ
	4mrunEbxOnHjZNiJCuoVM7HKfBqlGJ1lz9zTmOhErFhaSoeV9Vudp65hu28T7zwGF58DLHi1Jskzq
	cJFx3EQIaaWo3tzqm3UwzSnILYdCP0lMPokUB154XQhnKqWHZ5SvXDPvxHNH0xuz0SsCnkUxPBrxQ
	8kONVPcQ3NjQS+qs1d/dzUgaNjgskd4gM1hn4FzLSYpLRXAsJA8FF0QvQKL1u3+akkv6qrOHawQw5
	SCRBZj6oLPCziC7Xzphe2iy9CQnTBSs3I8e0+C8pQKKzeCdeLuXnPo32RD+ta/JOqumKOzdYK6mWE
	nJ25GhxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzYA-00000002Zf5-26tk;
	Sat, 02 Jan 2027 13:53:38 +0000
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzY7-00000002Zee-1WCD
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 13:53:37 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so4851918a91.1
        for <linux-nvme@lists.infradead.org>; Sat, 02 Jan 2027 05:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1798898014; x=1799502814; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YZc/1v099hS5vAwTC7B9j0c5ae7QvygObdFWPB8h+lI=;
        b=rsQt74v1hX4XiICWxutXEgEVqfNHXmnXZJrO4QWb/OfF20rl+HULVHgT/RVmYHYsWl
         kqP5xszKA+kDnl0BCkxXrf8dksOQc0HqCEdautz/YDuUpBrYVKVUP/u1wCypwLli4ae1
         1+1wjdzg2xOdxKWpWzyDPjOsAMwMlZzClF6ZZaA3eR1MG7Ve9EG4VerBBdRHc7i/T7fB
         wgEbs0UFWeP4Mwc3Z5jUlj9wjQIAC3lY8F9JdZDMQPvft6FMy/Su096rjUACx25zgScK
         HQ4QcBks2MHD8sO7hJEoJOxC0oB9WC5PpRRDapfCYhmUNh1ngdiKSgGSyqBzKsMk8G1x
         7ToQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898014; x=1799502814;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YZc/1v099hS5vAwTC7B9j0c5ae7QvygObdFWPB8h+lI=;
        b=Vd7gMajN7dAZnyildsAB0L0W3YC84qyzmnnH8ES8Pv5u4CcmazvUfkPTq0hL7OWib/
         mxmURZU7rydTfljCVdll7V4HZsujLf+Vo1UxlMsxsez46mh06MAn1eki/o5L+r5ewM+k
         Kd0Su6N6tDWuMemlTcLd9Vg9qdvMfmmP08NFobRd0BroV2lniV3XI/LhbZukSzHdoUf0
         IW5RhQyd9iYBnSCIpgdFXI/0O/Cy1Q0jlI9L6eqsJlK7p0KzpY7ROenELnyAi0MViz5B
         vMUy8/hETw/5hFEXwN2p8sBqlqfixJQvsiCQ0DufiP57xUay24RHr19HKwt80/bxxKpx
         MLiA==
X-Gm-Message-State: AB4q+uEm72AmDkD9MnRk/wdaTqmSvpfE0bFDvo8AuElHuCqN469hCM/s
	csUixV1Ff+mn9jZhWGubR4H7QGKp6rrUROJTE4k5mZDwG522Uiiu2tFQ1G53CkYs6jLefxYmaRm
	EFF6pR78=
X-Gm-Gg: AZFdTZfhxs15qkVs1sNm/fGpmuo4cZRQ60/TeW0ngSKc4Jh8/Mpl7evYLpNUy847OMc
	ZKKimnvtYauifxl6HOpdgMUJIMzoGMDJIV7Cco3s73MVXcI7cvdu5NTGBCydLp7uknqvjaiu+PE
	dBbocCMIYkLc7PgikgORuu3OJisaUCopizzhNo88wO1Qs1/sApPTsUsl+0bKz053RlpPdjYb5iL
	z6LSkK9s7nwJS3r5AWLWXg3r0a37dKBQOrb2ctZezhkvmtCv4+nMio6lTb3CPMRALMqzteIrEt+
	XlNYfYef9SzXjVUuySfraPyMlSK6ciqTlI6kTjtUerR2Jmq+AmN1iiQYmiCeqpsJ4GUsIB6+miD
	Eshd5mVDpORBaDhGHwAaBNIZ+A+TwgcdvFYCkmZ/pvB+xjA3kyxvat2jEMmk4Qk3ovbJFS70/dx
	Iyqh2t58qXek3rj4gTAAo14zHLeTcrtPELzMJIBZa6wZCB8NaIS+A6c00Ubj11LWlsW+U24fzCw
	Gy06Q3kV31zF+wqAO0rU4+v2N7XDgjwHV2R9JwHlgx8sCwOeFReaZEbS2VDsEunb+L+sJ6hHSSj
	crZnrdrBmIO532+XrqunGYxaWh4xdK4otZh5z6vBsZd3n9M/w6eNwSM2nk04yJ/aWBn/TG/bXSq
	4li0ZYmtAbM3N22skfW0BfszZ+1ps7NDQQZliySqW7om368HQPj/dOq+fWgU=
X-Received: by 2002:a17:90b:588b:b0:3bb:97b9:9829 with SMTP id 98e67ed59e1d1-3bbbb482f97mr18360291a91.18.1798898013706;
        Sat, 02 Jan 2027 05:53:33 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:742a:85ec:c593:8b9d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm65933670a91.5.2027.01.02.05.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:53:33 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: kbusch@kernel.org,
	hch@lst.de,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	axboe@kernel.dk,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] nvme-rdma: reject a second completion for a command already answered
Date: Sat,  2 Jan 2027 22:53:20 +0900
Message-ID: <20270102135320.2182800-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_055335_457212_E557699C 
X-CRM114-Status: GOOD (  21.73  )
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a request owns a memory region and its response carried no remote
invalidation, nvme_rdma_process_nvme_rsp() posts a local invalidation and
returns, leaving nvme_rdma_inv_rkey_done() to end the request.  Through
that window the request is still MQ_RQ_IN_FLIGHT and its generation
counter has not advanced, so nvme_find_rq() accepts the same command_id
again: a peer answering twice reaches nvme_rdma_end_request() three times
for req->ref = 2.

  refcount_t: underflow; use-after-free.
  ------------[ cut here ]------------
  kernel BUG at lib/refcount.c:37!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:refcount_warn_saturate+0x9a/0xd0
  Call Trace:
   <IRQ>
   __ib_process_cq+0x139/0x480
   ib_poll_handler+0x6e/0x280
   irq_poll_softirq+0x2c0/0x580
   handle_softirqs+0x1ff/0x8e0
   do_softirq+0x41/0x90
   </IRQ>

Nothing is freed: the third decrement makes refcount_dec_and_test()
return false, so nvme_rdma_complete_rq() is not re-entered.  A peer gets
the report -- BUG() under CONFIG_BUG_ON_DATA_CORRUPTION, WARN otherwise
-- and the reset the neighbouring "got bad command_id" path raises.

Refuse a second response for a request, claiming it atomically.
blk_mq_request_completed() cannot serve as the predicate: while the
invalidation is pending the request is still MQ_RQ_IN_FLIGHT.  A plain
test-then-set would not do either, because a polling queue gets an
IB_POLL_DIRECT CQ and nvme_rdma_poll() calls ib_process_cq_direct()
without serialization of its own -- unlike nvme_poll() in nvme-pci,
which holds nvmeq->cq_poll_lock -- so two tasks polling one queue can
reach this point for the same request at the same time.

Fixes: 2f122e4f5107 ("nvme-rdma: wait for local invalidation before completing a request")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
v2: claim the response atomically, to close a concurrent-poller race on
    IB_POLL_DIRECT poll queues that v1's plain test-then-set left open.
    No other change.

Reproduced on nvme-7.5 (aa83af9da4f6) with a patched nvmet-rdma that posts a
second copy of a response while the initiator still has a local invalidation
outstanding, over rdma_rxe, two VMs, KASAN=y, CONFIG_BUG_ON_DATA_CORRUPTION=y.
The host side ran unmodified except for this patch.

  arm            duplicates posted   refcount underflow   duplicates refused
  unpatched #1                  24                    1                    -
  unpatched #2                   9                    1                    -
  patched   #1                  34                    0                    3
  patched   #2                  42                    0                    7

The underflow arms hit "kernel BUG at lib/refcount.c:37"; the patched arms do
not.  With no duplicates posted, both kernels are clean and I/O completes on
either side of the patch (no false rejections, no WARN, no reset).  These
numbers are from a re-run of the same arms against v2; v1 measured the same
way (1 and 2 underflows unpatched, 0 and 0 patched).

Three things a reviewer may want to push back on:

- The patch escalates to nvme_rdma_error_recovery(), matching the adjacent
  "got bad command_id" path.  That does mean one reset per rejected duplicate;
  in the runs above the patched arm reset more often than the unpatched one,
  which merely replaces a silent refcount corruption with the reset that a
  protocol violation already earns elsewhere in this function.  Dropping the
  duplicate without error recovery would be quieter, but silent is the wrong
  default for a controller that answers twice.

- I have not observed the ordering where the stray decrement lands before the
  send completion, which is the variant that could matter for more than a
  report, and I am not claiming it is reachable.

- The concurrent-poller case the cmpxchg() closes is argued from the source,
  not measured: the arms above run on IB_POLL_SOFTIRQ queues, where
  irq_poll_sched() keeps one CQ on one CPU, so they exercise the sequential
  shape only.  Reproducing the poll-queue shape needs nr_poll_queues plus two
  tasks colliding inside ib_process_cq_direct() on one command_id.  The
  measurement above is therefore a no-regression check on the softirq path
  (bool -> cmpxchg changes nothing there), not evidence for the race.

nvme-tcp has been getting blk_mq_request_completed() guards for a related
family of duplicate/unexpected responses.  That predicate is not usable here
for the reason given above: nvme-rdma defers completion past the response, so
the request is not yet MQ_RQ_COMPLETE when the second one arrives.

 drivers/nvme/host/rdma.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/nvme/host/rdma.c b/drivers/nvme/host/rdma.c
index c45e45dec28789..55d2a540b570b3 100644
--- a/drivers/nvme/host/rdma.c
+++ b/drivers/nvme/host/rdma.c
@@ -82,6 +82,7 @@ struct nvme_rdma_request {
 	struct nvme_rdma_sgl	data_sgl;
 	struct nvme_rdma_sgl	*metadata_sgl;
 	bool			use_sig_mr;
+	bool			rsp_seen;
 };
 
 enum nvme_rdma_queue_flags {
@@ -1560,6 +1561,7 @@ static int nvme_rdma_map_data(struct nvme_rdma_queue *queue,
 
 	req->num_sge = 1;
 	refcount_set(&req->ref, 2); /* send and recv completions */
+	req->rsp_seen = false;
 
 	c->common.flags |= NVME_CMD_SGL_METABUF;
 
@@ -1730,6 +1732,14 @@ static void nvme_rdma_process_nvme_rsp(struct nvme_rdma_queue *queue,
 	}
 	req = blk_mq_rq_to_pdu(rq);
 
+	if (unlikely(cmpxchg(&req->rsp_seen, false, true))) {
+		dev_err(queue->ctrl->ctrl.device,
+			"Duplicate completion for command_id %#x on QP %#x\n",
+			cqe->command_id, queue->qp->qp_num);
+		nvme_rdma_error_recovery(queue->ctrl);
+		return;
+	}
+
 	req->status = cqe->status;
 	req->result = cqe->result;
 
-- 
2.43.0


