Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A54606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 12:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cKNoiM6R;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbyTYWWT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BTBCDMt79Cc41cK9VAXV2AgTZ+Iic6iER51tsKSAt40=; b=cKNoiM6RLNnnMW
	svWT+OYOX3dNDKrzP2/uuiwa4zDpEmPfOqFn8GoKImBdEjQC3GYUjorjZ9BhxITj9JQBIFbfXy63w
	k7BsZd0YO3J4tqGlDCADaZHLCt+XqdpPM6DkF6c2k5UNZAFdPC7odbxonyZOToZ1xBYptSajs0/I4
	/U8UPKsqWWnjLuyXzimpYCcO1N4TFR+uKD0swffHvyPyl0gN/lqcRyW3OM+pEwz/bhzUNddawwli3
	PyB+LcGDYYTlwgt+RlnVqpgql8BdrmjNOcLpIrifKSI7X5Of8K9t3ct8Zif2zMWNA6pVtl13c5Xzn
	MIFRmicSx/QBZo9TIIqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdo3G-0000000Di2G-2StI;
	Wed, 16 Dec 2026 12:24:10 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdo3E-0000000Di1t-3piV
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 12:24:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3BC4A6186E;
	Wed, 16 Dec 2026 12:24:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 404911F00936;
	Wed, 16 Dec 2026 12:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423847;
	bh=BTBCDMt79Cc41cK9VAXV2AgTZ+Iic6iER51tsKSAt40=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BbyTYWWTz8pVJhu4IkKoD7G8peM9cAUytVP8NSCmmVMwkfqIbKGQqyrxi8oqDxXYA
	 N4IbYwU7coGcwMr02mxlrQD1Z+ZXNo/UOkJH4WlC0anbMqUpTpBid612G52PZIptll
	 IkjabUimaA35qiZwPT79xS8shDgDLeM4qcTOWtb/ccVZ1o6UVMoaKHDQXN67K6Bxzr
	 OFZS9HjUgr7TfQswZNsPKUQUyEK1G4hvU221V0QWSAqe4CWh+tM0tbHAWAXwOgcV03
	 Oi1Kshs/YBSWnh0z6s0be39iRfuTjxmjBnAcutTnAEXiGYlcYKHkYdfD0wPUXTSFXd
	 pdW0y9EeIi2kA==
Message-ID: <sashiko-outbox-273009@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 10/11] nvmet-auth: parse dhchap key from configfs
 attribute
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v9-10-6fa48550137d@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-10-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 12:24:06 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvmet-auth: key_invalidate() in nvmet_auth_update_key()
  breaks active ctrls
- [Low] nvmet-auth: u8 pointer mismatch and duplicate kstrndup() in key
  store
--

commit 40af6df17006df57ad1a2d6613b5d006e9a260ba
Author: Hannes Reinecke <hare@kernel.org>

nvmet-auth: parse dhchap key from configfs attribute

This commit parses DH-HMAC-CHAP keys into struct key objects when written to
configfs instead of storing raw secret strings and creating keys on each
controller setup, and drops the now unused nvme_auth_extract_key().

> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index d505b357d239c..6339ac3731ced 100644
> --- a/drivers/nvme/target/auth.c
> +++ b/drivers/nvme/target/auth.c
> @@ -19,53 +19,62 @@
> =20
>  #include "nvmet.h"
> =20
> +static void nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
> +				 struct key *new_key)
> +{
> +	struct key *old_key =3D NULL;
> +
> +	if (set_ctrl) {
> +		if (host->dhchap_ctrl_key) {
> +			old_key =3D host->dhchap_ctrl_key;
> +			if (key_serial(old_key) =3D=3D key_serial(new_key))
> +				return;
> +		}
> +		host->dhchap_ctrl_key =3D key_get(new_key);
> +	} else {
> +		if (host->dhchap_key) {
> +			old_key =3D host->dhchap_key;
> +			if (key_serial(old_key) =3D=3D key_serial(new_key))
> +				return;
> +		}
> +		host->dhchap_key =3D key_get(new_key);
> +	}
> +	if (old_key) {
> +		pr_debug("%s: invalidated %s key %08x\n", __func__,
> +			 set_ctrl ? "ctrl" : "host", key_serial(old_key));
> +		key_invalidate(old_key);
> +		key_put(old_key);
> +	}
> +}

[Severity: Medium]
Can calling key_invalidate(old_key) here tear down active controllers while=
 a
handshake is in flight or when an I/O queue authenticates?

nvmet_setup_auth() now stores a shared reference to host->dhchap_key and
host->dhchap_ctrl_key directly in ctrl->host_key and ctrl->ctrl_key.  Altho=
ugh
key_invalidate() leaves the key payload intact, it sets KEY_FLAG_INVALIDATE=
D,
which causes key_validate() to return -ENOKEY:

drivers/nvme/common/auth.c:nvme_auth_transform_key() {
    ...
	down_read(&key->sem);
	ret =3D key_validate(key);
	if (ret) {
		pr_warn("%s: key %08x invalidated\n",
			__func__, key_serial(key));
		up_read(&key->sem);
		return ret;
	}
    ...
}

If a generated key is rotated or rewritten via configfs during a running
handshake, nvmet_auth_reply() -> nvmet_auth_host_hash() ->
nvme_auth_transform_key() fails with -ENOKEY, sending DH-HMAC-CHAP_Failure1
and tearing down the controller via nvmet_ctrl_fatal_error().

The same failure hits I/O queue authentications (qid > 0) after key rotation
because nvmet_execute_auth_send() only calls nvmet_setup_auth() when
!req->sq->qid.

Even after commit "nvme-auth: distinguish between generated and
pre-provisioned keys", generated keys are still invalidated here.  Unlinking
the replaced key with key_unlink() instead of calling key_invalidate() would
keep in-flight handshakes working while still freeing the key once the last
controller reference is dropped.

[ ... ]

> diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configf=
s.c
> index ff3a8d74de599..01a7e3bc87881 100644
> --- a/drivers/nvme/target/configfs.c
> +++ b/drivers/nvme/target/configfs.c

[ ... ]

> @@ -2251,9 +2265,19 @@ static ssize_t nvmet_host_dhchap_key_store(struct =
config_item *item,
>  		const char *page, size_t count)
>  {
>  	struct nvmet_host *host =3D to_host(item);
> +	u8 *keydata =3D NULL;
> +	size_t len;
>  	int ret;
> =20
> -	ret =3D nvmet_auth_set_key(host, page, false);
> +	len =3D strcspn(page, "\n");
> +	if (len) {
> +		keydata =3D kstrndup(page, len, GFP_KERNEL);
> +		if (!keydata)
> +			return -ENOMEM;
> +	}
> +
> +	ret =3D nvmet_auth_set_key(host, keydata, false);
> +	kfree_sensitive(keydata);

[Severity: Low]
Should keydata be char * instead of u8 * here and in
nvmet_host_dhchap_ctrl_key_store()?  kstrndup() returns char * and
nvmet_auth_set_key() takes const char *, so using u8 * introduces a pointer
signedness mismatch.

Both store handlers also duplicate the same strcspn(page, "\n") and
kstrndup()/kfree_sensitive() copy, while nvmet_auth_set_key() already runs
strcspn(secret, "\n") before calling nvme_dhchap_psk_create().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v9-0-6fa48550137d@kernel.org?part=3D10

