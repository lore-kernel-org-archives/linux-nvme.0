Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66CF5606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 06:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w13RS0KA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R44gI7CW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=V7GICp20wb3X5sFir4Bo7Ha6o6ScIVXHXwfizR4At/I=; b=w13RS0KAZ2KvMd
	7bbSTYaQMQ5gluI28jpeUbdslODtDZwyD5XtcpSrhCSeeYxL81jZQ4Zg6VseevN3DnqAFBMW3iLQd
	uz1Kw24d6SOcUKzUCA5of2x2iLB29ohkcjgXjmMshzcdbB+40HIuXhhB9LrVU8DPzXmi2aBpoA0q7
	X0BFfje1dTbNvUe2m6iDlOVi7QYdw7+SH5GRs7MtBuVavnzHt2b41oo/eDlHQQFTxs778468KvnRl
	xKstMls/6rS8qe1TVev7J4xALu/FcO/ZnjpltQgCw35SuVS7E1vTt4vTidgZ4Aa9v2fTeaemxFvGm
	cSykw9VRMvyrg5hyUkFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhKuc-0000000H42Z-2kdF;
	Sat, 26 Dec 2026 06:05:50 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhKub-0000000H429-0TmR
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 06:05:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6DE3360D48;
	Sat, 26 Dec 2026 06:05:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 129F01F000DA;
	Sat, 26 Dec 2026 06:05:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798265147;
	bh=V7GICp20wb3X5sFir4Bo7Ha6o6ScIVXHXwfizR4At/I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R44gI7CWM/Oq5BS8U8vZ4g3svap3y7mkSw+xkj+YOUjt4V0vIcZQTZ0yhP8JB+vfO
	 oV328C5Lmby9y2/IaM6CC8ahdOZvlIcusSIWPdoJi6DVXXyFQDjQJVbsuxcBdGlPdB
	 GkivnWZNDGpAMGj121RlrXAt/49LSiZ1WIPliD2rgkeV+3eI40BbKDY1ZV4DdiwZwn
	 OPFHuGTr7IICSZVJM7uQM7FIsL9GIvyzd0U9cYBDXgdnLd2nzXyQzmFgAdK15ChGQ/
	 lgDIbImCD8L1Egs4lu/589+/6czSTHCtSS07MPcrM8Lb+/6dNNhPlhekufGpUaM555
	 WdksI/Sk15zlQ==
Message-ID: <sashiko-outbox-288693@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet: fix hang when an AER runs during admin queue
 teardown
To: "Soumyadip Saha" <soumyadipsaha1990@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261226055119.18189-1-soumyadipsaha1990@gmail.com>
References: <20261226055119.18189-1-soumyadipsaha1990@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 06:05:46 +0000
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
- [Low] nvmet: data race on percpu_ref_is_dying() in
  nvmet_execute_async_event()
--

commit 609f755f6508091402fa17d3ca5ec26595f405b4
Author: Soumyadip Saha <soumyadipsaha1990@gmail.com>

nvmet: fix hang when an AER runs during admin queue teardown

This commit reorders nvmet_sq_kill() to kill the submission queue
reference before failing pending async event requests, and rejects new
async event requests in nvmet_execute_async_event() if the queue
reference is already dying.

> diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-=
cmd.c
> index e0be6eb0fa044..624ef6b23eefe 100644
> --- a/drivers/nvme/target/admin-cmd.c
> +++ b/drivers/nvme/target/admin-cmd.c
> @@ -1623,6 +1623,11 @@ void nvmet_execute_async_event(struct nvmet_req *r=
eq)
>  		return;
> =20
>  	mutex_lock(&ctrl->lock);
> +	if (percpu_ref_is_dying(&req->sq->ref)) {
> +		mutex_unlock(&ctrl->lock);
> +		nvmet_req_complete(req, NVME_SC_INTERNAL | NVME_STATUS_DNR);
> +		return;
> +	}

[Severity: Low]
Can percpu_ref_is_dying() race on sq->ref.percpu_count_ptr here?

percpu_ref_is_dying() performs an unmarked plain load of
ref->percpu_count_ptr and requires callers to synchronize against
concurrent state changes.  nvmet_sq_kill() calls
percpu_ref_kill_and_confirm() outside ctrl->lock:

CPU0                                CPU1
nvmet_sq_kill()                     nvmet_execute_async_event()
  percpu_ref_kill_and_confirm()       mutex_lock(&ctrl->lock)
    ref->percpu_count_ptr |=3D          percpu_ref_is_dying(&req->sq->ref)
      __PERCPU_REF_DEAD                 ref->percpu_count_ptr & ...
                                          <-- data race

Because sq->ref is initialized without PERCPU_REF_ALLOW_REINIT,
__percpu_ref_exit() also writes ref->percpu_count_ptr from RCU softirq
context without ctrl->lock.  Under CONFIG_KCSAN=3Dy, this triggers a data
race warning when an AER runs during admin queue teardown.

Tracking admin queue teardown with a flag protected by ctrl->lock would
avoid racing on percpu_ref internals.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226055119.1818=
9-1-soumyadipsaha1990@gmail.com?part=3D1

