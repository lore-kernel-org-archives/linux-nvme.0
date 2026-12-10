Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2F7606A334
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 20:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GoFn37ML;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WylV1D3z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PNbyVxOWwxTRjzpxvhOqWjz7Lo2iIWRgcxvT3k7JT+E=; b=GoFn37MLMTorqe
	7WP7LVkeNWQtPVDkfpG7ooflverBLp2Se6K+IH+Sn3hv595OCBSTU9/9KtLMd+dLp6/x97cZPV7N1
	zZh97Azdq/+HM14LQq61SW4JWqfEt4YOWiTmvyZ6axURyn6ep/N1NMtJLnSJOqgcrfJKp+RFfY842
	AAEoruf3sVPJcW8X7MqlP93qAc57ZpojcxkOdLAq1TqhdXtwbg1SjKWr17w5WSK0t7OWGCAVbayr5
	e5EZsmOqlFRzAR0+gwOQynPdRsLazhBzWMGlTsmwFUVeKxXp8ElHis71sGj07hKGH9zPenTyzYlF5
	ZN6wRhbB+5co0t8CK5EA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkJS-0000000GTAE-2Exw;
	Thu, 10 Dec 2026 20:00:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkJR-0000000GT9a-1jwC
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 20:00:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8200962660
	for <linux-nvme@lists.infradead.org>; Thu, 10 Dec 2026 20:00:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 240361F00936;
	Thu, 10 Dec 2026 20:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932820;
	bh=PNbyVxOWwxTRjzpxvhOqWjz7Lo2iIWRgcxvT3k7JT+E=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WylV1D3zyQd32hSMR8lIVsyO1lZLQBJcrS7y+mlA/RpH+F4vZPct5kLTElV/s7cZK
	 jeTV4uG6b1raS8+JodkmMfFmajmePzGLG4XXzsZ32LnJFq9buDxv88tG9SFCFF0ESz
	 PPCt/flj5BL7NDkWOC9vhojSOVf/Jj9fBp8mocmXZRbiw1XOaABt5kQvesYldfU07R
	 k/1jLvgswpbq6HcEhFxUGX195MJpWSTLBr5Z4cr6rOn7f6jThqn+sxBFDfwVqtiAWI
	 kRHr1+ZNOCUMayw404OUgdrX/H5Us+uJ3LyMLldvSgl7kc2KLT6UeObTS6Je+2AE/m
	 eG2LGQ2HYgqbA==
Message-ID: <sashiko-outbox-261971@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] nvme-tcp: stop sending after a truncated PDU
To: "Chris Mason" <mason@kernel.org>, linux-nvme@lists.infradead.org
In-Reply-To: <20261210192717.31744-4-mason@kernel.org>
References: <20261210192717.31744-1-mason@kernel.org>
 <20261210192717.31744-4-mason@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 20:00:19 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvme-tcp: unmarked writes to queue->wr_enabled race with
  READ_ONCE()
--

commit f683988d22188ba3bc1deaf6ef36f15d84ec833f
Author: Chris Mason <mason@kernel.org>

nvme-tcp: stop sending after a truncated PDU

This commit adds a wr_enabled flag to nvme_tcp_queue to stop sending
further requests and trigger error recovery if a send fails partway
through a PDU or on an H2CData PDU.

> diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
> index 4db4b8040c527..97a26a762b47d 100644
> --- a/drivers/nvme/host/tcp.c
> +++ b/drivers/nvme/host/tcp.c

[ ... ]

> @@ -1453,6 +1462,16 @@ static int nvme_tcp_try_send(struct nvme_tcp_queue=
 *queue)
>  	} else if (ret < 0) {
>  		dev_err(queue->ctrl->ctrl.device,
>  			"failed to send request %d\n", ret);
> +		/*
> +		 * If part of the request was sent, the controller waits for the
> +		 * rest and may take whatever follows for it, so send nothing
> +		 * more. On a closed connection, nothing can follow.
> +		 */
> +		if ((req->offset || req->state !=3D NVME_TCP_SEND_CMD_PDU) &&
> +		    !(READ_ONCE(queue->sock->sk->sk_shutdown) & SEND_SHUTDOWN))
> +			queue->wr_enabled =3D false;
> +		if (!queue->wr_enabled)
> +			nvme_tcp_error_recovery(&queue->ctrl->ctrl);
>  		nvme_tcp_fail_request(queue->request);
>  		nvme_tcp_done_send_req(queue);
>  	}

[ ... ]

> @@ -2368,6 +2387,7 @@ static int nvme_tcp_start_queue(struct nvme_ctrl *n=
ctrl, int idx)
>  	int ret;
> =20
>  	queue->rd_enabled =3D true;
> +	queue->wr_enabled =3D true;
>  	nvme_tcp_init_recv_ctx(queue);
>  	nvme_tcp_setup_sock_ops(queue);

[Severity: Low]
Should both stores to queue->wr_enabled use WRITE_ONCE()?

nvme_tcp_queue_rq() reads queue->wr_enabled locklessly with READ_ONCE(),
while nvme_tcp_try_send() clears it under queue->send_mutex and
nvme_tcp_start_queue() sets it during reconnect after
nvme_tcp_error_recovery_work() has unquiesced the queues.

Mixing plain stores with a concurrent READ_ONCE() is a data race under
the kernel memory model and will trigger KCSAN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210192717.3174=
4-1-mason@kernel.org?part=3D3

