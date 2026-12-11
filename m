Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C76606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 08:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3Ski3+LK;
	dkim=pass (1024-bit key) header.d=easystack.cn header.i=@easystack.cn header.a=rsa-sha256 header.s=default header.b=WH2rbHIU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+goFobJ6Njcitl2U02wpeAc6xOIFjg6swJ0aWl8oSi8=; b=3Ski3+LKmLqT23ybiK/tgJLxxS
	T7U3HFYATycVAnr/XrM9yHujy0xkiq/HYD80fP2ejT7lzUsqN3Lm+JMoB4tRkD9r1lfHlb7EXVF+e
	yVtwtgTZNpjIA7Xz4rcBrLW19hW8aZgiTZudjTAvkKEv8SkbHZAh/wgIPbt0GyaIk7UDUT3uzo5rj
	kwByWQ82RqVLwc3NuPm9xFWy6sJt4f4PdasARbcMizw1ji53q4OOzumAme8+/M/nUTIGu6kBCCs75
	mIuBPzlsLmKof2UjEXGWVTYpK7hWmdjBBxVSC3WzjZb2C6HhIGqrdqeq6+Wr7ThEADyNNspQtezT7
	VuyERPwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvjd-0000000022d-1Quu;
	Fri, 11 Dec 2026 08:12:09 +0000
Received: from mail-m3280.qiye.163.com ([220.197.32.80])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvjZ-0000000021N-36bT
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 08:12:07 +0000
Received: from littetime.. (unknown [218.94.118.90])
	by smtp.qiye.163.com (Hmail) with ESMTP id 26b8d41d2;
	Fri, 11 Dec 2026 16:11:53 +0800 (GMT+08:00)
From: "jingtao.liang" <jingtao.liang@easystack.cn>
To: linux-nvme@lists.infradead.org
Cc: hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	stable@vger.kernel.org,
	jingtao.liang@easystack.cn
Subject: [PATCH] nvmet-rdma: avoid use-after-free in discovery address lookup
Date: Fri, 11 Dec 2026 16:11:48 +0800
Message-ID: <20261211081148.1726460-1-jingtao.liang@easystack.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa264289f4f022ekunm68dd103edd22a
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFJQjdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQ0MfVk1LHh0aH08dSkpCT1YVFA
	kWGhdVGRETFhoSFyQUDg9ZV1kYEgtZQVlJSkNVQk9VSkpDVUJLWVdZFhoPEhUdFFlBWUtVVkpVS1
	VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=WH2rbHIUf9V3rBglIiRWV5foEF9qTbNldPTjDNa14/1YvhQDotGdQk+A9TPOUy//0FRRZ/kwYtKjtoibb/KpFDERuktXTZzI7LfWX0dC5YFiK4FI4/po2JsHyYyN4t6C8FR+EYywB8XP9exdD6PVn1MR3HcQYHNdDqpA+q5WB4w=; s=default; c=relaxed/relaxed; d=easystack.cn; v=1;
	bh=+goFobJ6Njcitl2U02wpeAc6xOIFjg6swJ0aWl8oSi8=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_001206_249808_0253A3F5 
X-CRM114-Status: GOOD (  13.72  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Removing a listening RDMA port disconnects its queues asynchronously and
frees the transport-private port without waiting for outstanding
requests. A Discovery Get Log Page request can still be executing on one
of those queues after nport->priv has been freed.

nvmet_rdma_disc_port_addr() dereferences that private port and its
listening CM ID to check whether the listener uses a wildcard address.
This can access freed memory or a cleared CM ID while building the
discovery log.

An OFED 25.10 deployment on a 6.6-based arm64 kernel hit a NULL pointer
dereference at address 0x20 with the following trace (timestamps omitted):

  Workqueue: ib-comp-wq ib_cq_poll_work [ib_core]
  pc : inet_addr_is_any+0x28/0xd8
  lr : nvmet_rdma_disc_port_addr+0x38/0x98 [nvmet_rdma]
  Call trace:
   inet_addr_is_any+0x28/0xd8
   nvmet_rdma_disc_port_addr+0x38/0x98 [nvmet_rdma]
   nvmet_execute_disc_get_log_page+0x1b4/0x368 [nvmet]
   nvmet_rdma_execute_command+0x80/0x168 [nvmet_rdma]
   nvmet_rdma_handle_command+0x1dc/0x330 [nvmet_rdma]
   nvmet_rdma_recv_done+0x98/0x178 [nvmet_rdma]
   __ib_process_cq+0xa4/0x188 [ib_core]
   ib_cq_poll_work+0x38/0xb8 [ib_core]
   process_one_work+0x180/0x3e0
   worker_thread+0x240/0x3b8
   kthread+0xf0/0x108
   ret_from_fork+0x10/0x20

Cache the wildcard-address flag in the queue when it is allocated, while
the listening port is still valid. Use the flag and the request queue's
connection CM ID in discovery address lookup, so the callback no longer
needs the transport-private listening port. Queue teardown waits in
nvmet_sq_destroy() for outstanding requests before destroying that CM
ID. Keep returning the configured traddr for explicit listening
addresses.

Fixes: 4c6526858810 ("nvmet: don't return "any" ip address in discovery log page")
Cc: stable@vger.kernel.org
Signed-off-by: jingtao.liang <jingtao.liang@easystack.cn>
---
 drivers/nvme/target/rdma.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
index f386c38..c104368 100644
--- a/drivers/nvme/target/rdma.c
+++ b/drivers/nvme/target/rdma.c
@@ -114,6 +114,7 @@ struct nvmet_rdma_queue {
 	int			send_queue_size;
 
 	struct list_head	queue_list;
+	bool			listen_any;
 };
 
 struct nvmet_rdma_port {
@@ -1495,6 +1496,8 @@ nvmet_rdma_alloc_queue(struct nvmet_rdma_device *ndev,
 	queue->dev = ndev;
 	queue->cm_id = cm_id;
 	queue->port = port->nport;
+	/* Discovery requests can outlive the listening RDMA port. */
+	queue->listen_any = inet_addr_is_any(&port->addr);
 
 	spin_lock_init(&queue->state_lock);
 	queue->state = NVMET_RDMA_Q_CONNECTING;
@@ -2050,14 +2053,13 @@ static void nvmet_rdma_remove_port(struct nvmet_port *nport)
 static void nvmet_rdma_disc_port_addr(struct nvmet_req *req,
 		struct nvmet_port *nport, char *traddr)
 {
-	struct nvmet_rdma_port *port = nport->priv;
-	struct rdma_cm_id *cm_id = port->cm_id;
+	struct nvmet_rdma_rsp *rsp =
+		container_of(req, struct nvmet_rdma_rsp, req);
+	struct nvmet_rdma_queue *queue = rsp->queue;
 
-	if (inet_addr_is_any(&cm_id->route.addr.src_addr)) {
-		struct nvmet_rdma_rsp *rsp =
-			container_of(req, struct nvmet_rdma_rsp, req);
-		struct rdma_cm_id *req_cm_id = rsp->queue->cm_id;
-		struct sockaddr *addr = (void *)&req_cm_id->route.addr.src_addr;
+	if (queue->listen_any) {
+		struct sockaddr *addr =
+			(void *)&queue->cm_id->route.addr.src_addr;
 
 		sprintf(traddr, "%pISc", addr);
 	} else {

base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
-- 
2.43.0


