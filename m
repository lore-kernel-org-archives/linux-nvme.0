Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8352B606A31F
	for <linux-nvme@archiver.kernel.org>; Fri,  1 Jan 2027 16:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EYHGb6CX;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uA25oiiW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1V8vmrs5E3DszL5WD89N+Y2kjAsVUUjvhmMcLOHDgqc=; b=EYHGb6CXJxtjVTnEoasmM0DTSB
	CB66NsbxHFgDqay3jA24Lr/i2R8kXHqH5Bz5cSLlCQ6yfrVGpAXfAhAPm8FFIpnLEvAYDm7O9BWlo
	WjnP17zx3ZSaU87EEMHqiLe3sUlEHty+fBXTLXaG6PEYreiIqbMNRZnlxrq2WcSh3YkHbMo/9CX1I
	5RgWrJrb2dKyIC/eQVj2WvdqKgWG8PGG+8PUU+oQPIkFjZV5O5CljvMNi846yGEhKfi0UUn5RhP4T
	+SZ5/P4F3wLbB9fA7pyszFvmZyRuus3S84L8hh7RZgDolXuC1KZ3jSvkb9F6J8dmXxxmWCpaqY25J
	UyHrFmiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjfLQ-00000001fvr-0O7S;
	Fri, 01 Jan 2027 16:19:08 +0000
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjfLM-00000001fuT-211N
	for linux-nvme@lists.infradead.org;
	Fri, 01 Jan 2027 16:19:06 +0000
Received: by mail-pj1-x102b.google.com with SMTP id 98e67ed59e1d1-3bca4bb8f23so1895150a91.0
        for <linux-nvme@lists.infradead.org>; Fri, 01 Jan 2027 08:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1798820343; x=1799425143; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1V8vmrs5E3DszL5WD89N+Y2kjAsVUUjvhmMcLOHDgqc=;
        b=uA25oiiW7IyTY8sxiwmcWRe6pbxRZlC74GkSD5PQOwgnvmOmu6pUKbLNht2nszvoiZ
         bHdsTo3YPYKtsjvDRE15Willvo9SeN6gp7BJsQZiH4EMSJwFf80LwfAiZYvxAmTblvJt
         7ylslymtn38Q1wb9pYJ62oDMSSTXASoMwh5rngmNRkrGjczqmA9UKGKIFbRRxJSkPZpM
         okmyR69Mmana8sWVHaoTkaOvwawMQdEE+cnhbZ5ZlJmeguicOQkB7UlvzYwspO6aC7qf
         n8TlPRkcwPLtKmEcDVCt8wSABGCE0fbxJe9inS890uqu0XgH194l0hZALymJ6ztd7bm7
         z+LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798820343; x=1799425143;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1V8vmrs5E3DszL5WD89N+Y2kjAsVUUjvhmMcLOHDgqc=;
        b=liVyX1SDgnsxWUPrbb4NEiqyFGScPuknB4lcYrz8FiWmAVQGLaAGO3fDRkIh0X8Jdl
         AYi5m6wQyuqZ4HyIwVnM06riU5uZeIgJ4z2SAhkyWwTgv2IfdHeojst/ZvmfMdM72Ea4
         bDMBLEDel/f+v3ZXDDti92FUglzL2xE7YzLVG/3EJvgZN01g2fL1kEqAdA+Ty3l1nHER
         Ex2jFpZdKuIpyf9IgfRUcYoW1axdDRtqZx9HOL75Yu5zimV2N8QZzjGbdRe6CGOz9vRn
         Cghf3dTFjypM1ChUYQmM0Df8bVNmPaGbDMrKzEnBZGPQuuvLLTkEZjGvO3oJyXAJLXxQ
         3l6g==
X-Gm-Message-State: AB4q+uEl5keZ0xKETayEmHNuvbctDsU4kECQpRR3M9DFdL5IWa4ytW8w
	E+qppI/CNOusZbDbVMy4pi1YJBZQC9Z6jCjsK3Xvtq6lftCf7SrZtXjzmOr6LtA4Gyw=
X-Gm-Gg: AZFdTZeT70fY0ZwQvlb/e4u6X+d02t0cJh4GSK8dSSeldbEKYw3axuqXh00/zUBE5mz
	omxrNQ/gR/VaEbrhV+cFI8oBhmbPg74DhtMhbJ8AckpelJ6G474QBPf6weCqlAxxsZILWzK7KWw
	ABiqQmzAXP+yvxeYe0SkQbMU/1A6MQAZK20WJRuXoxcVGfH/Sk373nKLXNDoayrgiBNNTOjgh1w
	e7ePBLxu/6cipXzu2ldo5Y6vr+CbGye34lgxq39rWB8bODmqFvm36P5lV8mzOtmK4sPVezCVRTy
	p3x9nFctV2G9705eRewZ4kxuDdnltATVsfXQR5M5pVFrtYBBxLTKp5ZHj6sYzk2FACoqc7zDeKW
	e0EUCuBp2N7Qj7zs4CpzEOJOl6RJ5msE2x2qeeHW52XKFqPDyTrCEPuV+WbHm3EE8nBNvgQiIz1
	bGBtjBe+25SPvvt/iwdB0ImM/al401i9sqlGP8dsqI5lzhOmRSy55lXe0XRZCg+VLOhKllcOU6X
	DR2WQEN2kcjeXr2u2KZVUGaVkugi20QPSkNVAFr63FbIMK1ncoqM0f30ZUv2J1W3viyBLV5MRc3
	DbzHP6KUhSlXaiHfQMoYYYS87dcYlU2Lfkd1ZDJbTmku99KSeykGIRHiC9j24Ek7+nP14WHzYkz
	aipDnxSnIrM5UktOZL5tv7h4PKuZ5EE2xguAvptuk6f8DlsMwRo2mpZAlM14=
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr17943232a91.10.1798820342751;
        Fri, 01 Jan 2027 08:19:02 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:9c93:44b0:4c6d:77ac])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm38014537a91.7.2027.01.01.08.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:19:02 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: kbusch@kernel.org,
	hch@lst.de,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	axboe@kernel.dk,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme-rdma: reject a second completion for a command already answered
Date: Sat,  2 Jan 2027 01:18:51 +0900
Message-ID: <20270101161851.2088411-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_081904_570857_FE0206FD 
X-CRM114-Status: GOOD (  19.04  )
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

Refuse a second response for a request.  blk_mq_request_completed()
cannot serve as the predicate: while the invalidation is pending the
request is still MQ_RQ_IN_FLIGHT.

Fixes: 2f122e4f5107 ("nvme-rdma: wait for local invalidation before completing a request")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
Reproduced on nvme-7.5 (aa83af9da4f6) with a patched nvmet-rdma that posts a
second copy of a response while the initiator still has a local invalidation
outstanding, over rdma_rxe, two VMs, KASAN=y, CONFIG_BUG_ON_DATA_CORRUPTION=y.
The host side ran unmodified except for this patch.

  arm            duplicates posted   refcount underflow   duplicates refused
  unpatched #1                  15                    1                    -
  unpatched #2                  27                    2                    -
  patched   #1                  42                    0                    4
  patched   #2                  34                    0                    2

With no duplicates posted, both kernels are clean and I/O completes on either
side of the patch (no false rejections, no WARN, no reset).

Two things a reviewer may want to push back on:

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

nvme-tcp has been getting blk_mq_request_completed() guards for a related
family of duplicate/unexpected responses.  That predicate is not usable here
for the reason given above: nvme-rdma defers completion past the response, so
the request is not yet MQ_RQ_COMPLETE when the second one arrives.

 drivers/nvme/host/rdma.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/nvme/host/rdma.c b/drivers/nvme/host/rdma.c
index c45e45dec28789..940e1ae7cc61fa 100644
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
 
@@ -1730,6 +1732,15 @@ static void nvme_rdma_process_nvme_rsp(struct nvme_rdma_queue *queue,
 	}
 	req = blk_mq_rq_to_pdu(rq);
 
+	if (unlikely(req->rsp_seen)) {
+		dev_err(queue->ctrl->ctrl.device,
+			"Duplicate completion for command_id %#x on QP %#x\n",
+			cqe->command_id, queue->qp->qp_num);
+		nvme_rdma_error_recovery(queue->ctrl);
+		return;
+	}
+	req->rsp_seen = true;
+
 	req->status = cqe->status;
 	req->result = cqe->result;
 
-- 
2.43.0


