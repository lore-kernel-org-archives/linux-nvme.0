Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898F1606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 08:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uilPDDMs;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=l92byIFa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:Message-Id:MIME-Version
	:Content-Transfer-Encoding:Content-Type:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Pcsj9tgpvm3OqncsSEG3TtrqXbkj4f3o0yU+EF2GAwM=; b=uilPDDMsqc5BQ5otxS2Y0UsyYL
	cotJ+LvOzmMEvo6p+dv4MGslBFgU0v4AUGQVmDDtDbupP75E28KK8pk85e4/aprdfLOXqOhKBMP8F
	gcg6zR7hU8LQv6FgAYw4v04x2rW88mfXij2sGPrgEhY8RE2Ol2DFah/75Obp4IH0l7SPfDw34wO1T
	dsZWVzzOo2VDEuZwBZiHqJAE3xyYGRswP0CsHzdIuG2AvONyYvi9OgRXGCxQrtUm6+kiQSa8foGtB
	/+C252GZvZuqOt/fPg+lPEsdoZ239F7jU3yc9+g/nUUYgxobHwogszshLQGhSTHYN9jzX55Nb5DAU
	CVKBJzew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiola-00000005BZ9-2t4B;
	Wed, 30 Dec 2026 08:10:38 +0000
Received: from m16.mail.163.com ([220.197.31.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiolY-00000005BYI-0JR5
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 08:10:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Content-Type:MIME-Version:
	Message-Id:Date; bh=Pcsj9tgpvm3OqncsSEG3TtrqXbkj4f3o0yU+EF2GAwM=;
	b=l92byIFatliEO9XdVjdMLOfvIWyFjXoL718lqhWK8ySyfKbMoj/DumgbYidgtH
	Rpb5Nq8x+z6MoRr5yhdwvhDzQVnflGiqpBIRAlNr80ikPwLQZ2uT+qxG1VEhNWaN
	WJoPG4Uy2XDF5Eu1sEW9jbcgRa1akhDhT+Q+Q0Uk0pPcE=
From: Yao Zhang <zhangyaohao@163.com>
To: linux-nvme@lists.infradead.org
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>
Subject: [RFC PATCH] nvmet-rdma: Destroy the QP before its cm_id
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wCnA2xbvDRrWi56Sg--.64025S3
Message-Id: <6B34BC61.4E7122.00008@m16.mail.163.com>
X-Coremail-Antispam: 1Uf129KBjvJXoWxArW3Kr4ktrW3WryUXr4fZrb_yoW5tr1rpr
	W8G34jv3ykKr4SkrW5A3WUWF1Iya1rAw4UA34xCw1rX3Z8J34fXF4qva4jqaykCrn7JF1k
	t3W3trZ5uF15AFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U_Oz3UUUUU=
Date: Wed, 30 Dec 2026 16:10:09 +0800 (CST)
X-CM-SenderInfo: x2kd0wx1drxtrr6rljoofrz/xtbC7QEvGms0vGFNpwAA3x
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_001036_542876_EDCD205B 
X-CRM114-Status: GOOD (  17.63  )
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvmet_rdma_destroy_queue_ib() calls rdma_destroy_id(queue->cm_id) and
only then ib_destroy_qp(queue->qp).

rdma_destroy_id() frees the rdma_id_private. It synchronises with the
CM event handler (handler_mutex, and the RDMA_CM_DESTROYING state in
destroy_id_handler_unlock()), but it does not destroy the QP and does
not synchronise with the QP's asynchronous event handler. Between the
two calls the QP is alive and still bound to nvmet_rdma_qp_event(),
while queue->cm_id points to freed memory. On IB_EVENT_COMM_EST the
handler does

    rdma_notify(queue->cm_id, event->event);

without any state check. A COMM_EST delivered in that window, or a
callback that already read queue->cm_id and was delayed before the
call, dereferences the freed rdma_id_private.

The window needs queue teardown to overlap connection establishment.
The driver notes that case in a comment in this file: a queue that has
not seen its ESTABLISHED event is left to the release work, and
ib_drain_qp() ends the connection by moving the queue pair to the
error state.

Destroy the QP first with rdma_destroy_qp(queue->cm_id), as the
err_destroy_qp path of nvmet_rdma_create_queue_ib() already does.

Found by inspection; I have no RDMA hardware and have not reproduced
it. Whether providers can still report COMM_EST after ib_drain_qp() is
something the RDMA maintainers know better than I do.

This is an RFC on purpose. Commit e1a2ee249b19 ("nvmet-rdma: Fix use
after free in nvmet_rdma_cm_handler()") moved rdma_destroy_id() ahead of
the QP destruction so that no rdma_cm event can arrive while the queue is
being torn down. That concern is about nvmet_rdma_cm_handler(), and it
stays addressed here because rdma_destroy_id() still runs before the
queue is freed; the reverse order only opens the window described above
for the QP's own event handler.

Two questions: can a provider still report IB_EVENT_COMM_EST (or any
other QP event) for this QP after ib_drain_qp() has run and before the
QP is destroyed? And is rdma_destroy_qp() the right call here, as in the
error path, or would a check of queue->cm_id in the event handler be
preferred?

Fixes: e1a2ee249b19 ("nvmet-rdma: Fix use after free in nvmet_rdma_cm_handler=
()")

Signed-off-by: Yao Zhang <zhangyaohao@163.com>
---
 drivers/nvme/target/rdma.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
index f386c388da18..ca7945db470f 100644
--- a/drivers/nvme/target/rdma.c
+++ b/drivers/nvme/target/rdma.c
@@ -1380,9 +1380,18 @@ static void nvmet_rdma_destroy_queue_ib(struct nvmet_r=
dma_queue *queue)
 	 */
 	sbitmap_for_each_set(&queue->rsp_tags, nvmet_rdma_reclaim_rsp, queue);
=20
-	if (queue->cm_id)
+	/*
+	 * The QP was created through the cm_id and its asynchronous event
+	 * handler (nvmet_rdma_qp_event) dereferences queue->cm_id. Destroy
+	 * the QP first, as the error path of nvmet_rdma_alloc_queue() already
+	 * does, so that no event can arrive for a cm_id that is gone.
+	 */
+	if (queue->cm_id) {
+		rdma_destroy_qp(queue->cm_id);
 		rdma_destroy_id(queue->cm_id);
-	ib_destroy_qp(queue->qp);
+	} else {
+		ib_destroy_qp(queue->qp);
+	}
 	ib_cq_pool_put(queue->cq, queue->recv_queue_size + 2 *
 		       queue->send_queue_size + 1);
 }
--=20
2.47.3


