Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B27606A31F
	for <linux-nvme@archiver.kernel.org>; Fri,  1 Jan 2027 07:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R5R1+UDv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4fH4UlC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Iv60Y2+ML59rhxP8Am9qQbz8nc1JcnBjxNMOACsQkC0=; b=R5R1+UDvlbCFv9
	+LpfsA/FTlAUvQPmjxS42OGZKvQeJtt2iiRmSZF82U45J6KbgAsYjpQqD6YdiRnQ0k/CQPwrv+WLI
	0pMxxv7NFgPjcfWQ++REsH26AbtS7IwZXvazjBRLw4CJu+ecvFfhanjHxu4u8xxGyY/XBWU0RyJ4w
	fg1Axv27maESWBlFUYr9C/2VTqOjzEwxaa6WY8R0R5JgYE/SffS6VYLiaLtzm1MnHaC/9Uq759upS
	9x3V9mjoWnU5+IvVdpiec5tuQebDL4OvBFS1NBRjWvS9ZlSHT9VbaGwq5HKY5cRck+d2OoO+UjzUr
	wCFY64MIWWABdG824IXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjX3C-00000000wlR-1GGi;
	Fri, 01 Jan 2027 07:27:46 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjX3B-00000000wlL-0g6W
	for linux-nvme@lists.infradead.org;
	Fri, 01 Jan 2027 07:27:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9BB78401D8;
	Fri,  1 Jan 2027 07:27:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B7861F000C4;
	Fri,  1 Jan 2027 07:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798788464;
	bh=Iv60Y2+ML59rhxP8Am9qQbz8nc1JcnBjxNMOACsQkC0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A4fH4UlCr2Ofa6UaesnQ+6Cc0vJ4lpA55Gu2f/MoNgB4NL9s6P2ejJsbmSjeYKBv8
	 ZgNN/X9TQDlOqi7TVypcnpNKmS4lWuyt3DIbsMw35Zv6rm6P9l7V/M27QdaeGKU5Ln
	 GgfwM8BJH9eAP2pWTtVRu4PYmVu9rKWepFu/78JUh+6tfjkon18ByuIEJDaqAuFdTj
	 Zm4MiOdhN+LKVmAeT/v0flQLqtFo6a3Aeui3k6101O5HM9U8S0f09rADuIRJ3Sq60m
	 gImSZ6iZeganCExvRfZ+/jMaumSW3iCTy3XZrSMFyakBTlNsYP6vtzne6ghvutN0tS
	 F3uq/R+bnwbmg==
Message-ID: <sashiko-outbox-294545@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet: Clear changed namespace list only after
 successful transfer
To: "Sreeraj S Kurup" <sreeraj.kurup@linux.dev>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20270101071552.2852-1-sreeraj.kurup@linux.dev>
References: <20270101071552.2852-1-sreeraj.kurup@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 07:27:44 +0000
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
- [Low] nvmet: missing Fixes trailer for
  nvmet_execute_get_log_changed_ns() bug fix
--

commit 96eb23ac1ce16abc0a59ce98d2763bf2da3fff02
Author: Sreeraj S Kurup <sreeraj.kurup@linux.dev>

> nvmet: Clear changed namespace list only after successful transfer
>
> Currently, the changed namespace list is cleared even if copying
> the log data to the host fails.
>
> This can cause the controller to lose pending namespace change
> information before the host receives it.
>
> Fix this by clearing the changed namespace list and the associated
> asynchronous event notification only when the log data is copied
> successfully.
>
> This ensures that pending namespace changes are not lost when the
> transfer fails.
>
> Signed-off-by: Sreeraj S Kurup <sreeraj.kurup@linux.dev>

[Severity: Low]
This fixes a bug in nvmet_execute_get_log_changed_ns() where
ctrl->nr_changed_ns was cleared unconditionally on transfer failure.
Should this include:

  Fixes: c16734ea98f5 ("nvmet: implement the changed namespaces log")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101071552.2852=
-1-sreeraj.kurup@linux.dev?part=3D1

