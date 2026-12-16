Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6D5606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 15:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jE0s1b9S;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LW70wosM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gt9Ii0WlBoP9JjKsRJvmsVH9C7xxH28h14jZnVflsi0=; b=jE0s1b9SR9MT3x
	ma3Ukch0p+Jz69aP1Czu/gMaq1nQfTbXin1G21MXlnulXtBl2jyM+cpS1Jy64AULtIyauK7gdVDIc
	V7R6QKUBNUgUdTYEISKvDqoDwXIQt6TmD19p58KfZY66SZUCv16n8yPrWBzin25zXCnbMHzYuqCDt
	ZPvOCwD/fhxUeoGVN5BH61k77Y/E0poPDxJO1Ip5Jm9johtVAq3IDXA+zbQRT583k1rJdZFdaCO/q
	qAgZ6gWSw5VVuYYJ8UpboLA3i7O68LTkoT6GGlda4zne2xGVyOy6Gm6m2TYZ8vsbMNcpDgwTeVUhO
	DdADZIe+PyKXlCMPCrSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqzi-0000000EBfV-25MX;
	Wed, 16 Dec 2026 15:32:42 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqzc-0000000EBeQ-3fdi
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 15:32:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 07FE06292C;
	Wed, 16 Dec 2026 15:32:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D95B1F00936;
	Wed, 16 Dec 2026 15:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435155;
	bh=Gt9Ii0WlBoP9JjKsRJvmsVH9C7xxH28h14jZnVflsi0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LW70wosMvgzk6uH+qZ0lHoTFbOqk1VFmIPw8HuucA2d6XSPao75MzMR8gwjlab1zv
	 3CDGpFdlZugcWGSuBxUW8NOiOUT2kQSP3mXbvW//WcGw3BHdE7DPxeLknMkgjyts9c
	 iBUoT9/wIwQqHoTgj/JVDCfaAr4/zeXHrgIZJuo5CJ7KQ84wrsKIDXpaJwlEg6fvwM
	 qOVBmhbHCEJbYkXIDx77yjUlXVDQ4aHdOo2pEDmQUhoSDVgWMdKZQGsLVqA8pxUudA
	 s1kELbqMs0NR50FFXhO+b0A3sKLsPaz3GPFKnuIvWFcjxBwFyUSkIgT5RTnFEXOXXj
	 REpxHyGQxia4A==
Message-ID: <sashiko-outbox-273341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] nvmet-tcp: calculate receive data digest per
 H2CData PDU
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261216151912.84124-1-bugs@stellman-greene.com>
References: <20261216151912.84124-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:32:35 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] nvmet-tcp: u32 underflow and NULL deref in
  nvmet_tcp_calc_ddgst() over kTLS
- [Medium] nvmet-tcp: O(N^2) scatterlist walk in nvmet_tcp_calc_ddgst()
--

commit 9e5d53d21715d594f94caa644a068ca7cae4372c
Author: Andrew Stellman <astellman@stellman-greene.com>

nvmet-tcp: calculate receive data digest per H2CData PDU

This commit updates nvmet_tcp_calc_ddgst() to take an offset and length so
the receive path computes the data digest over only the received PDU rather
than the entire command buffer.

> diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
> index 4757122617c5d..fbadafcb2fb83 100644
> --- a/drivers/nvme/target/tcp.c
> +++ b/drivers/nvme/target/tcp.c
> @@ -496,21 +496,27 @@ static int nvmet_tcp_map_data(struct nvmet_tcp_cmd =
*cmd)
>  	return NVME_SC_INTERNAL;
>  }
> =20
> -static void nvmet_tcp_calc_ddgst(struct nvmet_tcp_cmd *cmd)
> +static void nvmet_tcp_calc_ddgst(struct nvmet_tcp_cmd *cmd, size_t offse=
t,
> +				 size_t total_len)
>  {
> -	size_t total_len =3D cmd->req.transfer_len;
>  	struct scatterlist *sg =3D cmd->req.sg;
>  	u32 crc =3D ~0;
> =20
> +	while (offset >=3D sg->length) {
> +		offset -=3D sg->length;
> +		sg =3D sg_next(sg);
> +	}

[Severity: Medium]
Can this loop turn multi-PDU H2CData writes into an O(N^2) scatterlist walk
on the receive path?

nvmet_tcp_calc_ddgst() runs in nvmet_tcp_io_work() for every H2CData PDU
with an increasing offset.  Because nvmet_tcp_map_data() allocates
cmd->req.sg via sgl_alloc() as an unchained PAGE_SIZE array,
nvmet_tcp_build_pdu_iovec() already indexes it in O(1).

Since nvmet_tcp_handle_h2c_data_pdu() accepts any non-zero cmd->pdu_len up
to NVMET_TCP_MAXH2CDATA (4 MiB), a remote peer with data_digest enabled
that splits a 4 MiB write into small PDUs can force millions of sg_next()
iterations per command and stall nvmet_tcp_io_work().

Indexing &cmd->req.sg[offset / PAGE_SIZE] directly (with a bounds check
against cmd->req.sg_cnt) avoids the linear scan.

[ ... ]

> @@ -1302,7 +1308,8 @@ static void nvmet_tcp_prep_recv_ddgst(struct nvmet_=
tcp_cmd *cmd)
>  {
>  	struct nvmet_tcp_queue *queue =3D cmd->queue;
> =20
> -	nvmet_tcp_calc_ddgst(cmd);
> +	nvmet_tcp_calc_ddgst(cmd, cmd->rbytes_done - cmd->pdu_len,
> +			     cmd->pdu_len);

[Severity: Critical]
Can cmd->rbytes_done - cmd->pdu_len underflow over kTLS and cause a NULL
pointer dereference in nvmet_tcp_calc_ddgst()?

When a non-data TLS record (such as a TLS 1.3 KeyUpdate or non-fatal alert)
arrives during NVMET_TCP_RECV_DATA, sock_recvmsg() advances
cmd->recv_msg.msg_iter and returns len > 0, then nvmet_tcp_tls_record_ok()
returns -EAGAIN before cmd->rbytes_done is incremented:

drivers/nvme/target/tcp.c:nvmet_tcp_try_recv_data() {
	...
		len =3D sock_recvmsg(cmd->queue->sock, &cmd->recv_msg,
			cmd->recv_msg.msg_flags);
		if (len <=3D 0)
			return len;
		if (queue->tls_pskid) {
			ret =3D nvmet_tcp_tls_record_ok(cmd->queue,
					&cmd->recv_msg, cmd->recv_cbuf);
			if (ret < 0)
				return ret;
		}

		cmd->pdu_recv +=3D len;
		cmd->rbytes_done +=3D len;
	...
}

Once msg_data_left(&cmd->recv_msg) reaches zero, cmd->rbytes_done has grown
by less than cmd->pdu_len.  On an inline write or first H2CData PDU where
cmd->rbytes_done < cmd->pdu_len, the u32 subtraction wraps to ~4 GiB.

The new while (offset >=3D sg->length) loop in nvmet_tcp_calc_ddgst() then
walks past the end of cmd->req.sg without checking for NULL and
dereferences sg->length, letting a remote TLS peer with data_digest enabled
crash the target kernel.

On later PDUs where prior rbytes_done avoids underflow, the shifted offset
still hashes the wrong slice of the buffer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216151912.8412=
4-1-bugs@stellman-greene.com?part=3D1

