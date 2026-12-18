Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF33606A331
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 09:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2vXjegeB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hul2Mzk+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RZoPd+EUdHCw13WpTcxgrTUs3cEfe3FsqpqJyF1hUlY=; b=2vXjegeB/2Y5Tl
	f7MDYDUxaKGOeUreRj+AVzYmiyr9X4E64n3qUutnmgJc6D2RRpP3cQCsqs7Hul5Lb1DYLAylz+7qO
	uf9p3h228vzKJt/d102MBPPoG9J52Kqv/vbNPIpY101Vr0QCzZEr1vTo6uyyftAbzHgOsIIyHFYpz
	NVQ0/3kqwxq7Tuic9d1m2GbNUB9ZdDPw1rGH3zx6AufYuQFOxYFXkRTrWKNUvdF1Is0KM6Q2eYD6e
	1hStlXsDYGWoLGIK2zNDQsh4FA5d3goC3zyRycKVllEraBUaaVSPwwA0nLeeYl2ElgojRsWiC36/j
	K5aQPp5Dt8pVq2K7A14g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUfP-00000001tw3-0orx;
	Fri, 18 Dec 2026 09:54:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUfD-00000001ttM-3Gfz
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 09:54:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 422B145A06;
	Fri, 18 Dec 2026 09:54:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FC531F000D9;
	Fri, 18 Dec 2026 09:54:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587651;
	bh=RZoPd+EUdHCw13WpTcxgrTUs3cEfe3FsqpqJyF1hUlY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hul2Mzk+UbQUK8Pip4oxv6GHSMAp90BDERXi5BvriKFNQoprWdg4qwNszvdAs2wBJ
	 PzTg43pGMr+TSsx+7ZFCSQ3g9rIGShYGNU4a9pu9xAm/l0RVogmgbI4yuFRrNVCxwa
	 v/8gKlui0b4UrFfBhuONFzxEH5ody/Wr4D1IWJEMJ/hoHdM6/ruzSqA1UwVIRI0poH
	 I4c0xpvxhXLJax6HE/7BiyJ/ldkiSfuOnc/1Ba8ClbQQ2qFaPb31boYSwNLFyefLKE
	 XaIZggGvgzdZdZlw3+mEn9+UN6mS1I5PdOtMuoLtV6BWWeVSS8iHY8xzviYOnygcxG
	 96IqoK0yiV7cA==
Message-ID: <sashiko-outbox-277244@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 11/11] nvme-auth: distinguish between generated and
 pre-provisioned keys
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org, "Martin
 Belanger" <martin.nvme.dev@gmail.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-11-12bb3090bc9a@kernel.org>
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-11-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:54:10 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] nvmet-auth: unsynchronized ctrl key release in
  nvmet_setup_auth() causes UAF
- [Medium] nvme-keyring: uninitialized keyref logged in
  nvme_dhchap_psk_create()
- [Medium] nvmet-auth: key_invalidate() in nvmet_auth_update_key()
  breaks active auth
- [Low] nvme-auth: target configfs key serial ABI undocumented and
  format inconsistent
- [Low] nvmet-auth: nvmet_setup_auth() returns 0 after clearing keys on
  re-auth
--

commit 0a81bcf41d967d2d98da20d184f9d26816697ff8
Author: Hannes Reinecke <hare@kernel.org>

nvme-auth: distinguish between generated and pre-provisioned keys

This commit adds tracking to distinguish auto-generated DH-HMAC-CHAP keys
from pre-provisioned keyring keys on both the NVMe host and target,
preventing pre-provisioned keys from being invalidated and adding sysfs and
fabrics options to manage them.

[ ... ]

> diff --git a/drivers/nvme/common/keytype-dhchap.c b/drivers/nvme/common/k=
eytype-dhchap.c
> index 04162c913d341..1df9bc5d07376 100644
> --- a/drivers/nvme/common/keytype-dhchap.c
> +++ b/drivers/nvme/common/keytype-dhchap.c
> @@ -293,6 +293,39 @@ struct key *nvme_dhchap_psk_create(const char *data,=
 size_t data_len)
>  }
>  EXPORT_SYMBOL_GPL(nvme_dhchap_psk_create);

[Severity: Medium]
Does nvme_dhchap_psk_create() (added earlier in this series in commit
"nvme-keyring: add 'dhchap' key type") log an uninitialized stack variable
keyref on both error paths?

drivers/nvme/common/keytype-dhchap.c:nvme_dhchap_psk_create() {
	...
	key_ref_t keyref;
	...
	if (IS_ERR(key)) {
		pr_warn("failed to create dhchap psk '%s', error %ld\n",
			description, PTR_ERR(keyref));
		goto out_free;
	}
	ret =3D key_instantiate_and_link(key, data, data_len, NULL, NULL);
	if (ret < 0) {
		pr_warn("instantiate dhchap psk '%s' failed, error %ld\n",
			description, PTR_ERR(keyref));
	...
}

keyref is never assigned, so any malformed DHHC-1 secret passed through
nvmf_parse_options() or nvmet_auth_set_key() logs garbage from the kernel
stack instead of PTR_ERR(key) or ret, and can break builds with
CONFIG_WERROR=3Dy.

[ ... ]

> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index 6339ac3731ced..64f65b951cc18 100644
> --- a/drivers/nvme/target/auth.c
> +++ b/drivers/nvme/target/auth.c
> @@ -20,59 +20,82 @@
>  #include "nvmet.h"
> =20
>  static void nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
> -				 struct key *new_key)
> +				  struct key *new_key, bool new_generated)
>  {
>  	struct key *old_key =3D NULL;
> +	bool old_generated =3D false;

[ ... ]

>  	if (old_key) {
> -		pr_debug("%s: invalidated %s key %08x\n", __func__,
> -			 set_ctrl ? "ctrl" : "host", key_serial(old_key));
> -		key_invalidate(old_key);
> +		/*
> +		 * Generated keys are private to this host and can be
> +		 * invalidated; pre-provisioned keys must not be modified,
> +		 * we just drop our reference.
> +		 */
> +		if (old_generated) {
> +			pr_debug("%s: invalidate %s key %08x\n", __func__,
> +				 set_ctrl ? "ctrl" : "host",
> +				 key_serial(old_key));
> +			key_invalidate(old_key);
> +		}
>  		key_put(old_key);
>  	}
>  }

[Severity: Medium]
Does calling key_invalidate(old_key) here abort in-progress and I/O queue
authentications on connected controllers, contradicting the commit message?

nvmet_setup_auth() pins host->dhchap_key and host->dhchap_ctrl_key into
ctrl->host_key and ctrl->ctrl_key, so connected controllers share the same
struct key.  When configfs updates or clears a generated key,
key_invalidate(old_key) sets KEY_FLAG_INVALIDATED immediately, causing
key_validate() in nvme_auth_transform_key() to return -ENOKEY for any
in-progress REPLY/SUCCESS1 handshake or subsequent I/O queue authentication
(since nvmet_execute_auth_send() only refreshes ctrl keys on qid 0).

Because generated keys have permission 0 and are not linked into any
keyring, dropping the reference with key_put(old_key) alone lets active
authentications finish and frees the key once the last controller drops it.

[ ... ]

> @@ -194,6 +217,10 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct =
nvmet_sq *sq, bool reset)
> =20
>  	if (!host->dhchap_key) {
>  		pr_debug("No authentication provided\n");
> +		key_put(ctrl->host_key);
> +		ctrl->host_key =3D NULL;
> +		key_put(ctrl->ctrl_key);
> +		ctrl->ctrl_key =3D NULL;
>  		goto out_unlock;
>  	}

[Severity: High]
Can releasing ctrl->host_key and ctrl->ctrl_key here cause a use-after-free
with concurrent I/O queue authentication?

nvmet_execute_auth_send() calls nvmet_setup_auth() on qid 0 holding only
sq0->auth_lock and shared nvmet_config_sem, while I/O queues (qid >=3D 1) r=
un
nvmet_auth_host_hash() and nvmet_auth_ctrl_hash() under their own
sqN->auth_lock and pass bare ctrl->host_key or ctrl->ctrl_key to sleeping
nvme_auth_transform_key() without taking key_get().

CPU0 (qid 0 AUTH_SEND NEGOTIATE)    CPU1 (qid >=3D 1 AUTH_SEND REPLY)
nvmet_execute_auth_send()           nvmet_execute_auth_send()
  mutex_lock(&sq0->auth_lock)         mutex_lock(&sqN->auth_lock)
  nvmet_setup_auth(ctrl, sq0, true)   nvmet_auth_reply()
    down_read(&nvmet_config_sem)        nvmet_auth_host_hash()
                                          nvme_auth_transform_key(
                                            ctrl->host_key, ...)
    key_put(ctrl->host_key)
    ctrl->host_key =3D NULL
    /* key_gc frees struct key */
                                            down_read(&key->sem)
                                              <-- use-after-free

Once configfs drops host->dhchap_key (or rotates it), ctrl->host_key holds
the last reference, so a remote peer sending concurrent auth commands on
qid 0 and an I/O queue can trigger a use-after-free on key->sem in both
this clearing path and the key replacement path later in nvmet_setup_auth().
Protecting ctrl->host_key and ctrl->ctrl_key updates and taking a key
reference under a controller-wide lock would prevent this.

[Severity: Low]
Should this branch return a DH-HMAC-CHAP failure status instead of 0 when
reset is true?

When host->dhchap_key has been cleared in configfs and the host triggers
re-authentication on qid 0, nvmet_setup_auth() clears ctrl->host_key and
returns 0.  nvmet_execute_auth_send() then skips the FAILURE1 error path
and proceeds through CHALLENGE only to fail unconditionally in
nvmet_auth_reply() with NVME_AUTH_DHCHAP_FAILURE_FAILED.

[ ... ]

> diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configf=
s.c
> index dc99478f8c0d1..3137d701420ea 100644
> --- a/drivers/nvme/target/configfs.c
> +++ b/drivers/nvme/target/configfs.c
> @@ -2248,11 +2248,15 @@ static ssize_t nvmet_host_dhchap_key_show(struct =
config_item *item,
>  	down_read(&key->sem);
>  	ret =3D nvme_dhchap_validate_key(key);
>  	if (!ret) {
> -		ret =3D key->type->read(key, page, PAGE_SIZE);
> -		if (ret > 0) {
> -			page[ret] =3D '\n';
> -			ret++;
> -		}
> +		if (host->dhchap_key_generated) {
> +			ret =3D key->type->read(key, page, PAGE_SIZE);
> +			if (ret > 0) {
> +				page[ret] =3D '\n';
> +				ret++;
> +			}
> +		} else
> +			ret =3D scnprintf(page, PAGE_SIZE,
> +					"%d\n", key_serial(key));
>  	}
>  	up_read(&key->sem);
>  	key_put(key);

[Severity: Low]
Should nvmet_host_dhchap_key_show() and nvmet_host_dhchap_ctrl_key_show()
format pre-provisioned key serials as "0x%08x\n" to match host sysfs
(dhchap_secret, dhchap_ctrl_secret, kxchap_host_key, kxchap_ctrl_key)
rather than decimal "%d\n"?

Also, Documentation/ABI/stable/configfs-nvmet still documents
/config/nvmet/hosts/HOSTNQN/dhchap_key and dhchap_ctrl_key as only
accepting "DHHC-1:" strings and does not cover the new numeric key serial
input or read-back behavior.  The commit message also omits the new
kxchap_host_key=3D and kxchap_ctrl_key=3D fabrics connect options, the host
sysfs hex serial read-back, and the target configfs key serial ABI changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dhchap-key=
ring-v4-v10-0-12bb3090bc9a@kernel.org?part=3D11

