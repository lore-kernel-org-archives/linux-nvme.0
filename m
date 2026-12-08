Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0BC8606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jFqm7oUc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVhT57pH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=M1zD5ENRb2QRgfqNrxqriLA3K7Nri347DVmqgbheQcQ=; b=jFqm7oUctgr7H6
	GKiTzHd0yqIlkWX6O8Og1VqzCzECpQTON3nCWtJdp51+Tmx7Jm4KxwYSAsCUZYaOwQ3TgL5JsUL8r
	eR9kzuDjQ9CQ4T6tsLFpya6fnDl7Q3xdKnxoB2G1WXoa02Qs9BV2VFxRlzTJmpbb56UIpuCh1tjqW
	EKauaV6+qLeos6W///CYvFZdijbD4/jIzISVyphY5ZWkVJTrOHYr5EUQjy5NFFqPNst8wJhi9ILtt
	ZGTuv0UJQprVeRvg2gKLHngv6DVuZPyzfjclSKz1laPVW5YmGRKX0ArXaqzm9eaqHy3zQbVgo35jQ
	zQSZ3P7adhLjFanO3OyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauaO-00000008zkn-1Ni6;
	Tue, 08 Dec 2026 12:46:24 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauaM-00000008ziB-0DxY
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:46:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 819CD62580;
	Tue,  8 Dec 2026 12:46:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C0FD1F0092B;
	Tue,  8 Dec 2026 12:46:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733981;
	bh=M1zD5ENRb2QRgfqNrxqriLA3K7Nri347DVmqgbheQcQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MVhT57pHHseVGbqsLo3NSAwVZeKYk9Fuk6/ig2HAI24O22SQgeGkkgjn3x+JT2DcB
	 07KkASnEbJeDubHASrU8tXVEJCKsUGB2MvIdnN0MVrkJsyoJIDZkD1UU1P/2IYjWVb
	 Og1O0HQM5hyXczBTAXlOstSZ1gOVPKDfu0gLM1GEg7A6/APuAaqDTXXXobvuZKMSz9
	 sxuuNJptTprJhlJaSeg8aURNB7dSNvcEwjDWG3l9DD4glvJRcA3nfsjpD4l7mQk2RU
	 fYEdhAfqyMuXAqfstLPOiCVWvdy7sRyAv94+Ys3bjk882pusk1khJMrAdfp5cjL7Ac
	 mj0BoDR1nWc5w==
Message-ID: <sashiko-outbox-256499@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 07/15] nvme-auth: switch to use 'struct key'
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261208-dhchap-keyring-v4-v8-7-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-7-78b559207d47@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:46:20 +0000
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] nvme-auth: commit message claims dhchap key type and read
  callback are new
- [Low] nvme-keyring: missing key->sem locking docs on
  nvme_dhchap_psk_hash()
--

commit a4a5b5f8ae67d433412f10b5cf2c7cfa64ffa81f
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: switch to use 'struct key'

This commit drops struct nvme_dhchap_key and converts the NVMe host and
target authentication code to store and manage dhchap keys via struct key.

> This patch introduces a new key type 'dhchap' to store the DH-HMAC-CHAP
> keys and modify handling functions to use 'struct key'.
> The now unused 'struct nvme_dhchap_key' definitions are dropped.
> The 'dhchap' keys are stored with a random UUID as description, and
> a ->read callback is implemented to generated the encoded data string
> as defined in the NVME base specification.

[Severity: Low]
Should this commit message be updated to match the changes in this patch?

The dhchap key type and its ->read callback nvme_dhchap_psk_read() were
already added in commit "nvme-keyring: add 'dhchap' key type".  This
patch adds the create, lookup, and hash helpers, drops struct
nvme_dhchap_key, and converts host and target auth to use struct key.

[ ... ]

> diff --git a/drivers/nvme/common/keytype_dhchap.c b/drivers/nvme/common/k=
eytype_dhchap.c
> index 8d00f2f754303..2f43517e38bc1 100644
> --- a/drivers/nvme/common/keytype_dhchap.c
> +++ b/drivers/nvme/common/keytype_dhchap.c
> @@ -220,6 +220,51 @@ static struct key_type nvme_dhchap_psk_key_type =3D {
>  	.read           =3D nvme_dhchap_psk_read,
>  };

[ ... ]

> +u8 nvme_dhchap_psk_hash(struct key *key)
> +{
> +	const struct user_key_payload *upayload;
> +	u8 hmac;
> +
> +	if (!key)
> +		return 0;
> +	upayload =3D user_key_payload_locked(key);
> +	hmac =3D upayload->data[upayload->datalen + 5];
> +	return hmac;
> +}
> +EXPORT_SYMBOL_GPL(nvme_dhchap_psk_hash);

[Severity: Low]
Should nvme_dhchap_psk_hash() document its locking and key-validation
requirements, or carry a _locked suffix?

Unlike nvme_dhchap_psk_lookup() and nvme_dhchap_psk_create(), this
exported helper has no kernel-doc comment.  It calls
user_key_payload_locked() (requiring key->sem) and dereferences
upayload->data assuming an instantiated dhchap key.

The unlocked debug calls in nvmet_setup_auth() are removed later in
commit "nvmet-auth: parse dhchap key from configfs attribute", leaving
nvme_auth_transform_key() as the only caller, which holds key->sem.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dhchap-key=
ring-v4-v8-0-78b559207d47@kernel.org?part=3D7

