Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44EBA606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 25 Dec 2026 19:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PO3T5YF7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRwaOgsp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JLqoGAgbbMbIgGfvX9y9dva5jghKch/2grc1p4UHepU=; b=PO3T5YF7Ci+cDh
	aXoe1GMXAk00DBZLv3t5s4Sd/DvDH3ia0D3CgFT5FTL6Vz3DwTgjmWbyqvv253h2YJSNo6llyYlGR
	BG4dXf2jNUFhljiofFXJh84lbhWN88/Vw66yD3vYqR/Vw7RbH4Lh/9DcIIzV0nkYDy/+sUoqobqrX
	Jn2quovvgF9V2bjgbPomxOsa4tuvCJ50YFjNbTZ4fcchUPBPkcn+MsYvMRh/tRX2iSeCRsw+L/RHI
	8pT02HTeN611JhybwJ/cpuqwzH7s5NHXWtn1EBj3esQYdpp6I3jGoaHs4/IS7Rfb2aX63od47hPUg
	qJjygm5qaXf9AMVsn3UA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhBG9-0000000Gile-45F4;
	Fri, 25 Dec 2026 19:47:25 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhBG8-0000000GilR-48Lr
	for linux-nvme@lists.infradead.org;
	Fri, 25 Dec 2026 19:47:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7021160181;
	Fri, 25 Dec 2026 19:47:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13A7D1F000DB;
	Fri, 25 Dec 2026 19:47:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798228044;
	bh=JLqoGAgbbMbIgGfvX9y9dva5jghKch/2grc1p4UHepU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lRwaOgspMI0IUoVvd066k0QHDXyt4TdPqQvMr6TOoildte7VPPURUCo/5i8ZFfpdz
	 +KXzd8aiArZsi8wk28QgFJ8OB/+RBlRO+dy5KXcswks1xgvUc1c5cBWsBV6PBZ6J0J
	 pxbZOakvgek5SLJIWgHWvGA3+r/ItlZRw6m6gng32LVL43TMud/w66hlra1FoFeLCh
	 WqA5G2TqVPVipucmv+mk09qg5Iqy5jwsbqQyih5Hy71xDPQRzo1v65v5LLSEmz2PcI
	 RqKbxrEoVO/Za1Jtmorq3l4vrkC7lZumyfEP+I9plRgjy5V7xaDXgiczDGgNwfXa4a
	 QWCEIa2+1Ntuw==
Message-ID: <sashiko-outbox-288407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvme-fc: take compensating rport ref before
 nvme_put_ctrl() on init failure
To: "Daniel Owens" <dowens@arescorporation.com>, =?utf-8?b?bGludXgtbnZt?=
 =?utf-8?b?ZUBsaXN0cy5pbmZyYWRlYWQub3Jn?= <linux-nvme@lists.infradead.org>
In-Reply-To: <PH1P110MB1363219B753AC191DC59EC7BDA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
References: <PH1P110MB1363219B753AC191DC59EC7BDA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 19:47:23 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvme-fc: missing Fixes trailer for nvme_fc_init_ctrl() UAF fix
--

commit 90a48eda5e2a73309d8c184c4138b4a11bc0ebd3
Author: Daniel Owens <dowens@arescorporation.com>

> nvme-fc: take compensating rport ref before nvme_put_ctrl() on init failu=
re
>
> During late controller initialization failures in nvme_fc_init_ctrl(),
> execution jumps to the out_put_ctrl label, drops the core controller
> reference via nvme_put_ctrl(), and then calls nvme_fc_rport_get(rport) to
> compensate for the unconditional nvme_fc_rport_put() in the caller
> (nvme_fc_create_ctrl()).
>
> However, nvme_put_ctrl() triggers asynchronous controller cleanup that
> releases the controller's own rport reference. If a concurrent remote
> port deregistration occurs during this window, the rport reference count
> can reach zero and free the structure before nvme_fc_rport_get() runs,
> resulting in a slab-use-after-free.
>
> Fix this race by acquiring the compensating remote port reference before
> calling nvme_put_ctrl() while the controller still holds an active
> reference keeping the rport alive.
>
> Reported by Daniel Owens of ARES, Ron Edgerson of Amtrust, Cory Dunn
> of Citizens Bank, Logan Coulson of RSM
>
> Link: https://seclists.org/fulldisclosure/2026/Dec/56
> Cc: stable@vger.kernel.org
> Reported-by: Daniel Owens <dowens@arescorporation.com>
> Signed-off-by: Daniel Owens <dowens@arescorporation.com>

[Severity: Low]
This fixes a use-after-free introduced when the compensating
nvme_fc_rport_get() was placed after nvme_put_ctrl() in
nvme_fc_init_ctrl().  Should this include:

  Fixes: 61bff8ef0088 ("nvme_fc: add controller reset support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/PH1P110MB1363219B75=
3AC191DC59EC7BDA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM?part=3D1

