Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B53606A686
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 12:18:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gla2WEd1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTUofqop
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cNwdIk5NsliVofEmiNhZl3wXO+MTr5VODu5kQvkLXHM=; b=gla2WEd1fBZEyn
	7D24ZPKbnPER0Gg07d6uhw2xKf4NWJTXXm5EZUADd+8uwX+n02fFBmACVocjMUbZJf69bFle1/rf+
	2vo9pzIL85U4UZqvU44gve+CVnKGm2ADl7LD8HZ9jtn0HFTo2pkig6BnrKyJxhftC6WwY713A9i+H
	2VYQqVg6g19joHARE8DXQFB36wJB9Pc7DseEmvZu4FFfuNcUzuF3//oA/j1zuorFajb/wN9nCV1qS
	fFsyCZrVEGaGMJ9+0V/UV1K71P9joezy7P9Z5kdMjVKbfJ3ySR7BdzpEud3j/2djKOKfkbcBj9Dhw
	dTZAeLnZOg5e2og9jX9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzZz-00000000f6P-0oiG;
	Fri, 11 Dec 2026 12:18:27 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzZy-00000000f6H-0YR9
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 12:18:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 57B476013B;
	Fri, 11 Dec 2026 12:18:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E403B1F0092B;
	Fri, 11 Dec 2026 12:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991505;
	bh=cNwdIk5NsliVofEmiNhZl3wXO+MTr5VODu5kQvkLXHM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HTUofqopXdR5b4Hq26o2aCuqMs/rpTiySg6nhTgmMTxFYYrb1NbsWzmu8FqBICbnA
	 eC/4mBqbMAQVl25pFqaquqgrFcJdxkbaDHccuvlZ97+9OGjoIU2DjVmknGUAZow+ZW
	 Q6Cijpaep0b+cr8tvreOLaNvCWDPo3/3USVaJOZydP0BqViT0kWVJRnHqLuziEMJIj
	 8t4E7RJDoWujl5BoXpdPwTtJRxF7jx3a19zlK3xWH0FEucaZHHW/JMSZ+2u4AJihdN
	 wro0frThXRMcH7cnxvJgzpQouN8tq2AOSyRGT31PWB5cFr6bionVt11COyT5YWdsqT
	 mWgOWi9Gzf9OQ==
Message-ID: <sashiko-outbox-263360@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10] nvme-tcp: do not use a timed-out request after
 completing it
To: "Yehyeong Lee" <yhlee@isslab.korea.ac.kr>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261211115455.152292-1-yhlee@isslab.korea.ac.kr>
References: <20261211115455.152292-1-yhlee@isslab.korea.ac.kr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 12:18:24 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] nvme-tcp: unconditional io_work requeue on stopped or freed
  queue
- [High] nvme-tcp: kblockd retry race drops retries and self-loops
  req_list
- [High] nvme-tcp: stop_queue and double drop races in
  nvme_tcp_complete_timed_out()
- [Medium] nvme-tcp: dropping queue->request on open socket corrupts
  framing
- [Medium] nvme-tcp: two-load rq->state check races before retiring
  command id
- [Medium] nvme-tcp: unlocked list reinit in nvme_tcp_alloc_queue()
  races timeout
- [Medium] nvme-tcp: nvme_tcp_drop_queue_ref() unlinks stale req->entry
  after reconnect
- [Medium] nvme-tcp: lost io_work wakeup in
  nvme_tcp_complete_timed_out()
- [Low] nvme-tcp: plain read of queue->io_cpu races with io_cpu_store()
--

commit 9594a7ce17f6d023b21588bee997d63c18c7d237
Author: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

nvme-tcp: do not use a timed-out request after completing it

This commit retires the command ID and drops queue references before
completing a timed-out request in nvme_tcp_complete_timed_out(), and
switches nvme_tcp_recv_data() and nvme_tcp_recv_ddgst() to
nvme_find_rq().

> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
> index 4a2f27a8b91c1..b0c421c2946e1 100644
> --- a/drivers/nvme/host/tcp.c
> +++ b/drivers/nvme/host/tcp.c

[ ... ]

> @@ -3136,13 +3162,69 @@ static void nvme_tcp_submit_async_event(struct nv=
me_ctrl *arg)
>  	nvme_tcp_queue_request(&ctrl->async_req, true);
>  }
> =20
> +static void nvme_tcp_drop_queue_ref(struct nvme_tcp_request *req)
> +{
> +	struct nvme_tcp_queue *queue =3D req->queue;
> +	LIST_HEAD(pending);
> +
> +	lockdep_assert_held(&queue->send_mutex);
> +
> +	if (queue->request =3D=3D req)
> +		queue->request =3D NULL;

[Severity: Medium]
Can clearing queue->request here corrupt NVMe-TCP transmit framing on a
queue that has not gone live yet?

During nvme_tcp_start_queue(), nvme_tcp_stop_queue() skips shutting down
the socket because NVME_TCP_Q_LIVE is still clear.  If queue->request
already wrote part of a PDU or inline data before hitting -EAGAIN,
clearing queue->request abandons the rest of that PDU on the open TCP
stream.  When a retried auth command (nvme_auth_submit() sets
NVME_SUBMIT_RETRY and __nvme_check_ready() allows it during
NVME_CTRL_CONNECTING) is sent next, its header lands mid-PDU and
desynchronizes the stream.

On receive, if an auth_receive command times out mid-transfer, the new
-ENOENT return in nvme_tcp_recv_data() and nvme_tcp_recv_ddgst() clears
queue->rd_enabled and calls nvme_tcp_error_recovery(), which is a no-op
during NVME_CTRL_CONNECTING and stalls later auth retries until they
time out.  Stopping a started non-live queue cleanly would avoid both
problems.

> +
> +	/* a single entry cannot be unlinked from a lockless list */
> +	list_splice_init(&queue->send_list, &pending);
> +	nvme_tcp_process_req_list(queue);
> +	list_splice(&pending, &queue->send_list);

[Severity: Medium]
Can this splice race with nvme_tcp_alloc_queue() reinitializing
queue->send_list and queue->req_list?

Teardown paths do not call blk_sync_queue() on ctrl->fabrics_q or
ctrl->connect_q, so nvme_tcp_complete_timed_out() can run concurrently
with nvme_tcp_alloc_queue() during a reset or secure-concatenation
restart.  nvme_tcp_alloc_queue() resets queue->req_list,
queue->send_list, and queue->request without holding queue->queue_lock
or queue->send_mutex, so racing with list_splice_init() against the
stack-local pending list can corrupt queue->send_list or leave it
pointing into the stack after nvme_tcp_drop_queue_ref() returns.

> +
> +	if (!list_empty(&req->entry))
> +		list_del_init(&req->entry);
> +}

[Severity: Medium]
Can list_del_init(&req->entry) corrupt an active queue->send_list after
a reconnect?

req->entry is only initialized in nvme_tcp_init_request(), and
nvme_tcp_alloc_queue() calls INIT_LIST_HEAD(&queue->send_list) without
detaching requests left from the previous connection.  Because teardown
does not sync ctrl->fabrics_q or ctrl->connect_q, a delayed
nvme_tcp_complete_timed_out() can resume after reconnect with rq already
MQ_RQ_IDLE but req->entry still holding stale prev/next pointers to the
old send_list; list_del_init(&req->entry) then writes into the live
queue->send_list or trips CONFIG_DEBUG_LIST.

> +static void nvme_tcp_retire_command_id(struct request *rq)
> +{
> +	struct nvme_request *nr =3D nvme_req(rq);
> +
> +	if (!(nr->ctrl->quirks & NVME_QUIRK_SKIP_CID_GEN))
> +		nr->genctr++;
> +}
> +
>  static void nvme_tcp_complete_timed_out(struct request *rq)
>  {
>  	struct nvme_tcp_request *req =3D blk_mq_rq_to_pdu(rq);
> -	struct nvme_ctrl *ctrl =3D &req->queue->ctrl->ctrl;
> +	struct nvme_tcp_queue *queue =3D req->queue;
> +	struct nvme_ctrl *ctrl =3D &queue->ctrl->ctrl;
> +	struct sock *sk =3D NULL;
> +	bool pending;
> +
> +	nvme_tcp_stop_queue(ctrl, nvme_tcp_queue_id(queue));

[Severity: High]
Can calling nvme_tcp_stop_queue() before taking queue->send_mutex race
with a concurrent send failure and double-complete rq?

__nvme_tcp_stop_queue() calls kernel_sock_shutdown() without
send_mutex, and nvme_tcp_wait_queue() then sleeps up to 100ms while req
is still referenced by the queue.  An active send can get -EPIPE and
complete rq via nvme_tcp_fail_request() with retryable
NVME_SC_HOST_PATH_ERROR:

CPU0 (timeout)                    CPU1 (io_work / remote completion)
nvme_tcp_stop_queue()
  kernel_sock_shutdown()
                                  sock_sendmsg() -> -EPIPE
                                  nvme_tcp_fail_request(req)
                                    blk_mq_complete_request(rq)
  nvme_tcp_wait_queue()
...
nvmf_complete_timed_out_request()
  blk_mq_request_started(rq)      /* sees MQ_RQ_COMPLETE */
                                  blk_mq_free_request(rq)
                                    WRITE_ONCE(rq->state, MQ_RQ_IDLE)
  !blk_mq_request_completed(rq)   /* sees MQ_RQ_IDLE */
  blk_mq_complete_request(rq)     <-- double completion

In addition, if kblockd dispatches a retry from NVME_SC_HOST_PATH_ERROR
while nvme_tcp_wait_queue() is sleeping, the later
nvmf_complete_timed_out_request() aborts the fresh attempt or, if
dispatched after the first drop, triggers a circular req_list.

> -	nvme_tcp_stop_queue(ctrl, nvme_tcp_queue_id(req->queue));
> +	mutex_lock(&queue->queue_lock);
> +	mutex_lock(&queue->send_mutex);
> +	if (test_bit(NVME_TCP_Q_ALLOCATED, &queue->flags)) {
> +		/* pairs with the publish in nvme_tcp_alloc_queue() */
> +		smp_rmb();
> +		sk =3D queue->sock->sk;
> +		/* the receive path runs under the socket lock */
> +		lock_sock(sk);
> +	}
> +
> +	if (blk_mq_request_started(rq) && !blk_mq_request_completed(rq))
> +		nvme_tcp_retire_command_id(rq);

[Severity: Medium]
Should this check use a single blk_mq_rq_state(rq) =3D=3D MQ_RQ_IN_FLIGHT
load, as nvme_tcp_request_in_flight() does?

blk_mq_request_started() and blk_mq_request_completed() perform two
separate READ_ONCE(rq->state) loads.  If a remote completion transitions
rq->state from MQ_RQ_COMPLETE to MQ_RQ_IDLE between the two loads,
nvme_tcp_retire_command_id() runs an unlocked nr->genctr++ that can race
with nvme_setup_cmd() reading nvme_cid(req) for a retry.

> +	/* unconditional: a retry is redispatched without either lock */
> +	nvme_tcp_drop_queue_ref(req);
>  	nvmf_complete_timed_out_request(rq);
> +	/* the redispatched retry can relink the request onto the lists */
> +	nvme_tcp_drop_queue_ref(req);

[Severity: High]
Can kblockd redispatching a retry without queue_lock or send_mutex
either self-loop queue->req_list or silently strand a live retry?

If rq was already failed and requeued (leaving rq->state =3D=3D MQ_RQ_IDLE
at the first drop), kblockd can dispatch retry 1 before
nvmf_complete_timed_out_request() and retry 2 right after it while
send_mutex still blocks io_work from draining req_list:

CPU0 (timeout, holds send_mutex)  CPU1 (kblockd)
nvme_tcp_drop_queue_ref(req)
                                  nvme_tcp_queue_rq(rq) /* retry 1 */
                                    nvme_start_request(rq)
                                    llist_add(&req->lentry, &req_list)
nvmf_complete_timed_out_request()
  /* completes retry 1, kicks requeue */
                                  nvme_tcp_queue_rq(rq) /* retry 2 */
                                    llist_add(&req->lentry, &req_list)
                                    /* req->lentry.next =3D=3D &req->lentry=
 */
nvme_tcp_drop_queue_ref(req)
  nvme_tcp_process_req_list()     <-- spins forever / double list_add

That loops infinitely while holding queue_lock, send_mutex, and
lock_sock(sk), and hits a CONFIG_DEBUG_LIST double-add BUG().

If kblockd instead dispatches a retry between
nvmf_complete_timed_out_request() and the second
nvme_tcp_drop_queue_ref(), the second drop unlinks that live
MQ_RQ_IN_FLIGHT retry and strands it until timeout.  Conversely, on
single-queue fabrics_q and admin_q, blk_mq_complete_request_remote()
defers completion to BLOCK_SOFTIRQ, which does not run locally until
release_sock() re-enables bottom halves, so the retry runs after the
second drop anyway.  Finally, if kblockd pauses between
nvme_start_request() and nvme_tcp_queue_request(), it can enqueue the
already-completed request after both drops finish.

> +
> +	if (sk)
> +		release_sock(sk);
> +	pending =3D nvme_tcp_queue_has_pending(queue);
> +	mutex_unlock(&queue->send_mutex);

[Severity: Medium]
Can sampling pending before releasing queue->send_mutex lose an io_work
wakeup?

nvme_tcp_io_work() acquires send_mutex with mutex_trylock() and returns
without requeuing if trylock fails and nvme_tcp_try_recv() returns 0.
If a new or retried request is queued between sampling pending and
mutex_unlock(&queue->send_mutex), its io_work can fail trylock, pass
nvme_tcp_try_recv() immediately because sk was already released, and
exit, leaving the request stranded on req_list until timeout.

nvme_tcp_queue_has_pending() also ignores queue->request !=3D NULL, so an
sk_write_space wakeup for a partially sent active request that hits
mutex_trylock() failure is lost the same way.

> +	/* the drain consumed the wakeup of anything queued behind it */
> +	if (pending)
> +		queue_work_on(queue->io_cpu, nvme_tcp_wq, &queue->io_work);
> +	mutex_unlock(&queue->queue_lock);
>  }

[Severity: High]
Can this unconditionally requeue queue->io_work on a stopped or freed
queue and crash in nvme_tcp_try_recv()?

nvme_tcp_stop_queue() cleared NVME_TCP_Q_LIVE and ran the driver's only
cancel_work_sync(&queue->io_work), without draining send_list or
req_list.  When another request remains pending, requeuing io_work here
without checking NVME_TCP_Q_LIVE or NVME_TCP_Q_ALLOCATED resurrects it
after teardown will no longer cancel it:

CPU0 (timeout)                    CPU1 (teardown)
nvme_tcp_stop_queue()
  clear NVME_TCP_Q_LIVE
  cancel_work_sync(&io_work)
...
if (pending)
  queue_work_on(..., &io_work)
mutex_unlock(&queue_lock)
                                  nvme_tcp_stop_queue() /* Q_LIVE clear */
                                  nvme_tcp_free_queue()
                                    queue->sock =3D NULL;
                                    kfree(queue->pdu);
nvme_tcp_io_work()
  nvme_tcp_try_recv()
    sock->sk                      <-- NULL pointer dereference

The same crash or use-after-free happens if nvme_tcp_free_queue()
already cleared NVME_TCP_Q_ALLOCATED before this handler ran (leaving sk
NULL), or if nvmf_complete_timed_out_request() wakes
nvme_tcp_start_queue() to run __nvme_tcp_stop_queue() without queue_lock
right before this queue_work_on().

[Severity: Low]
Should this use nvme_tcp_queue_io_cpu(queue) instead of reading
queue->io_cpu directly?

io_cpu_store() updates queue->io_cpu via WRITE_ONCE() under
nvme_tcp_cpu_queues_lock without holding queue->queue_lock, so a plain
load here is a data race.  All other queue_work_on() callers in this
file use nvme_tcp_queue_io_cpu(queue).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211115455.1522=
92-1-yhlee@isslab.korea.ac.kr?part=3D1

