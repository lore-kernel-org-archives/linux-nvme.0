Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDFE606A31D
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 12:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PTqCTnep;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4VAfedb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oBN6aE8M/BEJ6tPWH0mVv/e0VxicJj0jbjBg3tSZocE=; b=PTqCTnepL7sGuR
	PFPybsKdjgIh9jyuYTTf4GgII2EnR2BMlEVmad1FwsBc8T9Lp/d8+uT1rP3cqM6c57656PfStmhY8
	E6BdhNUJXWhE6/NnPdxfpbCXj07vFS5tybtlTz1oy6m/n3YZFGWf5rBBRTFbdTbfpvVJcWKsaEXR4
	rzJY1AiwC4sohub+VOn2AaBY2EUhyFGZ/uf8IyaMS8Y2IwUiBVlofMSKqoUi2rgC+oari5DuwbwG9
	t+BKRC1lzJrL4hzRefb/iDaT4wSmuoDedB7sKVeOJvUmICQxKmFIvohlSwHXlOCt3lSRru7B96Bht
	0XNR8VtVzQ3XdNxR3VSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGUd-0000000BwrZ-0Xe7;
	Wed, 09 Dec 2026 12:09:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGU4-0000000BwpU-2ZuR
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 12:09:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 249DD4131E;
	Wed,  9 Dec 2026 12:09:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E14911F0092B;
	Wed,  9 Dec 2026 12:09:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818160;
	bh=oBN6aE8M/BEJ6tPWH0mVv/e0VxicJj0jbjBg3tSZocE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b4VAfedb6Js13zwcFDHShR3zziwzBluXH8+BkUVVKFAirAlqIM0tg1EKMegxWnEIh
	 hs/qz+6yUNZ3LzjyEX/wKF+kLDGsOEpWeUZzAdvY9xOvtZmVEsTmN3QsH9EsuWlFFx
	 C6cNMY6/SkzUgz/PUzNqUyFc5ndqQ/gX/Vw29BPireOljnqSdvQcPDxBLyx9IS9pJR
	 4W1D/bCZRuvYSTbdcREweOEqMiiWFiW9catgkvkg+Mig1mMWudJDAzommg1wpSc8KT
	 350O6+9JGKSUVMErAvyZf2J8CO6u83ttNSJfiecmehpGvvXs1RnCNfZlVkcie540U6
	 qzSqJOGTPdF/A==
Message-ID: <sashiko-outbox-258684@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9] nvme-tcp: do not use a timed-out request after
 completing it
To: "Yehyeong Lee" <yhlee@isslab.korea.ac.kr>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261209113902.3999512-1-yhlee@isslab.korea.ac.kr>
References: <20261209113902.3999512-1-yhlee@isslab.korea.ac.kr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 12:09:19 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] nvme-tcp: unconditional io_work requeue on stopped or freed
  queue
- [High] nvme-tcp: timeout handler races with kblockd retry in
  nvme_tcp_queue_rq()
- [Medium] nvme-tcp: dropping queue->request on open socket corrupts TCP
  framing
- [Medium] nvme-tcp: two-load rq->state check races on COMPLETE to IDLE
  transition
- [Medium] nvme-tcp: lost io_work wakeup in
  nvme_tcp_complete_timed_out()
- [Medium] nvme-tcp: nvme_tcp_drop_queue_ref() unlinks stale req->entry
  after reconnect
- [Low] nvme-tcp: plain read of queue->io_cpu races with io_cpu_store()
--

commit 955061cd31506a772fb5481d31613304e771c9f0
Author: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

nvme-tcp: do not use a timed-out request after completing it

This commit updates nvme_tcp_complete_timed_out() to retire the command
ID and drop the queue's send references under queue_lock, send_mutex, and
the socket lock before completing a timed-out request.  It also switches
nvme_tcp_recv_data() and nvme_tcp_recv_ddgst() to nvme_find_rq() and
checks request state in nvme_tcp_try_send().

> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
> index df6670e0fd79c..87692469c7172 100644
> --- a/drivers/nvme/host/tcp.c
> +++ b/drivers/nvme/host/tcp.c
> @@ -350,6 +350,18 @@ static inline bool nvme_tcp_async_req(struct nvme_tc=
p_request *req)
>  	return req =3D=3D &req->queue->ctrl->async_req;
>  }
> =20
> +/* the send path can pick up a request the timeout handler has completed=
 */
> +static inline bool nvme_tcp_request_in_flight(struct nvme_tcp_request *r=
eq)
> +{
> +	struct request *rq;
> +
> +	if (nvme_tcp_async_req(req))
> +		return true;
> +
> +	rq =3D blk_mq_rq_from_pdu(req);
> +	return blk_mq_request_started(rq) && !blk_mq_request_completed(rq);
> +}

[Severity: Medium]
Can this two-load state check misclassify a request that is transitioning
from MQ_RQ_COMPLETE to MQ_RQ_IDLE as still in flight?

blk_mq_request_started() and blk_mq_request_completed() each issue a
separate READ_ONCE(rq->state).  When blk_done_softirq() frees the request
on another CPU, the two loads can straddle the transition:

CPU0 (io_work)                    CPU1 (blk_done_softirq)
nvme_tcp_request_in_flight()
  blk_mq_request_started(rq)
    /* sees MQ_RQ_COMPLETE */
                                  blk_mq_free_request()
                                    /* bio already freed */
                                    WRITE_ONCE(rq->state, MQ_RQ_IDLE)
  !blk_mq_request_completed(rq)
    /* sees MQ_RQ_IDLE -> true */
nvme_tcp_try_send_data()          <-- use-after-free of freed bio

nvme_tcp_complete_timed_out() has the same two-load check before calling
nvme_tcp_retire_command_id(), where a concurrent kblockd retry can reach
nvme_setup_cmd() in MQ_RQ_IDLE and race on nr->genctr.  Checking
blk_mq_rq_state(rq) =3D=3D MQ_RQ_IN_FLIGHT in a single load avoids this
window.

[ ... ]

> @@ -3136,13 +3162,67 @@ static void nvme_tcp_submit_async_event(struct nv=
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
Does clearing queue->request while the socket stays open corrupt NVMe-TCP
framing?

On a queue that has not yet set NVME_TCP_Q_LIVE (such as during connect or
DH-HMAC-CHAP authentication), nvme_tcp_stop_queue() leaves queue->sock
open.  If the timed-out request was only partially transmitted before
sock_sendmsg() returned -EAGAIN, clearing queue->request abandons the
remaining PDU bytes on the wire.

When nvmf_complete_timed_out_request() completes an auth command submitted
with NVME_SUBMIT_RETRY, the retry runs on the same open socket and
nvme_tcp_try_send() writes a new command PDU header into the middle of the
unfinished PDU, permanently desynchronizing the byte stream.

On the receive side, returning -ENOENT from nvme_tcp_recv_data() or
nvme_tcp_recv_ddgst() causes nvme_tcp_recv_skb() to clear
queue->rd_enabled and call nvme_tcp_error_recovery(), which is a no-op in
NVME_CTRL_CONNECTING, stalling subsequent auth retries until each one
times out.

> +
> +	/* a single entry cannot be unlinked from a lockless list */
> +	list_splice_init(&queue->send_list, &pending);
> +	nvme_tcp_process_req_list(queue);
> +	list_splice(&pending, &queue->send_list);
> +
> +	if (!list_empty(&req->entry))
> +		list_del_init(&req->entry);
> +}

[Severity: Medium]
Can list_del_init(&req->entry) corrupt the active queue->send_list if req
was orphaned on an earlier connection's send_list?

req->entry is only initialized in nvme_tcp_init_request() and is not
detached during queue teardown.  Because nvme_tcp_teardown_admin_queue()
and nvme_tcp_teardown_io_queues() do not call blk_sync_queue() on
ctrl->fabrics_q or ctrl->connect_q, a timeout handler on either queue can
outlive teardown and reconnect:

CPU0 (fabrics_q timeout)          CPU1 (nvme_reset_ctrl_work)
nvme_tcp_complete_timed_out(rq)
  nvme_tcp_stop_queue()
                                  nvme_tcp_teardown_admin_queue()
                                    nvme_cancel_admin_tagset()
                                      /* req->entry still linked */
                                  nvme_tcp_alloc_queue()
                                    INIT_LIST_HEAD(&queue->send_list)
                                    /* new requests added to send_list */
  mutex_lock(&queue->queue_lock)
  nvme_tcp_drop_queue_ref(req)
    list_del_init(&req->entry)    <-- corrupts new send_list / DEBUG_LIST

Detaching entries from queue->send_list on teardown or verifying that req
belongs to queue->send_list before unlinking would prevent this.

> +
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
> =20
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
> +	/* unconditional: a retry is redispatched without either lock */
> +	nvme_tcp_drop_queue_ref(req);
>  	nvmf_complete_timed_out_request(rq);

[Severity: High]
Can a concurrent kblockd retry in nvme_tcp_queue_rq() race with this
sequence and create a cycle in queue->req_list?

nvme_tcp_queue_rq() runs without queue_lock, send_mutex, or lock_sock(sk)
and sets MQ_RQ_IN_FLIGHT before calling llist_add(&req->lentry,
&queue->req_list).  A retryable request (such as an auth command with
NVME_SUBMIT_RETRY) can interleave between nvme_tcp_drop_queue_ref() and
nvmf_complete_timed_out_request():

CPU0 (timeout handler)            CPU1 (kblockd retry)
nvme_tcp_complete_timed_out(rq)
  /* rq is MQ_RQ_IDLE, skips
     retire_command_id() */
  nvme_tcp_drop_queue_ref(req)
                                  nvme_tcp_queue_rq()
                                    nvme_start_request(rq)
                                    llist_add(&req->lentry, &req_list)
  nvmf_complete_timed_out_request(rq)
    /* completes rq while still
       linked on req_list */
                                  /* next retry or tag reuse */
                                  llist_add(&req->lentry, &req_list)
                                    <-- cycle in req_list

A later nvme_tcp_process_req_list() then spins forever while holding
queue->send_mutex, wedging the queue and kworker.  The same cycle also
happens if CPU1 is preempted between nvme_start_request() and
nvme_tcp_queue_request(), or if nvme_tcp_fetch_request() executes
init_llist_node(&req->lentry) concurrently with a new llist_add().

> +
> +	if (sk)
> +		release_sock(sk);
> +	pending =3D nvme_tcp_queue_has_pending(queue);
> +	mutex_unlock(&queue->send_mutex);

[Severity: Medium]
Can sampling pending before unlocking queue->send_mutex lose an io_work
wakeup and strand a request until timeout?

In nvme_tcp_io_work(), if mutex_trylock(&queue->send_mutex) fails,
got_send_mutex stays false and the worker returns without requeuing itself
once nvme_tcp_try_recv() returns 0, relying on the send_mutex holder to
requeue io_work after releasing the lock:

CPU0 (timeout handler)            CPU1 (submitter / io_work)
release_sock(sk)
pending =3D queue_has_pending()
  /* false */
                                  nvme_tcp_queue_request(req2)
                                    llist_add(&req2->lentry, &req_list)
                                    queue_work_on(..., &queue->io_work)
                                  nvme_tcp_io_work()
                                    mutex_trylock(&send_mutex) -> fail
                                    nvme_tcp_try_recv() -> 0
                                    /* returns without requeuing */
mutex_unlock(&queue->send_mutex)
if (pending) ...                  <-- false; req2 stranded until timeout

Separately, nvme_tcp_queue_has_pending() only checks send_list and
req_list, so an active partially sent request in queue->request is also
missed if an sk_write_space wakeup raced with send_mutex here.

> +	/* the drain consumed the wakeup of anything queued behind it */
> +	if (pending)
> +		queue_work_on(queue->io_cpu, nvme_tcp_wq, &queue->io_work);
> +	mutex_unlock(&queue->queue_lock);
>  }

[Severity: High]
Can queueing queue->io_work unconditionally here run nvme_tcp_io_work() on
a stopped or freed queue and dereference a NULL or freed queue->sock?

nvme_tcp_complete_timed_out() already called nvme_tcp_stop_queue(), which
clears NVME_TCP_Q_LIVE and cancels io_work for any previously live queue,
while leaving other requests on send_list.  Because NVME_TCP_Q_LIVE is now
clear, subsequent teardown skips __nvme_tcp_stop_queue() and
nvme_tcp_free_queue() closes and NULLs queue->sock without cancelling
io_work again:

CPU0 (timeout handler)            CPU1 (teardown)
nvme_tcp_stop_queue()
  clear NVME_TCP_Q_LIVE
  cancel_work_sync(&io_work)
mutex_lock(&queue->queue_lock)
  ...
  if (pending)
    queue_work_on(..., &io_work)
mutex_unlock(&queue->queue_lock)
                                  nvme_tcp_free_queue()
                                    __fput_sync(queue->sock->file)
                                    queue->sock =3D NULL
                                    kfree(queue->pdu)
nvme_tcp_io_work()
  nvme_tcp_try_recv()
    sock->sk                      <-- NULL pointer dereference

The same crash occurs if queue->sock was already freed before
nvme_tcp_complete_timed_out() acquired queue_lock (sk =3D=3D NULL), or if
nvme_tcp_start_queue() ran __nvme_tcp_stop_queue() after
nvmf_complete_timed_out_request() woke the connect waiter and before
queue_work_on() here.

[Severity: Low]
Should this read queue->io_cpu with nvme_tcp_queue_io_cpu(queue) instead
of a plain load?

io_cpu_store() updates queue->io_cpu via WRITE_ONCE() under
nvme_tcp_cpu_queues_lock without holding queue->queue_lock, so this plain
read is a data race; all other queue_work_on() callers in tcp.c use
nvme_tcp_queue_io_cpu(queue).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209113902.3999=
512-1-yhlee@isslab.korea.ac.kr?part=3D1

