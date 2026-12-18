Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73680606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 18:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=31tmIrKe;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=j4AQf5Xg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:From:Cc:To:MIME-Version:Date:Message-ID:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7l8k8+bs3hVcsY915oj9tG9FevVvMW/Apoh0pmz9nvk=; b=31tmIrKeMThVB4+/GNi4EmjZ8Q
	i0wNF8tIsVmTKtgOuZWzOu7CTOzLqhT+ErYG9yr/OoKbKuBiBRYLbbuaUWj+zRL00dvIqVwGjMFlW
	I9VKgoYID2mkBOcI3jHYCF0And+jh2aMtQQ14LPnXL4pKMEryTEKKQ061Tk0cH2Rtf6+ynUwJE4Kr
	ehfoaGyeO8Df/nAZiJ7C1PdFzJYL/rya4bIg5fs11v18np30rqvjnFWogMeg+Gpoq5dB4uoUoFX4I
	GpQAIM8s+5N/lusYUaQLcbfDIdNSgxfXOfiepuxyfGKXXj2Ws8Nzw1PJJIZR/BEIukxcdzDVlebPG
	NURYytZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecw6-00000003QFF-0a5G;
	Fri, 18 Dec 2026 18:44:10 +0000
Received: from mail-oa1-x36.google.com ([2001:4860:4864:20::36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecw0-00000003QDT-0pAb
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 18:44:06 +0000
Received: by mail-oa1-x36.google.com with SMTP id 586e51a60fabf-483d290f398so1107645fac.2
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 10:44:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797619443; x=1798224243; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7l8k8+bs3hVcsY915oj9tG9FevVvMW/Apoh0pmz9nvk=;
        b=j4AQf5XgPbUoGVpDrqjjUr2/zL7kMJ18rKoJ07wBWT7ZTaU96hflTzRHeDEJ7mkdTQ
         2qYrP5eRMZspyBKxZDIAEOcJFxPiQeJ7sTCy5gfTrCesQjvNeTd3B+ZljPb0yTYVjBfE
         JhPBMNDyPFyNhef18fdcQATMWuOXm6FQG7FgOsqiN+7XK8/VmyD5LKprCm9Tnw2jnJhx
         uVlZB/uwWu55Wuh7JWz/3xhFJTRIVBHdfhSClI2DVGwGqjBzZKytaW94ftux8geUTLvb
         ImVyY9M6p4YCirAIO3xwmcZenSUCnYKjrKINqaIObxM3uU4ObFOBGDubRBJLtNMqbbQL
         A3BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619443; x=1798224243;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7l8k8+bs3hVcsY915oj9tG9FevVvMW/Apoh0pmz9nvk=;
        b=DAeeTZANwJJmjd7pWY5Oe+pcoM8uriti0oqUilV8IO5VQFvAi1c6YR7HZGXGIOrS34
         Mry9hmfAJpVk5Rdv6KkqkcNXK+jFq/ziio2EevzZ3FhZkHiHuesJ9AZrzwsMtEcBdWBb
         P4h4Pd1srr0IRPmBshDSJPoA8wOlhLupkYRIP45Xky8uR3HQEHMnemDS/+ZhTAlJE5Ec
         unHLihM7tzRvhZAf5nYh8e4yx4l5CnUAYzYCVQj+UTZcErOzl201tGfyjruuaiD2jmNr
         ldxflH7uU3WY/6zeiYPXvxhtlB+jtIah5oARSYT3XCIu4YyTFjvNld+MVU42AhOgBz33
         x8Sw==
X-Gm-Message-State: AB4q+uFpnfHgXjugCKX0Sc1qtZiGqxKK/g+VFubdo2BIGZVpDz9x+TDw
	dJohMM6bNXLZ9i05M8e/NnQJ0sr/0cTMI5ajcJVoes3VWtS7VI11EUcz1jqS9H2uvgHM7YyZs8b
	JxqKfFOM=
X-Gm-Gg: AZFdTZfii99ZVgbzmMbMpN9sKgtVqXxyFEV474gzUkeVfw0Fb059Eb/hNvtklQTbsAm
	zZ5z4sEL+tE/ysSY01dijan0vjB2hJH5eta6Sud9uOPAoapEvaX7mruofU6yrLdDCddaKKri6Wx
	/kYq9ykfYsK18TQvfKkO07d95KTNmk8vXUbXJQA6Hs2ViF38gkNG6fFEEl/GGjVW7s/ketP9725
	U3HXlsE+x20evben9WyEYQ7bgv6W/r8TGPziqnv+RL9XjSRxo+vrrrgiKpp1W/YE3lYfvReHvJp
	ERSzaeQJT+zlGALn9L7Wtmd+/RTyBIE10MOpw08iWj0Wx5Gt5WasXfPIf2sTwFBvOFTVlA/uzFR
	+2Pbl59Z5CY0OWV+w1xWV36jv7WJyobIw8upIKYpdBjNPygs0I9cV96Ummel2DviDjedGJ872Dv
	sALiQvau4Qa7NKJHzhVo43/TKBvOjJ85a/Pr2elTDHxKmTpbcnL4nMsZCuBWP7HIk/TppRHWFnn
	yGFy/2eF53HAgztPjBj4qRmJYJwVX8QwuVmHRxlrSoqGf1OBa39UPo9z7EuaIAhAE3lqf5f9mCI
	EIKzH+rwql/qIFKhAJIVy7Py1DMLFEi6Lz2KOESES7EMPurePARA+6xF53zGX+/PuIpCWM9jXMk
	O74IcPA2TWOI7G47eAsA5J0UvB/QFfEa0JoeP7yC8fODSZ5mLEwgRy/3J9Cq0VZ9YPD1L
X-Received: by 2002:a05:6871:3846:b0:48f:e25e:e203 with SMTP id 586e51a60fabf-50f1d96a13amr2380294fac.52.1797619443038;
        Fri, 18 Dec 2026 10:44:03 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06df5sm10950758fac.1.2026.12.18.10.44.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 10:44:02 -0800 (PST)
Message-ID: <76957929-6a11-4cd2-8052-1f0e7acaac79@kernel.dk>
Date: Fri, 18 Dec 2026 11:44:01 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>
Cc: Keith Busch <kbusch@kernel.org>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Yehyeong Lee <yhlee@isslab.korea.ac.kr>
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH] nvme-tcp: don't sleep in ->poll
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_104404_392148_88FDCDE4 
X-CRM114-Status: GOOD (  17.89  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

iocb_bio_iopoll() calls into ->poll with the RCU read lock held, and
nvme_tcp_poll() ends up in nvme_tcp_try_recv(), which takes the socket
lock with lock_sock() and may sleep:

  BUG: sleeping function called from invalid context at net/core/sock.c:3910
  in_atomic(): 0, irqs_disabled(): 0, non_block: 0, pid: 154, name: x1poll
  RCU nest depth: 1, expected: 0
  locks held by x1poll/154: 4
   #1: (rcu_read_lock){....}-{1:3}, at: iocb_bio_iopoll+0x25/0x130
   #3: (sk_lock-AF_INET-NVME){+.+.}-{0:0}, at: nvme_tcp_try_recv+0xcb/0x520
  Call Trace:
   __might_resched+0x31c/0x520
   lock_sock_nested+0x47/0xd0
   nvme_tcp_try_recv+0xcb/0x520
   nvme_tcp_poll+0x141/0x3f0
   blk_hctx_poll+0xf0/0x1f0
   bio_poll+0x1a4/0x480
   iocb_bio_iopoll+0x78/0x130
   io_do_iopoll+0x4f0/0xd20

With CONFIG_PREEMPT_RCU=n the RCU read lock disables preemption, and
this turns into scheduling while atomic.

No other ->poll handler sleeps, so fix it in nvme-tcp rather than in the
block layer. Add nvme_tcp_poll_recv() for the poll side, which handles
the socket like softirq context does: take the socket spinlock with
bh_lock_sock(), and only receive if the socket isn't owned by a task. If
it is owned, return 0 and let the caller poll again.

The kTLS receive path sleeps as well, so don't receive from ->poll for a
TLS queue. ->sk_data_ready() queues io_work as long as
NVME_TCP_Q_POLLING is clear, so io_work does the receive for those.

Move the receive failure handling of nvme_tcp_try_recv() into a helper,
so that both receive paths can use it.

Fixes: 3e08773c3841 ("block: switch polling to be bio based")
Cc: stable@vger.kernel.org
Reported-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Closes: https://lore.kernel.org/r/20261213034847.723872-1-yhlee@isslab.korea.ac.kr
Tested-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Signed-off-by: Jens Axboe <axboe@kernel.dk>

---

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 0a21860e9ada..270a4ef9aef7 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -1476,6 +1476,21 @@ static int nvme_tcp_try_send(struct nvme_tcp_queue *queue)
 
 static int nvme_tcp_recv_tls_record(struct nvme_tcp_queue *queue);
 
+/*
+ * nvme_tcp_recv_skb() handles its own errors, so a queue that is still
+ * enabled failed inside read_sock() or while reading a TLS record.
+ */
+static void nvme_tcp_recv_failed(struct nvme_tcp_queue *queue, int consumed)
+{
+	if (likely(consumed >= 0 || consumed == -EAGAIN || !queue->rd_enabled))
+		return;
+
+	dev_err(queue->ctrl->ctrl.device, "queue %d: receive failed: %d\n",
+		nvme_tcp_queue_id(queue), consumed);
+	queue->rd_enabled = false;
+	nvme_tcp_error_recovery(&queue->ctrl->ctrl);
+}
+
 static int nvme_tcp_try_recv(struct nvme_tcp_queue *queue)
 {
 	struct socket *sock = queue->sock;
@@ -1509,23 +1524,41 @@ static int nvme_tcp_try_recv(struct nvme_tcp_queue *queue)
 			clear_bit(NVME_TCP_Q_TLS_RECORD, &queue->flags);
 		}
 	}
-	/*
-	 * nvme_tcp_recv_skb() handles its own errors, so a queue that is
-	 * still enabled failed inside read_sock() or while reading a TLS
-	 * record. Handle it before release_sock() processes the backlog.
-	 */
-	if (unlikely(consumed < 0 && consumed != -EAGAIN &&
-		     queue->rd_enabled)) {
-		dev_err(queue->ctrl->ctrl.device,
-			"queue %d: receive failed: %d\n",
-			nvme_tcp_queue_id(queue), consumed);
-		queue->rd_enabled = false;
-		nvme_tcp_error_recovery(&queue->ctrl->ctrl);
-	}
+	/* Handle a failure before release_sock() processes the backlog. */
+	nvme_tcp_recv_failed(queue, consumed);
 	release_sock(sk);
 	return consumed == -EAGAIN ? 0 : consumed;
 }
 
+/*
+ * Receive for ->poll, must not sleep. Called from iocb_bio_iopoll() inside an
+ * RCU read side section. Handle it like softirq.
+ */
+static int nvme_tcp_poll_recv(struct nvme_tcp_queue *queue)
+{
+	struct socket *sock = queue->sock;
+	struct sock *sk = sock->sk;
+	read_descriptor_t rd_desc;
+	int consumed, ret = 0;
+
+	rd_desc.arg.data = queue;
+	rd_desc.count = 1;
+	local_bh_disable();
+	bh_lock_sock(sk);
+	if (!sock_owned_by_user(sk)) {
+		queue->nr_cqe = 0;
+		consumed = sock->ops->read_sock(sk, &rd_desc,
+						nvme_tcp_recv_skb);
+		nvme_tcp_recv_failed(queue, consumed);
+		ret = queue->nr_cqe;
+		if (unlikely(consumed < 0 && consumed != -EAGAIN))
+			ret = consumed;
+	}
+	bh_unlock_sock(sk);
+	local_bh_enable();
+	return ret;
+}
+
 static void nvme_tcp_io_work(struct work_struct *w)
 {
 	struct nvme_tcp_queue *queue =
@@ -3420,14 +3453,19 @@ static int nvme_tcp_poll(struct blk_mq_hw_ctx *hctx, struct io_comp_batch *iob)
 	if (!test_bit(NVME_TCP_Q_LIVE, &queue->flags))
 		goto out_unlock;
 
+	/*
+	 * kTLS receive sleeps. io_work is queued from ->sk_data_ready() as
+	 * long as NVME_TCP_Q_POLLING is clear, leave a TLS queue to it.
+	 */
+	if (nvme_tcp_queue_tls(queue))
+		goto out_unlock;
+
 	sk = queue->sock->sk;
 	set_bit(NVME_TCP_Q_POLLING, &queue->flags);
 	if (sk_can_busy_loop(sk) && skb_queue_empty_lockless(&sk->sk_receive_queue))
 		sk_busy_loop(sk, true);
-	ret = nvme_tcp_try_recv(queue);
+	ret = nvme_tcp_poll_recv(queue);
 	clear_bit(NVME_TCP_Q_POLLING, &queue->flags);
-	if (ret >= 0)
-		ret = queue->nr_cqe;
 out_unlock:
 	mutex_unlock(&queue->queue_lock);
 	return ret;

-- 
Jens Axboe


