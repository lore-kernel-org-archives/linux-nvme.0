Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BE6606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 16:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BSWttEhT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWQIB0rZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PWuTwQTtXYXULuXOKTj5BvMW/VYxqPLgrUhYEkT7Dc4=; b=BSWttEhTXUW9Qn
	HqzRzv0dZVcS76vp9oONETaaNGqf/Sp/CILfn8dMn3BQYzsau6nvuFE3C3guDtPBaylJqK9VrDSVT
	8RDbxNJg4/Aeea4ExWtqujqqJbGCSBgSnL+E3Lbg8FTc1nqOW2s3wXstn+SnSJc0VLePXK5e6YTFy
	AQtKZFa1Z+Q9lUCiGi1+Jecf6aSep37RPNsJRlQS3tl1dpeNlg50WQecYeJo8E17NSH9wLLgr9OMf
	W0jgzOB2b2dFYkXoPTed0hhYfhvkWhHgqqBmeUKbqs5n7nhFBwgiLUVcUP0NqP1fX7Oif+PHszpsg
	XNT3wCXtruuKNf8mzxsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsBW-0000000ETxN-1Jfa;
	Wed, 16 Dec 2026 16:48:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsBV-0000000ETxH-1ezw
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 16:48:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 19C5A4428E;
	Wed, 16 Dec 2026 16:48:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48A961F01565;
	Wed, 16 Dec 2026 16:48:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439737;
	bh=PWuTwQTtXYXULuXOKTj5BvMW/VYxqPLgrUhYEkT7Dc4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oWQIB0rZaBwMW9uGfEwx1xUrMeUwzFcE8Wid5hoIMveykWrF5vtlrKtQjKgry2zll
	 YsoJREeAbaMDAT9Am5nQzsX9V3jMh98RQHMLilhOCQgwXhADqyGvBM9ohDScGCwL3j
	 M2ZvnWa6cv5Hjh9E52eLxkayBLRKfdAmE3FL3gHEWlI1APcLmROw0n+/b8Ymi2ThKw
	 o53qPgJym136J8l3XjjHb5BjSWXS0xiqCk4DjQzeK9HInpvF8HBLJoWBZpRK9391sd
	 D342/UU1xKCylcoc2IIqjekT30g1SiXA6TIUoQXxS3JFS0vHN2OpensZxFtdEY1DlQ
	 XP1ZvEJpuJ9SA==
Message-ID: <sashiko-outbox-273531@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 07/11] nvme-keyring: add 'dhchap' key type
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v10-7-2aa8028e00fa@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-7-2aa8028e00fa@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:48:55 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] nvme-keyring: quota and datalen mismatch in
  nvme_dhchap_psk_update()
- [Low] nvme-keyring: sscanf() accepts whitespace in dhchap key header
- [Low] nvme-keyring: memchr() and strlen() truncate dhchap keys at NUL
--

commit bfef6c90c59e8225e240b33f444450e4daef7185
Author: Hannes Reinecke <hare@kernel.org>

nvme-keyring: add 'dhchap' key type

This commit adds the 'dhchap' key type in a separate module to store
DH-HMAC-CHAP secret keys using a user-type compatible payload, with
base64 decoding on preparse and encoding on read.

> diff --git a/drivers/nvme/common/keytype-dhchap.c b/drivers/nvme/common/k=
eytype-dhchap.c
> new file mode 100644
> index 0000000000000..6f775908a039a
> --- /dev/null
> +++ b/drivers/nvme/common/keytype-dhchap.c
> @@ -0,0 +1,279 @@

[ ... ]

> +static int nvme_dhchap_psk_preparse(struct key_preparsed_payload *prep)
> +{

[ ... ]

> +	if (sscanf(data, "DHHC-%01hhu:%02hhu:%n",
> +		   &version, &hmac, &offset) !=3D 2 || offset !=3D 10) {
> +		pr_debug("%s: invalid key header\n", __func__);
> +		goto out_free_data;
> +	}

[Severity: Low]
Can sscanf() accept malformed headers with embedded whitespace here?

vsscanf() skips leading whitespace before parsing integer conversions, so
10-byte prefixes like "DHHC- 1:1:" or "DHHC-1: 1:" parse version and hmac
with offset =3D=3D 10 and are accepted instead of returning -EINVAL.

[ ... ]

> +	datalen =3D prep->datalen - offset;
> +	p =3D memchr(data + offset, ':', datalen);
> +	if (p) {
> +		*p =3D '\0';
> +		datalen =3D strlen(data);
> +		datalen -=3D offset;
> +	}

[Severity: Low]
Does mixing memchr() with strlen() silently truncate payloads at embedded
NUL bytes?

Because memchr() scans past NUL bytes while strlen() stops at the first
one, an input like "DHHC-1:01:<valid-base64>\0garbage:" is accepted
instead of returning -EINVAL.  Any trailing bytes after the ':' delimiter
are also ignored rather than rejected.

[ ... ]

> +	upayload->datalen =3D ret;
> +	prep->quotalen =3D ret + 6;

[ ... ]

> +static int nvme_dhchap_psk_update(struct key *key, struct key_preparsed_=
payload *prep)
> +{
> +	struct user_key_payload *upayload =3D NULL;
> +	int ret;
> +
> +	/*
> +	 * Check the quota against the length of the key data,
> +	 * excluding the 4 bytes of CRC and version and hmac bytes.
> +	 */
> +	ret =3D key_payload_reserve(key, prep->quotalen - 6);
> +	if (ret < 0)
> +		return ret;

[Severity: Medium]
Should nvme_dhchap_psk_update() reserve the same quota length as
generic_key_instantiate()?

generic_key_instantiate() reserves prep->quotalen (ret + 6), so updating a
key with the same payload drops its quota charge and key->datalen (shown
by user_describe() via KEYCTL_DESCRIBE and /proc/keys) by 6 bytes.  Near
the quota limit, add_key() can also fail with -EDQUOT where update works.

Both paths should reserve the same length, either by passing
prep->quotalen here or by setting prep->quotalen =3D ret in
nvme_dhchap_psk_preparse().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v10-0-2aa8028e00fa@kernel.org?part=3D7

