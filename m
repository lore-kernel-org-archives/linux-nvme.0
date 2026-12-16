Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE30606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 16:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m/Xn2/Cx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsOggapi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QPehz+of0TlLSXqKIYQgtGuA+bOxIX4oumYsaIYJZrM=; b=m/Xn2/Cx3MZy1R
	xt3Vfe5ESyz7OaF6cXlo2Q6KCaOe2RInbmMB1/wnRcOwJTujcWRzZyEaj0Ol31SKXXammb2VDtSFk
	uCFPJLJNf+RAmg3pz4jj6WM0Nq0I9Zs+4r6Cdl6uPWQfEmfXEPFJbAZF2sm/hHpUMGsxYADh6uzPd
	v1YaL6LPYRhDRTKzXJZ89NhiJQbt7vgBhXC+ehSonFwOLa1vAxL+pJUGwD63/MHuZouiaKtzWJ8lc
	Iap2wCxIlcgFO7VfQKH8zaPmR+EtIhErgaoJUK+EgzcZ9KIgDbkBtLZfpVXqRl1Hwoe4PobNLcHLV
	dUk+PIoSLSy6Ylf6YkRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsED-0000000EUXH-1AYZ;
	Wed, 16 Dec 2026 16:51:45 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsEC-0000000EUXA-2R8k
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 16:51:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D990D62171;
	Wed, 16 Dec 2026 16:51:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D78911F00936;
	Wed, 16 Dec 2026 16:51:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439903;
	bh=QPehz+of0TlLSXqKIYQgtGuA+bOxIX4oumYsaIYJZrM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LsOggapi1ghzzIrRWgxNwSqYwU0EKu8EoN1aDeoRXwTwhjM5tR5mokZyqMcD4johM
	 VUc44dd9L3+Z/qv2O+1iqcWPGE/Z2cGK4yMAp1zECDThEBeW8BMkHWdAUxNc7CczKe
	 npWgez5t7R1lG/MAJz43sMrN9ROxH+u579thYSXvgADVbCTMnqlXakghHfMvVqdAuR
	 iBXg2fQ5Z4H7dmAy+9UbShiw7B+ZrnEINhEJof3DShqyh2jLca9pttbgRhUYzZD1Iw
	 d+xQ7zyT7nS3Z1pjQgiq6Tdn8ynfVkedKzont4dJrwjdX2UUdE7Qcajg5ce3zhygIj
	 MW4bvE4hEBukw==
Message-ID: <sashiko-outbox-273536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 08/11] nvme-auth: switch to use 'struct key'
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v10-8-2aa8028e00fa@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-8-2aa8028e00fa@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:51:42 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] nvme-auth: NULL deref on revoked key in
  nvme_auth_transform_key()
- [High] nvme-auth: nvme_auth_init_ctrl() fails on optional NULL secrets
- [Medium] nvme-keyring: excessive KEY_POS_WRITE/SETATTR on generated
  dhchap keys
- [Medium] nvme-keyring: global keyring lock contention and GC storms on
  dhchap keys
- [Low] nvme-keyring: dhchap keys in nvme_keyring slow linear TLS PSK
  lookups
--

commit 98697dedbf683b82435a89b4490e264f0f264335
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: switch to use 'struct key'

This commit converts NVMe DH-HMAC-CHAP authentication on the host and target
from using internal struct nvme_dhchap_key objects to kernel struct key
objects of the 'dhchap' key type, and drops the unused nvme_dhchap_key
helpers.

> diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
> index 308af3d7c7383..0a474b8e621fe 100644
> --- a/drivers/nvme/common/auth.c
> +++ b/drivers/nvme/common/auth.c

[ ... ]

> @@ -329,28 +273,65 @@ int nvme_auth_transform_key(const struct nvme_dhcha=
p_key *key, const char *nqn,
>  		pr_warn("No key specified\n");
>  		return -ENOKEY;
>  	}
> -	if (key->hash =3D=3D 0) {
> -		key_data =3D kzalloc(key->len, GFP_KERNEL);
> -		if (!key_data)
> -			return -ENOMEM;
> -		memcpy(key_data, key->key, key->len);
> -		*transformed_secret =3D key_data;
> -		return key->len;
> +	down_read(&key->sem);
> +	if (key_is_negative(key)) {
> +		pr_warn("%s: key %08x invalid\n",
> +			__func__, key_serial(key));
> +		up_read(&key->sem);
> +		return -ENOKEY;
>  	}
> -	ret =3D nvme_auth_hmac_init(&hmac, key->hash, key->key, key->len);
> -	if (ret)
> -		return ret;
> -	transformed_len =3D nvme_auth_hmac_hash_len(key->hash);
> -	key_data =3D kzalloc(transformed_len, GFP_KERNEL);
> +	key_len =3D user_read(key, NULL, 0);
> +	if (key_len <=3D 0) {
> +		pr_warn("failed to get length from key %08x: error %ld\n",
> +			key_serial(key), key_len);
> +		up_read(&key->sem);
> +		return key_len < 0 ? key_len : -ENOKEY;
> +	}
> +
> +	key_data =3D kzalloc(key_len, GFP_KERNEL);
>  	if (!key_data) {
> -		memzero_explicit(&hmac, sizeof(hmac));
> +		up_read(&key->sem);
>  		return -ENOMEM;
>  	}
> +	ret =3D user_read(key, (char *)key_data, key_len);
> +	key_hash =3D nvme_dhchap_psk_hash(key);
> +	up_read(&key->sem);

[Severity: High]
Can nvme_auth_transform_key() crash with a NULL pointer dereference if the
key has been revoked?

nvme_dhchap_psk_key_type uses user_revoke(), which clears the key payload
pointer to NULL while leaving key->state positive.  Because this check only
tests key_is_negative(key) and does not call key_validate(key), revoking an
active dhchap key (for example via keyctl revoke) causes user_read() to
dereference the NULL payload on the next authentication or reconnect.

Invalidated or expired keys also bypass rejection here, and
nvme_dhchap_psk_hash() similarly dereferences user_key_payload_locked(key)
without checking for NULL.  Validating the key (including key_validate(key)
and key type) while holding key->sem before reading the payload would avoid
both issues.

[ ... ]

> diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
> index 9f8f7d545d893..1a0ebb725d11a 100644
> --- a/drivers/nvme/common/keyring.c
> +++ b/drivers/nvme/common/keyring.c
> @@ -166,6 +166,54 @@ key_serial_t nvme_tls_psk_default(struct key *keyrin=
g,

[ ... ]

> +struct key *nvme_dhchap_psk_create(const char *data, size_t data_len)
> +{
> +	struct key *key =3D ERR_PTR(-ENOKEY);
> +#if IS_ENABLED(CONFIG_NVME_KEYTYPE_DHCHAP)
> +	key_perm_t keyperm =3D
> +		KEY_POS_SEARCH | KEY_POS_VIEW | KEY_POS_READ |
> +		KEY_POS_WRITE | KEY_POS_LINK | KEY_POS_SETATTR |
> +		KEY_USR_SEARCH | KEY_USR_VIEW | KEY_USR_READ;

[Severity: Medium]
Should kernel-managed ephemeral dhchap keys be created with KEY_POS_WRITE,
KEY_POS_SETATTR, and KEY_USR_SEARCH?

nvme_keyring_init() grants KEY_USR_LINK on .nvme to UID 0, so a UID 0
process (even without CAP_SYS_ADMIN) can link .nvme into its process keyring
to gain possessor permissions.  Unlike nvme_tls_psk_key_type,
nvme_dhchap_psk_key_type implements .update and .revoke, allowing that
process to overwrite or revoke a live controller's key in place via
keyctl(KEYCTL_UPDATE/REVOKE), or invalidate it via KEY_USR_SEARCH,
bypassing sysfs/configfs authentication state management.

[ ... ]

> +	keyref =3D key_create(make_key_ref(nvme_keyring, true),
> +			    "dhchap", identity, data, data_len,
> +			    keyperm, KEY_ALLOC_NOT_IN_QUOTA |
> +			    KEY_ALLOC_BUILT_IN |
> +			    KEY_ALLOC_BYPASS_RESTRICTION);

[Severity: Medium]
Does linking every ephemeral dhchap key into the global nvme_keyring
introduce lock contention and global GC overhead?

Nothing in the kernel searches nvme_keyring for these random-UUID keys, yet
key_create() serializes on nvme_keyring->sem and teardown paths must call
key_invalidate().  Each key_invalidate() schedules key_schedule_gc_links(),
causing key_garbage_collector() to scan the entire global key_serial_tree,
run keyring_gc() on every keyring in the kernel, and wait on
synchronize_rcu(), degrading multi-controller connect/disconnect scalabilit=
y.
Creating ephemeral inline secrets as unlinked keys would avoid both the
global write lock and the link-reaping GC passes.

[Severity: Low]
Will storing unsearched dhchap keys in nvme_keyring also slow down NVMe-TCP
TLS PSK lookups?

nvme_tls_psk_match_preparse() sets KEYRING_SEARCH_LOOKUP_ITERATE, so
nvme_tls_psk_default() runs up to 8 linear assoc_array_iterate() scans over
every entry in nvme_keyring, including all active dhchap keys, on each TLS
connection setup.

[ ... ]

> diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
> index 295e0a9533c89..191ac33e57979 100644
> --- a/drivers/nvme/host/auth.c
> +++ b/drivers/nvme/host/auth.c
> @@ -1032,19 +1032,31 @@ static void nvme_ctrl_auth_work(struct work_struc=
t *work)
>  int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
>  {
>  	struct nvme_dhchap_queue_context *chap;
> +	const char *secret;
> +	size_t secret_len;
>  	int i, ret;
> =20
>  	mutex_init(&ctrl->dhchap_auth_mutex);
>  	INIT_WORK(&ctrl->dhchap_auth_work, nvme_ctrl_auth_work);
>  	if (!ctrl->opts)
>  		return 0;
> -	ret =3D nvme_auth_parse_key(ctrl->opts->dhchap_secret, &ctrl->host_key);
> -	if (ret)
> +	secret =3D ctrl->opts->dhchap_secret;
> +	secret_len =3D secret ? strlen(secret) : 0;
> +	ctrl->host_key =3D nvme_auth_extract_key(secret, secret_len);
> +	if (IS_ERR(ctrl->host_key)) {
> +		ret =3D PTR_ERR(ctrl->host_key);
> +		ctrl->host_key =3D NULL;
>  		return ret;
> -	ret =3D nvme_auth_parse_key(ctrl->opts->dhchap_ctrl_secret,
> -				  &ctrl->ctrl_key);
> -	if (ret)
> +	}
> +
> +	secret =3D ctrl->opts->dhchap_ctrl_secret;
> +	secret_len =3D secret ? strlen(secret) : 0;
> +	ctrl->ctrl_key =3D nvme_auth_extract_key(secret, secret_len);
> +	if (IS_ERR(ctrl->ctrl_key)) {
> +		ret =3D PTR_ERR(ctrl->ctrl_key);
> +		ctrl->ctrl_key =3D NULL;
>  		goto err_free_dhchap_secret;
> +	}
> =20
>  	if (!ctrl->opts->dhchap_secret && !ctrl->opts->dhchap_ctrl_secret)
>  		return 0;

[Severity: High]
Does nvme_auth_init_ctrl() now fail with -EINVAL whenever dhchap_secret or
dhchap_ctrl_secret is NULL?

nvme_dhchap_psk_create() rejects a NULL or zero-length secret with
ERR_PTR(-EINVAL), so calling nvme_auth_extract_key() unconditionally breaks
all unauthenticated and unidirectional DH-HMAC-CHAP NVMe-oF connections when
CONFIG_NVME_HOST_AUTH is enabled and makes the early return below
unreachable.  Skipping nvme_auth_extract_key() when the corresponding secret
is NULL preserves the previous behavior; although commit "nvme: parse dhchap
keys during option parsing" later in this series rewrites this function and
fixes the regression, leaving it here breaks git bisect.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v10-0-2aa8028e00fa@kernel.org?part=3D8

