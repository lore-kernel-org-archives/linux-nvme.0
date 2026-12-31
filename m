Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF57606A6A8
	for <linux-nvme@archiver.kernel.org>; Thu, 31 Dec 2026 05:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=17pjfgR/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0SCsxjKU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=y4houGD/up6mBQ0SlgPdv+mJqR6uPRy/OpJvElkKdoc=; b=17pjfgR/UK3/nc
	COkjkYAJUOVyojKRG6cg5PiCmDVqIzF50hfeWdDUXuJEuhV79204/JAWnOwbb5V6d92piW7BGg468
	sAuI6Rz1LjvPNkVdeb/RTgitIbhgE37a9V4DLJvBgQLz35NTNYIIuH8xDlLD/NhD+xsvhFqLmVO86
	hEQaEZZvL/0YYOqJrEieYX6F27aEIoKTMuE5TR3kjhwMHIOUwYgNLDBV08SWFwCSNa6L0ItF/yY11
	O4eupqqBwkc3X9NdaupxZgZiaZAAJYeBCy5ga6XAnTrALib/21wXBQ1dwer2Mu58GoPHwsJtGJmXJ
	L6pPyrq7edCEGeUyY8cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj8KI-00000006tSg-0J0z;
	Thu, 31 Dec 2026 05:03:46 +0000
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj8KF-00000006tRL-30TZ
	for linux-nvme@lists.infradead.org;
	Thu, 31 Dec 2026 05:03:45 +0000
Received: by mail-pg1-x532.google.com with SMTP id 41be03b00d2f7-ce41378f809so5995368a12.1
        for <linux-nvme@lists.infradead.org>; Wed, 30 Dec 2026 21:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798693423; x=1799298223; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y4houGD/up6mBQ0SlgPdv+mJqR6uPRy/OpJvElkKdoc=;
        b=0SCsxjKUtN05Lm+Vo9kJMjcWtuqVVbe33q7xsZCWYQyHTByNaxdMfzSh2O8lBIeu7N
         duFeKLdoP1a5pvuY19XO5PeJ+IiHjTN0l1I9O25ASJ60Hgm0FNk9S4G7oBRTJi/svWl4
         7oYvUHWtd+wUmSUfxGfZuudzS9xysS4bAV/poOKZ4++6bzDDpxKWFZ35Wbn2XJAgdVUc
         vQb9Ss44H5wLcLfq4v9wkeSdfmueSkOqo88stKqMLs7r1hN28xro0npKiqQQjvD0Py5a
         DDKXUP32htEt5RoD5iEFHwD9EqvQO9n8bjInKkdbuccvqBc3aAaMhJvzZORThTmQ5dcX
         qTtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693423; x=1799298223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y4houGD/up6mBQ0SlgPdv+mJqR6uPRy/OpJvElkKdoc=;
        b=I75JJCw0Z+wVk0Bvq6GBdr65vYAuacTngtp4TxswqcP2oJ17N9cL0/ChEcmDK0bOxj
         0V4pTmUVbOS1bu10itT+sDQs1aUxvisqhM90azvCKL4Oe+HaJVVRKfzV0WLUiG+vW0/i
         tC21lQKaAi8CE3KqAvcV/M3cePsAzPYJOxNRiF5csvsEQFJw1UAgqiUrcrUwGpjSx9y4
         dR2KdZUEQZnOvqfLXsqa2cdeqR7T0ddmJfZJWWGB8rp0+tWUYXXQ0MGzw32oNDiC9FKw
         r/1dHjRxebbtXGwCrXSC+l2jG9fSVZvR7SQHbPhIsh4JY3RLuUJuuwrW7Cafn2U3llsh
         1BGg==
X-Forwarded-Encrypted: i=1; AL+hErGjrnfHD4p7KfMfMmwhLqOvuossP5qlsV40Vg8YhI5m1KZITTQ6zgufJ5pPEswLjcrFmbeSXb1yaRJr@lists.infradead.org
X-Gm-Message-State: AB4q+uEddIPbjqRdCqLYfhwFpjMC/D+uKhyOiddIhV/mBy6ewsy0Frrn
	vGJgg+VOs5DhzjGU9S9XFmfZvFq/jsOtC9k5A7T4ig1gbUqt6XACUo7w
X-Gm-Gg: AZFdTZcfn3uH9aGGxNGcTLuvRvPcr1CbzUItH2PviQ+tnZNDKvQza5j2F0+7kScuGsa
	5a3txBPFGMCaCg8UZprDXqWmf6IcdOx1bihetuRMotRFLlRBiVqDPTkGEg0P5+tDLAkVg9IdxAT
	IaU1UNEHzlhqPuSNMz7LL68HhaEuJzCs+mnIcvbPgxd59jAUQM4JzJftL+c8zejxEVCeca5riNy
	/tMsZRusFT0k+t2JaXNepxXI1nPDx9rQjLmRuJWqaYGjbg2isPeQqZCP2gTKCDrIDSP+H309TCz
	A7slsj2VGEHppHBXXw63Wa7vdNhPXBKWNM9jVKQMgWPg7rN1eVtQ275ewp41TTeoh2YD+MKk7bj
	aa8jDJu9Lom8+f8lQcnNQ+yATqXm8nEAqtZ+HhCAyc0Xl8tIhfjDhQYDFmiqIhcV76aOyqI78Wk
	hi09/r6TvKvHqcTitVtkojJiikJzlHGgBXv2uxmrx1M5c52URhGCtDqVYmFKLRX1xPt+81jC7g8
	sPYwDmtgrXaB7NQMMt28XuG5oXeh0PRpCnZ6KHPebjAoK8WrxqGXZaenyBeYL6PCiBYtByKOHuW
	NtN3iacbYhYCUg0odSghuBWagSupCvQhIwD+BqNhiklTPfrwv7UYAYlDVs6mmIGLE7b1z1qByt4
	8tIx3Xg92PxI4aiLbsUBAkdYXsw9kxBm/TGsEdaJXlV80Aguz67w3op/FiPf1gxehOMAwXvF1so
	PbOhbpEeaMbLStDNLmrwkOk2JS+t6jkoGQXJR7ywxvQwiGOOzS/NkmGKTnej5lBvpl9KFTXdal2
	l2FtQF1uQhI2d/31OuIw4aXsXNBX8KJGw==
X-Received: by 2002:a17:90b:35c3:b0:3b9:53f5:da24 with SMTP id 98e67ed59e1d1-3bbbb7d8dabmr24489597a91.45.1798693422556;
        Wed, 30 Dec 2026 21:03:42 -0800 (PST)
Received: from desktop-ukjw9at.dns (ec2-18-136-141-157.ap-southeast-1.compute.amazonaws.com. [18.136.141.157])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm25463690a91.1.2026.12.30.21.03.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:03:42 -0800 (PST)
From: Bin Luo <luob87709@gmail.com>
To: hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	cel@kernel.org,
	kbusch@kernel.org,
	hare@suse.de
Cc: john.fastabend@gmail.com,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	corbet@lwn.net,
	linux-nvme@lists.infradead.org,
	kernel-tls-handshake@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] nvmet-tcp: cancel pending TLS handshakes on teardown
Date: Thu, 31 Dec 2026 13:03:17 +0800
Message-ID: <20261231050317.452-3-luob87709@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231050317.452-1-luob87709@gmail.com>
References: <20261231050317.452-1-luob87709@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_210343_763740_129AEAA2 
X-CRM114-Status: GOOD (  17.52  )
X-Spam-Score: -1.9 (-)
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

Queues waiting in NVMET_TCP_Q_TLS_HANDSHAKE do not have
nvmet_tcp_state_change() installed and hold an extra handshake kref
along with a delayed timeout work (tls_handshake_tmo_work) queued on
nvmet_wq.

nvmet_tcp_destroy_port_queues() and nvmet_tcp_exit() only call
kernel_sock_shutdown(), which neither cancels pending TLS handshakes
nor disarms tls_handshake_tmo_work, allowing nvmet_tcp to unload while
the delayed work still points into unloaded module memory.  Also,
nvmet_tcp_tls_handshake() queues tls_handshake_tmo_work after
tls_server_hello_psk() publishes the request without holding a local
queue reference or rechecking queue->state, so an immediate handshake
failure can release and free the queue before queue_delayed_work() runs.

Fix this by:
- Calling nvmet_tcp_schedule_release_queue() after
  kernel_sock_shutdown() in a unified nvmet_tcp_shutdown_queue() helper
  used by both nvmet_tcp_destroy_port_queues() and nvmet_tcp_exit(),
  and guarding nvmet_tcp_tls_key_lookup() against overwriting
  NVMET_TCP_Q_DISCONNECTING.
- Checking the return value of tls_handshake_cancel() in
  nvmet_tcp_schedule_release_queue() (now reachable via
  nvmet_tcp_shutdown_queue()) and dropping the extra handshake reference
  only when cancellation succeeds.
- Holding a local queue reference across tls_server_hello_psk() and
  arming tls_handshake_tmo_work under queue->state_lock only while the
  queue is still in NVMET_TCP_Q_TLS_HANDSHAKE, and propagating the
  handshake submission error in nvmet_tcp_alloc_queue().
- Holding lock_sock() around the sk_state check and callback setup in
  nvmet_tcp_set_queue_sock() so inet_shutdown() cannot race past
  callback installation.
- Waiting for nvmet_tcp_queue_list to drain in nvmet_tcp_exit() via
  wait_event() with lockless list_empty_careful() before flushing
  nvmet_wq.

Fixes: 675b453e0241 ("nvmet-tcp: enable TLS handshake upcall")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/nvme/target/tcp.c | 63 ++++++++++++++++++++++++++++++++++-----
 1 file changed, 55 insertions(+), 8 deletions(-)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index d8c59ca..9047d37 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -246,6 +246,7 @@ struct nvmet_tcp_port {
 static DEFINE_IDA(nvmet_tcp_queue_ida);
 static LIST_HEAD(nvmet_tcp_queue_list);
 static DEFINE_MUTEX(nvmet_tcp_queue_mutex);
+static DECLARE_WAIT_QUEUE_HEAD(nvmet_tcp_queue_wq);
 
 static struct workqueue_struct *nvmet_tcp_wq;
 static const struct nvmet_fabrics_ops nvmet_tcp_ops;
@@ -1484,16 +1485,33 @@ static void nvmet_tcp_release_queue(struct kref *kref)
 
 static void nvmet_tcp_schedule_release_queue(struct nvmet_tcp_queue *queue)
 {
+	bool canceled = false;
+
 	spin_lock_bh(&queue->state_lock);
 	if (queue->state == NVMET_TCP_Q_TLS_HANDSHAKE) {
-		/* Socket closed during handshake */
-		tls_handshake_cancel(queue->sock->sk);
+		/*
+		 * If tls_handshake_cancel() fails, either no request is
+		 * pending or we lost the race with
+		 * nvmet_tcp_tls_handshake_done() or
+		 * nvmet_tcp_tls_handshake_timeout().  Callers reaching here
+		 * in NVMET_TCP_Q_TLS_HANDSHAKE have already shut down
+		 * queue->sock, so a winning completion will fail in
+		 * nvmet_tcp_set_queue_sock() and release the queue.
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
@@ -1692,6 +1710,8 @@ static void nvmet_tcp_release_queue_work(struct work_struct *w)
 
 	mutex_lock(&nvmet_tcp_queue_mutex);
 	list_del_init(&queue->queue_list);
+	if (list_empty(&nvmet_tcp_queue_list))
+		wake_up(&nvmet_tcp_queue_wq);
 	mutex_unlock(&nvmet_tcp_queue_mutex);
 
 	nvmet_tcp_restore_socket_callbacks(queue);
@@ -1813,6 +1833,7 @@ static int nvmet_tcp_set_queue_sock(struct nvmet_tcp_queue *queue)
 		ip_sock_set_tos(sock->sk, inet->rcv_tos);
 
 	ret = 0;
+	lock_sock(sock->sk);
 	write_lock_bh(&sock->sk->sk_callback_lock);
 	if (sock->sk->sk_state != TCP_ESTABLISHED) {
 		/*
@@ -1833,6 +1854,7 @@ static int nvmet_tcp_set_queue_sock(struct nvmet_tcp_queue *queue)
 		queue_work_on(queue_cpu(queue), nvmet_tcp_wq, &queue->io_work);
 	}
 	write_unlock_bh(&sock->sk->sk_callback_lock);
+	release_sock(sock->sk);
 
 	return ret;
 }
@@ -1896,7 +1918,8 @@ static int nvmet_tcp_tls_key_lookup(struct nvmet_tcp_queue *queue,
 		pr_warn("%s: queue %d failed to lookup key %x\n",
 			__func__, queue->idx, peerid);
 		spin_lock_bh(&queue->state_lock);
-		queue->state = NVMET_TCP_Q_FAILED;
+		if (queue->state != NVMET_TCP_Q_DISCONNECTING)
+			queue->state = NVMET_TCP_Q_FAILED;
 		spin_unlock_bh(&queue->state_lock);
 		status = PTR_ERR(tls_key);
 	} else {
@@ -1972,6 +1995,13 @@ static int nvmet_tcp_tls_handshake(struct nvmet_tcp_queue *queue)
 		return -EINVAL;
 	}
 
+	/*
+	 * Take one reference for the handshake callback and one local
+	 * reference to keep @queue alive across tls_server_hello_psk() and
+	 * timeout arming in case completion and release finish before
+	 * submission returns.
+	 */
+	kref_get(&queue->kref);
 	kref_get(&queue->kref);
 	pr_debug("queue %d: TLS ServerHello\n", queue->idx);
 	memset(&args, 0, sizeof(args));
@@ -1983,11 +2013,17 @@ static int nvmet_tcp_tls_handshake(struct nvmet_tcp_queue *queue)
 
 	ret = tls_server_hello_psk(&args, GFP_KERNEL);
 	if (ret) {
+		kref_put(&queue->kref, nvmet_tcp_release_queue);
 		kref_put(&queue->kref, nvmet_tcp_release_queue);
 		pr_err("failed to start TLS, err=%d\n", ret);
 	} else {
-		queue_delayed_work(nvmet_wq, &queue->tls_handshake_tmo_work,
-				   (unsigned long)timeout * HZ);
+		spin_lock_bh(&queue->state_lock);
+		if (queue->state == NVMET_TCP_Q_TLS_HANDSHAKE)
+			queue_delayed_work(nvmet_wq,
+					   &queue->tls_handshake_tmo_work,
+					   (unsigned long)timeout * HZ);
+		spin_unlock_bh(&queue->state_lock);
+		kref_put(&queue->kref, nvmet_tcp_release_queue);
 	}
 	return ret;
 }
@@ -2065,7 +2101,8 @@ static void nvmet_tcp_alloc_queue(struct nvmet_tcp_port *port,
 		sk->sk_data_ready = port->data_ready;
 		write_unlock_bh(&sk->sk_callback_lock);
 		if (!nvmet_tcp_try_peek_pdu(queue)) {
-			if (!nvmet_tcp_tls_handshake(queue))
+			ret = nvmet_tcp_tls_handshake(queue);
+			if (!ret)
 				return;
 			/* TLS handshake failed, terminate the connection */
 			goto out_destroy_sq;
@@ -2083,6 +2120,8 @@ static void nvmet_tcp_alloc_queue(struct nvmet_tcp_port *port,
 out_destroy_sq:
 	mutex_lock(&nvmet_tcp_queue_mutex);
 	list_del_init(&queue->queue_list);
+	if (list_empty(&nvmet_tcp_queue_list))
+		wake_up(&nvmet_tcp_queue_wq);
 	mutex_unlock(&nvmet_tcp_queue_mutex);
 	nvmet_sq_destroy(&queue->nvme_sq);
 out_free_connect:
@@ -2221,6 +2260,12 @@ err_port:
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
@@ -2228,7 +2273,7 @@ static void nvmet_tcp_destroy_port_queues(struct nvmet_tcp_port *port)
 	mutex_lock(&nvmet_tcp_queue_mutex);
 	list_for_each_entry(queue, &nvmet_tcp_queue_list, queue_list)
 		if (queue->port == port)
-			kernel_sock_shutdown(queue->sock, SHUT_RDWR);
+			nvmet_tcp_shutdown_queue(queue);
 	mutex_unlock(&nvmet_tcp_queue_mutex);
 }
 
@@ -2369,8 +2414,10 @@ static void __exit nvmet_tcp_exit(void)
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
-- 
2.43.0


