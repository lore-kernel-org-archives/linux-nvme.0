Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B6C606A335
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2SC6p8Ek;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hq4pXl2b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q9JiVjNqpKZTyUhUHVy6BvmYWQx4RqLVywvCCHsgoIc=; b=2SC6p8Ek3Aorpk
	WX78Un1jMvZGyMF1YNLtCKNYYagfjBCWFZXOhP9YzpVYKnFCEQUOK3W4ePt5A24/sfYZamc0DgUbE
	kYUqJ+dFuga44mmlcofT2bnlhhVEiuvvqJu2uaYez017oJ0mQeLUKV1GFaYuDFzhpUstTvKZTT/CK
	sIP4xgcr/0Zxlh+EkB0fn5/yCRptK2ndjWpHE+4dwlt8fijqejqFqBarehAi7uOQO/nk/3pEvEz3L
	65pUjrN9RG9g+RqnLx97NZ5zJICqsrshNC4mEa4LITpaOympw28e7ufj8j7uMsw/rYM1gQN9deIO1
	YNqdy9wO6NM4QoufO2jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaudZ-000000090Hi-2ikt;
	Tue, 08 Dec 2026 12:49:41 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaudY-000000090HP-0ip6
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:49:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5130E62598;
	Tue,  8 Dec 2026 12:49:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 582A51F0092B;
	Tue,  8 Dec 2026 12:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734179;
	bh=Q9JiVjNqpKZTyUhUHVy6BvmYWQx4RqLVywvCCHsgoIc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hq4pXl2bJ6+KrtRD5WlVyTUsdE616kcf9zTmO32Mj1HwOXq4w/PSbp82+uiEVuW76
	 T/eAOeSsF63VGLgvNWZfO2BkWTPxAxNObD33xO5CryH0JSAaL2EaNL54giKrsoKOtT
	 yv/+Ipw6/KNZrRlZljSYrhl7dBHoi3tvpPLDzK/psfRfFNSVDNyImcxPPhaNqXl+Lz
	 uUGAgFxLRW4p7fVPqeFZ4QF95WIiK/7hUpAjWP6ZGGif3TtBwmcJ1OaM0IXv1IVg28
	 hkUtlzwAYJ5ZBjvVufaPLfI+ZNBoUGFm+DYA3ZrVLUKxYSoXzA0xclWEuCJZ09wCuz
	 MB+n4xZ+dqACg==
Message-ID: <sashiko-outbox-256526@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 11/15] nvme-auth: allow to specify the key by key
 serial
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261208-dhchap-keyring-v4-v8-11-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-11-78b559207d47@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:49:37 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Critical] nvmet-auth: unbalanced up_read() and unlocked key read in
  configfs show
- [High] nvme-auth: uninstantiated or negative key serial causes NULL
  dereference
- [High] nvmet-auth: ERR_PTR dereference via key_serial() in
  nvmet_auth_update_key()
- [Medium] nvme-auth: key reference leak on validation failure in
  nvme_auth_extract_key()
- [Medium] nvme-auth: key_lookup() in nvme_auth_extract_key() skips
  state and LSM checks
--

commit 6bb712b57ecb9fd81acdb8659346dfbc53abd37e
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: allow to specify the key by key serial

This commit updates nvme_auth_extract_key() to check whether the input
string is a positive key serial number and look up that key via
key_lookup() before falling back to key description lookup or key
generation.

> diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
> index 15e72fe8868af..1760182e1d120 100644
> --- a/drivers/nvme/common/auth.c
> +++ b/drivers/nvme/common/auth.c

[ ... ]

> @@ -158,7 +158,18 @@ struct key *nvme_auth_extract_key(const char *input,=
 size_t input_len,
>  				  bool *generated)
>  {
>  	struct key *key;
> -
> +	key_serial_t key_serial;
> +
> +	/* Check if @input is a key serial */
> +	if (!kstrtos32(input, 0, &key_serial) && key_serial > 0) {
> +		key =3D key_lookup(key_serial);
> +		if (!IS_ERR(key)) {
> +			if (!nvme_dhchap_validate_key(key)) {
> +				*generated =3D false;
> +				return key;
> +			}
> +		}
> +	}
>  	/* Check if @input is a key description */
>  	key =3D nvme_dhchap_psk_lookup(input);
>  	if (!IS_ERR(key)) {

[Severity: Medium]
Does this leak the key reference when nvme_dhchap_validate_key() fails?

key_lookup() increments key->usage, and nvme_dhchap_validate_key() does not
release it.  If a non-dhchap key serial or a revoked key is passed, executi=
on
falls through and overwrites key without calling key_put(key), permanently
pinning the key and its quota.

Falling through to nvme_dhchap_psk_create() also masks the validation error
(such as -EKEYREVOKED or -EKEYEXPIRED) behind -EINVAL.

[Severity: High]
Can key_lookup() return an uninstantiated or negatively instantiated dhchap
key here and cause a NULL pointer dereference during authentication?

nvme_dhchap_validate_key() only calls key_validate() and checks key->type,
neither of which checks key_is_positive(key).  If a request_key("dhchap", .=
..)
upcall fails, key_reject_and_link() leaves a negative key in key_serial_tree
with a future expiry and a NULL payload, which passes validation.

When authentication later runs nvme_auth_transform_key(), user_read()
dereferences upayload->datalen on that NULL payload.  Checking
key_is_positive(key) in nvme_dhchap_validate_key() would reject these keys
and provide the acquire barrier pairing with mark_key_instantiated().

[Severity: Medium]
Should the key_lookup() path also enforce LSM permission checks in addition
to verifying positive key instantiation?

Unlike nvme_dhchap_psk_lookup(), which goes through keyring_search() and
key_task_permission(), raw key_lookup() bypasses security_key_permission()
and does not wait for or verify positive instantiation (allowing a negative
dhchap key to crash user_read() in nvme_auth_transform_key()).

Because the .nvme keyring is not linked into process keyrings,
lookup_user_key() is not a drop-in replacement; checking key_is_positive(ke=
y)
and calling security_key_permission() or key_task_permission() with
KEY_NEED_SEARCH would match the existing description lookup path.

[Severity: High]
In nvmet_auth_update_key(), introduced earlier in this series by commit
"nvmet-auth: parse dhchap key from configfs attribute", does the IS_ERR(key)
path dereference an ERR_PTR via key_serial()?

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

key_serial() only guards against NULL, so passing ERR_PTR(-ENOKEY) when the
old key has been reclaimed before updating or clearing the host key causes a
kernel oops.  This should log old_key_id instead.

[Severity: Critical]
In nvmet_host_dhchap_key_show() and nvmet_host_dhchap_ctrl_key_show(),
introduced earlier in this series by commit "nvmet-auth: parse dhchap key
from configfs attribute", does reading either attribute call
key->type->read() unlocked and perform an unbalanced up_read(&key->sem)?

drivers/nvme/target/configfs.c:nvmet_host_dhchap_key_show() {
    ...
		if (nvme_dhchap_validate_key(key))
			ret =3D sprintf(page, "<invalid>\n");
		else if (host->dhchap_key_generated) {
			ret =3D key->type->read(key, page, PAGE_SIZE);
			if (ret > 0) {
				page[ret] =3D '\n';
				ret++;
			}
		} else
			ret =3D scnprintf(page, PAGE_SIZE,
					"%s\n", key->description);
		up_read(&key->sem);
		key_put(key);
    ...
}

nvme_dhchap_validate_key() releases key->sem before returning, and neither
show function calls down_read(&key->sem).  Because CONFIGFS_ATTR() makes
these attributes world-readable, any unprivileged local user reading them
corrupts key->sem via the unbalanced up_read().

When the key was generated, key->type->read() also calls
user_key_payload_locked(key) without holding key->sem, racing with
user_update() or user_revoke() and risking a use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dhchap-key=
ring-v4-v8-0-78b559207d47@kernel.org?part=3D11

