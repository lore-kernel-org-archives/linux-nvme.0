Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704ED606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 12:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1/Q9BYjO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEIDLfjU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BnXfeAMhfYw42ltYE/f+FXpqVDijHdQ2Kr+3DSkEvDE=; b=1/Q9BYjOs+qiEe
	58scOIZNS43j/cNL9ooq64E1tfbyCyD0xdVavvn4qFd6ebvscCG1zUkrRjAO++LIpCYnBpoE227op
	iGq4U2y0ER4VZOidzgm3afshk/mgvDtb5SLjG5C7rqunMkQ84Mr7X0qY0BvNiESyDlihyXXXTi0a3
	TN/nfQ3y9UBYhIpCzeqqKQAWeao2HWbMtHUX2He1qfzj7wnYOHgf7zOQlfcSC1t5CVqyHU1OFJaCL
	Dq4XjqKfiPcpWdolg7p7gQlQJ9Nlclzl7y34WRlzHlGjPAFTiLByb8ox3itc/d5qMMH0hk2G2JfJa
	6agKfTgg0dCLHiMoI9PQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnqx-0000000Dfyi-2KS2;
	Wed, 16 Dec 2026 12:11:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnqw-0000000DfyS-49xX
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 12:11:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 682D562792;
	Wed, 16 Dec 2026 12:11:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 617391F01562;
	Wed, 16 Dec 2026 12:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423086;
	bh=BnXfeAMhfYw42ltYE/f+FXpqVDijHdQ2Kr+3DSkEvDE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QEIDLfjUV1pPqc4s00qDET45J0Z9a7w8o2surYS+zyxTFrS2kcH7XIeqDv4dSuaIE
	 Dljp1hKSVmJer+msXBikdwnSEHbDNT1utKOYJcM04R2bJXPiwzOrB4D3QYnVx+NAE6
	 3fnTWECJ40VnxlZky8RUHn7RIqQ1ho5Lhej2w/c1Et1Dkz3viYDL+2FepUnDiBptW1
	 GI4iKdIh747/Hb+xRPGasRM8kIpb2oz8HEtSEXYAgm6dVSRwEiK9hCbU0Zy5ii2Jiq
	 nrmGCtVlwEQa/g2P13GTXSJYhRlbEhuSmsau50Hm+jLPzr2ca1BWpCSZL7oQfwBzFG
	 8c13teYa4cV0g==
Message-ID: <sashiko-outbox-272979@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 02/11] nvme-keyring: use user_describe()
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v9-2-6fa48550137d@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-2-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 12:11:24 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvme-keyring: unused linux/seq_file.h include in keyring.c
--

commit 1b762d0a23aa2a50fe409ab24c45491dd66224ca
Author: Hannes Reinecke <hare@kernel.org>

nvme-keyring: use user_describe()

This commit removes the custom nvme_tls_psk_describe() callback and switches
nvme_tls_psk_key_type to use the generic user_describe() function.

> diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
> index 87cb51e1f5a7f..f3b6fb60b312b 100644
> --- a/drivers/nvme/common/keyring.c
> +++ b/drivers/nvme/common/keyring.c
> @@ -42,12 +42,6 @@ struct key *nvme_tls_key_lookup(key_serial_t key_id)
>  }
>  EXPORT_SYMBOL_GPL(nvme_tls_key_lookup);
> =20
> -static void nvme_tls_psk_describe(const struct key *key, struct seq_file=
 *m)
> -{
> -	seq_puts(m, key->description);
> -	seq_printf(m, ": %u", key->datalen);
> -}
> -
>  static bool nvme_tls_psk_match(const struct key *key,
>  			       const struct key_match_data *match_data)
>  {

[Severity: Low]
Can #include <linux/seq_file.h> also be removed from
drivers/nvme/common/keyring.c?  nvme_tls_psk_describe() was the only user of
seq_puts() and seq_printf() in this file, and include/linux/key.h already
forward-declares struct seq_file for key_type.describe and user_describe().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v9-0-6fa48550137d@kernel.org?part=3D2

