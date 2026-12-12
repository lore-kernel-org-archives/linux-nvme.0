Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69916606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 16:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tfYPkJb+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f4IQtzVF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g6ux44yzZ9SB1Ey8pRi5KriQZM5vrEbfvHb4Xtm5fjo=; b=tfYPkJb+YGhOtY
	WkJJCfWjyVgNdmekIigtnOxZadmvBmQgtmt3szCR0eclwwR9ucTW/ICeM4hcfXwlInnPZ6zALTJb6
	ObsQdRohUG8/o5XfSmLOEAieIRl/YGQ4JYTKnG0zAo97CU3cJLMY+tKJw0fHXYft0XF9ckBHA+x6+
	gPpezK53KmyFydodTIPCmvCArrgpYXnlmd+qUUblKzxGQjy4Gg2llVK7LkkOor+SjEahPMHXvJ2LN
	LAGv2Iq1l54yQLgUt+sbAeWuqiOVSX394tHMwN0hdwX6emWDAPoBAaWCq5qMvcfRXK8zRWXTztgka
	kW0/ZPTH+Yx4Ug/ZFE5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPah-00000003In2-0IPz;
	Sat, 12 Dec 2026 16:04:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPag-00000003Imw-07z7
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 16:04:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7CEA44447F;
	Sat, 12 Dec 2026 16:04:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DC5E1F01567;
	Sat, 12 Dec 2026 16:04:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797091493;
	bh=g6ux44yzZ9SB1Ey8pRi5KriQZM5vrEbfvHb4Xtm5fjo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=f4IQtzVFpPF7f61QqAEw0Acik0Zu2v1mStMQrZQC3xAbZ1xIqaObCDLeyKdVVTRH6
	 CGLTrV/hmhu5vy6F05WcFbtmnqRRIOSxKVHP15d3ZZq0i1qq12y8kyg21FseitRbRU
	 yVxfLFWv3rg57+zq2HG2WEVc5Cit5dqFx5BdbIsuJD+4gVDfH4g2J0A1og15hnUeSp
	 RnYQBAa88lTGBYgQMi2Ou9oLYttSeU5A14MgQy8uBKPbZ4oKuHYTB/0Q8VerFkqnSg
	 R8sS9QhZ5QAt9rjTiPxjHcvzOdgvrLzrx5QKw96arJ8OiVLV7+V4lRokFX12JNH+xd
	 Cbe2JnXc97Nlw==
Message-ID: <sashiko-outbox-265762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] nvmet-auth: serialize the controller
 authentication state
To: "Lee Seong Hyeon" <ihopenre@gmail.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261212154801.1981-2-ihopenre@gmail.com>
References: <20261212154801.1981-1-ihopenre@gmail.com>
 <20261212154801.1981-2-ihopenre@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 16:04:52 +0000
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
- [Low] nvmet-auth: redundant sq->auth_lock nested around
  ctrl->auth_lock
--

commit 34efb593f36cba75941278ecb151547c3f8332c1
Author: Lee Seong Hyeon <ihopenre@gmail.com>

nvmet-auth: serialize the controller authentication state

This commit adds a per-controller auth_lock mutex to struct nvmet_ctrl and
acquires it around nvmet_setup_auth() and authentication command execution
in nvmet_execute_auth_send() and nvmet_execute_auth_receive().

> diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target=
/fabrics-cmd-auth.c
> index 34c2e14d0bd92..fe068dd5d450c 100644
> --- a/drivers/nvme/target/fabrics-cmd-auth.c
> +++ b/drivers/nvme/target/fabrics-cmd-auth.c
> @@ -269,6 +269,7 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
>  	u8 dhchap_status;
> =20
>  	mutex_lock(&req->sq->auth_lock);
> +	mutex_lock(&ctrl->auth_lock);

[Severity: Low]
Is sq->auth_lock still needed now that ctrl->auth_lock is held across
authentication commands?

Both nvmet_execute_auth_send() and nvmet_execute_auth_receive() acquire
ctrl->auth_lock immediately after req->sq->auth_lock and release it
immediately before req->sq->auth_lock on every exit path, with nothing
executing under sq->auth_lock alone.

The only other user of sq->auth_lock is nvmet_auth_expired_work(), where
sq->ctrl is non-NULL and pinned until nvmet_sq_destroy() cancels the work
before nvmet_ctrl_put().  Using sq->ctrl->auth_lock there would remove the
per-queue mutex and avoid the redundant two-level auth_lock nesting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212154801.1981=
-1-ihopenre@gmail.com?part=3D1

