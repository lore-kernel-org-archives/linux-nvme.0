Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6BF606A683
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 16:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WXmY+fMQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMl6S37l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=81mcetfy8Kn/QzDWimaZjQMNMoVHc1n7J9otVu/CiSQ=; b=WXmY+fMQpn3Wvz
	4ms+isc0yZgxI08tWFbaYsYEAOO/URHLJ95V5LEl8/KmcRBwGBww70qjqw+3a/O2m+Ig7t+5xuCNv
	56luHXr//j22lb41XinPFxCQ7PvHCJ55Y/LjPz4zF/hovVdQjUt00nheZSEJOywzNXVNqmnALH4lv
	0/wn4PRyxeCk6CsZoGDADuD4ksvPs896PFu8Q47K8F98p/PzhlRtFOAFcLs0l1735t8Mzx1TtqvFC
	4HCza0AM5AcpWMQ4KfYFktoIirAiXyTk3jL/kJ7Pt0IEPkrpPknluxyUBwpEPLz6QTGt78SQ/6K8q
	ljLsCmIEfx0m9jJiOWzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsIH-0000000EVBv-1Z3S;
	Wed, 16 Dec 2026 16:55:57 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsIF-0000000EVBD-1CEt
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 16:55:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C440A40397;
	Wed, 16 Dec 2026 16:55:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB0801F01572;
	Wed, 16 Dec 2026 16:55:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440154;
	bh=81mcetfy8Kn/QzDWimaZjQMNMoVHc1n7J9otVu/CiSQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EMl6S37lOhrJk0MjXVtNuq4tEGh4rNufLOdExt9Mgo/fQ8U6ZEvCcEujp3iLuzTIW
	 2pFhwT9qyuM0pYwIKcCKdf0JaURUXxDOgkWc9rZOlwU85i51d89Oc/AG8lHoNEnyDG
	 zaC7gIVWXM8YeOnzrBF7myj2kX8JhAgYdBB1XsgYlMdVH0oxaP5NlsRGkM6AEHFqNX
	 KXrBiwh/kJ9gb8NIdaZq2l8B4pRlXm0CWg+uFrSuiX6Jo5yygkDX75R5dQqmJmJHtN
	 Tk50ioxvaT6hD3/t2GJ5luJYqB+BK9f8kfrOBrD5y/Cu2CpxE0oym4pGG0F0F3c95+
	 z2UVTZ9PrrT2Q==
Message-ID: <sashiko-outbox-273539@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 10/11] nvmet-auth: parse dhchap key from configfs
 attribute
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v10-10-2aa8028e00fa@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-10-2aa8028e00fa@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:55:53 +0000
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
- [High] nvme-auth: NULL deref in user_read() on revoked DH-HMAC-CHAP
  key
--

commit 97a1a070e08f92e3a422149a3b7001f9bc210bfa
Author: Hannes Reinecke <hare@kernel.org>

nvmet-auth: parse dhchap key from configfs attribute

This commit parses DH-HMAC-CHAP secrets into struct key objects when
written to the host configfs attributes instead of storing raw secret
strings and extracting keys during controller setup, and removes the now
unused nvme_auth_extract_key() helper.

> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index 6457ad2adfa0f..6339ac3731ced 100644
> --- a/drivers/nvme/target/auth.c
> +++ b/drivers/nvme/target/auth.c

[ ... ]

> @@ -186,59 +192,48 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct=
 nvmet_sq *sq, bool reset)
>  		goto out_unlock;
>  	}
> =20
> -	if (!host->dhchap_secret) {
> +	if (!host->dhchap_key) {
>  		pr_debug("No authentication provided\n");
>  		goto out_unlock;
>  	}
> -
> -	host_key =3D nvme_auth_extract_key(host->dhchap_secret,
> -					 strlen(host->dhchap_secret));
> -	if (IS_ERR(host_key)) {
> +	host_key =3D key_get(host->dhchap_key);
> +	down_read(&host_key->sem);
> +	ret =3D nvme_dhchap_validate_key(host_key);
> +	up_read(&host_key->sem);
> +	if (ret) {
> +		pr_warn("host key %08x invalid\n",
> +			key_serial(host->dhchap_key));
> +		key_put(host_key);
>  		ret =3D NVME_AUTH_DHCHAP_FAILURE_NOT_USABLE;
>  		goto out_unlock;
>  	}

[Severity: High]
Can revoking host->dhchap_key after nvmet_setup_auth() trigger a NULL
pointer dereference in user_read()?

nvmet_setup_auth() pins a reference to host->dhchap_key on ctrl->host_key
and only validates it once during setup.  Because nvme_dhchap_psk_key_type
uses user_revoke(), revoking the key via keyctl revoke sets
KEY_FLAG_REVOKED and clears key->payload to NULL while leaving key->state
positive.

When authentication later runs nvme_auth_transform_key(), it only checks
key_is_negative(key) before calling user_read():

drivers/nvme/common/auth.c:nvme_auth_transform_key() {
    ...
	down_read(&key->sem);
	if (key_is_negative(key)) {
		pr_warn("%s: key %08x invalid\n",
			__func__, key_serial(key));
		up_read(&key->sem);
		return -ENOKEY;
	}
	key_len =3D user_read(key, NULL, 0);
    ...
}

user_read() unconditionally dereferences user_key_payload_locked(key)
without checking for NULL, crashing the kernel.  nvme_dhchap_psk_hash()
likewise dereferences user_key_payload_locked(key) without a NULL check.

Checking nvme_dhchap_validate_key(key) under key->sem in
nvme_auth_transform_key() would catch revoked keys before reading the
payload.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v10-0-2aa8028e00fa@kernel.org?part=3D10

