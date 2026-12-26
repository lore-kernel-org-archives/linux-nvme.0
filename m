Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1F2606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 10:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eFYOOfzT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKIHgPJy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=y5nz0Eiw90rgqkKa2B/MNb98I/PEcGLT+btvS4sWKUA=; b=eFYOOfzTw/5y1M
	7vPmRmqsC47b8lzJCol0wZSojK/AyDWPMhcMRJkj/M/B1ufS0c8wBA3WYTF5Em3TLb94UarGNKSHu
	PVS2B6NVdsvRefg4Kg+rbQPfD+Mjb+XNsCw05Ynq6Od3tTB+Luk5YYtn9pq+19vp06FPCiVcJ2ndC
	Scq+OsL0tTAZHkqJpy7ZEwRJR+G83D2QggF27sxxmD5f6G0p2gbgVZadm+6UUoHWHycnWdGkQFjlI
	ZdDaxz5dVtBsb73rjWzkdPiGNfIE8GXeFTSeFeU4cSRGK5s9KqOq2/RSyvT10BbMTzpnK471jf7Qx
	TgoIk5x4TIBkMAPxIdsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhPTw-0000000HLfY-3AOe;
	Sat, 26 Dec 2026 10:58:36 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhPTu-0000000HLfS-302A
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 10:58:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1EC2C40750;
	Sat, 26 Dec 2026 10:58:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCF811F000D9;
	Sat, 26 Dec 2026 10:58:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798282714;
	bh=y5nz0Eiw90rgqkKa2B/MNb98I/PEcGLT+btvS4sWKUA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mKIHgPJy40olRwHv1U8didEqYQ7DscXi/6nPA+HWyKC16n7y/0+aPQrldFMcrOYUl
	 pCaCJ/c1cbCTGeuiitQ9H1yYOJbdiK0XxOGAOrZR8/lI80BMQwlYKS8wG2Aek5+oES
	 Eb92OjzMXuK5JXhWgSF7g863hz7YJ+Q02H5K3l6bHGnYXkhKXhhBvsrbe5Td3YUREE
	 1yrWk7awNYeraVnfoQMMvcCitWu76V7KooIRZjdHBxqbtVeLUKjwUpD1CEOHlslpAe
	 AGpp7JDt1dKobHMcoSfatuq7Evw2RZ1hyvu927OBjBKW/26Ye0GPP6mCb7/AC4uJBB
	 3+WDiLNxiFptg==
Message-ID: <sashiko-outbox-288831@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet-tcp: cancel pending TLS handshakes on teardown
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <179828163914.381.11061473304877328202.nvmet-tcp-tls-teardown-v1@b4>
References: <179828163914.381.11061473304877328202.nvmet-tcp-tls-teardown-v1@b4>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 10:58:33 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] nvmet-tcp: nvmet_tcp_set_queue_sock() shutdown race hangs
  nvmet_tcp_exit()
- [Medium] nvmet-tcp: nvmet_tcp_exit() can unload module during
  tls_handshake_done()
- [Medium] nvmet-tcp: blocking mutex_lock() in nvmet_tcp_exit()
  wait_event() condition
--

commit 05c9ef887284f00d98e692b9e3ba2d355311b5fd
Author: Bin Luo <luob87709@gmail.com>

nvmet-tcp: cancel pending TLS handshakes on teardown

This commit cancels pending TLS handshakes during queue shutdown, fixes
kref handling in nvmet_tcp_schedule_release_queue() based on the return
value of tls_handshake_cancel(), and waits for nvmet_tcp_queue_list to
drain in nvmet_tcp_exit().

> diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
> index 0cb0896b4b2fa..45ec99b6a4577 100644
> --- a/drivers/nvme/target/tcp.c
> +++ b/drivers/nvme/target/tcp.c

[ ... ]

> +static void nvmet_tcp_cancel_tls_handshake(struct nvmet_tcp_queue *queue)
> +{
> +	bool canceled =3D false;
> +
> +	spin_lock_bh(&queue->state_lock);
> +	if (queue->state =3D=3D NVMET_TCP_Q_TLS_HANDSHAKE &&
> +	    tls_handshake_cancel(queue->sock->sk)) {
> +		queue->state =3D NVMET_TCP_Q_DISCONNECTING;
> +		kref_put(&queue->kref, nvmet_tcp_release_queue);
> +		canceled =3D true;
> +	}
> +	spin_unlock_bh(&queue->state_lock);
> +
> +	if (canceled)
> +		kref_put(&queue->kref, nvmet_tcp_release_queue);
> +}
> +
> +static void nvmet_tcp_shutdown_queue(struct nvmet_tcp_queue *queue)
> +{
> +	kernel_sock_shutdown(queue->sock, SHUT_RDWR);
> +	nvmet_tcp_cancel_tls_handshake(queue);
> +}

[Severity: Medium]
Can nvmet_tcp_shutdown_queue() miss a queue that is leaving
NVMET_TCP_Q_TLS_HANDSHAKE and hang nvmet_tcp_exit() in wait_event()?

For queues no longer in NVMET_TCP_Q_TLS_HANDSHAKE,
nvmet_tcp_cancel_tls_handshake() does nothing and teardown relies on
kernel_sock_shutdown() either failing nvmet_tcp_set_queue_sock() or
triggering nvmet_tcp_state_change().  However, nvmet_tcp_set_queue_sock()
checks sk_state and installs sk_state_change under sk_callback_lock
without holding lock_sock(sk), while inet_shutdown() updates sk_state
and invokes sk->sk_state_change(sk) under lock_sock(sk):

CPU0 (nvmet_tcp_exit)             CPU1 (tlshd)
                                  nvmet_tcp_tls_handshake_done()
                                    queue->state =3D NVMET_TCP_Q_CONNECTING
                                    nvmet_tcp_set_queue_sock()
                                      write_lock_bh(&sk->sk_callback_lock)
                                      sk->sk_state =3D=3D TCP_ESTABLISHED
nvmet_tcp_shutdown_queue()
  kernel_sock_shutdown()
    inet_shutdown()
      lock_sock(sk)
      sk->sk_state =3D TCP_FIN_WAIT1
      sk->sk_state_change(sk)  <-- old callback
      release_sock(sk)
  nvmet_tcp_cancel_tls_handshake()
    (state !=3D Q_TLS_HANDSHAKE)
                                      sk->sk_state_change =3D
                                        nvmet_tcp_state_change  <-- missed
                                      write_unlock_bh(...)
wait_event(..., list_empty())  <-- hangs until TCP timeout

Once TCP_FIN_WAIT1 is missed, nvmet_tcp_try_recv_pdu() treats a 0-byte
EOF from kernel_recvmsg() as -EAGAIN and nvmet_tcp_state_change()
ignores TCP_FIN_WAIT2, TCP_LAST_ACK, and TCP_CLOSING, leaving the queue
on nvmet_tcp_queue_list and stalling module unload until TCP timeouts
move the socket to TCP_CLOSE.

Separately, nvmet_tcp_cancel_tls_handshake() duplicates the TLS
cancellation and double kref_put() logic from
nvmet_tcp_schedule_release_queue().

[ ... ]

> @@ -2360,6 +2399,16 @@ static int __init nvmet_tcp_init(void)
>  	return ret;
>  }
> =20
> +static bool nvmet_tcp_queue_list_empty(void)
> +{
> +	bool empty;
> +
> +	mutex_lock(&nvmet_tcp_queue_mutex);
> +	empty =3D list_empty(&nvmet_tcp_queue_list);
> +	mutex_unlock(&nvmet_tcp_queue_mutex);
> +	return empty;
> +}
> +
>  static void __exit nvmet_tcp_exit(void)

[Severity: Medium]
Is it safe to take nvmet_tcp_queue_mutex inside
nvmet_tcp_queue_list_empty() when it is evaluated as a wait_event()
condition?

Inside ___wait_event(), prepare_to_wait_event() sets current->__state to
TASK_UNINTERRUPTIBLE before evaluating the condition.  Calling
mutex_lock() in that state triggers the "do not call blocking ops when
!TASK_RUNNING" warning under CONFIG_DEBUG_ATOMIC_SLEEP, and if the mutex
is contended, __mutex_lock_slowpath() resets current->__state to
TASK_RUNNING on return so wait_event() spins instead of sleeping.

[ ... ]

> @@ -2369,8 +2418,9 @@ static void __exit nvmet_tcp_exit(void)
>  	flush_workqueue(nvmet_wq);
>  	mutex_lock(&nvmet_tcp_queue_mutex);
>  	list_for_each_entry(queue, &nvmet_tcp_queue_list, queue_list)
> -		kernel_sock_shutdown(queue->sock, SHUT_RDWR);
> +		nvmet_tcp_shutdown_queue(queue);
>  	mutex_unlock(&nvmet_tcp_queue_mutex);
> +	wait_event(nvmet_tcp_queue_wq, nvmet_tcp_queue_list_empty());
>  	flush_workqueue(nvmet_wq);

[Severity: Medium]
Can nvmet_tcp_exit() still allow module unload while
nvmet_tcp_tls_handshake_done() is executing in module text?

nvmet_disable_port() drops the module reference via module_put() as soon
as remove_port() returns, and nvmet_tcp_tls_handshake_done() runs in the
preemptible tlshd netlink syscall context without holding a module
reference.  When cancellation loses the race against
handshake_complete(), tlshd can be preempted right after queue_work()
enqueues release_work:

CPU0 (rmmod / nvmet_wq)           CPU1 (tlshd)
nvmet_tcp_exit()
  nvmet_tcp_shutdown_queue()
    (cancel loses race)
  wait_event(..., list_empty())
                                  tls_handshake_done()
                                    nvmet_tcp_tls_handshake_done()
                                      nvmet_tcp_schedule_release_queue()
                                      kref_put(&queue->kref, ...)
                                        nvmet_tcp_release_queue()
                                          queue_work(nvmet_wq, ...)
                                          <preempted in module text>
nvmet_tcp_release_queue_work()
  list_del_init(&queue->queue_list)
  wake_up(&nvmet_tcp_queue_wq)
nvmet_tcp_exit()
  flush_workqueue(nvmet_wq)
  return -> free_module()
                                          return  <-- use-after-free

Neither wait_event() nor flush_workqueue(nvmet_wq) waits for the tlshd
thread to return from nvmet_tcp_release_queue() and
nvmet_tcp_tls_handshake_done(), so free_module() can unmap nvmet_tcp
text while tlshd still has instructions to execute in it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179828163914.381.11=
061473304877328202.nvmet-tcp-tls-teardown-v1@b4?part=3D1

