Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA6D606A684
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 18:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0sWCK6uU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ky28uwu7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MGOGIqbGezpM1xlZ01XxwrixlJlg9d2mXJedfjnpzjQ=; b=0sWCK6uUO3nShP
	UuUC3LLoF7yi+guG/mb+HgmxqV/K5e1nrThgTcwZ0oLyYpVahN/Ixwv07Hd4Gpt7pr/ZyHRZEoiHm
	abrrw63/CVPPrcfiKu3gItHzfwTdZ5X3P8Efdq/5AzfBUuQpU2eAjnraDwYK21voM6L7FgdCUm88W
	BCFN6goClh3nLbk5oW2NJy79PP6Y2x2nGiwdYsjat+vSocBwjVAC6ttLcnSy3OAYCovsc2PA3wkOX
	wVAX2EXYcQTojVqn71pJWGWobjF9ApK8g8/P4z5wz8uAuVC0wzi17LTw2lF5nFuHEvujEpLZ0CLse
	1eub/MJBayol5+EQ3GvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5nS-00000001jVr-2jez;
	Fri, 11 Dec 2026 18:56:46 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5nQ-00000001jVX-2VN4
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 18:56:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C429860F60;
	Fri, 11 Dec 2026 18:56:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF5531F01566;
	Fri, 11 Dec 2026 18:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015403;
	bh=MGOGIqbGezpM1xlZ01XxwrixlJlg9d2mXJedfjnpzjQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ky28uwu7hgzXZgRkdWz0iX1Yk1rWOG/Ez0MpkE4un+hfnSose+V8Mr3TcFJN2eDRT
	 Nw/FD2EnsNWroU+O6yfxfdq7qjxYjT5z/IBuCy+FKUxCl/Ay4WdxbD5TWwSbt7XSiS
	 L0CjgHJzvqAVSsenlKOeU9w0M7hD/r0F20gMGTCU+HxY8z0qD9ivN8eUhhVqEVOci3
	 BXBQ6tAsFGnnwN9QGeWwnxBeMtNPmaRnIYk3hcRLzXj6ML1vgXyOPzFu1oz535DJxY
	 aCHF2tg/mawFuVNn5MPNtfqZNi/nU9FLlBYAjo+cfMIwE8ZUWMtxh45yKkdA2jvAXK
	 YILajzsvcQ4jA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Yao Sang <sangyao@kylinos.cn>,
	linux-nvme@lists.infradead.org,
	Dmitry Kandybka <d.kandybka@gmail.com>
Subject: Re: [PATCH 6.1] nvme: fix command effects log lifetime for multipath heads (CVE-2026-98814)
Date: Fri, 11 Dec 2026 13:56:17 -0500
Message-ID: <2026-12-11-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210180830.55685-1-d.kandybka@gmail.com>
References: <20261210180830.55685-1-d.kandybka@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ Upstream commit 72ece656abd4de8645a421fb482d7a11e6533a45 ]

This one can't go into 6.1 as is. On 6.1, nvme_init_identify() calls
nvme_get_effects_log() before nvme_init_subsystem() sets ctrl->subsys, because
6.1 doesn't have cc115cbe12d9 ("nvme: always initialize known command
effects"), which moved the fetch into nvme_init_effects(). The new
xa_load(&ctrl->subsys->cels, csi) then dereferences a NULL subsys at the first
probe of any controller that advertises the command effects log. The backport
also loses upstream's subsys->lock around the store into the shared xarray.

Could you send a v2 that fetches the effects log after
nvme_init_subsystem() and keeps subsys->lock, or one that carries that
commit first?

-- 
Thanks,
Sasha

