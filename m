Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E43CD606A31A
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 06:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IgngRhll;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHZVx/2P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NFV9Gea6D40LqN4JlF2rVDn+n2Qx3uth42kab03PqzI=; b=IgngRhll6eDQLx
	baAZYdAwJZgyFpg1EkhHXtkDtz3VXZEij4QdotphWh6VdJrJdoGSk5hUTJjgy4if2NHrfTZV7Ykt3
	a9Uu4hsF6MWz0inIfRTX7NoQag0Qle8b/uMet07uS84hqjgOyJt9kVCVzS08rHPPxwQu9cXVuEspQ
	jorjNTQo07XalUk+cfLg+ar4oMATsl3cZAz54+NWEixZvIxG9MlOy7BeQ6bGqUhJmNk0EKDRefyDq
	/pltb+wPWmgp9oGOWmejLnOGW5mC5jaN8f2ZZNDzV/t/KtoqG8tVY5kqEVilkL9mDZM8x+HoHCjgD
	80FL09L3AXOJEtuvGsHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWxc-00000007HFn-25xO;
	Mon, 21 Dec 2026 06:33:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWxb-00000007HFU-38W8
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 06:33:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D6232601D4;
	Mon, 21 Dec 2026 06:33:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A30D1F000D9;
	Mon, 21 Dec 2026 06:33:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797834806;
	bh=NFV9Gea6D40LqN4JlF2rVDn+n2Qx3uth42kab03PqzI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YHZVx/2PvVDjsibewdL9qOco4un92KujgwpJ2me2NUpiFZPXl6JIKlrb3FvP3KGV2
	 nWDsdf5ZchVtHijoxHmQILIYTQ1qtdTnBbG67pZElZjaPs8LacZTg+ozUq3vRSqllF
	 hoeJd/9mpEftBLXjvJ5vhpQHL4UpdIibok5u4aDxAZAwzbjmcGzk9f9yMT6b4HDtDi
	 slQqHlUsbBcGnhEOdJGxfyrB6HMC1YIU+GqZut8tnpHLu4Xu7zaeut5qV9k6kjb0Xm
	 t6hvgVe6Xat3cP/OoZVVWxqRPSSTBW3qZLCU5D1NeFQAfz83cDZA6KpLgHRqvjeV3S
	 /LleUno2gCPOA==
Message-ID: <sashiko-outbox-281024@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] nvme-pci: allocate the host memory buffer with
 NOIO in the reset work
To: =?utf-8?b?UmFtw7NuIEplc8O6cyBNaXJhbmRh?= <ramonjesusmiranda@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261221062203.33513-2-ramonjesusmiranda@gmail.com>
References: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
 <20261221062203.33513-2-ramonjesusmiranda@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 06:33:26 +0000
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
- [Low] nvme-pci: missing Fixes trailer for commit 87ad72a59a38
--

commit c8f1534a4ffb6c3c44aa4308d719bb9782cf98e9
Author: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

> nvme-pci: allocate the host memory buffer with NOIO in the reset work
>
> nvme_reset_work() runs with the namespace queues frozen. If
> nvme_setup_host_mem() has to allocate the buffer there, it does so with
> GFP_KERNEL, and reclaim may start I/O to the controller being reset,
> which then waits for the reset work.
>
> Today the buffer is kept over a reset, so this needs the allocation to
> have failed earlier. The next patch frees the buffer on hibernation,
> which makes the allocation happen on every thaw and restore.
>
> Written with the help of an AI coding assistant (Claude).
>
> Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

[Severity: Low]
This fixes a pre-existing deadlock when allocating the host memory buffer
during a reset.  Should this include:

  Fixes: 87ad72a59a38 ("nvme-pci: implement host memory buffer support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221062203.3351=
3-1-ramonjesusmiranda@gmail.com?part=3D1

