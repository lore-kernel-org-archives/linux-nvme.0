Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F34606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cR8weDn+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfpKm0js
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Xj3cwZcbPW37x6vn8VunUhRhatV2xUh6XLpkii+OfZU=; b=cR8weDn+0Wp3by
	wHzjyGME/zhwDxeKXIFmYQKVC7hHlgLAYNkl0x82BrYVH5MeseGeTdD9PApNFM36qXMbHgkp9PNkY
	UDAsU1HxOBCCDgnQlnzqst4fMMGRyhePY1KPB8QJtI8Lbj8vqsQKz1Wg42zw8/0SNKF56SLhiMd3N
	1qgoIoqRcMCMbe6xJ/bZvUcdrXWuvx/UvlQ7JYxV8o8gT/y4+V5DlOwDXRuDTlbE44SOFqq9nAwAR
	kjPE1xbqaUyGDqGwY1y4hPPXOdch6AVZ9vwxeSy+R6LNLWxw/mZfnNwFl7lBLAJrKm9FfDXat7AiX
	i/C6RtoZBvEqcOzoq2sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xault-000000091jy-2org;
	Tue, 08 Dec 2026 12:58:17 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaulq-000000091jA-3EP0
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:58:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E5E68618A2;
	Tue,  8 Dec 2026 12:58:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED30A1F0092B;
	Tue,  8 Dec 2026 12:58:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734693;
	bh=Xj3cwZcbPW37x6vn8VunUhRhatV2xUh6XLpkii+OfZU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZfpKm0js1ROeI5xR1YFkjnYQ6b8SvW3MTBbn6OHM3YZKOvDa1aoqPD+smYeUBCUL3
	 fSWP4dPownaOxq3Jh1ZfyJ6o31oERaSkSiTs1Zt6IUxWUVzEh+S+U2ViFs2U29bjVk
	 0Rfy678IJyICX9ITanb1FH3A/HILJuReCILc65uZ8rTrG67WOmRK+P0JsqIZfFPJxi
	 Ib+GVpncvGWEIx8Z1LGqAQcPJgvKzEQtQol0OozDu0ZOh4O9FrE5JpzycXazWB+6c5
	 xKVLEj0EWzefuzY6PlH3WYCgPWR2A3aUWSuGze2H3Bq/HKtT+Px+S0/KAO5gCmRUDX
	 yo7aSUt5Oosxw==
Message-ID: <sashiko-outbox-256543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 15/15] nvmet-auth: do not allow to change
 pre-provisioned keys
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261208-dhchap-keyring-v4-v8-15-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-15-78b559207d47@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:58:12 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Critical] nvmet-auth: unbalanced up_read() and unlocked read in
  dhchap key show
- [High] nvmet-auth: ERR_PTR dereference via key_serial() in
  nvmet_auth_update_key()
- [Medium] nvmet-auth: leak of generated key on -EPERM in
  nvmet_auth_update_key()
- [Medium] nvmet-auth: nvmet_auth_update_key() rejects identical
  pre-provisioned key
- [Medium] nvme-auth: key refcount leak in nvme_auth_extract_key() on
  invalid key
- [Medium] nvmet-auth: nvmet_auth_update_key() blocks replacing dead
  pre-provisioned keys
--

commit a3fd1ec2ca77be695eeb94884122d5543046962d
Author: Hannes Reinecke <hare@kernel.org>

nvmet-auth: do not allow to change pre-provisioned keys

This commit adds a force parameter to nvmet_auth_update_key() so that
replacing or clearing a pre-provisioned DH-HMAC-CHAP key fails with
-EPERM unless forced by nvmet_auth_clear_key().

> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index 3ee2b887d4dd3..2a8dcb199aca6 100644
> --- a/drivers/nvme/target/auth.c
> +++ b/drivers/nvme/target/auth.c

[ ... ]

> @@ -28,6 +28,8 @@ static int nvmet_auth_update_key(struct nvmet_host *hos=
t, bool set_ctrl,
> =20
>  	if (set_ctrl) {
>  		if (host->dhchap_ctrl_key) {
> +			if (!host->dhchap_ctrl_key_generated && !force)
> +				return -EPERM;
>  			if (host->dhchap_ctrl_key =3D=3D new_key_id) {
>  				if (new_key && new_generated)
>  					key_revoke(new_key);

[Severity: Medium]
Does this early -EPERM return (and the matching host->dhchap_key check
below) leak new_key when it was newly generated?

When userspace writes a raw DHHC-1 secret over a pre-provisioned key,
nvmet_auth_set_key() calls nvme_auth_extract_key() ->
nvme_dhchap_psk_create() first, which links a new key into nvme_keyring
with KEY_ALLOC_NOT_IN_QUOTA and no expiry.  Returning -EPERM without
calling key_revoke(new_key) leaves that key permanently linked in
nvme_keyring after nvmet_auth_set_key() only calls key_put(key), leaking
kernel memory and keyring entries until module unload.

[Severity: Medium]
Should the host->dhchap_ctrl_key =3D=3D new_key_id check (and the matching
host->dhchap_key =3D=3D new_key_id check below) run before returning -EPERM?

Right now, writing back the same pre-provisioned key description or serial
to configfs fails with -EPERM instead of succeeding as a no-op, breaking
idempotent configfs save/restore and making the identical-key check
unreachable for pre-provisioned keys.  On the host side,
dhchap_secret_store() only returns -EPERM when the serial differs.

[ ... ]

> @@ -73,8 +77,8 @@ static int nvmet_auth_update_key(struct nvmet_host *hos=
t, bool set_ctrl,
> =20
>  void nvmet_auth_clear_key(struct nvmet_host *host)
>  {
> -	nvmet_auth_update_key(host, false, NULL, false);
> -	nvmet_auth_update_key(host, true, NULL, false);
> +	nvmet_auth_update_key(host, false, NULL, false, true);
> +	nvmet_auth_update_key(host, true, NULL, false, true);
>  }

[Severity: High]
Can nvmet_auth_clear_key() trigger an invalid pointer dereference in
nvmet_auth_update_key() when a pre-provisioned key was already removed from
the keyring?

Because struct nvmet_host only stores key_serial_t without pinning the key,
a pre-provisioned key can be unlinked and garbage-collected before
nvmet_host_release() calls nvmet_auth_clear_key().  In
nvmet_auth_update_key() (from commit "nvmet-auth: parse dhchap key from
configfs attribute"), key_lookup(old_key_id) then returns ERR_PTR(-ENOKEY):

drivers/nvme/target/auth.c:nvmet_auth_update_key() {
    ...
	key =3D key_lookup(old_key_id);
	if (IS_ERR(key)) {
		pr_warn("%s: failed to lookup old %s key %08x\n", __func__,
			set_ctrl ? "ctrl" : "host", key_serial(key));
		return PTR_ERR(key);
	}
    ...
}

key_serial(key) only checks for NULL and dereferences key->serial on the
error pointer, causing a kernel oops.  Printing old_key_id instead (or
skipping key_lookup() when generated is false) avoids this.

> @@ -87,7 +91,8 @@ int nvmet_auth_set_key(struct nvmet_host *host, const c=
har *secret,
> =20
>  	if (!secret || !strlen(secret)) {
>  		down_write(&nvmet_config_sem);
> -		ret =3D nvmet_auth_update_key(host, set_ctrl, NULL, false);
> +		ret =3D nvmet_auth_update_key(host, set_ctrl, NULL,
> +					    false, false);
>  		up_write(&nvmet_config_sem);
>  		return ret;
>  	}

[Severity: Medium]
Will passing force =3D false here (and in the replacement path below) leave
an nvmet_host stuck if its pre-provisioned key is revoked, expired, or
unlinked?

Since nvmet_host does not pin struct key, an externally managed key can
expire or be revoked or garbage-collected, after which keyctl update fails
and configfs reports <invalid> or an empty string.  Because
nvmet_auth_update_key() unconditionally returns -EPERM whenever
dhchap_key_generated is false, administrators cannot clear or replace the
dead key via configfs and must unlink the host from all subsystems and
recreate its configfs directory to recover.

> @@ -98,7 +103,7 @@ int nvmet_auth_set_key(struct nvmet_host *host, const =
char *secret,
>  		return PTR_ERR(key);
>  	}
>  	down_write(&nvmet_config_sem);
> -	ret =3D nvmet_auth_update_key(host, set_ctrl, key, generated);
> +	ret =3D nvmet_auth_update_key(host, set_ctrl, key, generated, false);
>  	up_write(&nvmet_config_sem);
>  	key_put(key);
>  	return ret;

[Severity: Medium]
Does nvme_auth_extract_key() (called right above this hunk, added in commit
"nvme-auth: allow to specify the key by key serial") leak a struct key
reference when a numeric key serial fails validation?

drivers/nvme/common/auth.c:nvme_auth_extract_key() {
    ...
	if (!kstrtos32(input, 0, &key_serial) && key_serial > 0) {
		key =3D key_lookup(key_serial);
		if (!IS_ERR(key)) {
			if (!nvme_dhchap_validate_key(key)) {
				*generated =3D false;
				return key;
			}
		}
	}
	/* Check if @input is a key description */
	key =3D nvme_dhchap_psk_lookup(input);
    ...
}

When key_lookup() finds a non-dhchap or revoked key,
nvme_dhchap_validate_key() fails and key is overwritten without calling
key_put(key), preventing that key from ever being freed.

[Severity: Critical]
Are nvmet_host_dhchap_key_show() and nvmet_host_dhchap_ctrl_key_show()
(added in commit "nvmet-auth: parse dhchap key from configfs attribute")
missing down_read(&key->sem) before reading the key and calling
up_read(&key->sem)?

drivers/nvme/target/configfs.c:nvmet_host_dhchap_key_show() {
    ...
	if (IS_ERR(key)) {
		page[0] =3D '\0';
		ret =3D 0;
	} else {
		if (nvme_dhchap_validate_key(key))
			ret =3D sprintf(page, "<invalid>\n");
		else if (host->dhchap_key_generated) {
			ret =3D key->type->read(key, page, PAGE_SIZE);
    ...
		up_read(&key->sem);
		key_put(key);
	}
    ...
}

nvme_dhchap_validate_key() acquires and releases key->sem internally, so
both show callbacks run key->type->read() (which expects key->sem held via
user_key_payload_locked()) unlocked and then execute an unbalanced
up_read(&key->sem).  Because both configfs attributes use CONFIGFS_ATTR
(mode 0644), any unprivileged local user can corrupt key->sem (deadlocking
later key revocation or host teardown) or race with key updates to trigger
a use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dhchap-key=
ring-v4-v8-0-78b559207d47@kernel.org?part=3D15

