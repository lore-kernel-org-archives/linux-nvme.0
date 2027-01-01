Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63970606A31F
	for <linux-nvme@archiver.kernel.org>; Fri,  1 Jan 2027 22:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RCI/VDub;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gpEx9Uvl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r9Fmp36S71E39VNtpYOI6Ppq+oeEQ7kKJRlvX9Zp8lY=; b=RCI/VDubmXlpWU
	g8O2nah0/T5DxIRQlHv3WFx+eiHi1jaWTTJl75gYG9awqx6ASA4xFeKWR56FcjfV7sQe7sYSQsWOj
	mr7466by28AP81+QMpfyaeToO5eY4F3ynD01UAll9X29YuOzJnS0WSu0ngzbaFC0ScuPyprYyCIrc
	otH11ytFbNuVWx5q9fh6meaUmQ2WhyLmgpoWekTPPyGTyFl76v74p7dsDsbpNH3r8XobfQqGjSsD+
	xfhdPIn1Z0irJ7oN36tyJr8rWUdGxehyGins+yhDXpAC24PCNzncYORFXO9W/EOGZjO4E7f36Q/Ty
	RNyxuTKPYlrRBJ/SvI1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjl7l-00000001xDv-3Z9S;
	Fri, 01 Jan 2027 22:29:25 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjl7k-00000001xDp-33xg
	for linux-nvme@lists.infradead.org;
	Fri, 01 Jan 2027 22:29:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9BECE60018;
	Fri,  1 Jan 2027 22:29:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F0F11F000D0;
	Fri,  1 Jan 2027 22:29:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798842563;
	bh=r9Fmp36S71E39VNtpYOI6Ppq+oeEQ7kKJRlvX9Zp8lY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gpEx9Uvl/BTH900x2OZBW8T/AIOCMsn7TgrYe9sByCvMM5yCUZ4aRjz7OZFx94Nae
	 UE2HLD2sXsqcI9ngFa3dU3Wkaz9CWW5OWcJrZU8J+zuGPVWPg/41jGuBIYDFmxm8ra
	 oj0qvVfrECcLsRB4YI+LeF+LbWdD6TJcL7MZspe1IqXfTgo7rMpdnwtEZHTsv/2/pE
	 v05GIDM6EUgZdUmRkgG62bHfHCBEO9uHg3Rjnq/dIN1TfZu5z+FdQ0BJ6GY9e0WEOf
	 PW58fDHZOeZ1ReacChGd9rAfETeffQolTatyUYgCMc3Q7398peqWL525RgdNM1c34L
	 PTmTGTvAjjyzg==
Message-ID: <sashiko-outbox-295062@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvme-auth: do not retry commands when re-authenticating
To: "Mohamed Khalfella" <mkhalfella@purestorage.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20270101220859.1203119-1-mkhalfella@purestorage.com>
References: <20270101220859.1203119-1-mkhalfella@purestorage.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 22:29:22 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvme-auth: restricting NVME_SUBMIT_RETRY drops live re-auth
  non-DNR retries
--

commit 685f06153ee4aab970dfeea0c4f20311cec118b1
Author: Mohamed Khalfella <mkhalfella@purestorage.com>

nvme-auth: do not retry commands when re-authenticating

This commit restricts NVME_SUBMIT_RETRY in nvme_auth_submit() to when the
controller is in NVME_CTRL_CONNECTING, preventing authentication commands
from being requeued indefinitely during error recovery on a live
controller.

> diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
> index 418c327c34718..feaf94ab96c31 100644
> --- a/drivers/nvme/host/auth.c
> +++ b/drivers/nvme/host/auth.c
> @@ -59,10 +59,13 @@ static int nvme_auth_submit(struct nvme_ctrl *ctrl, i=
nt qid,
>  			    void *data, size_t data_len, bool auth_send)
>  {
>  	struct nvme_command cmd =3D {};
> -	nvme_submit_flags_t flags =3D NVME_SUBMIT_RETRY;
> +	nvme_submit_flags_t flags =3D 0;
>  	struct request_queue *q =3D ctrl->fabrics_q;
>  	int ret;
> =20
> +	if (nvme_ctrl_state(ctrl) =3D=3D NVME_CTRL_CONNECTING)
> +		flags |=3D NVME_SUBMIT_RETRY;

[Severity: Medium]
Does restricting NVME_SUBMIT_RETRY to NVME_CTRL_CONNECTING regress live
re-authentication when the target returns a transient non-DNR status?

Without NVME_SUBMIT_RETRY, __nvme_submit_sync_cmd() leaves
REQ_FAILFAST_DRIVER set, so nvme_decide_disposition() completes the
command immediately instead of retrying or honoring CRD as enabled by
48dae46676d1 ("nvme: enable retries for authentication commands").

For sysfs-initiated key rotation such as dhchap_secret_store(), there is
no failing NVME_SC_AUTH_REQUIRED I/O request to re-trigger authentication,
so a transient non-DNR response silently aborts live key rotation after
returning success to userspace.

The deadlock comes from REQ_FAILFAST_DRIVER conflating non-DNR retries in
nvme_decide_disposition() with non-ready requeueing in
nvme_fail_nonready_command() during NVME_CTRL_RESETTING.  Separating the
two would fix the deadlock without dropping live re-auth retries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101220859.1203=
119-1-mkhalfella@purestorage.com?part=3D1

