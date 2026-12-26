Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC55606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 10:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xWb4weZg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5UKcJXc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Cc:To:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ML3pk/rH6+SxNw5H4bP6/yn7T46hzqSLc6XrhGzEchw=; b=xWb4weZg3mO8fKelY0w4GhhMfH
	6hYqSQ96fcbXnkZub+l0wa9WX/y9GalcyrXCmKoMqLIf+YNM0B+VVgB39Fg4lfjs2fjRuPBmqjbUg
	GxuH2saBGqmsFMeuBcEZ6E9iNuyOr71NLSF+aE4EkLJEZVTOHDpDR8TpOPt54uV+GzEIAdjGZBaFQ
	nQIPZev7R4fOBve8ZtJQx6JWW0y/Q7d+zlNEP9A0fMYbXpodA5a3QRu4qezZpQlft7OC3QF/ukm8o
	u3Ks3+voLblj816Q0M6r0m2pVO0KuZFXi5CuSJx5W1kt6NOlKJuFkB3r/mwViPCO4mbPS8Gp+vF25
	ZLG5H0pQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhPCg-0000000HKsS-0hmZ;
	Sat, 26 Dec 2026 10:40:46 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhPCc-0000000HKs7-1lU6
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 10:40:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 850044096E;
	Sat, 26 Dec 2026 10:40:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798281641;
	b=bmRRh44ScrpNgpBPRz0xooKzdMAfaCEt3xlh1dNilk8Y4kyTk9h5/S5g4nPla7Y05j9u
	 1kKsXKcUG/WuOJKyxwMUGpMIAYhDOHh+qJAkev81fCHD03Wt7pQO6RQiutu0vxbvuIOR7
	 ZNSDnmR1lsccG6UOyO0zoLQTyeYefgGh+GOOMTFGdkrB5MrD/tb95ex0POyJVAyzOFqgF
	 gFNo98XgrfBcfIpN0ASImdVrmHGosv4JLkGyLtvTamZElK9eVVRTfD/djqJwNZmMkgiLJ
	 OFqTfs9LM+1eMHma1vVRioCmva0jxZcQEUBx+aPABtj1pQywkuYxzM1zBzQSKPYas4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798281641;
	h=DKIM-Signature:Received:From:Date:Subject:To:Cc:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=ML3pk/rH6+SxNw5H4bP6/yn7T46hzqSLc6XrhGzEchw=;
	b=NbhTt8holhsbtvo/37iPKiu/KNhNZFDidv5ckIPMuySp+Yx/71g0ADePk3shI6eH3ben
	 hi3uwyTBKE/T84mM4dUjhcqbeXA+RvA9nk3eMrX2TxQNbnAc/cWd2CO2kZyIuCv3U+PwF
	 k3c6TWzmB0WjO6MKCRzFq1JFtODAMvtVdkk2PGY7AERx5sgr4zCP4aoG/sj2CglP3pwmO
	 9qoIazVnf19NsYkzPJiZjavnIPPgJwtwYzYTsPSHPkPHGt9UZdHbuCS9gCKkYhsgb6Nw6
	 thiDb6HgqWrvHgb4waULXz421081VR8AZ5QdtQ+fwGM6+ZwbSKvfUd0qXoURzxuwDXg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D9F8A1F000D9;
	Sat, 26 Dec 2026 10:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798281641;
	bh=ML3pk/rH6+SxNw5H4bP6/yn7T46hzqSLc6XrhGzEchw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=T5UKcJXc+xu7/L1cspVNbpup4tQHN/mZ8Kh8I7khhCeS+peSLEXBE7+ir8JkD/YWm
	 ivB5QTTJgNSjA2d6P/84gFJe3JRPRQGTbdrahbbOcAxbSPEAQxEJKA3fspF3l7tLxk
	 +dYo5BInJsKyJvBCeNqbuwwWjtwNeHdFPj1HW5dQ/sqe5uKZ1RZLeRXDVwjY1p3KzZ
	 iPl0PJ/sOYpzcyDi2Hv8AeGITJMRUceS97XrFrZxNeyzYwLW44o4GfFb8krknYOpG6
	 z7IHABZyaWpInPVW+sCCZoiMw8Pzz8AR4Lrgd4k6Ag8vs2efKb4vOMkVrw7nzb8/05
	 tE20YpgEo0wdw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6A2FC57BCD;
	Sat, 26 Dec 2026 10:40:40 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 17:31:37 +0800
Subject: [PATCH] nvmet-tcp: cancel pending TLS handshakes on teardown
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, 
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Hannes Reinecke <hare@suse.de>, Keith Busch <kbusch@kernel.org>, 
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Message-ID: <179828163914.381.11061473304877328202.nvmet-tcp-tls-teardown-v1@b4>
X-Mailer: b4 0.16.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798281639; l=5439;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=ei4cCU5iHlvHETY3UxhHDdwDj8+Q3HgFYqYo9b/R1Eg=;
 b=EHYwrenRwmQwd6s9hah8p5MbaRhfHSI8rVZ8xv9thuhdjBLWMHPB5afKj7m1aBRDl+yT0+/c0
 jOVxNIGCFd4C2SyoriwO8r9oYr8+v52hw7CwZHkSBEj2XSVdJGgAqPr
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

Queues waiting for a TLS handshake in NVMET_TCP_Q_TLS_HANDSHAKE do not
have nvmet_tcp_state_change() installed on their socket and hold an
extra queue reference for nvmet_tcp_tls_handshake_done() along with a
delayed timeout work (tls_handshake_tmo_work) queued on nvmet_wq.

Both nvmet_tcp_destroy_port_queues() and nvmet_tcp_exit() only call
kernel_sock_shutdown(queue->sock, SHUT_RDWR), which neither triggers
queue release nor cancels the pending handshake or its delayed timeout
work.  In nvmet_tcp_exit(), flush_workqueue(nvmet_wq) does not flush
unexpired delayed work or wait for an in-flight handshake completion
callback, allowing nvmet_tcp to unload while tls_handshake_tmo_work
still points into unloaded module memory and faults when the timer
expires.

In addition, nvmet_tcp_schedule_release_queue() ignores the return
value of tls_handshake_cancel(): when cancellation succeeds, the extra
handshake reference is leaked; when cancellation loses the race with
nvmet_tcp_tls_handshake_done(), changing the state to
NVMET_TCP_Q_DISCONNECTING trips WARN_ON() and leaks the queue.

Cancel pending TLS handshakes on queue shutdown, drop the handshake
reference only when tls_handshake_cancel() succeeds (leaving release
to the completion callback otherwise), and wait for nvmet_tcp_queue_list
to drain before flushing nvmet_wq and destroying module resources in
nvmet_tcp_exit().

Fixes: 675b453e0241 ("nvmet-tcp: enable TLS handshake upcall")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/nvme/target/tcp.c | 58 ++++++++++++++++++++++++++++++++++++---
 1 file changed, 54 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index d8c59ca..a06e056 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -246,6 +246,7 @@ struct nvmet_tcp_port {
 static DEFINE_IDA(nvmet_tcp_queue_ida);
 static LIST_HEAD(nvmet_tcp_queue_list);
 static DEFINE_MUTEX(nvmet_tcp_queue_mutex);
+static DECLARE_WAIT_QUEUE_HEAD(nvmet_tcp_queue_wq);
 
 static struct workqueue_struct *nvmet_tcp_wq;
 static const struct nvmet_fabrics_ops nvmet_tcp_ops;
@@ -1484,16 +1485,52 @@ static void nvmet_tcp_release_queue(struct kref *kref)
 
 static void nvmet_tcp_schedule_release_queue(struct nvmet_tcp_queue *queue)
 {
+	bool handshake_canceled = false;
+
 	spin_lock_bh(&queue->state_lock);
 	if (queue->state == NVMET_TCP_Q_TLS_HANDSHAKE) {
-		/* Socket closed during handshake */
-		tls_handshake_cancel(queue->sock->sk);
+		/*
+		 * Socket closed during handshake. If cancellation loses the
+		 * race with nvmet_tcp_tls_handshake_done(), leave state and
+		 * release handling to the completion callback.
+		 */
+		if (!tls_handshake_cancel(queue->sock->sk)) {
+			spin_unlock_bh(&queue->state_lock);
+			return;
+		}
+		handshake_canceled = true;
 	}
 	if (queue->state != NVMET_TCP_Q_DISCONNECTING) {
 		queue->state = NVMET_TCP_Q_DISCONNECTING;
 		kref_put(&queue->kref, nvmet_tcp_release_queue);
 	}
 	spin_unlock_bh(&queue->state_lock);
+
+	if (handshake_canceled)
+		kref_put(&queue->kref, nvmet_tcp_release_queue);
+}
+
+static void nvmet_tcp_cancel_tls_handshake(struct nvmet_tcp_queue *queue)
+{
+	bool canceled = false;
+
+	spin_lock_bh(&queue->state_lock);
+	if (queue->state == NVMET_TCP_Q_TLS_HANDSHAKE &&
+	    tls_handshake_cancel(queue->sock->sk)) {
+		queue->state = NVMET_TCP_Q_DISCONNECTING;
+		kref_put(&queue->kref, nvmet_tcp_release_queue);
+		canceled = true;
+	}
+	spin_unlock_bh(&queue->state_lock);
+
+	if (canceled)
+		kref_put(&queue->kref, nvmet_tcp_release_queue);
+}
+
+static void nvmet_tcp_shutdown_queue(struct nvmet_tcp_queue *queue)
+{
+	kernel_sock_shutdown(queue->sock, SHUT_RDWR);
+	nvmet_tcp_cancel_tls_handshake(queue);
 }
 
 static inline void nvmet_tcp_arm_queue_deadline(struct nvmet_tcp_queue *queue)
@@ -1692,6 +1729,8 @@ static void nvmet_tcp_release_queue_work(struct work_struct *w)
 
 	mutex_lock(&nvmet_tcp_queue_mutex);
 	list_del_init(&queue->queue_list);
+	if (list_empty(&nvmet_tcp_queue_list))
+		wake_up(&nvmet_tcp_queue_wq);
 	mutex_unlock(&nvmet_tcp_queue_mutex);
 
 	nvmet_tcp_restore_socket_callbacks(queue);
@@ -2228,7 +2267,7 @@ static void nvmet_tcp_destroy_port_queues(struct nvmet_tcp_port *port)
 	mutex_lock(&nvmet_tcp_queue_mutex);
 	list_for_each_entry(queue, &nvmet_tcp_queue_list, queue_list)
 		if (queue->port == port)
-			kernel_sock_shutdown(queue->sock, SHUT_RDWR);
+			nvmet_tcp_shutdown_queue(queue);
 	mutex_unlock(&nvmet_tcp_queue_mutex);
 }
 
@@ -2360,6 +2399,16 @@ err:
 	return ret;
 }
 
+static bool nvmet_tcp_queue_list_empty(void)
+{
+	bool empty;
+
+	mutex_lock(&nvmet_tcp_queue_mutex);
+	empty = list_empty(&nvmet_tcp_queue_list);
+	mutex_unlock(&nvmet_tcp_queue_mutex);
+	return empty;
+}
+
 static void __exit nvmet_tcp_exit(void)
 {
 	struct nvmet_tcp_queue *queue;
@@ -2369,8 +2418,9 @@ static void __exit nvmet_tcp_exit(void)
 	flush_workqueue(nvmet_wq);
 	mutex_lock(&nvmet_tcp_queue_mutex);
 	list_for_each_entry(queue, &nvmet_tcp_queue_list, queue_list)
-		kernel_sock_shutdown(queue->sock, SHUT_RDWR);
+		nvmet_tcp_shutdown_queue(queue);
 	mutex_unlock(&nvmet_tcp_queue_mutex);
+	wait_event(nvmet_tcp_queue_wq, nvmet_tcp_queue_list_empty());
 	flush_workqueue(nvmet_wq);
 
 	destroy_workqueue(nvmet_tcp_wq);



