Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E38606A31F
	for <linux-nvme@archiver.kernel.org>; Fri,  1 Jan 2027 10:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KLJwNM9p;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDDAJ9ny
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=U2O0dwt3owk6OW4BKhTHODRTCvkaDbJ8xsTWgBG78kM=; b=KLJwNM9p3bnq1L
	AlSzi9tELBiwZqqQbxVN2o60cgXvHgKH/NWvQGoEzNxmzFRIR2JaV10DsRfLOJ+mjXJGg+QlfeOmI
	x0MeNgjiZ2XvD6faGYA0tGzS6iuvB6gy6gj8Att/9iyowOmn0xJ3uB+p0+GEROWbTvde2llJzImPp
	hxXos8AexLghzWnVkhoF1IzHaG1VP5A3JahGZVltw4cCxmYIhbPAk77n/qapsf/kveGk+BrJoUdg5
	8dV3J5UoiyJDTL/CtX7PgE7cEumk4lGlT1xmT/kqN7OEihddvkM+Fn21NgGXuQnfc+2h8NxqnJ5Bj
	IL0kSf6QMOPHePTZ03jQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjZxI-000000015n7-00Hi;
	Fri, 01 Jan 2027 10:33:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjZxG-000000015n1-1VDA
	for linux-nvme@lists.infradead.org;
	Fri, 01 Jan 2027 10:33:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9F702407B0;
	Fri,  1 Jan 2027 10:33:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FD741F000C4;
	Fri,  1 Jan 2027 10:33:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798799629;
	bh=U2O0dwt3owk6OW4BKhTHODRTCvkaDbJ8xsTWgBG78kM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fDDAJ9nyBKH2LnxDe/fgLIh0cWN1p6nXDYf+ne09ZDMOaFL0M3M2CfObX7MsM9nWe
	 cog35CnYuqDfDWe5kcM1cTQ+rr6lbJ2Y6J5F5Zg3VAFjrGnNFA5a8TL674DdY4bKYG
	 AOC/WV5vtMIwphxHououjs5bRm5Db/qah75QziYkRRjVfuGe/gd93tcdO13MLVaTm4
	 0K7dOhowuVTHSWCq8paNLD9FZ06tDomOdcrSbCqWwFKM40UzEV+00Mx4z03/X7m5Ch
	 VsH2J2JiL9TgumxvrRlKqpEOhHwlpuwEVkgOt+oQGwtPRfs1Bf00gchfgDGpBlJV9U
	 56enzu04lY1kg==
Message-ID: <sashiko-outbox-294663@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet-auth: fix authentication failure handling
To: "Sreeraj S Kurup" <sreeraj.kurup@linux.dev>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20270101101506.2861-1-sreeraj.kurup@linux.dev>
References: <20270101101506.2861-1-sreeraj.kurup@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 10:33:49 +0000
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvmet-auth: missing Fixes tag for commit db1312dd9548
--

commit 96669a0a58a49df7f600908563ff9dd1040fe098
Author: Sreeraj S Kurup <sreeraj.kurup@linux.dev>

> nvmet-auth: fix authentication failure handling
>
> When Success1 fails, the code sends a Failure1 response
> but does not update the authentication state.
>
> Because of this, the cleanup code is not executed, and
> some authentication data may remain allocated.
>
> Set the authentication state to Failure1 when Success1
> fails so that the existing cleanup code can handle the
> failure correctly.
>
> Signed-off-by: Sreeraj S Kurup <sreeraj.kurup@linux.dev>

[Severity: Low]
This fixes a bug in nvmet_execute_auth_receive() where the Success1
failure path omitted updating dhchap_step.  Should this include:

  Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101101506.2861=
-1-sreeraj.kurup@linux.dev?part=3D1

