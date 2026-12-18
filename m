Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C0F606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 16:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BA2pKqxU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSqSvAxU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=h1z82kQuBV5dBMwvLOyXwnO1HfQ/8Zwcnao0QxQUguI=; b=BA2pKqxUqwilwO
	7I1Q80qAHblzrPNLDnx1CPAT3MKlEyHGTfHioAOZJ0/RF9gDdWTo6gdv66tQZj2TGwcXG917jhHe7
	Y5ONWNv7H1wkhpNC2bqx7NUrNb5LqMBTeWGIg4kyoiLGexo4kF0KfypLAXT9r381CwfN4pwrXpUfH
	pRcPgLTaESzU/n2ln3nncWUvB2GtBZiE0bnGQ6HkAktXPiiXTsEc3U/4CrQAten+X6EBHlq814dpY
	uC6GqkV6ZDgP6OiJrfdczirnjdCkFQeJFUnF4cLab3uwXWz/nlrm2hjtyMRiRgb1C77wGz7bWei9y
	2jJSFJ3c6GMo5ewG7VeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeacx-000000033Ur-1e21;
	Fri, 18 Dec 2026 16:16:15 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeacw-000000033Ue-1390
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 16:16:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AD77B61180;
	Fri, 18 Dec 2026 16:16:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD09B1F000DB;
	Fri, 18 Dec 2026 16:16:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610573;
	bh=h1z82kQuBV5dBMwvLOyXwnO1HfQ/8Zwcnao0QxQUguI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LSqSvAxUD4ABMne7n51p4RKqOxcbFy8JtAp5xnSPmsrAX4nlJuYytPRHg3heUtoqT
	 fZ7BfBVdyuIHM7CZ0V1c/IdQq3zouGAYlhyj+bE8ukr1wAHDSItCiy8cwRcRe2hZiO
	 bt7PslAwWGmoihjeFBWg/4OjPbErPC2nqx5CaMtJBjorVg3jOHAdGscu7TW9+8bdMs
	 mkpmAzdx/DeDHo+xDibeKV6zLhWba30Ojust1n82Uq0yoMbEPoqt6j/gAt3KHv/5aS
	 2w8dQTA+7IUFmfGpeVC1M81+tpsT65AelPvNw2t3aVhLzEzzXJhXXKU1x+BMGhj7aQ
	 slPgeZP4z93Hw==
Message-ID: <sashiko-outbox-278160@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 07/11] nvme-keyring: add 'dhchap' key type
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org, "Martin
 Belanger" <martin.belanger@dell.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v12-7-e6c531595986@kernel.org>
References: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
 <20261218-dhchap-keyring-v4-v12-7-e6c531595986@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 16:16:12 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] nvme-keyring: wrong NVMe spec cited in nvme_dhchap_psk_read()
  doc comment
- [Low] nvme-keyring: nvme_dhchap_psk_preparse() truncates keys at
  embedded NUL
--

commit 1825cec971d366d978f001b948c265781af1dfc7
Author: Hannes Reinecke <hare@kernel.org>

nvme-keyring: add 'dhchap' key type

This commit adds the 'dhchap' key type in a separate module to store
DH-HMAC-CHAP secret keys with a user-type compatible payload and format
them in base64 when read.

> diff --git a/drivers/nvme/common/keytype-dhchap.c b/drivers/nvme/common/k=
eytype-dhchap.c
> new file mode 100644
> index 0000000000000..92a988e483c39
> --- /dev/null
> +++ b/drivers/nvme/common/keytype-dhchap.c
> @@ -0,0 +1,236 @@

[ ... ]

> +static int nvme_dhchap_psk_preparse(struct key_preparsed_payload *prep)
> +{

[ ... ]

> +	datalen =3D prep->datalen - offset;
> +	p =3D memchr(data + offset, ':', datalen);
> +	if (p) {
> +		*p =3D '\0';
> +		datalen =3D strlen(data);
> +		datalen -=3D offset;
> +	}

[Severity: Low]
Does mixing memchr() with strlen() here allow malformed payloads with an
embedded '\0' byte to be accepted?

If userspace passes a payload like "DHHC-1:01:<valid-base64>\0garbage:",
memchr() finds the colon past the '\0', and strlen(data) then stops at the
embedded '\0'.  The shortened datalen hides the '\0' byte from
base64_decode(), which would otherwise reject it.

Any trailing bytes after the closing colon are also silently ignored rather
than rejected.  Computing datalen =3D p - (data + offset) and checking that
no unexpected trailing bytes follow the colon would avoid both issues.

[ ... ]

> +/**
> + * nvme_dhchap_psk_read - read callback for dhchap key types
> + * @key: key to read from
> + * @buffer: buffer for the key contents
> + * @buflen: length of @buffer
> + *
> + * Formats the DH-HMAC-CHAP key in base64-encoded form as
> + * defined in the NVM Express TCP Transport Specification Rev 1.1,
> + * Section 3.6.1.5 'PSK Interchange Format'. The payload of @key

[Severity: Low]
Does this comment cite the wrong NVMe specification?

Section 3.6.1.5 'PSK Interchange Format' of the NVMe-TCP Transport
Specification defines the TLS PSK format ("NVMeTLSkey-1:..."), while
nvme_dhchap_psk_read() outputs the "DHHC-1:..." DH-HMAC-CHAP Secret
Representation from the NVM Express Base Specification.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v12-0-e6c531595986@kernel.org?part=3D7

