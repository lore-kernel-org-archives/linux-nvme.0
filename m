Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6213B606A31D
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 14:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0qz/839v;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cbV20UZn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+a5FqGdWU3FjAJ72zPiB44OOfVcaEm52paPqlIn9k7I=; b=0qz/839vQPrQOr
	71srauBZWPfniGj4vybR8sZz0gXvoWOwXTh20cF5eVFRHYfzN8Bw8Cicu8DJQGBIzElCUjJ0W0pTG
	m3jbiNZV8OFGd3zl6mkPi49K+8BWbfI0LK5OVHjV4GzQqbuEwBiZtUyzo3kMgjWdTosV0ARvTZs1o
	UnmbmSyEembdX3jRJ7I+/F5texMOHAOMXCuOWfuh/J0Rs0IfRypkFoFOf1frQIZkI0lBvQwOHht3I
	tdId8al/xNG2vSFusmGeijEooT6K+LAF7jNvYZ+Q4WkvZPJ48uAsFaaW2hj+qAUX8fDK/sviakd9x
	ZPQXvkq2NYrcfFA088FQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckKt-000000054vs-2g96;
	Sun, 13 Dec 2026 14:13:59 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckKj-000000054sq-1UOp
	for linux-nvme@lists.infradead.org;
	Sun, 13 Dec 2026 14:13:53 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-ce12f7fb764so914158a12.2
        for <linux-nvme@lists.infradead.org>; Sun, 13 Dec 2026 06:13:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797171228; x=1797776028; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+a5FqGdWU3FjAJ72zPiB44OOfVcaEm52paPqlIn9k7I=;
        b=cbV20UZngIf4kGoOna1HnjYNFPJcKjWuTbH4MuYhbXx/HZxdCYB1XeBah6K4FgMuXJ
         BemuD+EV3nTi9QxlKmuc6nOIpTn6z8PaWi3xT7i4DOpJaWNHIYq77SuFm+wr8lhG5ja0
         OLq5n0pmjLalvwlje1SV9x1ZAsUszMtIpo4ng/Hp0c10UyUiVUwbZB85A8BUJh2Oqper
         5LEmnVdMUqWZ+eXfzxk8Q3+B6q8QUTgPBWAypegNCplaQBJYKS9W/xrbVPBVgGUZLc6t
         XF+hk9WVlARTRMNArMSULIjy9z42fhTCa8QniLtPUrrf+OhQGmfszHoHSk1rowoJpr/R
         eEDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171228; x=1797776028;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+a5FqGdWU3FjAJ72zPiB44OOfVcaEm52paPqlIn9k7I=;
        b=Yxlukn48zsMwygzxR/4r5x9Jl9iRZQUgjFmZcxa2ovBnsIKCb1LOzd9G2CZcAFqf9q
         0S53+gbktJrNJfIrZItKBh0T+qbkX5jkSYTE6/ZQgg3yPpWMyxDFDcg9GCCtKBP6YAwI
         SA4ykm0fPkG1MJ3e6IUgwZf/J7PGWB7+VRLCY5HLC9FMlC6f1fCI1JaEDGSgpXKX0s1h
         UAmrBD0EamuLDjo/155d/WhBjoSYkYr43DFfK0BvAtgBpZPLDg/pRYpkAf+jAoROZNo9
         Unh3TV1fdUk05Q2tyes56cBqJi1ADPyajm/Fi+Gz2GwV5YJd6KxO8EUeqtHfpA8iPgQF
         6n+Q==
X-Forwarded-Encrypted: i=1; AL+hErHBtTPOBwjV9IxJY+R4Qi6tV+XyJ1EXl8zwutLG7xu9VfMSLAwVl3yJQ5IztSlPCRKYRPC/Rrmvvycd@lists.infradead.org
X-Gm-Message-State: AB4q+uE04McAqMdSK0tlxxqDWhEZg/0GzmG1NRUblboaeWO78lJ0hmyu
	MW5+Okli5WaevE6LrUjsGP/4v5ck580sGHxkubGRRSYUzZYa4SBqztd/LaiXGX8wujuTcVJ2/Ij
	Hb4Ey4rc=
X-Gm-Gg: AZFdTZe5rAajQSrcVWWQUP54+IMdkMeCCgN13BpJLcDp4IVd/CO/UAPIyZ0w1NKr5gL
	a+u0U9A+TX71LsI97nt/WWN0OfcFYabfJTHnscpNXvfq/xdWqOSazdYPVkPk/FdI3pjtaNMRf0a
	3dotrn1X/C/wgVlZ6N41mfEBRvWQ5Jvyds91WGBoctfkZeYLBSvPO/igAChmZ/XFm8qZSfFSN9G
	RRAmx2aZPA/1+MhaSlk2XwFdUTbZHw4QTy+QKkkKe+vT18qMz5E8x5414BweVyiC2erI/+hQO5L
	8M7s7w1XUBgI3oR67VyFksD9sPwOsm5JnwBw9buolwh40yt1MJ23dDPyOlAvAZv9mhxAhaTH3uF
	xwbwBLd/RcMgydcVVO4dXKt/z5rxy6/1Y8OrjyErwsOTCfiGhufYz7A0E8Jmm4oPH1aVJYrXN7r
	TWg8t/dYcEBPfoMqAG8dgOXAjr8/yV0ma6WtNoSxHnDoQtBl/hlXE5UTrtshAqAdto+5H3MO1EJ
	Fmfmkje13AMPV6swparq2ByH52+94A45GLfndYVtxZ5g19E2XutBcIk2jg95uDCFElDDBpfPmpB
	aIVBrP5gC8Z4qHmQ/ggEbqO0X3e8ZPGpSm0pH6f2Vo9nuE+E4tEo4j2MLoGZiZXChVpeFJWeEUg
	fh61hzc4VXbbqRgp/FYCyS2NrDRz5TYNsL1TvbnEZqGtTfO+R
X-Received: by 2002:a17:90b:4a05:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b8e07595acmr3244403a91.66.1797171227994;
        Sun, 13 Dec 2026 06:13:47 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm12001400a91.5.2026.12.13.06.13.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 06:13:47 -0800 (PST)
Message-ID: <b975a6bf-d391-43eb-bef7-c7511e3251d2@kernel.dk>
Date: Sun, 13 Dec 2026 07:13:46 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] block: don't hold the RCU read lock across ->poll in
 iocb_bio_iopoll()
To: Yehyeong Lee <yhlee@isslab.korea.ac.kr>, linux-block@vger.kernel.org
Cc: hch@lst.de, kbusch@kernel.org, sagi@grimberg.me,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261213034847.723872-1-yhlee@isslab.korea.ac.kr>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261213034847.723872-1-yhlee@isslab.korea.ac.kr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_061349_790755_746EE24D 
X-CRM114-Status: GOOD (  25.20  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 8:48 PM, Yehyeong Lee wrote:
> iocb_bio_iopoll() calls into ->poll with the RCU read lock held.
> nvme-tcp's ->poll handler takes the socket lock, which may sleep:
> 
>   BUG: sleeping function called from invalid context at net/core/sock.c:3910
>   in_atomic(): 0, irqs_disabled(): 0, non_block: 0, pid: 154, name: x1poll
>   RCU nest depth: 1, expected: 0
>   locks held by x1poll/154: 4
>    #1: (rcu_read_lock){....}-{1:3}, at: iocb_bio_iopoll+0x25/0x130
>    #3: (sk_lock-AF_INET-NVME){+.+.}-{0:0}, at: nvme_tcp_try_recv+0xcb/0x520
>   Call Trace:
>    __might_resched+0x31c/0x520
>    lock_sock_nested+0x47/0xd0
>    nvme_tcp_try_recv+0xcb/0x520
>    nvme_tcp_poll+0x141/0x3f0
>    blk_hctx_poll+0xf0/0x1f0
>    bio_poll+0x1a4/0x480
>    iocb_bio_iopoll+0x78/0x130
>    io_do_iopoll+0x4f0/0xd20
> 
> The RCU read side is only there to keep @bio from being freed while it is
> dereferenced, because the bio cache uses SLAB_TYPESAFE_BY_RCU.  It is not
> what keeps the queue, the hardware queues or the requests alive: the
> q_usage_counter reference does that.  The hctx array is only reallocated
> once a queue freeze has completed, which cannot happen while that
> reference is held.
> 
> So for the blk-mq case resolve the device, the queue and the cookie under
> RCU, grab the queue reference, and drop the RCU read lock before polling.
> A stale cookie is only a hint and is already handled by blk_mq_poll(), and
> nothing past the rcu_read_unlock() dereferences the bio or the block
> device.  The passthrough path dropped its RCU read lock for the same
> reason in commit a7a7dabb5dd7 ("nvme: core: don't hold rcu read lock in
> nvme_ns_chr_uring_cmd_iopoll").
> 
> Bio based drivers are passed the bio itself in ->poll_bio, so that case
> keeps the RCU read lock.

Have to say I hate this patch - it open codes and duplicates a bunch of
code, but worst of all it's fixing the problem in the wrong way and adds
overhead to the normal path. Nobody else sleeps in ->poll, so you work
around the issue in the core rather than fix the one problematic
nvme-tcp case. Nope.

Let's fix it where the problem is at, something like the below.

diff --git i/drivers/nvme/host/tcp.c w/drivers/nvme/host/tcp.c
index 0a21860e9ada..270a4ef9aef7 100644
--- i/drivers/nvme/host/tcp.c
+++ w/drivers/nvme/host/tcp.c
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

