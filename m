Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D0B606A32D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 13:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yK48gaKJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YMqDw9EQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qmcWmIQbHZ9pfCi4NZ5S18HsqSLap9odqMVNIIZTBZk=; b=yK48gaKJ+bYGRC
	XWQkoDRGNzvpkF27E3NdI39JEY3LVKUMgexUAe/b+pMPcPkQr9HAWJhDgFw5cOmVBXrr7qTQ2ci7t
	AGa2nZTKMFAaQ+U77WcYmy04UCJPw4aaqw0A/DUqW2Fa94fvCWbsWnnC9T9M9rgamPJbx0+byQWzS
	ddEgtpnhzU7DmGvZE05YAJvqQ+WyxMyRVrqWDQMIZLXjRtOAc3CwbK4XjCH/qDrpMdyUmH2I1FTaq
	N5iGIpyS4fPTUV8hWc9f9zlhtsrhJu2h5bu40mht8phtvg9G4BUENEHVoaEwDpQK2qsInXpJV8aF/
	DHDShvzF+/LN/NhBqRqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaus0-000000092ZI-3ek6;
	Tue, 08 Dec 2026 13:04:36 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaurz-000000092Z6-2jon
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 13:04:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1D6B560A4D;
	Tue,  8 Dec 2026 13:04:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6B681F0092B;
	Tue,  8 Dec 2026 13:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796735074;
	bh=qmcWmIQbHZ9pfCi4NZ5S18HsqSLap9odqMVNIIZTBZk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YMqDw9EQDM3wZyNYUCLOLdkxh6eepkk4ZIbia2gm7u9jLiqLMhJ69zgo8a6G+UY1I
	 gMy3MZ7kLdnyRZLw3wUW7bfJTuYev/HcIITS1e0QwD83Qt/XeepcpcpcRa5Fw7kSlI
	 /404tySvR4arcpWJgVuMsIIflkNP5XTnaPgf5qQ/pj2zdgFQZpcnly/cexTMa3YIiy
	 b1KztEPjrkvyLMeK/aaKF4OSVYULvw5L/+VnbuwmzDwa0nbEJVDlh6p+Ow2VBCGDdD
	 BHgP6HjJ6QPpaXT5tEnA867QQY9Amds/M0yEnsp/z8OcSaphBqlwmf95/BbQQSgcJH
	 3PDQTq+LoqTUg==
Message-ID: <sashiko-outbox-256567@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] nvme: add a tracepoint for path failover
To: "Guixin Liu" <kanie@linux.alibaba.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261208125053.1211945-3-kanie@linux.alibaba.com>
References: <20261208125053.1211945-1-kanie@linux.alibaba.com>
 <20261208125053.1211945-3-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 13:04:34 +0000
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvme: trace_nvme_failover() reads stale or zeroed cmd on host
  path errors
- [Low] nvme: nvme_failover tracepoint defined unconditionally without
  MULTIPATH
--

commit 4bb734802d75a0306f6944a834d9c16dbf8a8ad7
Author: Guixin Liu <kanie@linux.alibaba.com>

nvme: add a tracepoint for path failover

This commit adds the nvme_failover tracepoint and emits it from
nvme_failover_req() before the request status is cleared.

> diff --git a/drivers/nvme/host/trace.h b/drivers/nvme/host/trace.h
> index 3679140392c07..e4f2620808a8f 100644
> --- a/drivers/nvme/host/trace.h
> +++ b/drivers/nvme/host/trace.h
> @@ -177,6 +177,40 @@ TRACE_EVENT(nvme_ctrl_state,
> =20
>  #undef ctrl_state_name
> =20
> +TRACE_EVENT(nvme_failover,

[Severity: Low]
Should this tracepoint be guarded by #ifdef CONFIG_NVME_MULTIPATH?

multipath.o is only built when CONFIG_NVME_MULTIPATH is enabled, while
core.c always defines CREATE_TRACE_POINTS.  With CONFIG_NVME_MULTIPATH=3Dn
and CONFIG_TRACING=3Dy, nvme_failover has no callers, triggering a
WARN_ON_UNUSED_TRACEPOINTS build warning and leaving a dead tracefs event.

[ ... ]

> +		__entry->nsid =3D le32_to_cpu(nvme_req(req)->cmd->common.nsid);
> +		__entry->cid =3D nvme_req(req)->cmd->common.command_id;
> +		__entry->opcode =3D nvme_req(req)->cmd->common.opcode;

[Severity: Medium]
Can this read zeroed or stale data from nvme_req(req)->cmd when failover
is triggered by a host path error?

When a controller or queue is not ready, transport ->queue_rq() callbacks
call nvme_fail_nonready_command() before nvme_setup_cmd() formats cmd.
For multipath requests, nvme_clear_nvme_request() leaves cmd untouched and
nvme_host_path_error() -> __nvme_complete_rq() reaches nvme_failover_req().

As noted in commit bddb911d28d4 ("nvme: skip trace completion for host
path errors"), cmd was never initialized on this path, so nvme_failover
logs zeros or the nsid, cmdid, and opcode left behind by an earlier
request on the same tag.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208125053.1211=
945-1-kanie@linux.alibaba.com?part=3D2

