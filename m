Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631EB606A31C
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 00:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vukKoJxc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sw4+bVds
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X75V3MmR8yQsKKTfzAJnfC4ZGVSsyjMLypAd6xQ/TxM=; b=vukKoJxc+XUofB
	jg3MhGrkpWGrCnsqvaaJYJJh+RRLVIbSaMpAVrtmDD77yjiQD8YmJjeDVJwLQ4M8dPTTao+2MAxan
	qyupan/EHN60G6hWG9RMf9WT0dvEP+YOcElgSiGW5DCu0JnJiR1XHExzY2AHM/gYlDCgtg+0t1QaA
	QOzRWAO+Wt2f49cZACVjek2jx7OB+4DwpxAepk7GPZjg0Zze7c3dnjtPz7UlKnREszj6lYCuBnYc+
	B9xl5WpE6vPtLBnOYEdEhY1H6QNxnnAcJCIc3VhbEpBIaGfwBKkM3177rTGaKxzGivBm1D2VMTfnJ
	m+e8tdaKbRw2iWbShbug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXp5f-00000002f4m-495b;
	Mon, 30 Nov 2026 00:17:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXp5e-00000002f3z-2g01
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 00:17:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 675DC408CF;
	Mon, 30 Nov 2026 00:17:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795997873;
	b=24UT8xgpNbdQCBzl+tnCLM6LbVhjbln8YxpZRuHeVaffZxjw/1etJ/jEDjNTSoD3bXZJ
	 mUvtPCocTG3lfRvKDrlRUSnDFpTcIWy+VKxnj6NlI7EJRYQHJSnDibXODPm4VGA3ew+CT
	 BvjMXUkBfDpsEWKMjZhz3QKWBrWIU6Vzt6HhzTWJgdFWR+xk0+0g5TeyKQts5HzqMwRgG
	 m7gOr4HfR2zTjGiP+iwbnFM/eNlfxckMk6K0/NtPnvkccYCsjmRE/kAkRgeLa+qZiaKfJ
	 ZgJ7giM4teCb1f18jHPmHEP4B4/zld4ZJ+Ul03MBUB4kzWeJ3O7uqKzM7jesYRBOHCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795997873;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=X75V3MmR8yQsKKTfzAJnfC4ZGVSsyjMLypAd6xQ/TxM=;
	b=f5uqikaX5IOjD2X3EKLO0nDnhYFuLkiMNkqBKEoRPPo5ipEjafEiaWmDPaILOtVCgUzw
	 UHxo50pwqYUaPHmTpnHRjPPNalyvNxUgbxyK9caYnUTrsN3KV0tZN2ot/pEt29zWoGBcy
	 Kyyg2nBjgM6++uKoLk56sN9gC3LuVil9kGDv0GNpuY8r3tmcn3Eu4evVYsoWg0TuNpxea
	 I+lf63MdIrG6QP9mIfgjWMPZpYGxzkBkzQ62n8EXL1F9FWhCFjq2/LpmBrH4O9GHq1vsb
	 Tb4o8K5WDJeyyMknyhqHQqfYbJyl+PiWMmtJFJVgi8/17M5QWZfmtZwlZZYFoE3+QjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ACD341F00919;
	Mon, 30 Nov 2026 00:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997873;
	bh=X75V3MmR8yQsKKTfzAJnfC4ZGVSsyjMLypAd6xQ/TxM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Sw4+bVdsXtyxi54dF6KfIxQphCjtgCf1YrAFEBEvXhQHx7SGvqrx7Vh1FxrB2mV7O
	 synNpBzpV9MEGvo3146GQ8DWFsYnY5FjYznfe2bqvwepp/lLes1z41qeBDzLfi4klx
	 AWql6Kyqu8O3Rc+rG+O28e5VgTDr427EjX/W2n2Job7hzgzm7E3+HSe7/3qLRwZ4iv
	 vNhdF3T1I8V31VcRNvRa7L4W9q81bQmIpxtDPmmk7a8rfqsYWh2h6H2Cb9/RfgmXxE
	 /4SDHueZyK8IF/+9K25aiUVnkUG/BRkrFi/A5RKmzA26EXiGC69t0IZ+/2wK1thjid
	 4i696iNhjGbCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4278A4E60D;
	Mon, 30 Nov 2026 00:17:46 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Mon, 30 Nov 2026 00:14:02 +0000
Subject: [PATCH 6.1.y v2 2/2] nvme-tcp: sanitize request list handling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nvme-r2t-61v2-v2-2-bcb5d92ced96@certik.com>
References: <20261130-nvme-r2t-61v2-v2-0-bcb5d92ced96@certik.com>
In-Reply-To: <20261130-nvme-r2t-61v2-v2-0-bcb5d92ced96@certik.com>
To: stable@vger.kernel.org
Cc: Hannes Reinecke <hare@kernel.org>, Sagi Grimberg <sagi@grimberg.me>, 
 Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>, 
 Jens Axboe <axboe@fb.com>, linux-nvme@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795997640; l=2511;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=B3Xv/awJWbeOaZBaXvQSD9RVZXeL74n+3KGNSyaKnFc=;
 b=LwU+pJ1gMMhpRfu5EstoPmErfyLlw3zU44VjD+rLmXDGcmiaj6c1nyXLp1p/JhjNsAKfGoLAp
 RkIHgNmk44OBpty3Wb77XE36zHJpe3726q4KJRYQgwAa/UXGLxHifzM
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: dickson.wu@certik.com
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hannes Reinecke <hare@kernel.org>

commit 0bf04c874fcb1ae46a863034296e4b33d8fbd66c upstream.

Validate the request in nvme_tcp_handle_r2t() to ensure it's not part of
any list, otherwise a malicious R2T PDU might inject a loop in request
list processing.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
Signed-off-by: Christoph Hellwig <hch@lst.de>
[ adapted to 6.1.y: async queue_request() has a third argument ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Same added and removed lines as upstream; the only context
difference is 6.1.y's three-argument nvme_tcp_queue_request().
6.6.y carries this as 8f27d152b2a5.

Tested on 6.1.193: W=1 build of drivers/nvme/host/tcp.o on base
and patched, no warnings; both kernels boot under KVM and complete
an NVMe/TCP loopback connect, I/O and disconnect.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 drivers/nvme/host/tcp.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index d434c24e035d..d9bd7b757d3a 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -386,7 +386,8 @@ nvme_tcp_fetch_request(struct nvme_tcp_queue *queue)
 			return NULL;
 	}
 
-	list_del(&req->entry);
+	list_del_init(&req->entry);
+	init_llist_node(&req->lentry);
 	return req;
 }
 
@@ -494,6 +495,8 @@ static int nvme_tcp_init_request(struct blk_mq_tag_set *set,
 	req->queue = queue;
 	nvme_req(rq)->ctrl = &ctrl->ctrl;
 	nvme_req(rq)->cmd = &pdu->cmd;
+	init_llist_node(&req->lentry);
+	INIT_LIST_HEAD(&req->entry);
 
 	return 0;
 }
@@ -740,6 +743,14 @@ static int nvme_tcp_handle_r2t(struct nvme_tcp_queue *queue,
 		return -EPROTO;
 	}
 
+	if (llist_on_list(&req->lentry) ||
+	    !list_empty(&req->entry)) {
+		dev_err(queue->ctrl->ctrl.device,
+			"req %d unexpected r2t while processing request\n",
+			rq->tag);
+		return -EPROTO;
+	}
+
 	req->pdu_len = 0;
 	req->h2cdata_left = r2t_length;
 	req->h2cdata_offset = r2t_offset;
@@ -2376,6 +2387,8 @@ static void nvme_tcp_submit_async_event(struct nvme_ctrl *arg)
 	ctrl->async_req.offset = 0;
 	ctrl->async_req.curr_bio = NULL;
 	ctrl->async_req.data_len = 0;
+	init_llist_node(&ctrl->async_req.lentry);
+	INIT_LIST_HEAD(&ctrl->async_req.entry);
 
 	nvme_tcp_queue_request(&ctrl->async_req, true, true);
 }

-- 
2.43.0



