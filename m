Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F16606A682
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 19:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GlVdzBCf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EWJ0VYF5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D+m8aQlRnmpbzD7hgtNOdvHSFaYmyMjJTJFQdusex/Y=; b=GlVdzBCf22kumj
	EpVamTiGMRH+X4KQKEhzLRTX71OiZJ7FABEZx2OQIoXET1NQwws1B2ZLaY51pN+Fai8gCUY0l1Vew
	BP5vmO5UMBz5OWagp1+K0KUnZL3XVNvgs9YuocCsTZL2+Z+E0skhsZ16rDU5YDP8LEwWKR9kSF35M
	ljL0gYKHiKLRba5RpGb4OuZ5bGxgLGuPPWLCGpeaEYKNM6I47eRr8hmYGYpH3zG7LpD+44KL1u/1V
	1zLy5sbGi9LcW91eZ6FpsUlB1sJZfY/gKq2Io9tqMd1u7ODQeYCWmHyM8LYehk5SphcF1aRvUspUb
	7kw0QJLo45Cs6L7tC/Fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedJH-00000003Uvg-2Rb1;
	Fri, 18 Dec 2026 19:08:07 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedIx-00000003Uqg-2wYu
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 19:07:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B46CE61D4A;
	Fri, 18 Dec 2026 19:07:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 516B71F000D9;
	Fri, 18 Dec 2026 19:07:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797620866;
	bh=D+m8aQlRnmpbzD7hgtNOdvHSFaYmyMjJTJFQdusex/Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EWJ0VYF5tz0XW/8gFLRGTOngPbMIV6lZE1ebM/7988USfm10BOt2F4omRkKmb8TzB
	 5P+dmkg9576QCeRBHwo46WXkUW1CQ34+yiHCA6WuUo8sKiijPpEj/nWkiUx9mPvi7x
	 eDhYtQ4PtsDW8t91yw0WuEivb17+2+gtnw3AWu20+1wot3cyjYz44s7OvXv6AcGiAt
	 vjrmWRoaeJv60OQrbIIRUm6DkOiPC9Fn51nMe4r99xWDwSzCR+hkGhIBzzSdlX9GAJ
	 vDwHtaNf/kmoB/7hedjqNZHo6/4dDY9plAVDzH2ShzJ7YjgihIWMz79WqY8u0jJ3h9
	 p75IX7F54NJ3Q==
Message-ID: <sashiko-outbox-278477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvme-tcp: don't sleep in ->poll
To: "Jens Axboe" <axboe@kernel.dk>, =?utf-8?b?bGludXgtbnZtZUBsaXN0cy5p?=
 =?utf-8?b?bmZyYWRlYWQub3Jn?= <linux-nvme@lists.infradead.org>
In-Reply-To: <76957929-6a11-4cd2-8052-1f0e7acaac79@kernel.dk>
References: <76957929-6a11-4cd2-8052-1f0e7acaac79@kernel.dk>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:07:45 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] nvme-tcp: returning 0 in nvme_tcp_poll() on TLS queues causes
  busy-spin stall
- [Medium] nvme-tcp: lost data_ready wakeup when nvme_tcp_poll_recv()
  skips owned sock
- [Medium] nvme-tcp: unbounded tcp_read_sock() under bh_lock_sock() in
  poll_recv
- [Medium] nvme-tcp: unordered tls_enabled check in nvme_tcp_poll()
  races reconnect
- [Low] nvme-tcp: dead NVME_TCP_Q_TLS_RECORD flag and stale comment
--

commit 529d1d33f776476e8f49c0fdac8bca03b274a546
Author: Jens Axboe <axboe@kernel.dk>

nvme-tcp: don't sleep in ->poll

This commit adds a non-sleeping nvme_tcp_poll_recv() helper using
bh_lock_sock() for nvme_tcp_poll() and skips polling on kTLS queues so
->poll does not sleep inside the RCU read-side critical section.

> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
> index 8bda8b3e7bd2c..b2fe2aa1dc62f 100644
> --- a/drivers/nvme/host/tcp.c
> +++ b/drivers/nvme/host/tcp.c

[ ... ]

> @@ -1538,23 +1553,41 @@ static int nvme_tcp_try_recv(struct nvme_tcp_queu=
e *queue)
>  			clear_bit(NVME_TCP_Q_TLS_RECORD, &queue->flags);
>  		}
>  	}

[Severity: Low]
Is NVME_TCP_Q_TLS_RECORD now dead code, along with the comment just above
it in nvme_tcp_try_recv()?

Now that nvme_tcp_poll() no longer calls nvme_tcp_try_recv(),
nvme_tcp_io_work() is its only caller, and queue->io_work cannot run
concurrently with itself.  Both the flag and the test_and_set_bit() branch
can be removed.

[ ... ]

> +static int nvme_tcp_poll_recv(struct nvme_tcp_queue *queue)
> +{
> +	struct socket *sock =3D queue->sock;
> +	struct sock *sk =3D sock->sk;
> +	read_descriptor_t rd_desc;
> +	int consumed, ret =3D 0;
> +
> +	rd_desc.arg.data =3D queue;
> +	rd_desc.count =3D 1;
> +	local_bh_disable();
> +	bh_lock_sock(sk);
> +	if (!sock_owned_by_user(sk)) {
> +		queue->nr_cqe =3D 0;
> +		consumed =3D sock->ops->read_sock(sk, &rd_desc,
> +						nvme_tcp_recv_skb);
> +		nvme_tcp_recv_failed(queue, consumed);
> +		ret =3D queue->nr_cqe;
> +		if (unlikely(consumed < 0 && consumed !=3D -EAGAIN))
> +			ret =3D consumed;
> +	}
> +	bh_unlock_sock(sk);
> +	local_bh_enable();
> +	return ret;
> +}

[Severity: Medium]
Can holding bh_lock_sock(sk) across sock->ops->read_sock() stall remote
NET_RX_SOFTIRQ and concurrent senders?

Because rd_desc.count is set to 1 and nvme_tcp_recv_skb() never decrements
desc->count, __tcp_read_sock() drains the entire sk->sk_receive_queue in
one pass.  That runs payload copies, optional CRC32C, inline
nvme_complete_rq() completions, and tcp_cleanup_rbuf() with
sk->sk_lock.slock held and bottom halves disabled.

When NIC RX softirq runs on another CPU, tcp_v4_rcv() spins in
bh_lock_sock_nested(sk) for the whole drain, stalling NAPI for all flows
on that RX queue, and concurrent senders spin in lock_sock(sk).  Bounding
work per bh_lock_sock() hold (for example by decrementing desc->count) or
deferring completions via iob would limit spinlock hold time.

[ ... ]

> @@ -3459,14 +3492,19 @@ static int nvme_tcp_poll(struct blk_mq_hw_ctx *hc=
tx, struct io_comp_batch *iob)
>  	if (!test_bit(NVME_TCP_Q_LIVE, &queue->flags))
>  		goto out_unlock;
> =20
> +	/*
> +	 * kTLS receive sleeps. io_work is queued from ->sk_data_ready() as
> +	 * long as NVME_TCP_Q_POLLING is clear, leave a TLS queue to it.
> +	 */
> +	if (nvme_tcp_queue_tls(queue))
> +		goto out_unlock;

[Severity: Medium]
Can nvme_tcp_poll() observe NVME_TCP_Q_LIVE set while reading a stale
queue->tls_enabled =3D=3D false during controller reconnect?

On teardown, nvme_tcp_stop_queue_nowait() clears NVME_TCP_Q_LIVE and sets
queue->tls_enabled =3D false under queue->queue_lock.  On reconnect,
nvme_tcp_tls_done() sets queue->tls_enabled =3D true and
nvme_tcp_start_queue() sets NVME_TCP_Q_LIVE without taking
queue->queue_lock or issuing a memory barrier.

CPU0 (reconnect)                  CPU1 (nvme_tcp_poll)
nvme_tcp_tls_done()
  queue->tls_enabled =3D true
                                  mutex_trylock(&queue->queue_lock)
                                  /* reordered or hoisted load */
                                  read queue->tls_enabled =3D=3D false
nvme_tcp_start_queue()
  set_bit(NVME_TCP_Q_LIVE, ...)
                                  test_bit(NVME_TCP_Q_LIVE, ...) =3D=3D true
                                  nvme_tcp_poll_recv(queue)
                                    bh_lock_sock(sk)
                                    tls_sw_read_sock()  <-- deadlock

Because test_bit() has no acquire barrier (and no compiler barrier on
x86_64) and queue->tls_enabled is a plain load, CPU1 can bypass the TLS
check and call tls_sw_read_sock() with sk->sk_lock.slock held and bottom
halves disabled.  Inside tls_sw_read_sock(), sk_wait_event() or
sk_flush_backlog() takes spin_lock_bh(&sk->sk_lock.slock), self-deadlocking
on the socket spinlock, and tls_do_decryption() can sleep in atomic
context.

Setting NVME_TCP_Q_LIVE under queue->queue_lock in nvme_tcp_start_queue()
(or pairing smp_mb__before_atomic() with test_bit_acquire()) would close
this race.

[Severity: High]
Does returning 0 here trap blk_hctx_poll() in a busy-spin loop on TLS
queues?

With default single-queue io_uring IORING_SETUP_IOPOLL, io_do_iopoll()
calls blk_hctx_poll() without BLK_POLL_ONESHOT:

block/blk-mq.c:blk_hctx_poll() {
	...
	do {
		ret =3D q->mq_ops->poll(hctx, iob);
		if (ret > 0)
			return ret;
		if (task_sigpending(current))
			return 1;
		if (ret < 0 || (flags & BLK_POLL_ONESHOT))
			break;
		cpu_relax();
	} while (!need_resched() && time_before(jiffies, timeout));

	return 0;
}

When nvme_tcp_poll() returns 0, blk_hctx_poll() keeps spinning under
rcu_read_lock() for up to 2 jiffies without checking whether queue->io_work
already completed the request.  Worse, under CONFIG_PREEMPT_RCU=3Dn the
spinning poller disables preemption on io_cpu and starves queue->io_work
itself until need_resched() or the timeout expires.

Returning a negative error (such as -EAGAIN or -EOPNOTSUPP) makes
blk_hctx_poll() break immediately and return 0 so io_do_iopoll() can reap
completions or yield.

>  	sk =3D queue->sock->sk;
>  	set_bit(NVME_TCP_Q_POLLING, &queue->flags);
>  	if (sk_can_busy_loop(sk) && skb_queue_empty_lockless(&sk->sk_receive_qu=
eue))
>  		sk_busy_loop(sk, true);
> -	ret =3D nvme_tcp_try_recv(queue);
> +	ret =3D nvme_tcp_poll_recv(queue);
>  	clear_bit(NVME_TCP_Q_POLLING, &queue->flags);

[Severity: Medium]
Can nvme_tcp_poll() lose a nvme_tcp_data_ready() wakeup when
nvme_tcp_poll_recv() skips an owned socket?

While NVME_TCP_Q_POLLING is set, nvme_tcp_data_ready() does not schedule
queue->io_work.  If another task holds lock_sock(sk) in
nvme_tcp_send_all() -> sock_sendmsg() while an RX packet lands in
sk->sk_backlog, release_sock(sk) can drain that backlog inside the
NVME_TCP_Q_POLLING window after nvme_tcp_poll_recv() has already bailed
out:

CPU0 (sender)                     CPU1 (nvme_tcp_poll)
lock_sock(sk)
  sock_sendmsg()
  /* RX skb queued to backlog */
                                  set_bit(NVME_TCP_Q_POLLING, ...)
                                  nvme_tcp_poll_recv()
                                    bh_lock_sock(sk)
                                    sock_owned_by_user(sk) =3D=3D true
                                    bh_unlock_sock(sk)
release_sock(sk)
  __release_sock(sk)
    tcp_v4_do_rcv()
      nvme_tcp_data_ready()
        /* Q_POLLING set: skip */   <-- wakeup lost
                                  clear_bit(NVME_TCP_Q_POLLING, ...)
                                  return 0

When CPU1 does not immediately poll again (for example under
BLK_POLL_ONESHOT or io_uring_enter() with min_complete=3D0), the received
CQE or R2T PDU stays unread in sk->sk_receive_queue until a later poll or
request timeout.  Re-checking sk->sk_receive_queue after clearing
NVME_TCP_Q_POLLING (or only setting NVME_TCP_Q_POLLING when the socket is
not owned) would avoid dropping the wakeup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/76957929-6a11-4cd2-=
8052-1f0e7acaac79@kernel.dk?part=3D1

