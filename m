Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA60606A32E
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 16:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x6oUstCq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+n3N1Zq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lVTi7xFg2nzTS9yUAdZTitEHRColIVyEI3pAdzxqoss=; b=x6oUstCq+tTIhc
	36Tv6ArDV4Uwnpyr47gVNJNhx1K8Z/GPIrMzjA/a6ZV7LK1+9EwxT31flmRQ0memtx6Eub0WDgzk/
	OFAnq5yp56oaT1Yptg82K4gwHaLdUjASi21mPb/IEmKQfaM680kx70e1ZrLBucvjyhF1tvEddljei
	3+pdjBMW19AnCFnswRdoieyNOcqCVp+OplkNVLVM8gwJ3c2Sgz0TuHbKbB5IQJf77SmpP/eBceN94
	+7h7OjCShTRws+xcSDW9N12m2rIwz7uj6W+igFKUDp1IIUBWp5VY9OzoEJ4dNTP90kdCL5hfpaV3w
	zVv0RjcQjvVcMwVCvCEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xds86-0000000ETJ0-44Jq;
	Wed, 16 Dec 2026 16:45:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xds86-0000000ETIR-07mf
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 16:45:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5402062D7B;
	Wed, 16 Dec 2026 16:45:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F128D1F00936;
	Wed, 16 Dec 2026 16:45:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439525;
	bh=lVTi7xFg2nzTS9yUAdZTitEHRColIVyEI3pAdzxqoss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G+n3N1ZquONVM+/eOYtyPC8iVtGHaKXJDltajIg9xFVpK406erE0k5Prs+9qquyYU
	 /jPsagMRahA9d8xMqrrwNLjUHeQg2eGeHlwvqyF9agnp9aWWN9yGePld0f5/KsR0r+
	 /scQUqnjEDDL/C8skX1Okn49XHyH+AP/dLpJYTru1f66u8hYQmX2DyJquXRtYi9v8b
	 I+xfHa18aFVpwBGr3yDdyHyTpuSOCRPh6ltu9ZJoQVHo8yO6SJi11LJUKmQB2rZTtt
	 oZ1suuxCcnsfsAlvO0J9WlZDWIAox+dtkBxxqKlksvkP95VTgHGbP2uXXX1AoiHaL/
	 0mpe7C6dRkBZA==
Message-ID: <sashiko-outbox-273516@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 01/11] nvme-auth: modify nvme_auth_transform_key()
 to return status
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v10-1-2aa8028e00fa@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-1-2aa8028e00fa@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:45:22 +0000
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
- [Low] nvme-auth: nvme_auth_transform_key() return convention diverges
  and lacks doc
--

commit 89586162ee80a909471ba371b32130c36887c17e
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: modify nvme_auth_transform_key() to return status

This commit changes nvme_auth_transform_key() to return the transformed
secret as a raw buffer through an output parameter instead of a
struct nvme_dhchap_key, and updates its host and target callers to free
the buffer with kfree_sensitive().

> diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
> index 1fdc4e4ed0b94..308af3d7c7383 100644
> --- a/drivers/nvme/common/auth.c
> +++ b/drivers/nvme/common/auth.c
> @@ -317,37 +317,40 @@ static int nvme_auth_hash(u8 hmac_id, const u8 *dat=
a, size_t data_len, u8 *out)
>  	return -EINVAL;
>  }
> =20
> -struct nvme_dhchap_key *nvme_auth_transform_key(
> -		const struct nvme_dhchap_key *key, const char *nqn)
> +int nvme_auth_transform_key(const struct nvme_dhchap_key *key, const cha=
r *nqn,
> +			    u8 **transformed_secret)
>  {
>  	struct nvme_auth_hmac_ctx hmac;
> -	struct nvme_dhchap_key *transformed_key;
> -	int ret, key_len;
> +	u8 *key_data;
> +	size_t transformed_len;
> +	int ret;
> =20
>  	if (!key) {
>  		pr_warn("No key specified\n");
> -		return ERR_PTR(-ENOKEY);
> +		return -ENOKEY;
>  	}
>  	if (key->hash =3D=3D 0) {
> -		key_len =3D nvme_auth_key_struct_size(key->len);
> -		transformed_key =3D kmemdup(key, key_len, GFP_KERNEL);
> -		if (!transformed_key)
> -			return ERR_PTR(-ENOMEM);
> -		return transformed_key;
> +		key_data =3D kzalloc(key->len, GFP_KERNEL);
> +		if (!key_data)
> +			return -ENOMEM;
> +		memcpy(key_data, key->key, key->len);
> +		*transformed_secret =3D key_data;
> +		return key->len;
>  	}
>  	ret =3D nvme_auth_hmac_init(&hmac, key->hash, key->key, key->len);
>  	if (ret)
> -		return ERR_PTR(ret);
> -	key_len =3D nvme_auth_hmac_hash_len(key->hash);
> -	transformed_key =3D nvme_auth_alloc_key(key_len, key->hash);
> -	if (!transformed_key) {
> +		return ret;
> +	transformed_len =3D nvme_auth_hmac_hash_len(key->hash);
> +	key_data =3D kzalloc(transformed_len, GFP_KERNEL);
> +	if (!key_data) {
>  		memzero_explicit(&hmac, sizeof(hmac));
> -		return ERR_PTR(-ENOMEM);
> +		return -ENOMEM;
>  	}
>  	nvme_auth_hmac_update(&hmac, nqn, strlen(nqn));
>  	nvme_auth_hmac_update(&hmac, "NVMe-over-Fabrics", 17);
> -	nvme_auth_hmac_final(&hmac, transformed_key->key);
> -	return transformed_key;
> +	nvme_auth_hmac_final(&hmac, key_data);
> +	*transformed_secret =3D key_data;
> +	return transformed_len;
>  }
>  EXPORT_SYMBOL_GPL(nvme_auth_transform_key);

[Severity: Low]
Should nvme_auth_transform_key() return 0 with a size_t * length
out-parameter instead of returning the positive byte length?

Every other exported int nvme_auth_*() helper returns 0 on success, and
nvme_auth_generate_psk() in the same file uses u8 **ret_psk and
size_t *ret_len out-parameters.  Returning a positive length also diverges
from the commit message and invites future callers to check if (ret).

This exported function also changes ownership so callers must free
*transformed_secret with kfree_sensitive() instead of nvme_auth_free_key()
and leaves *transformed_secret untouched on error.  Adding kernel-doc
would document both the return convention and the freeing requirement.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v10-0-2aa8028e00fa@kernel.org?part=3D1

