Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8312A606A32D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 14:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KA1pyMa3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMF52WeH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/vOLkMjFRmBPg+2fKKXRWYsHpP+p4eG/2g+ppqM5AUU=; b=KA1pyMa3I63/vf
	Zqaz6MbvEgh8Qd6TicnL0C/wit/+q4XleX3S7rLuKASIUwobxGgCMZEhB+b+O1c3wEg9QDr3ASC3L
	XJmk9YkUp228/Qn38SYU4DFbsFntWNsbiarzzwtWMt7XZwoDzjZYtp6yuwWZwXAFOTLzJzB53/5iA
	gGhsM9yxFUkd7P5DXRkWuIUMsnRqFC4O1UYnOjmK90yPn0U+DLt+QzUNENlyh2kXBuLLG+wvFUqrC
	qPSmDdWw62tpWEtUK2iOO8DnIVCf+tOtXFiBpw+e3Ir7ZyRnitkV5aFwDOJ1TbrcycGFKIRZ6mFxu
	DyzVahz/eT2XafKx6CvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd79F-00000007qNc-151e;
	Mon, 14 Dec 2026 14:35:29 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd79D-00000007qNN-21OW
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 14:35:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E4D0F621AE;
	Mon, 14 Dec 2026 14:35:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD0F31F00936;
	Mon, 14 Dec 2026 14:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258926;
	bh=/vOLkMjFRmBPg+2fKKXRWYsHpP+p4eG/2g+ppqM5AUU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JMF52WeHKmMTm3SdDCRC1vuwek/5lJFqMnfh3Z/DUUMAvQ7y4vtn7DkHwYUUW5dIa
	 x53O+pEbKgXOkESB0OqU1iT9dUZgN/i+tjyP2E9LQJF+StEK6i+weNTk/tIx5a9trh
	 TP2Obi/v/+UM7aYohXKxLjPCjnJHxI4cWAkkgEefTxmuZcvjGhVWr+evjujXO/aIxR
	 4aSPoiVzS6iXWL8wWXqsUf6mygcI+hdjx79b1YjBv2oQoAbWng9HbDxfX8S0jajL+s
	 zlqWoscdikmSmsqCzJHmyFMtANNSPYYahcfVK0hjUd3PRDZCGvZZoRPBkhXmj41Yzx
	 0JNYnUzP13aYw==
Message-ID: <sashiko-outbox-268707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 01/16] ipv4: introduce CONFIG_IPV4 to
 decouple the IPv4 stack
To: "Fernando Fernandez Mancera" <fmancera@suse.de>
Cc: linux-rdma@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-nvme@lists.infradead.org, linux-s390@vger.kernel.org, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org, mptcp@lists.linux.dev, linux-security-module@vger.kernel.org, marek.lindner@mailbox.org, sw@simonwunderlich.de, antonio@mandelbit.com, sven@narfation.org, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261213142444.4623-2-fmancera@suse.de>
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261213142444.4623-2-fmancera@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 14:35:25 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: quic: IP_QUIC selects NET_UDP_TUNNEL without depending
  on IPV4
- [Low] ipv6: unnecessary CONFIG_IPV4 dependency on IPV6_ILA and
  IPV6_MROUTE
--

commit 9646b458fe0f2f3102fc434e25acce388f9d036d
Author: Fernando Fernandez Mancera <fmancera@suse.de>

ipv4: introduce CONFIG_IPV4 to decouple the IPv4 stack

This commit introduces the CONFIG_IPV4 Kconfig symbol (defaulting to y) to
begin decoupling the IPv4 stack from core INET, moves IPv4-specific
objects in net/ipv4/Makefile under obj-$(CONFIG_IPV4), and adds IPV4
dependencies to networking features, drivers, and filesystems across the
tree.

[ ... ]

> diff --git a/net/ipv4/Kconfig b/net/ipv4/Kconfig
> index 3545fb0a045b3..f34e31f06c7fc 100644
> --- a/net/ipv4/Kconfig
> +++ b/net/ipv4/Kconfig

[ ... ]

> @@ -315,11 +324,13 @@ config NET_IPVTI
> =20
>  config NET_UDP_TUNNEL
>  	tristate
> +	depends on IPV4
>  	select NET_IP_TUNNEL
>  	default n

[Severity: Medium]
Should IP_QUIC in net/quic/Kconfig also depend on IPV4?

IP_QUIC selects NET_UDP_TUNNEL while only depending on INET and IPV6.
Once CONFIG_IPV4 can be disabled, enabling IP_QUIC with IPV4=3Dn causes
Kconfig unmet direct dependency warnings for NET_UDP_TUNNEL and
NET_IP_TUNNEL.

It also forces ip_tunnel.o and udp_tunnel.o into an IPv4-disabled build
even though net/quic/family.c relies on IPv4 routing and tunnel xmit
helpers such as ip_route_output_flow() and udp_tunnel_xmit_skb().

[ ... ]

> diff --git a/net/ipv6/Kconfig b/net/ipv6/Kconfig
> index c3806c6ac96f9..f83efc1505cc4 100644
> --- a/net/ipv6/Kconfig
> +++ b/net/ipv6/Kconfig

[ ... ]

> @@ -119,6 +123,7 @@ config IPV6_MIP6
> =20
>  config IPV6_ILA
>  	tristate "IPv6: Identifier Locator Addressing (ILA)"
> +	depends on IPV4
>  	depends on NETFILTER
>  	select DST_CACHE
>  	select LWTUNNEL

[ ... ]

> @@ -256,7 +265,7 @@ config IPV6_SUBTREES
> =20
>  config IPV6_MROUTE
>  	bool "IPv6: multicast routing"
> -	depends on IPV6
> +	depends on IPV4 && IPV6
>  	select IP_MROUTE_COMMON
>  	help
>  	  Support for IPv6 multicast forwarding.

[Severity: Low]
Do IPV6_ILA and IPV6_MROUTE need to depend on IPV4?

Neither net/ipv6/ila/* nor net/ipv6/ip6mr.c (with IP_MROUTE_COMMON in
net/ipv4/ipmr_base.c) uses symbols gated by obj-$(CONFIG_IPV4).

Keeping these dependencies prevents IPv6-only (CONFIG_IPV4=3Dn) builds from
enabling IPv6 ILA or IPv6 multicast routing (including
IPV6_MROUTE_MULTIPLE_TABLES and IPV6_PIMSM_V2).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213142444.4623=
-1-fmancera@suse.de?part=3D1

