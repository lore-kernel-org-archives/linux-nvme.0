Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A85606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 00:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f/TXRlYS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVIuYjHq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ic+c50VDtw7T66W//GOTZGwwuE92mwXqRCvj3nQiYEc=; b=f/TXRlYS4UY4Xe
	JJ21bSx5WU0GBXJ3ISpcg4IZcuKAocWecdyULIyKTnQcz3SwZhesFeHDq93Gi1FDAZM/HLbdF35QF
	eccGxQYo8k2t7befe0Z/qHxnEU/RyBvIRPNsYG4pbh8GKxBoJ12aFS3n6UtGBLnxsDBSX0GHgPE3l
	w5eQaw+0Ka6y4ao4ozILsGm3t/DjeTEv2YEmeT1ISh4cMTz6g99kv41rwqrnYZpwPgj47+pbrrUtb
	43KA9jjq+iFb+uxPd3q9+KTceg9i74vhCTDkH3IGec0PqkEgDVcU2LiQz/9+qk0pm5pVKgfitAqlt
	AukjfG2EStIlI9NbX7Ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFij-0000000GrwE-3YdP;
	Sat, 26 Dec 2026 00:33:13 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFih-0000000Gruw-1tUn
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 00:33:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8A14860243;
	Sat, 26 Dec 2026 00:33:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E81C1F000D9;
	Sat, 26 Dec 2026 00:33:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798245190;
	bh=Ic+c50VDtw7T66W//GOTZGwwuE92mwXqRCvj3nQiYEc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OVIuYjHqzkyRuUIlGbmdTD9qcEN38EF9d3MFlYPDrSVw2cHz6s8CTlAe6scFBtLFR
	 c8z52Jkv7ej3p9TwNrLdnA3pzqnqU+z5IaIMkRAgFjsddjYJovjXOT3Ayb3RXjyDsF
	 k2lJuQ6eqqo974yJhOWQ0CNjJDyRiaOpru6HrJJV1AJ2BGXOz8V0KQhi0CAf7uZlo5
	 Chh1rF5cs1T6MuKIoK8Do6dOSw8UKJbGgrWEq74npGZ1Zewqny2BVK6UOzpwpZytRT
	 ZYgROCvNWlNSiz9WOeHgQ2Ep+SE8L2naBXRoa51TJIVoyYNjGNolX03MhWztsP5sH1
	 z7VePBKk+azSA==
Message-ID: <sashiko-outbox-288554@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] nvme-tcp: reject premature target responses and
 short writes
To: "Zong Cao" <zong.carry@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261226002006.3608750-3-zong.carry@gmail.com>
References: <20261226002006.3608750-1-zong.carry@gmail.com>
 <20261226002006.3608750-3-zong.carry@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 00:33:09 +0000
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] nvme-tcp: nvme_tcp_poll() sets Q_POLLING and busy-loops before
  send_mutex
- [Medium] nvme-tcp: nvme_tcp_data_out_short() omits REQ_OP_ZONE_APPEND
- [Medium] nvme-tcp: nvme_tcp_data_out_short() misses NVME_SCT_SC_MASK
  status mask
- [Medium] nvme-tcp: holding send_mutex across RX regresses poll-queue
  latency
--

commit 381c738ab493462cddae5daa338ae946a7f817e7
Author: Zong Cao <zong.carry@gmail.com>

nvme-tcp: reject premature target responses and short writes

This commit serializes TX and RX on queue->send_mutex, tracks TX
completion via a new NVME_TCP_SEND_DONE state to reject premature
completions, C2HData, and R2T PDUs, and adds short data-out validation
for write requests.

> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
> index 6634af38a655c..66fa3533dddaa 100644
> --- a/drivers/nvme/host/tcp.c
> +++ b/drivers/nvme/host/tcp.c

[ ... ]

> @@ -716,6 +717,42 @@ static bool nvme_tcp_data_in_short(struct nvme_tcp_q=
ueue *queue,
>  	return true;
>  }
> =20
> +/*
> + * NVMe has no short write: a write that completes successfully must
> + * have transmitted all of its data-out payload.
> + */
> +static bool nvme_tcp_data_out_short(struct nvme_tcp_queue *queue,
> +				    struct request *rq)
> +{
> +	struct nvme_tcp_request *req =3D blk_mq_rq_to_pdu(rq);
> +
> +	if (le16_to_cpu(req->status) >> 1)
> +		return false;

[Severity: Medium]
Should this mask the shifted status with NVME_SCT_SC_MASK?

If a target completes a non-inline write with NVME_STATUS_DNR |
NVME_SC_SUCCESS, le16_to_cpu(req->status) >> 1 is non-zero and skips this
check.  nvme_decide_disposition() then completes the request immediately,
and nvme_error_status() masks with NVME_SCT_SC_MASK and returns BLK_STS_OK.

> +	if (req_op(rq) !=3D REQ_OP_WRITE || !req->data_len)
> +		return false;

[Severity: Medium]
Should this also check REQ_OP_ZONE_APPEND?

nvme_setup_cmd() builds REQ_OP_ZONE_APPEND via nvme_setup_rw() just like
REQ_OP_WRITE, with no short-write semantics.  Skipping it lets a non-inline
zone append complete with BLK_STS_OK and advance the caller's zone write
pointer via nvme_end_req_zoned() without sending its payload.

[ ... ]

> @@ -1585,32 +1643,26 @@ static void nvme_tcp_io_work(struct work_struct *=
w)
> =20
>  	do {
>  		bool pending =3D false;
> -		bool got_send_mutex =3D false;
>  		int result;
> =20
> -		if (mutex_trylock(&queue->send_mutex)) {
> -			got_send_mutex =3D true;
> -			result =3D nvme_tcp_try_send(queue);
> +		mutex_lock(&queue->send_mutex);
> +		result =3D nvme_tcp_try_send(queue);
> +		if (result > 0) {
> +			pending =3D true;
> +		} else if (unlikely(result < 0)) {
>  			mutex_unlock(&queue->send_mutex);
> -			if (result > 0)
> -				pending =3D true;
> -			else if (unlikely(result < 0))
> -				break;
> +			break;
>  		}
> =20
>  		result =3D nvme_tcp_try_recv(queue);
> +		mutex_unlock(&queue->send_mutex);

[Severity: Medium]
Does holding queue->send_mutex across nvme_tcp_try_recv() regress latency
on poll queues?

Commit 4a3c17566089 ("nvme-tcp: limit the direct send path to poll queues")
kept direct send in nvme_tcp_queue_request() to avoid io_work context
switches.  Holding send_mutex across nvme_tcp_try_recv() here and in
nvme_tcp_poll() causes overlapping sends to fail trylock and hit io_work.

It also prevents nvme_tcp_poll() from interleaving between per-bvec
sock_sendmsg() calls or CRC32C updates, forcing callers to spin until an
entire nvme_tcp_send_all() or TX+RX batch releases send_mutex.

[ ... ]

> @@ -3492,10 +3546,13 @@ static int nvme_tcp_poll(struct blk_mq_hw_ctx *hc=
tx, struct io_comp_batch *iob)
>  	set_bit(NVME_TCP_Q_POLLING, &queue->flags);
>  	if (sk_can_busy_loop(sk) && skb_queue_empty_lockless(&sk->sk_receive_qu=
eue))
>  		sk_busy_loop(sk, true);
> -	ret =3D nvme_tcp_try_recv(queue);
> +	if (mutex_trylock(&queue->send_mutex)) {
> +		ret =3D nvme_tcp_try_recv(queue);
> +		if (ret >=3D 0)
> +			ret =3D queue->nr_cqe;
> +		mutex_unlock(&queue->send_mutex);
> +	}
>  	clear_bit(NVME_TCP_Q_POLLING, &queue->flags);
> -	if (ret >=3D 0)
> -		ret =3D queue->nr_cqe;
>  out_unlock:
>  	mutex_unlock(&queue->queue_lock);
>  	return ret;

[Severity: High]
Can setting NVME_TCP_Q_POLLING before mutex_trylock(&queue->send_mutex)
lose an nvme_tcp_data_ready() wakeup?

CPU0                              CPU1
nvme_tcp_queue_request()
  mutex_trylock(&send_mutex)
  nvme_tcp_send_all()
                                  nvme_tcp_poll()
                                    set_bit(NVME_TCP_Q_POLLING, ...)
                                    sk_busy_loop(sk, true)
                                    <softirq>
                                      nvme_tcp_data_ready()
                                        Q_POLLING set, skips io_work
                                    mutex_trylock(&send_mutex) -> 0
                                    clear_bit(NVME_TCP_Q_POLLING, ...)
                                    return 0  <-- PDU left unread
  mutex_unlock(&send_mutex)

Because nvme_tcp_queue_request() only sends and does not schedule io_work
once the send queues are empty, a caller that stops polling (for example on
BLK_POLL_ONESHOT) leaves the received PDU stranded in sk_receive_queue
until the request times out and triggers error recovery.

Under contended spin polling in blk_hctx_poll(), each failed iteration also
runs sk_busy_loop() and bounces queue->flags with set_bit()/clear_bit().
Moving mutex_trylock(&queue->send_mutex) before setting NVME_TCP_Q_POLLING
and calling sk_busy_loop() avoids both problems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226002006.3608=
750-1-zong.carry@gmail.com?part=3D2

