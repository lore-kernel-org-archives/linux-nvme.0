Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 490E1606A31D
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 02:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oQGwJTGj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRFYdWdG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fbnxrhwlxTQkOYF1z6YpSKwReEFyrnOoZjuf9kNkpkk=; b=oQGwJTGjUrreKT
	58H5+HWPMzm2VxuuSN8+6qVxYt7zEuDC3aTluUlzxijcncNWkBFQec7mAFkNksYTQ1Q/Wc3HtLu49
	T3kMuTHtFpe3cgAezdZgdHfpPdAI9LKDJ0z0HoM7yuQG1N0Dk6SOP7hHm29BxRw3y/33RlluFZbuA
	kawrm1D/VLFGkFUh8brNzkQmaz6g1N4e879IWDXzfWCdRJM4dc3DH8PmTtf0CGCYx/WdQjEfgM+h9
	FeG6ty9FrUUqHtYLBMoVPaY+W99QxWFuwKoTFlcYOiXV6bhlJEs/Xd/A5mYYz59FTPKyL2F+8nC2k
	iITK7meqMku/6oMY4IIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIS1-00000009Sbj-2OdP;
	Tue, 15 Dec 2026 02:39:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIRz-00000009SbC-1Kmn
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 02:39:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BCDE5618FB;
	Tue, 15 Dec 2026 02:39:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 605381F00936;
	Tue, 15 Dec 2026 02:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797302374;
	bh=fbnxrhwlxTQkOYF1z6YpSKwReEFyrnOoZjuf9kNkpkk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BRFYdWdGIZalpy1L1RbaH3KH+QLm7B+FT0k9AMfOY24jwOOfhktK53E3jUi71TwtJ
	 W5ZgmMX8ubHBsB0x1CCUK3tfLPlOC3r1PM9XSD6en/2+mmmZSFqXQElfwqUKkjUbRg
	 bukGqN2tez53UcQ3nshSuqHX3VdDpl127GZlvXJsgTeYdFcokqHvbLaPzUHwDkqy3K
	 oRj9mByKNo3D40ZHHCjZTU035jNYOodMYwG4vNQF09h6BtlMuhLzIWCZafNd2FrtKE
	 oUD5cZZBN6c9LVYVNT+XA+NVgqq4QLDfsGZunLojCRpAg60S1ydO9yU/NBj797F8vm
	 jjT89YettGLQQ==
Message-ID: <sashiko-outbox-269840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] nvme: add a tracepoint for path failover
To: "Guixin Liu" <kanie@linux.alibaba.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261215022517.1518639-3-kanie@linux.alibaba.com>
References: <20261215022517.1518639-1-kanie@linux.alibaba.com>
 <20261215022517.1518639-3-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 02:39:33 +0000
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvme: trace_nvme_failover() reads stale or zeroed cmd on
  pre-setup failover
--

commit a275d0b13420b646649d68bee975a9fa13cd6495
Author: Guixin Liu <kanie@linux.alibaba.com>

nvme: add a tracepoint for path failover

This commit adds the nvme_failover tracepoint in nvme_failover_req() to
record the failing path, namespace id, command metadata, and status when a
multipath request fails over.

> diff --git a/drivers/nvme/host/trace.h b/drivers/nvme/host/trace.h
> index 51914956185a0..25ebcad36c8a1 100644
> --- a/drivers/nvme/host/trace.h
> +++ b/drivers/nvme/host/trace.h
> @@ -177,6 +177,49 @@ TRACE_EVENT(nvme_ctrl_state,
>  		show_ctrl_state(__entry->new_state))
>  );
> =20
> +#ifdef CONFIG_NVME_MULTIPATH
> +TRACE_EVENT(nvme_failover,

[ ... ]

> +	TP_fast_assign(
> +		struct nvme_ctrl *ctrl =3D nvme_req(req)->ctrl;
> +
> +		__entry->ctrl_id =3D ctrl->instance;
> +		__entry->qid =3D nvme_req_qid(req);
> +		__entry->nsid =3D le32_to_cpu(nvme_req(req)->cmd->common.nsid);
> +		__entry->cid =3D nvme_req(req)->cmd->common.command_id;
> +		__entry->opcode =3D nvme_req(req)->cmd->common.opcode;
> +		__entry->flags =3D nvme_req(req)->flags;
> +		__entry->retries =3D nvme_req(req)->retries;
> +		__entry->status =3D nvme_req(req)->status;
> +		__assign_disk_name(__entry->disk, req->q->disk);
> +	),

[Severity: Medium]
Can trace_nvme_failover() log bogus or stale command fields when a request
fails over before nvme_setup_cmd() runs?

When a controller or queue is not ready, ->queue_rq() calls
nvme_fail_nonready_command() -> nvme_host_path_error() ->
__nvme_complete_rq() -> nvme_failover_req() before nvme_setup_cmd()
populates nvme_req(req)->cmd.

nvme_clear_nvme_request() only clears status, retries, and flags, which is
why commit bddb911d28d4 ("nvme: skip trace completion for host path errors")
skipped trace_nvme_complete_rq() on this path.

On a fresh blk-mq tag, the zeroed cmd decodes as nsid=3D0, cmdid=3D0, and
cmd=3Dnvme_cmd_flush for reads and writes alike.  On a reused tag, it logs
stale nsid, cmdid, and opcode from an earlier request, including an nsid
that can contradict disk=3D on the same line.

In nvme_failover_req(), req->q->queuedata is always a valid nvme_ns, so
ns->head->ns_id can be used directly instead of cmd->common.nsid.  Tracking
whether nvme_setup_cmd() populated cmd (e.g. via an nvme_request flag)
would also avoid emitting stale cmdid and opcode values.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215022517.1518=
639-1-kanie@linux.alibaba.com?part=3D2

