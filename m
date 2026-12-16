Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C21C606A324
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 15:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D7CmdDY1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fuD9gMUT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=obp/Ps+xlGkxln5GNlhIGe/Nfdp5eggdQn93CXtXtgY=; b=D7CmdDY1KndJfj
	iV95JYiamEr0sFeU1SwOyT69N81YOSYY1e1XWLB98Omkr1ZfBo4+alagEBELLzilUIxDNsvdm3Cto
	GO1NAHT1+MNFvJWm27r8xLUnGaAfDXVnQ6tu8TUjEuMQvYTUhxrOxdJKh0tuiKENQpXD5gAPDS0A8
	UGaKmU3mXdbNz23kbrnPeUAhQPtWihL5Dos69AP5zY2t4HbicDKWx/Zy3I8GblUI5PLXm3TCw/zmL
	fA2xXy+rAiLjkueB5LjQB8AjZW4Ig8ws3w+xawBu0mlkKZj5exv0c4bqpNr4xGlXbCEc57qC2moL1
	ph509iqbKIyyxbVUr9vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrIA-0000000EEvG-2C2g;
	Wed, 16 Dec 2026 15:51:46 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrI8-0000000EEuP-0Ow2
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 15:51:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8F21643BAC;
	Wed, 16 Dec 2026 15:51:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F9E91F00936;
	Wed, 16 Dec 2026 15:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436303;
	bh=obp/Ps+xlGkxln5GNlhIGe/Nfdp5eggdQn93CXtXtgY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fuD9gMUTIw4BJf1MEHDzCrnlv5HmLjEC1z8bpvgpVwEoNWZmFTJ8BAhWa/Y7xA2fC
	 G7ViMFfUGC1EO1xKKGW2hulsMSaJWMa5aV+gz0YoEcN7/l+E6MXsV0jc9KPDU1KLPh
	 EMW87z64/VYMU6LqhrptdgBAwYaiT017TyXhFeYVKQCGwLBfVwK7t9FW+P2k6KQpbG
	 KD4EnoSPN8/7OaRFZMk0GBZp+4AJobBHjDqRUgBtSiU2At1yiVmt3Ingarak+YOSgC
	 muRvMR++Ibe/Z+GcSY707GuYRCOOvE2T8uopFvtCzwQWrj9kzKnk7vBq2bnx4DTIgB
	 ySEl9/www0h7Q==
Message-ID: <sashiko-outbox-273367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] nvmet-tcp: complete commands after data digest
 errors
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261216151912.84124-2-bugs@stellman-greene.com>
References: <20261216151912.84124-1-bugs@stellman-greene.com>
 <20261216151912.84124-2-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:51:43 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvmet-tcp: un-ratelimited pr_err() on data digest errors in
  WQ_HIGHPRI worker
--

commit b30e4546397aee1102495d42e7f2c367f0daf2a2
Author: Andrew Stellman <astellman@stellman-greene.com>

nvmet-tcp: complete commands after data digest errors

This commit changes nvmet_tcp_try_recv_ddgst() to record data digest
mismatches in a command flag instead of dropping the command and
disconnecting, then complete the command with NVME_SC_TRANSIENT_TR_ERR
once all command data has been received.

> diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
> index fbadafcb2fb83..28a8ce1c69b48 100644
> --- a/drivers/nvme/target/tcp.c
> +++ b/drivers/nvme/target/tcp.c

[ ... ]

> @@ -1388,20 +1389,18 @@ static int nvmet_tcp_try_recv_ddgst(struct nvmet_=
tcp_queue *queue)
>  			queue->idx, cmd->req.cmd->common.command_id,
>  			queue->pdu.cmd.hdr.type, le32_to_cpu(cmd->recv_ddgst),
>  			le32_to_cpu(cmd->exp_ddgst));
> -		if (!(cmd->flags & NVMET_TCP_F_INIT_FAILED)) {
> -			cmd->req.cqe->status =3D NVME_SC_CMD_SEQ_ERROR;
> -			nvmet_req_uninit(&cmd->req);
> -		}
> -		nvmet_tcp_free_cmd_buffers(cmd);
> -		ret =3D -EPROTO;
> -		goto out;
> +		cmd->flags |=3D NVMET_TCP_F_DDGST_FAILED;
>  	}
> =20
> -	if (cmd->rbytes_done =3D=3D cmd->req.transfer_len)
> -		nvmet_tcp_execute_request(cmd);
> +	if (cmd->rbytes_done =3D=3D cmd->req.transfer_len) {
> +		if ((cmd->flags & NVMET_TCP_F_DDGST_FAILED) &&
> +		    !(cmd->flags & NVMET_TCP_F_INIT_FAILED))
> +			nvmet_req_complete(&cmd->req, NVME_SC_TRANSIENT_TR_ERR);
> +		else
> +			nvmet_tcp_execute_request(cmd);
> +	}
> =20
>  	ret =3D 0;
> -out:
>  	nvmet_prepare_receive_pdu(queue);
>  	return ret;
>  }

[Severity: Medium]
Should the pr_err() in nvmet_tcp_try_recv_ddgst() be ratelimited now that
digest errors no longer tear down the connection?

Previously, returning -EPROTO closed the queue after a single log line.
Returning 0 lets a remote peer that negotiates data digests in ICReq stream
bad-digest H2CData PDUs continuously, even before Fabrics Connect completes.

Because nvmet_tcp_io_work() runs on nvmet_tcp_wq (WQ_HIGHPRI | WQ_PERCPU),
an un-ratelimited pr_err() per PDU can flood the kernel log and stall the
worker CPU on console output.  Using pr_err_ratelimited() here would avoid
that.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216151912.8412=
4-1-bugs@stellman-greene.com?part=3D2

