Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B579606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 13:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tQn5W9uO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4IU5esR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dt5e946Y6mgQ2NruXRed8/yandjnM+vLIueNWJH4Myk=; b=tQn5W9uOhKGYhE
	MXHwcy6MPeaShJZe6gbXqaodoohf+LYQNTi0qeK36BlkrkpY+UQ6pPF832wvni/EVnpiYdMOioDPE
	iPhW2tyo2xEygkUWGyZkZ2fBrFASFxjHyxzeLXsImiE6Zzkmhocvo25kdAnEF8d3xNJarO2WBZQQe
	FX79IAfuQhG83md7D6AhWZ7Q+zfFWwWNuaS79329+WfpWGnOJFHqEYp9imiDdS5bTf0SPqH07FRkm
	WXWImivrCW0SMYP+EkYG8QhC+Umy1fixNn7Ulij5i2xHqbHHilbItODGkNvetlwz4SikZvDZ4uXpB
	dZDhN5qcmT3xhJvecANg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXxa-00000002aFN-4B2d;
	Fri, 18 Dec 2026 13:25:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXxZ-00000002aEz-1X8L
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 13:25:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AE83B627D8;
	Fri, 18 Dec 2026 13:25:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A881E1F000DE;
	Fri, 18 Dec 2026 13:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600320;
	bh=dt5e946Y6mgQ2NruXRed8/yandjnM+vLIueNWJH4Myk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O4IU5esRJfXOkVZjs4g8H3qmf+6eKEnQzlZ6fmg/OGp4hVgJTLB+rj3cuC98zsf14
	 7GC4+yJGlwjC3Gr+TaXT4Pc8/xmokhc7WT0DtIt0Z7Sm7qwSvsbQ5Tvv+T7n7+hhuh
	 dGQgqth1BCHKp+xth4sJ/hufgEB/bNE9ax4WZs5DcbknFEDGtZw/hqLb2n/TDAGoAG
	 WCeppkmITQ0VNw1/DatCeVx7CTJghZz+tYAHPBX1VasR7wxuYU1xeFDma45UQhtOFS
	 VWFI1N+QbVKxfmuCeQK43rvnPOahRkvBF0Ck5OASatqpo5YUi/eVwkc3FEB3zFPgel
	 +GMRxBJU0+61Q==
Message-ID: <sashiko-outbox-277770@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 07/11] nvme-keyring: add 'dhchap' key type
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org, "Martin
 Belanger" <martin.belanger@dell.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v11-7-4f55c49de35a@kernel.org>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
 <20261218-dhchap-keyring-v4-v11-7-4f55c49de35a@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 13:25:19 +0000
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

commit 764a1946ec757c552053a6977d3e442d6772b834
Author: Hannes Reinecke <hare@kernel.org>

nvme-keyring: add 'dhchap' key type

This commit adds a 'dhchap' key type in a separate module to store
DH-HMAC-CHAP secret keys using a user-type compatible payload, with a
read callback that formats the key in base64-encoded form.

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
Can nvme_dhchap_psk_preparse() accept malformed keys containing an embedded
NUL byte before a colon?

memchr() scans past NUL bytes in the binary payload, while strlen(data)
stops at the first embedded NUL.  A payload such as
"DHHC-1:01:<valid-base64>\0garbage:" is truncated before the NUL, so
base64_decode() never sees and rejects the 0x00 byte.

Trailing bytes after the closing colon are also silently ignored rather
than rejected.  Computing datalen as p - (data + offset) and checking that
no unexpected bytes follow the colon would catch both.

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
Does this kernel-doc comment cite the wrong NVMe specification?

Section 3.6.1.5 'PSK Interchange Format' of the NVMe-TCP Transport
Specification defines the TLS PSK format (NVMeTLSkey-1:...), whereas
nvme_dhchap_psk_read() outputs the DHHC-1: DH-HMAC-CHAP Secret
Representation defined in the NVM Express Base Specification.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v11-0-4f55c49de35a@kernel.org?part=3D7

