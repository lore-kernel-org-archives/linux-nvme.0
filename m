Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B49606A325
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 19:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=02KDfxGE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxwZlcki
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rZXMu/A6wntMGf8Ku9NO9arofaj0WbFARdKBwgI/Y+E=; b=02KDfxGErtYzkW
	mGnF64/obN+HvLOcg0oZ8K0B4nW/ZchxKr8iZkvvelioEOcdLcJ+vEk+W8v/+2LwPpFv6OmA44WOw
	VblD+vTIcET+vKAcP13U2+Ejj7bey3DZoAPWJpDwPJr+DUrT1gDvtRNU949tbxiScTNjOc9B0D4Kc
	9dXKBjJgQF8Q3XTnPuHWQmM/LicBenU0SGC+zxFrZmiK4YD+x5dWBqkZ5aAe98m20SfXJfmjvM/Tb
	JxkuPhlmfFjlo9e7+8GTygIC+g0k7kYsDFxAVdcj2cJG/lqs8i93pWrl5YA+iqK0U2PaznkvuQD1L
	DVKHgIj/tJYwk0xNLzug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbk3C-0000000GR72-0HFa;
	Thu, 10 Dec 2026 19:43:34 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbk3A-0000000GR5l-0Skq
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 19:43:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8D5406203D;
	Thu, 10 Dec 2026 19:43:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D9401F00A07;
	Thu, 10 Dec 2026 19:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931811;
	bh=rZXMu/A6wntMGf8Ku9NO9arofaj0WbFARdKBwgI/Y+E=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=jxwZlckiki52rJMbU6atjIcf7RkltlGnOzsthe3c0RT3X1eCdrTUr8s3xJxpDXaup
	 FlcK1+DQ22FM9XGqAMzRWWHmpNfriD4m+O8mQesHl9SaJjIYFzKQH3zkPYLwfLxWzj
	 3e3LAUSpsbf1hU4TUfiLwV2nSMvGdAENeehwHDELxM0rue9hxXla5ejLJMR2edc59R
	 m53YCMNgWYb+6pyoGqoCYKQ1amWGG78stzCwCZR/+sxqSEH7LB8vA1hGIQDVogLSHM
	 fJKNriSK2EmxLhjD6Jaq5Q9X8H1h7tCJVibfQZqgkQES9zL1xxWkhe8Fd0aBnYrLD+
	 FOTaXT1wpB85w==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id BB58E780043;
	Thu, 10 Dec 2026 14:43:30 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 14:43:30 -0500
X-ME-Sender: <xms:4gAbax7ZizT9HPWLG3owxUgXecdfrbgzgY5OoYoaehC0FJILcJv2Jg>
    <xme:4gAba5s50wvCUS4vUIruHhObCxWr1PcHmYBWOigZnCSjs2Hr9xehLT9FX-YQbRCIQ
    eMjIhk0hwZzAHEWYQNVa5E0GDmdMG97Q8yv2RiKFJikj_5lAJsYTkoB>
X-ME-Proxy-Cause: dmFkZTFS4eA0H43rzfcOeNgJ4ZAtdEhJkv4w4S3dlOYsLtETtNNK6EEEcb2+qQl80bCalo
    CX4RaaqA1VNvWRpJfhLcXzTHNigV06U4gBZAXH13UClH7LcqtiO1sOcGvQUyIaEsrY/qOd
    qFCxfseMk7VhAreEc7Lmyf3Zq6Nl9GX6Crtme3oHPz7viQKCkdyzF75AwVYfq6zkbL0kjR
    ocDivq1GLJdoGNpd0mCVnW6Qqh+d4/4FB0dPl0IAT7TkM3H8bV47E8Bars63Y6Vj0rYfb8
    SEyIUxJbmHcmLeOtoLFn7cvmc1VfaveaHLee977uFTK6yHVRRf8vw6NArMeEUaZpbL5IX9
    eF8cSLRqHxaJnExo/CDOx3WU+A3x/wSVl/61yx/szCg6amI8KypeXGIFN3Vv9abE6yYMKJ
    P13bLPThfox0TFYNlFRLcRC0Yub4uTovi58W7cxj5TH4u7Y11jfo8pB2LxW/Ku4CyTMQIX
    YL8/4Lah54rtuvmr1LDtXCsYnVoLbol3bKggXhYzLdzbNkHyUJeR6341zrEmdaUnZZezAF
    QNuqcA/UgCDeYpExyKzIfiG/ki8IdVLlYgu3UUD3v0ZkQjMYo7hueFxH7ZN6jb9DIvcFW+
    DYGnPQLknftyIRx6LFqI73PMGX4OiESzlunAglcyZ5l7ZechX0b4wPQ1op1w
X-ME-Proxy: <xmx:4gAba1J4TbF_NsqTEyuDdEhqcnrF5Ts4HakP8AFM3lY9ed5YHRpKCg>
    <xmx:4gAbaxmdTzHdEHetPiwXSs7pTEvEsv33rEwW9ja3nmXgV2AFsI8tOA>
    <xmx:4gAba-ZVHdDEEZ8ugi1i7BBAekRtrcKXdMyin7VGo0JUeSYyIyNh2w>
    <xmx:4gAba98dfhPa1rpH3ZwD3KMnS0hYV1KxXRQ9eWxt_IT87T7Fe8mk9A>
    <xmx:4gAba9ZKw_qUhAmSjax_OoJgkZHaNOHYFFi1tcsF4ywJ07hZj8eriwBc>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 8BE5FF60088; Thu, 10 Dec 2026 14:43:30 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AjZGq0g2lqTs
Date: Thu, 10 Dec 2026 14:43:10 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org
Cc: "David Hildenbrand" <david@kernel.org>, "Josef Bacik" <josef@bacik.io>,
 "Hannes Reinecke" <hare@kernel.org>, linux-kernel@vger.kernel.org
Message-Id: <20261210192717.31744-4-mason@kernel.org>
In-Reply-To: <20261210192717.31744-1-mason@kernel.org>
References: <20261210192717.31744-1-mason@kernel.org>
Subject: [PATCH 3/3] nvme-tcp: stop sending after a truncated PDU
Content-Type: text/plain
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
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvme-tcp corrupts data on disk if a send fails in the middle of a PDU.

A send can fail while the connection is still up, e.g. if kTLS can't
allocate a record. nvme_tcp_try_send() then moves on to the next
request, which the controller treats as the rest of the truncated PDU:

    nvme_tcp_try_send()             /* write */
      nvme_tcp_try_send_data_pdu()  /* announces 64 KB of data */
      nvme_tcp_try_send_data()      /* fails after 16 KB */
      nvme_tcp_fail_request()
    nvme_tcp_try_send()             /* next request */
      nvme_tcp_try_send_cmd_pdu()   /* stored as the write's data */

The fix used here is to stop sending on that connection and start error
recovery. Do the same if an H2CData PDU fails before its first byte,
because the controller keeps waiting for that data.

New I/O waits for the next connection, so that it doesn't use up its
retries. Error recovery can't start while the controller is connecting.
If I/O is waiting then, the connect attempt fails after the I/O timeout,
as if the controller had stopped responding. That delay is new for an
unsent H2CData PDU. If no I/O is waiting, the next request on that queue
fails and starts recovery.

Fixes: 3f2304f8c6d6 ("nvme-tcp: add NVMe over TCP host driver")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 drivers/nvme/host/tcp.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 4db4b8040c527..97a26a762b47d 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -163,6 +163,7 @@ struct nvme_tcp_queue {
 	struct nvme_tcp_ctrl	*ctrl;
 	unsigned long		flags;
 	bool			rd_enabled;
+	bool			wr_enabled;
 
 	bool			hdr_digest;
 	bool			data_digest;
@@ -1424,6 +1425,14 @@ static int nvme_tcp_try_send(struct nvme_tcp_queue *queue)
 	}
 	req = queue->request;
 
+	if (unlikely(!queue->wr_enabled)) {
+		/* recovery can't start while connecting, so try again */
+		nvme_tcp_error_recovery(&queue->ctrl->ctrl);
+		nvme_tcp_fail_request(req);
+		nvme_tcp_done_send_req(queue);
+		return -EPIPE;
+	}
+
 	noreclaim_flag = memalloc_noreclaim_save();
 	if (req->state == NVME_TCP_SEND_CMD_PDU) {
 		ret = nvme_tcp_try_send_cmd_pdu(req);
@@ -1453,6 +1462,16 @@ static int nvme_tcp_try_send(struct nvme_tcp_queue *queue)
 	} else if (ret < 0) {
 		dev_err(queue->ctrl->ctrl.device,
 			"failed to send request %d\n", ret);
+		/*
+		 * If part of the request was sent, the controller waits for the
+		 * rest and may take whatever follows for it, so send nothing
+		 * more. On a closed connection, nothing can follow.
+		 */
+		if ((req->offset || req->state != NVME_TCP_SEND_CMD_PDU) &&
+		    !(READ_ONCE(queue->sock->sk->sk_shutdown) & SEND_SHUTDOWN))
+			queue->wr_enabled = false;
+		if (!queue->wr_enabled)
+			nvme_tcp_error_recovery(&queue->ctrl->ctrl);
 		nvme_tcp_fail_request(queue->request);
 		nvme_tcp_done_send_req(queue);
 	}
@@ -2368,6 +2387,7 @@ static int nvme_tcp_start_queue(struct nvme_ctrl *nctrl, int idx)
 	int ret;
 
 	queue->rd_enabled = true;
+	queue->wr_enabled = true;
 	nvme_tcp_init_recv_ctx(queue);
 	nvme_tcp_setup_sock_ops(queue);
 
@@ -3182,6 +3202,15 @@ static blk_status_t nvme_tcp_queue_rq(struct blk_mq_hw_ctx *hctx,
 	bool queue_ready = test_bit(NVME_TCP_Q_LIVE, &queue->flags);
 	blk_status_t ret;
 
+	/*
+	 * If nothing more can be sent, I/O waits for the next connection. The
+	 * rest fails in nvme_tcp_try_send(): a reset can wait for commands, and
+	 * connecting for the I/O of a namespace that is being removed.
+	 */
+	if (!READ_ONCE(queue->wr_enabled) && !blk_rq_is_passthrough(rq) &&
+	    !test_bit(NVME_NS_REMOVING, &ns->flags))
+		queue_ready = false;
+
 	if (!nvme_check_ready(&queue->ctrl->ctrl, rq, queue_ready))
 		return nvme_fail_nonready_command(&queue->ctrl->ctrl, rq);
 

