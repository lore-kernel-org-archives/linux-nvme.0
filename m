Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 087ED606A31F
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 11:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nA7VRPxD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4A0ixsd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:References:
	In-Reply-To:Cc:To:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1kKMja5GblOQYNZ7l4qAcmj8GJWvNpraEzGeRaoUN5g=; b=nA7VRPxDx+P/1fSZ9lkoa9Ink+
	qL2qVzEa18vXRAgt3Dk9949bM6XTX7BKaSyjyElS9rqawCEEes3VZ3IRH6tYkOZUN7TmlOEW1wqyy
	QNrWtoYiOkWFu9mB3I179Fmk/pEsD2Sn1cYl1MqEZMT4hB3YIiFvL161q4pQz57XILBfTYSOSkWLT
	cM5CV1+Z5WTsuuRFopk+K7VEmVlzKVRp6U1RSqcNL0jz891qaniDJCSoWm3DpSL5hzq94C8oQHwHm
	mDrBka8JUF2rXRMsyEAPBW2buI8j2z94b++sHgS3bjn3oiWtnMQz7DT26E5rCnfCDbyyJDjV4LIvr
	UyKpidUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQ9V-0000000HN7C-1nNh;
	Sat, 26 Dec 2026 11:41:33 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQ9O-0000000HN6g-2Lt6
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 11:41:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4C72140047;
	Sat, 26 Dec 2026 11:41:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285286;
	b=NFic/7SVwokmVJFEdkBLhGKOO7qf/Mo71N5wVDa/2Fkg7P+yVTKX6H1nxy9iYeIbUiaG
	 YPpMPddYKctAn5g5RdliDai0XSSTk5fRxFu71tUUvXdfFn6fe9+wzkzCZhmI+in2+8VzR
	 gepXEdOI9+F5q1IagtxpJSTHq+CmYS4hWHSDj665qKK3UZYkfnUpI7Jr/QcS6s1xsuYh/
	 oX99f3jPq+L7CHkLAwncIvlecjZFnyxtB0aBuqitC7hqtb1ySfoCex/CQVNAVGsc08ddC
	 TZ8IFHb7Whdt6auWZ7AWyHUfVES1WDhmJs6eI2ahJXK8u+uFfz7qMNr6Myt7pMnbS8Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285286;
	h=DKIM-Signature:Received:From:Date:Subject:To:Cc:In-Reply-To:
	 References:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1kKMja5GblOQYNZ7l4qAcmj8GJWvNpraEzGeRaoUN5g=;
	b=MN/T9ZC0KpcloWB7uxjThXfdoKaYAaXesLcu5DS8c4Yto6lvYI06/hT8irtThoUnaAa/
	 DjcaZxuUmHbqtkI9VVHPa2wd7nVXwZX/8x0Knd/+JydD8Rz6MqFOA89yi1iXStvBXPCtI
	 DpgAZHOWKpoG3WJKhV5dYKidu7yHg3VYkJtfAuRH6rW9wMgjUCxtPhmJYEo2W3LjCbBac
	 mKeSnxGhXaCE5uiT0L16whG6dEt5LWO3v5GB+d5TSaLHRPiWZ9OQWR3k+9C+yANonoBjC
	 Vei1ys6RWwZHrGLh1jG5j53vUPvxA6erzYnw0Y1k4Zv3ntBjSFOq/V9fxda6SCn+07A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8BD6A1F000DB;
	Sat, 26 Dec 2026 11:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285286;
	bh=1kKMja5GblOQYNZ7l4qAcmj8GJWvNpraEzGeRaoUN5g=;
	h=From:Date:Subject:To:Cc:In-Reply-To:References:Reply-To;
	b=G4A0ixsdH6Z76OimO+xqwnBZ82WnsKK8xTdpr/CPn6bTCpSKicPQ1mX1Siu6VyJ0w
	 9eDslF0dlcko1sct7qXVF5XmRNR4xmWBZ7phgnMiemZh1C6MQBMFVA2/CewqYg2cAC
	 XrE3kB8WUh4wge5Zr5ADtVj3yHa4UXavypQyQ3DgFURJjWSpxM+jYjooZDk4AIhECC
	 l3wnjD680gdRNV/O/IROK+J4v40G0j9UjqwDYFWuc+HdE5bfMIticbRyFD3iRxYGlc
	 2J4c8lMaN5YzEMUy42c1cqdvuyh6hrmaWa+DeNia7w9Gpw1NGP7tsXppnqjoV7Nku3
	 4OPR9TD7edMow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1789757BF9;
	Sat, 26 Dec 2026 11:41:25 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 19:40:48 +0800
Subject: [PATCH v2 2/2] nvmet-tcp: cancel pending TLS handshakes on
 teardown
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, 
 Chaitanya Kulkarni <kch@nvidia.com>, Chuck Lever <cel@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Hannes Reinecke <hare@suse.de>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, linux-nvme@lists.infradead.org, 
 kernel-tls-handshake@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <179828528297.375.18240648583500908070.nvmet-tcp-tls-teardown-v2-0@b4>
References: <179828528297.375.18240648583500908070.nvmet-tcp-tls-teardown-v2-0@b4>
Message-ID: <179828528298.375.3071958466544341285.nvmet-tcp-tls-teardown-v2-2@b4>
X-Mailer: b4 0.16.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285283; l=6667;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=YdZOjdnRcwHvmE0Urp3iLPD066zqHJI4HYGn2TrW22M=;
 b=ubcpBrARSAJooTZ3nAgKRg0rcZE/BAq/MnNGHzcK2T0S/xXw27uwvNJZIL6Ex2+V3hLNm4QSS
 pQMQXVS2vXzAmeVDKofHMtwFbZ4FUGO0XhkP60v5kEF4lfCxC4gVRBo
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: luob87709@gmail.com
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bin Luo <luob87709@gmail.com>

Queues waiting in NVMET_TCP_Q_TLS_HANDSHAKE do not have
nvmet_tcp_state_change() installed and hold an extra handshake kref
along with a delayed timeout work (tls_handshake_tmo_work) queued on
nvmet_wq.

nvmet_tcp_destroy_port_queues() and nvmet_tcp_exit() only call
kernel_sock_shutdown(), which neither cancels pending TLS handshakes
nor disarms tls_handshake_tmo_work, allowing nvmet_tcp to unload while
the delayed work still points into unloaded module memory.  In addition,
nvmet_tcp_schedule_release_queue() ignores the return value of
tls_handshake_cancel(), leaking the handshake reference when
cancellation succeeds and tripping WARN_ON() when it loses the race
with nvmet_tcp_tls_handshake_done().

Fix this by:
- Checking tls_handshake_cancel() in nvmet_tcp_schedule_release_queue()
  and dropping the extra handshake reference only when cancellation
  succeeds.
- Calling nvmet_tcp_schedule_release_queue() after
  kernel_sock_shutdown() in a unified nvmet_tcp_shutdown_queue() helper
  used by both nvmet_tcp_destroy_port_queues() and nvmet_tcp_exit(),
  and guarding nvmet_tcp_tls_key_lookup() against overwriting
  NVMET_TCP_Q_DISCONNECTING.
- Holding lock_sock() around the sk_state check and callback setup in
  nvmet_tcp_set_queue_sock() so inet_shutdown() cannot race past
  callback installation.
- Passing THIS_MODULE via args.ta_owner so nvmet_tcp cannot be unloaded
  while tlshd is still executing nvmet_tcp_tls_handshake_done().
- Waiting for nvmet_tcp_queue_list to drain in nvmet_tcp_exit() via
  wait_event() with lockless list_empty_careful() before flushing
  nvmet_wq.

Fixes: 675b453e0241 ("nvmet-tcp: enable TLS handshake upcall")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/nvme/target/tcp.c | 40 ++++++++++++++++++++++++++++++++++-----
 1 file changed, 35 insertions(+), 5 deletions(-)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index d8c59ca..cdfd1de 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -246,6 +246,7 @@ struct nvmet_tcp_port {
 static DEFINE_IDA(nvmet_tcp_queue_ida);
 static LIST_HEAD(nvmet_tcp_queue_list);
 static DEFINE_MUTEX(nvmet_tcp_queue_mutex);
+static DECLARE_WAIT_QUEUE_HEAD(nvmet_tcp_queue_wq);
 
 static struct workqueue_struct *nvmet_tcp_wq;
 static const struct nvmet_fabrics_ops nvmet_tcp_ops;
@@ -1484,16 +1485,29 @@ static void nvmet_tcp_release_queue(struct kref *kref)
 
 static void nvmet_tcp_schedule_release_queue(struct nvmet_tcp_queue *queue)
 {
+	bool canceled = false;
+
 	spin_lock_bh(&queue->state_lock);
 	if (queue->state == NVMET_TCP_Q_TLS_HANDSHAKE) {
-		/* Socket closed during handshake */
-		tls_handshake_cancel(queue->sock->sk);
+		/*
+		 * If tls_handshake_cancel() fails we've lost the race with
+		 * nvmet_tcp_tls_handshake_done(), which will release the
+		 * queue once the handshake completes.
+		 */
+		if (!tls_handshake_cancel(queue->sock->sk)) {
+			spin_unlock_bh(&queue->state_lock);
+			return;
+		}
+		canceled = true;
 	}
 	if (queue->state != NVMET_TCP_Q_DISCONNECTING) {
 		queue->state = NVMET_TCP_Q_DISCONNECTING;
 		kref_put(&queue->kref, nvmet_tcp_release_queue);
 	}
 	spin_unlock_bh(&queue->state_lock);
+
+	if (canceled)
+		kref_put(&queue->kref, nvmet_tcp_release_queue);
 }
 
 static inline void nvmet_tcp_arm_queue_deadline(struct nvmet_tcp_queue *queue)
@@ -1692,6 +1706,8 @@ static void nvmet_tcp_release_queue_work(struct work_struct *w)
 
 	mutex_lock(&nvmet_tcp_queue_mutex);
 	list_del_init(&queue->queue_list);
+	if (list_empty(&nvmet_tcp_queue_list))
+		wake_up(&nvmet_tcp_queue_wq);
 	mutex_unlock(&nvmet_tcp_queue_mutex);
 
 	nvmet_tcp_restore_socket_callbacks(queue);
@@ -1813,6 +1829,7 @@ static int nvmet_tcp_set_queue_sock(struct nvmet_tcp_queue *queue)
 		ip_sock_set_tos(sock->sk, inet->rcv_tos);
 
 	ret = 0;
+	lock_sock(sock->sk);
 	write_lock_bh(&sock->sk->sk_callback_lock);
 	if (sock->sk->sk_state != TCP_ESTABLISHED) {
 		/*
@@ -1833,6 +1850,7 @@ static int nvmet_tcp_set_queue_sock(struct nvmet_tcp_queue *queue)
 		queue_work_on(queue_cpu(queue), nvmet_tcp_wq, &queue->io_work);
 	}
 	write_unlock_bh(&sock->sk->sk_callback_lock);
+	release_sock(sock->sk);
 
 	return ret;
 }
@@ -1896,7 +1914,8 @@ static int nvmet_tcp_tls_key_lookup(struct nvmet_tcp_queue *queue,
 		pr_warn("%s: queue %d failed to lookup key %x\n",
 			__func__, queue->idx, peerid);
 		spin_lock_bh(&queue->state_lock);
-		queue->state = NVMET_TCP_Q_FAILED;
+		if (queue->state != NVMET_TCP_Q_DISCONNECTING)
+			queue->state = NVMET_TCP_Q_FAILED;
 		spin_unlock_bh(&queue->state_lock);
 		status = PTR_ERR(tls_key);
 	} else {
@@ -1976,6 +1995,7 @@ static int nvmet_tcp_tls_handshake(struct nvmet_tcp_queue *queue)
 	pr_debug("queue %d: TLS ServerHello\n", queue->idx);
 	memset(&args, 0, sizeof(args));
 	args.ta_sock = queue->sock;
+	args.ta_owner = THIS_MODULE;
 	args.ta_done = nvmet_tcp_tls_handshake_done;
 	args.ta_data = queue;
 	args.ta_keyring = key_serial(queue->port->nport->keyring);
@@ -2083,6 +2103,8 @@ static void nvmet_tcp_alloc_queue(struct nvmet_tcp_port *port,
 out_destroy_sq:
 	mutex_lock(&nvmet_tcp_queue_mutex);
 	list_del_init(&queue->queue_list);
+	if (list_empty(&nvmet_tcp_queue_list))
+		wake_up(&nvmet_tcp_queue_wq);
 	mutex_unlock(&nvmet_tcp_queue_mutex);
 	nvmet_sq_destroy(&queue->nvme_sq);
 out_free_connect:
@@ -2221,6 +2243,12 @@ err_port:
 	return ret;
 }
 
+static void nvmet_tcp_shutdown_queue(struct nvmet_tcp_queue *queue)
+{
+	kernel_sock_shutdown(queue->sock, SHUT_RDWR);
+	nvmet_tcp_schedule_release_queue(queue);
+}
+
 static void nvmet_tcp_destroy_port_queues(struct nvmet_tcp_port *port)
 {
 	struct nvmet_tcp_queue *queue;
@@ -2228,7 +2256,7 @@ static void nvmet_tcp_destroy_port_queues(struct nvmet_tcp_port *port)
 	mutex_lock(&nvmet_tcp_queue_mutex);
 	list_for_each_entry(queue, &nvmet_tcp_queue_list, queue_list)
 		if (queue->port == port)
-			kernel_sock_shutdown(queue->sock, SHUT_RDWR);
+			nvmet_tcp_shutdown_queue(queue);
 	mutex_unlock(&nvmet_tcp_queue_mutex);
 }
 
@@ -2369,8 +2397,10 @@ static void __exit nvmet_tcp_exit(void)
 	flush_workqueue(nvmet_wq);
 	mutex_lock(&nvmet_tcp_queue_mutex);
 	list_for_each_entry(queue, &nvmet_tcp_queue_list, queue_list)
-		kernel_sock_shutdown(queue->sock, SHUT_RDWR);
+		nvmet_tcp_shutdown_queue(queue);
 	mutex_unlock(&nvmet_tcp_queue_mutex);
+	wait_event(nvmet_tcp_queue_wq,
+		   list_empty_careful(&nvmet_tcp_queue_list));
 	flush_workqueue(nvmet_wq);
 
 	destroy_workqueue(nvmet_tcp_wq);



