Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C593606A330
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uNZO7sYP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNuFwvih
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nVoE3BUn9nYJ0XWeqTlfSpx8cfHxAKSrNuH1lm57Q5g=; b=uNZO7sYPkb04X9
	LRjbEV/8YMS8LrLKcnkQP16/qu/Wl8HIxN0L7YpZpfwp32k0ocixSlvTgH1+k0doto6Bsy+N41F+3
	yRrR6nHAMRFu0Imf5yDzg381T8nkmlwSih4C5mBHMOEGajD6P6fHdLGKU9t0KHmvrXrSV1KXEU9DT
	DGtg/ZkLlYjQcivxBogEpNhLc2wYFuVI6qD+gkHrpSUiWgViy8zD/+ZADgqYcSwrUtY0xhRELmwj+
	lwkI/S5v6zc6nVTUThurv5s2LAP50GVxiOU1bjB8T/Pz0mgsMi9mtYGcL+LzkriNlfczzNtFevoL1
	CLfmQGoV1lAXxf3eqH5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauZf-00000008zVn-46OW;
	Tue, 08 Dec 2026 12:45:39 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauZa-00000008zV0-0NpV
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:45:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6FCDE6207D;
	Tue,  8 Dec 2026 12:45:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74ED61F0092B;
	Tue,  8 Dec 2026 12:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733933;
	bh=nVoE3BUn9nYJ0XWeqTlfSpx8cfHxAKSrNuH1lm57Q5g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZNuFwvihhiHBwjSrV6XKJDADJYpjjJJmMKqXsek8CzKlITR7XRV8gGlVPSlT8OhUo
	 dsg6Pul0HLqUgUKmlbiD3OOyRP+rFvZGAwdQOTpPyZ6P748zdCq33lWrC3KESeKx7s
	 wyIwqG3rr/ByTTUUjmq60YnoisH0WzZ1SCDTlBjm1vWj7n36JIywqqIbr6bbZKtfMw
	 K4GpDTuR0lmIuSS4aZX44V+5XfzLth5D+GZ209QV/s9fhzpzGCBkuzIG89E16y0lRP
	 2/p/Zkzqx76OrjD9+IAQuPoMpvM4VOl4hmMn3KywcH69za/+XSGTx98BHIdLDOHbMi
	 ujg6Nq4QlJS9w==
Message-ID: <sashiko-outbox-256497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 10/15] nvme: allow to pass in key description as
 dhchap secret
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261208-dhchap-keyring-v4-v8-10-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-10-78b559207d47@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:45:32 +0000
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
- [High] nvmet-auth: unbalanced up_read() and unlocked key read in
  configfs show
- [High] nvmet-auth: ERR_PTR deref and stale lookup error in
  nvmet_auth_update_key()
- [Medium] nvme: nvme_dhchap_psk_lookup() disables recursive keyring
  search
- [Medium] nvme: nvme_auth_extract_key() masks lookup errors and warns
  via create fallback
- [Low] nvme: plaintext DH-HMAC-CHAP secrets logged via pr_debug()
- [Low] nvme: ABI docs and commit message omit key description
  sysfs/configfs changes
--

commit 52f867bbac82711689f1e1f98d93a43ce78c2abb
Author: Hannes Reinecke <hare@kernel.org>

nvme: allow to pass in key description as dhchap secret

This commit updates nvme_auth_extract_key() to look up a pre-populated
DH-HMAC-CHAP key by description before falling back to generating a new
key from raw secret data, and tracks whether a key was generated so that
only generated keys are revoked on cleanup or replacement.

> diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
> index ce16e7bf0c0ed..15e72fe8868af 100644
> --- a/drivers/nvme/common/auth.c
> +++ b/drivers/nvme/common/auth.c

[ ... ]

> -struct key *nvme_auth_extract_key(const char *secret, size_t secret_len)
> +struct key *nvme_auth_extract_key(const char *input, size_t input_len,
> +				  bool *generated)
>  {
>  	struct key *key;
> =20
> -	key =3D nvme_dhchap_psk_create(secret, secret_len);
> +	/* Check if @input is a key description */
> +	key =3D nvme_dhchap_psk_lookup(input);
>  	if (!IS_ERR(key)) {
> +		*generated =3D false;
> +		return key;
> +	}

[Severity: Medium]
Can nvme_dhchap_psk_lookup() find pre-populated keys stored in keyrings
linked into .nvme?

drivers/nvme/common/keytype_dhchap.c:nvme_dhchap_psk_lookup() {
	...
	keyref =3D keyring_search(make_key_ref(keyring, true),
				&nvme_dhchap_psk_key_type,
				identity, false);
	...
}

With recurse set to false, keyring_search() does not set
KEYRING_SEARCH_RECURSE and search_nested_keyrings() skips linked child
keyrings.  Any key in a linked keyring misses lookup, falls through to
nvme_dhchap_psk_create(), and fails with -EINVAL.

[Severity: Low]
Does calling nvme_dhchap_psk_lookup() on raw secrets expose plaintext
DH-HMAC-CHAP keys to the kernel log when debug logging is enabled?

nvme_dhchap_psk_lookup() prints identity verbatim in pr_debug() both
before the search and on lookup failure, so every raw DHHC-1 secret is
logged to dmesg.  (nvmf_parse_options() in drivers/nvme/host/fabrics.c
similarly logs host_secret and ctrl_secret via pr_debug().)

> +	/* Generate a key from @input data */
> +	key =3D nvme_dhchap_psk_create(input, input_len);
> +	if (!IS_ERR(key)) {
> +		*generated =3D true;
>  		pr_debug("generated dhchap key %s\n",
>  			 key->description);
>  	}

[Severity: Medium]
Does falling back unconditionally to nvme_dhchap_psk_create() mask key
lookup errors and emit misleading warnings?

When a missing or revoked key description is passed,
nvme_dhchap_psk_lookup() fails and nvme_dhchap_psk_create() tries to
parse the description as raw DHHC-1 key data.  That logs a pr_warn()
with a random UUID and returns -EINVAL instead of -ENOKEY or
-EKEYREVOKED.

Disambiguating raw DHHC-1 secrets from key descriptions before falling
back would preserve the lookup error and avoid unnecessary keyring
searches for raw secrets.

[ ... ]

> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 1dcf1bcb5d4c8..768e167cb283c 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -833,13 +833,14 @@ static ssize_t dhchap_secret_show(struct device *de=
v,
>  	down_read(&key->sem);
>  	if (key_validate(key))
>  		count =3D sysfs_emit(buf, "<invalidated>\n");
> -	else {
> +	else if (ctrl->host_key_generated) {
>  		count =3D key->type->read(key, buf, PAGE_SIZE);
>  		if (count > 0) {
>  			buf[count] =3D '\n';
>  			count++;
>  		}
> -	}
> +	} else
> +		count =3D sysfs_emit(buf, "%s\n", key->description);
>  	up_read(&key->sem);

[Severity: Low]
Should Documentation/ABI/stable/sysfs-nvme,
Documentation/ABI/stable/configfs-nvmet, and the commit message be
updated for this ABI change?

Both sysfs (dhchap_secret, dhchap_ctrl_secret) and configfs (dhchap_key,
dhchap_ctrl_key) now accept key descriptions on write and return
key->description instead of raw key data on read for pre-populated keys,
whereas the ABI docs still state that input must use the "DHHC-1:" format
and the commit message does not mention the read-back change.

[ ... ]

> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index bc645cccdd5cd..3ee2b887d4dd3 100644
> --- a/drivers/nvme/target/auth.c
> +++ b/drivers/nvme/target/auth.c

[ ... ]

> @@ -55,40 +62,43 @@ static int nvmet_auth_update_key(struct nvmet_host *h=
ost, bool set_ctrl,
>  			set_ctrl ? "ctrl" : "host", key_serial(key));
>  		return PTR_ERR(key);
>  	}
> -	pr_debug("%s: revoke %s key %08x\n", __func__,
> -		 set_ctrl ? "ctrl" : "host", key_serial(key));
> -	key_revoke(key);
> +	if (generated) {
> +		pr_debug("%s: revoke %s key %08x\n", __func__,
> +			 set_ctrl ? "ctrl" : "host", key_serial(key));
> +		key_revoke(key);
> +	}
>  	key_put(key);
>  	return 0;
>  }

[Severity: High]
Can key_serial(key) dereference an error pointer when key_lookup() fails
here?

struct nvmet_host stores only key_serial_t without holding a key
reference, so old_key_id can be unlinked and garbage-collected before
the host key is replaced or removed via rmdir.  key_lookup(old_key_id)
then returns ERR_PTR(-ENOKEY), and key_serial(key) only guards against
NULL (key ? key->serial : 0), causing a kernel oops.

In addition, old_key_id is still looked up when generated is false, and
returning PTR_ERR(key) reports an error to configfs after
host->dhchap_key or host->dhchap_ctrl_key has already been overwritten.
Checking (!old_key_id || !generated), logging old_key_id instead of
key_serial(key), and returning 0 when an old generated key is already
gone avoids both issues.

[ ... ]

> diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configf=
s.c
> index c615c9a14b6c1..1e14a2a31d8a7 100644
> --- a/drivers/nvme/target/configfs.c
> +++ b/drivers/nvme/target/configfs.c
> @@ -2247,13 +2247,15 @@ static ssize_t nvmet_host_dhchap_key_show(struct =
config_item *item,
>  	} else {
>  		if (nvme_dhchap_validate_key(key))
>  			ret =3D sprintf(page, "<invalid>\n");
> -		else {
> +		else if (host->dhchap_key_generated) {
>  			ret =3D key->type->read(key, page, PAGE_SIZE);
>  			if (ret > 0) {
>  				page[ret] =3D '\n';
>  				ret++;
>  			}
> -		}
> +		} else
> +			ret =3D scnprintf(page, PAGE_SIZE,
> +					"%s\n", key->description);
>  		up_read(&key->sem);
>  		key_put(key);
>  	}

[Severity: High]
Does nvmet_host_dhchap_key_show() call key->type->read() without holding
key->sem and then perform an unbalanced up_read(&key->sem)?

key_lookup() does not lock key->sem, and nvme_dhchap_validate_key()
releases it before returning:

drivers/nvme/common/keytype_dhchap.c:nvme_dhchap_validate_key() {
	...
	down_read(&key->sem);
	ret =3D key_validate(key);
	if (!ret && key->type !=3D &nvme_dhchap_psk_key_type)
		ret =3D -EKEYREJECTED;
	up_read(&key->sem);
	return ret;
}

Every read of a configured dhchap_key or dhchap_ctrl_key executes an
unbalanced up_read(&key->sem), corrupting the rw_semaphore so later
down_write(&key->sem) callers such as key_revoke() can hang permanently.
For generated keys, key->type->read() also calls
user_key_payload_locked(key) without key->sem held, racing with
concurrent key revocation or updates.

The same issue applies to nvmet_host_dhchap_ctrl_key_show().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dhchap-key=
ring-v4-v8-0-78b559207d47@kernel.org?part=3D10

