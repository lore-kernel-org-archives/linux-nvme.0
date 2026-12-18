Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A238606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 09:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rXnTbC4R;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnOE770r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=b+Fv7dGCymYGoyLmTrckVUTtuQGf/ooOUlHd2EQAh4c=; b=rXnTbC4R9UT13t
	7hEYp13QTClkjLviN02+LFqH3i3Aq7T9y4tp62dRECq1kHQgFDkh6GWB5fJFjAS2dG/Xo7HqQnm8W
	523DcxkLiIOWU9ZHI80dv7K0SzqDzfDidLb9TfU+DK2Nc1N59qsuG9kZf7BGfjaVjJFZjATueuhbt
	34dyiJ4hKTNRQ1MGitG4aQXDG7Nmx8lEJjn9AAbbd51atX7hHtsZpV/N+wRib8p5Jr4AsIrlK0n/n
	eJjVM9iXLdDWzZS3B1O/J0CuOetmAD1zjjrisRNBldIfxpcvC4t3getP9llGal6FfoBYplcYxb9gI
	8r8ECoSGrEzH2eY81L0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUdS-00000001tUK-20VD;
	Fri, 18 Dec 2026 09:52:22 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUdL-00000001tTA-4AXP
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 09:52:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0448D43869;
	Fri, 18 Dec 2026 09:52:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 251611F000D9;
	Fri, 18 Dec 2026 09:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587534;
	bh=b+Fv7dGCymYGoyLmTrckVUTtuQGf/ooOUlHd2EQAh4c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MnOE770rlxwsUXZLiMD8Og/QjyXI9ROKTnr6WZz/ixeQn5oqkltkHn8sBaNYl4Xxu
	 UdRki6KAtn969Nx9642LEVwMf/QGHdDDfgwhUMM6v+lacgHRuleeVCh1V4D3hTMQMc
	 NmABVXd2w6vDE9ul+RmqpNUQXZXe8S2Zjbp+og+C0S5KlIB2kYWy8FM3IRspE1nW8R
	 +gZYoY38mRf71stN+LF9h+EXWIu4vw+SIx+TYreL+pJ2Btf/1nk51uvxIas8hiasds
	 4ulRq1JqNvliVAVzWWEzvks/3NKoT1Vy+ZfWAD2nbiah5Z2g7Q3YJ6ZVdXuTn0t0n0
	 8l3+mhMbu5qxQ==
Message-ID: <sashiko-outbox-277236@kernel.org>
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
In-Reply-To: <20261218-dhchap-keyring-v4-v10-10-12bb3090bc9a@kernel.org>
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-10-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:52:13 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvmet-auth: key_invalidate() in nvmet_auth_update_key()
  breaks active ctrls
- [Medium] nvme-keyring: nvme_dhchap_psk_create() logs uninitialized
  keyref on error
--

commit 07e572ee0405125c0972ee395c9a4be217c57e44
Author: Hannes Reinecke <hare@kernel.org>

nvmet-auth: parse dhchap key from configfs attribute

This commit parses DH-HMAC-CHAP keys into struct key objects when written
to configfs, holds shared references on controllers instead of re-parsing
raw secrets, and removes the now unused nvme_auth_extract_key() helper.

> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index 6457ad2adfa0f..6339ac3731ced 100644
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
Does calling key_invalidate(old_key) here break active controllers that
still share a reference to old_key?

nvmet_setup_auth() now shares host->dhchap_key and host->dhchap_ctrl_key
with ctrl->host_key and ctrl->ctrl_key via key_get().  Once
key_invalidate() sets KEY_FLAG_INVALIDATED during a configfs key rotation,
any in-flight handshake or I/O queue authentication (where
nvmet_execute_auth_send() does not refresh controller keys on qid > 0) hits
nvme_auth_transform_key() -> nvme_dhchap_validate_key() -> key_validate(),
which fails with -ENOKEY and triggers nvmet_ctrl_fatal_error().

This breaks the soft-state re-authentication behavior documented in
nvmet_host_dhchap_key_store().  Since nvme_dhchap_psk_create() creates
unlinked keys, key_put() already schedules garbage collection once the last
reference is dropped, so dropping key_invalidate() here should suffice.

[ ... ]

> +	len =3D strcspn(secret, "\n");
> +	key =3D nvme_dhchap_psk_create(secret, len);
> +	if (IS_ERR(key)) {
> +		pr_debug("%s: invalid key specification\n", __func__);
> +		return PTR_ERR(key);
>  	}

[Severity: Medium]
Can nvme_dhchap_psk_create() read an uninitialized stack variable when a
malformed key is written to configfs?

In commit "nvme-keyring: add 'dhchap' key type", nvme_dhchap_psk_create()
declares keyref without initializing it and passes PTR_ERR(keyref) to
pr_warn() on both error paths:

drivers/nvme/common/keytype-dhchap.c:nvme_dhchap_psk_create() {
	key_ref_t keyref;
	...
	if (IS_ERR(key)) {
		pr_warn("failed to create dhchap psk '%s', error %ld\n",
			description, PTR_ERR(keyref));
	...
	ret =3D key_instantiate_and_link(key, data, data_len, NULL, NULL);
	if (ret < 0) {
		pr_warn("instantiate dhchap psk '%s' failed, error %ld\n",
			description, PTR_ERR(keyref));
}

Writing an invalid key string to dhchap_key or dhchap_ctrl_key hits the
key_instantiate_and_link() failure path, logging a bogus error number and
leaking an uninitialized stack word to dmesg instead of logging
PTR_ERR(key) and ret.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v10-0-12bb3090bc9a@kernel.org?part=3D10

