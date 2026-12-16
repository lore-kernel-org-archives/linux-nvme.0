Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C79606A320
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 12:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y+1gqj6V;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9hkeTFv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/Kzqu6TxvnbMzTyns1w4rVr4vuyN1oKfYNLFkAiv9M4=; b=Y+1gqj6VgtXUK8
	nbwODm56oy6UMHnkS+AhWBWOmOkC7tRQej1Bkx0YIMS23a6ONY+oIQ6UBdATNzJxI8vu3KJAm1743
	6mquEYfAmpKyURAFHC0VbQ3azHSNrd/eR2sJiNaV9SuwPFiJSMVc0TEy2Sn1ligcIv+tsN4D+RoSc
	rsrrIUxnZuSfXjjra4nVZglnTvuQ7Xn/+gS9bTvWK230jhJ0rTWScu/d/m69wkYoPE4p62nv88CR2
	WpnnH7FNDPWqhKQM96HyWXtOJxCB+Rg9ulgP/hlQNJTH0WiDPkqT0RRwkkXJoXikmDK5C2XbNxxwo
	ogwzB4pGbPfiVaMZpsdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdo0x-0000000DhUi-02cc;
	Wed, 16 Dec 2026 12:21:47 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdo0v-0000000DhTk-05UP
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 12:21:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5DB566146D;
	Wed, 16 Dec 2026 12:21:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AFDD1F01562;
	Wed, 16 Dec 2026 12:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423704;
	bh=/Kzqu6TxvnbMzTyns1w4rVr4vuyN1oKfYNLFkAiv9M4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B9hkeTFvj3gPESG3QZsVi4qjWrOhVx1vYd6jb6KVARZAMi9R2dxfQWbSGCPLoWRpQ
	 o/EYpISsJcaSfPfuLkdFuhVS8lrtaMKQAbT6+O3QXMHQtr4mq+hhrFu4RgdI1QpkYI
	 JBmqoDx63XW6FQZO9Wj18XgVWa1t3LPVXhEqR81mnwIV6k+CoK96X5PBUtEl95rpZm
	 01wAtqg4Lpo4z9NlUF694bDZ+VRavTaxbOQeEG7k31a7lU5uyCIjvwWOCiVAznRRMQ
	 ffa8w1EN+Xejc2GJv5qqNe/9aPHkYVZfHAw/Cn9WIPEywVrfPYGO+V9lQPkZye35EM
	 T6c/Mpman2FGg==
Message-ID: <sashiko-outbox-273008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 09/11] nvme: parse dhchap keys during option parsing
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v9-9-6fa48550137d@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-9-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 12:21:42 +0000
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
- [Medium] nvme: nvme_auth_init_ctrl() discards ctrl_key validation
  error code
- [Low] nvme: nvme_dhchap_validate_key() kernel-doc documents inverted
  return
- [Low] nvme: sysfs-nvme omits kxchap hex format and dhchap_secret key
  errors
--

commit 68810fdab466fc2e91b0a545a14fd2019f474213
Author: Hannes Reinecke <hare@kernel.org>

nvme: parse dhchap keys during option parsing

This commit parses DH-HMAC-CHAP secrets into 'dhchap' keys during fabrics
option parsing, stores key references in nvmf_ctrl_options, and adds the
kxchap_host_key and kxchap_ctrl_key sysfs attributes.

> diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stab=
le/sysfs-nvme
> index 1826df9161d24..764c181ba2c67 100644
> --- a/Documentation/ABI/stable/sysfs-nvme
> +++ b/Documentation/ABI/stable/sysfs-nvme
> @@ -183,6 +183,24 @@ Description:
>  		Only available when CONFIG_NVME_HOST_AUTH is enabled and
>  		for fabrics controllers.
> =20
> +What:		/sys/class/nvme/nvmeX/kxchap_host_key
> +What:		/sys/class/nvme/nvmeX/kxchap_ctrl_key
> +Date:		December 2026
> +KernelVersion:	7.4
> +Contact:	Hannes Reinecke <hare@suse.de>
> +Description:
> +		kxchap_host_key: Shows the key serial of the key containing
> +		the DH-HMAC-CHAP secret for this controller.
> +		Reading returns "none" if not set or an error code
> +		if the key is invalidated.
> +
> +		kxchap_ctrl_key: Shows the key serial of the key containing
> +		the DH-HMAC-CHAP controller secret for bidirectional authentication.
> +		Same format as dhchap_key.
> +
> +		Only available when CONFIG_NVME_HOST_AUTH is enabled and
> +		for fabrics controllers.

[Severity: Low]
Should this ABI entry specify that kxchap_host_key and kxchap_ctrl_key
format the key serial as 8-digit lowercase hex without a 0x prefix?
kxchap_host_key_show() and kxchap_ctrl_key_show() print the serial with
"%08x\n", unlike the adjacent tls_key entry which explicitly notes hex
formatting.

Also, dhchap_secret_show() and dhchap_ctrl_secret_show() now validate the
key via nvme_dhchap_validate_key() and fail reads with a negative error
code when the key is invalid, revoked, or expired, which is not yet
documented in the dhchap_secret / dhchap_ctrl_secret ABI entry.

[ ... ]

> diff --git a/drivers/nvme/common/keytype_dhchap.c b/drivers/nvme/common/k=
eytype_dhchap.c
> index 9faf54524027a..9f8dc6e804183 100644
> --- a/drivers/nvme/common/keytype_dhchap.c
> +++ b/drivers/nvme/common/keytype_dhchap.c
> @@ -267,20 +267,27 @@ static struct key_type nvme_dhchap_psk_key_type =3D=
 {
>  	.read           =3D nvme_dhchap_psk_read,
>  };
> =20
> +/**
> + * nvme_dhchap_validate_key - validate a DH-HMAC-CHAP key
> + * @key: key to validate
> + *
> + * Checks if @key is safe to use and a valid DH-HMAC-CHAP key.
> + * @key must be locked when calling this function.
> + *
> + * Returns: %true if @key is valid %false otherwise.
> + */
>  int nvme_dhchap_validate_key(struct key *key)
>  {
>  	int ret;
> =20
>  	if (!key)
>  		return -ENOKEY;
> -	down_read(&key->sem);
>  	if (key_is_negative(key))
>  		ret =3D -EKEYREVOKED;
>  	else
>  		ret =3D key_validate(key);
>  	if (!ret && key->type !=3D &nvme_dhchap_psk_key_type)
>  		ret =3D -EKEYREJECTED;
> -	up_read(&key->sem);
>  	return ret;
>  }

[Severity: Low]
Does the kernel-doc return description invert the actual return contract
of nvme_dhchap_validate_key()?  The function returns 0 when @key is valid
and a negative errno (-ENOKEY, -EKEYREVOKED, -EKEYEXPIRED, or
-EKEYREJECTED) otherwise, which is the opposite of %true/%false in C.

[ ... ]

> diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
> index ebb5031ca5c36..4ade36dbfacc5 100644
> --- a/drivers/nvme/host/auth.c
> +++ b/drivers/nvme/host/auth.c

[ ... ]

> +	host_key =3D key_get(ctrl->opts->dhchap_key);
> +	down_read(&host_key->sem);
> +	ret =3D nvme_dhchap_validate_key(host_key);
> +	up_read(&host_key->sem);
> +	if (ret) {
> +		key_put(host_key);
> +		pr_warn("dhchap host key %08x invalid\n",
> +			key_serial(ctrl->opts->dhchap_key));
>  		return ret;
>  	}
> =20
> -	ctrl->ctrl_key =3D nvme_auth_extract_key(ctrl->opts->dhchap_ctrl_secret,
> -				strlen(ctrl->opts->dhchap_ctrl_secret));
> -	if (IS_ERR(ctrl->ctrl_key)) {
> -		ret =3D PTR_ERR(ctrl->ctrl_key);
> -		ctrl->ctrl_key =3D NULL;
> -		goto err_free_dhchap_secret;
> +	if (ctrl->opts->dhchap_ctrl_key) {
> +		ctrl_key =3D key_get(ctrl->opts->dhchap_ctrl_key);
> +		down_read(&ctrl_key->sem);
> +		ret =3D nvme_dhchap_validate_key(ctrl_key);
> +		up_read(&ctrl_key->sem);
> +		if (ret) {
> +			key_put(ctrl_key);
> +			key_put(host_key);
> +			pr_warn("dhchap ctrl key %08x invalid\n",
> +				key_serial(ctrl->opts->dhchap_ctrl_key));
> +			return -EKEYREVOKED;
> +		}
>  	}

[Severity: Medium]
Is -EKEYREVOKED intentionally hardcoded here instead of returning ret?
nvme_dhchap_validate_key() can return -EKEYREJECTED, -EKEYEXPIRED, or
-ENOKEY in addition to -EKEYREVOKED, and the host_key check right above
propagates ret directly to callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v9-0-6fa48550137d@kernel.org?part=3D9

