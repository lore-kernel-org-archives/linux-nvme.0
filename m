Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE12606A32F
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 10:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f1jrEOEe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1TaazNp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jiKb9JDl6fNSWksPgOo0DxZD+8S3qGKV4al+Vjvcjdc=; b=f1jrEOEemvRRYO
	Nkttu3dbEhKM2DhTNwBDdAbTZpCd4M5+LA8JowHNi388AR2q6OG+5PflWLecKvOFUe6GbbtrOcBmy
	XeNVibo+TDdvYtNFxcGtO+E3OF38t8vLIYypJstRvD5XCNcQI+rTjHhnDhU/kQ4I6vfGOJ4XbjLZ5
	0SNEctdTI1kz/bjPfUGXvamSvEvHkoaHlDfT61stCi0KITbt7tNUKko67+fjDXbhtIiIVlp7i2uUo
	FrSY9KKCn3nYQlAf/n2QHcQaIBmnZTxLy/FNnJo9mTLMdd+RU0mIrlmmmT0MVssUP9fAPy8v4w1vy
	dSzBNG55RvcW6K/1tDDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVTC-000000024fH-28fb;
	Fri, 18 Dec 2026 10:45:50 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVT8-000000024ev-3ErU
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 10:45:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3E8B243837;
	Fri, 18 Dec 2026 10:45:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D4F01F000E4;
	Fri, 18 Dec 2026 10:45:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590746;
	bh=jiKb9JDl6fNSWksPgOo0DxZD+8S3qGKV4al+Vjvcjdc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H1TaazNpIokxqYk5n2eK6DGAfzdjw+Vk8so8Eyta9zJ0Ffe27Gaw8g8gNZudiMwJ/
	 Y8+yO9Ps4ot/KQcZfC9F6DnHnGOwS6+E30y1qAw4GF7sPIRHNNnB6BeRmqV34xqJs1
	 JLk7hmKlQ1EJev/CfOWSdtzlid5MWEK+Y6V2Ti0Z9JsGrWmn1rLRFR+PB2pfwRdT6G
	 XVxRwO0nLiJDkG2WXz+udQ54azcYyHMKODhdrmmH+aS+cewMGCcUMQQb232YEx6aoy
	 V4qda9MHSYMM+rnak2s9KtYE6Slr1yAjcen0yiHhjm9ctF+doWWregs+vL8ul4AeDh
	 unj9MTSKBZNUQ==
Message-ID: <sashiko-outbox-277358@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet: tie I/O queues to the admin queue's
 authentication
To: "Sihyeon Park" <me@7xz.dev>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261218-nvmet-io-connect-fix-v1-1-2aeb8316ec45@7xz.dev>
References: <20261218-nvmet-io-connect-fix-v1-1-2aeb8316ec45@7xz.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 10:45:45 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] nvmet: ctrl->admin_tls_keyid set after publishing ctrl in
  nvmet_alloc_ctrl()
--

commit 18d9f217a3a74c79a64e396a0e05eaa36d31810e
Author: Sihyeon Park <me@7xz.dev>

nvmet: tie I/O queues to the admin queue's authentication

This commit records the admin queue's TLS PSK key ID on the controller and
requires I/O queue Connect commands to match it, while restoring
DH-HMAC-CHAP authentication on non-TLS I/O queues.

[ ... ]

> diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
> index e31d65228c119..c384b334fa54c 100644
> --- a/drivers/nvme/target/core.c
> +++ b/drivers/nvme/target/core.c
> @@ -1740,6 +1740,8 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_al=
loc_ctrl_args *args)
> =20
>  	nvmet_start_keep_alive_timer(ctrl);
> =20
> +	ctrl->admin_tls_keyid =3D nvmet_queue_tls_keyid(args->sq);
> +
>  	dhchap_status =3D nvmet_setup_auth(ctrl, args->sq, false);

[Severity: High]
Can a concurrent plain-TCP I/O Connect bypass the TLS PSK check while
ctrl->admin_tls_keyid is still zero?

nvmet_alloc_ctrl() publishes ctrl on subsys->ctrls and drops subsys->lock
before initializing ctrl->admin_tls_keyid.  In that window, a remote peer
connecting over plain TCP can look up ctrl, see ctrl->admin_tls_keyid =3D=
=3D 0
matching its own non-TLS queue, and install an I/O queue:

CPU0                               CPU1
nvmet_alloc_ctrl()
  list_add_tail(&ctrl->subsys_entry, ...)
  mutex_unlock(&subsys->lock)
                                   nvmet_execute_io_connect()
                                     nvmet_ctrl_find_get()
                                     ctrl->admin_tls_keyid =3D=3D 0
                                       <-- matches plain TCP sq
                                     nvmet_install_queue()
  ctrl->admin_tls_keyid =3D
    nvmet_queue_tls_keyid(args->sq)

Because nvmet_setup_auth() skips setting ctrl->host_key on a TLS admin
queue, nvmet_check_auth_status() permanently allows I/O commands on that
plain-TCP queue once the controller is enabled.  There is also an unlocked
data race on ctrl->admin_tls_keyid.

Setting ctrl->admin_tls_keyid before list_add_tail(&ctrl->subsys_entry,
&subsys->ctrls) under subsys->lock avoids both the bypass window and the
data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-nvmet-io-c=
onnect-fix-v1-1-2aeb8316ec45@7xz.dev?part=3D1

