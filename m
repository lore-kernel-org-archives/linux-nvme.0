Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9862606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 04:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J9pr0dRi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4QSvX/l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SlAyjKlJJ7Vsh32cpa2vR/TohNNXPHMgoyJeSNyUTgY=; b=J9pr0dRiBAuXGh
	zxRaF/ij8c/EeZHJlKRk9PjYipG+tslb93ivYI34ZFwpCNF7PVKno1KhWFGc8frYAndHeBa4EP2hz
	71+yazZvxqICnMw250UozkDko9wxqSTLB+v5y5zoiRetB0DF6C9YzSYh1FsuM5821n2sULjqpjM3l
	Lri267548nHFAVmHm4ffiNvUwY3CcWJipvaXU+WZCdoD4yLsUlPhH7Re4aybjkpgEYK1WZdYRqikj
	qfKyg2GKqqzGJshfCP1j1mGHMj+VkTGeVpTok3+txzTIQEIx7aJabCwHHiWyeL+BZslHxcFWy52Y1
	N6FealxbuQlQdUeeXvCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgMW-0000000CMMV-0xnl;
	Wed, 16 Dec 2026 04:11:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgMU-0000000CMMP-0ey9
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 04:11:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A91174063C;
	Wed, 16 Dec 2026 04:11:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79FBC1F00936;
	Wed, 16 Dec 2026 04:11:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797394289;
	bh=SlAyjKlJJ7Vsh32cpa2vR/TohNNXPHMgoyJeSNyUTgY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R4QSvX/ldWgydt/XPMW14dhJYAHxLbPZEmCtzy1JliUJsiIsF1tBhWvRbPKI0elO4
	 PATPrIvrCWQ7qI5xHrRN+Nby6qwHTA0YtOxKVaIpdueizIbDTBkvIIjBqJtZl6XlCy
	 D5Tp/QDkOR5AWzjS6HHe4HDi44hMrupGJFNnIU+oy1m/WjQty4s/J9oo+rT3nglqir
	 WNnuY7RWN+5o4+PhPkEnqR9l2vIiTts3GX65jmmJr4IjQ1fgmi/bywv19M1aTCtSYM
	 IqicO0G91L9GsVoAouOc+3REhsGRIrL0owyX+LW3hJ2rqYdQ6QbGVOpRR4r86ce/fG
	 XHOAn5qwbffEQ==
Message-ID: <sashiko-outbox-272051@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/5] nvme: add a tracepoint for path failover
To: "Guixin Liu" <kanie@linux.alibaba.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261216035925.3972285-3-kanie@linux.alibaba.com>
References: <20261216035925.3972285-1-kanie@linux.alibaba.com>
 <20261216035925.3972285-3-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 04:11:29 +0000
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
- [Low] nvme: stale NVME_REQ_CMD_SETUP flag across retries skews
  failover trace
--

commit d2bba0f0d1a3b1e62e5cf831aa9f4c54a9b13324
Author: Guixin Liu <kanie@linux.alibaba.com>

nvme: add a tracepoint for path failover

This patch adds an nvme_failover tracepoint emitted from
nvme_failover_req() and tracks whether a command was initialized using a
new NVME_REQ_CMD_SETUP flag set in nvme_setup_cmd().

> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> index b30b82981804a..a74024b40d759 100644
> --- a/drivers/nvme/host/core.c
> +++ b/drivers/nvme/host/core.c
> @@ -1155,6 +1155,8 @@ blk_status_t nvme_setup_cmd(struct nvme_ns *ns, str=
uct request *req)
>  	}
> =20
>  	cmd->common.command_id =3D nvme_cid(req);
> +	if (!ret)
> +		nvme_req(req)->flags |=3D NVME_REQ_CMD_SETUP;
>  	trace_nvme_setup_cmd(req, cmd);
>  	return ret;
>  }

[Severity: Low]
Can NVME_REQ_CMD_SETUP stay stale across retries and skew the failover
trace?

Once nvme_setup_cmd() sets RQF_DONTPREP and NVME_REQ_CMD_SETUP,
nvme_retry_req() requeues the request without clearing either flag.  If
nvme_fail_nonready_command() then fails it over before nvme_setup_cmd()
runs again, trace_nvme_failover() logs the prior attempt's command_id.

If a requeued REQ_OP_WRITE_ZEROES request hits
NVME_QUIRK_DEALLOCATE_ZEROES and nvme_setup_discard() returns
BLK_STS_RESOURCE after cmnd was zeroed, NVME_REQ_CMD_SETUP stays set and
a later failover logs nvme_cmd_flush.

Clearing NVME_REQ_CMD_SETUP in nvme_retry_req() and when ret is non-zero
in nvme_setup_cmd() would avoid stale command state in the trace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216035925.3972=
285-1-kanie@linux.alibaba.com?part=3D2

