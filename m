Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7056A606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 18:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ad3IZ+cA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UzupO9Df
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DUubqEcdYcg0r/e/QKtTTbeXkIbSTSZmqsIh8HUGg3k=; b=ad3IZ+cAobqo22
	17/rFLliftzAUYogadS0UtMTDBdhvsB6zPGXrtZ54EGEaSdCSsbYxER1uPo+nlS6Ti8X0HRGqQl1I
	YdEVw5EvoTxe7B+jtvfwLPywNB1dFLKqBuvBBKyIoUikc6hodNpGM4bIb0hWJRzEDpg4DlVD2qHRm
	LGjNxVZcNBKBLisoJ+VLJ4tOE7b+L2694M32gdZRLb5sbp6hMTF7holQFGlP13CTh0Orl1Bu9bgRm
	a1mvj54xAsIUmdXXD8qkW04di3vaqDDpsK9yHxV9/L8N1G3O+o014Atz4yIlE19Rb2H0PG88mGwoG
	73g1DgFAJO0SRoHXP/oQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRa0-00000003OsZ-31zT;
	Sat, 12 Dec 2026 18:12:20 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRZy-00000003OsQ-1N1W
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 18:12:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8994661819;
	Sat, 12 Dec 2026 18:12:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 303801F01562;
	Sat, 12 Dec 2026 18:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099137;
	bh=DUubqEcdYcg0r/e/QKtTTbeXkIbSTSZmqsIh8HUGg3k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UzupO9DfZ13EkDjQU+FHGmFLEbjhhNHI79WMGIyqgn2b+pWROQ7YR37Dj3SUuOLIS
	 BC/QVBzy+oiVhpTQHEKQp6j8RS6us76ENGT27NUnCdrtjO9ljgwzTTUlrFn7f5hI6D
	 aEGM39Oyz2YvP1iWhhjEGwRJLGbxaUf2CytcmtZEwNjQAkSwWmDrWX+Bma6WTPfQUV
	 vR7WpLrLmryk0hvkHkVb8+XAPK6jWwBecCSngldGt6ObjuVn9Qsg748reNdxxChz86
	 RVwpfoJjMJKyuqPlVFQQmxFyk6ZDMdKyT2gYoEjgWf1JeHfV93yLyPMNAWFTO3G5//
	 6jdGOEZRsNA1Q==
Message-ID: <sashiko-outbox-265858@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet-auth: generate a DH key pair for each transaction
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261212175856.36822-1-bugs@stellman-greene.com>
References: <20261212175856.36822-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 18:12:16 +0000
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] nvmet-auth: premature DH keygen and missing cleanup in
  nvmet_auth_challenge()
- [Medium] nvmet-auth: unsynchronized ctrl->dh_gid races with per-SQ DH
  state
- [Low] nvmet-auth: missing Fixes trailer for controller-wide DH key
  reuse fix
- [Low] nvmet-auth: incomplete error cleanup in
  nvmet_auth_ctrl_sesskey()
- [Low] nvmet-auth: nvmet_auth_expired_work() retains DH keypair on
  timeout
--

commit a44bf4308cd46f6f84614dca9ee311aceb7b8349
Author: Andrew Stellman <astellman@stellman-greene.com>

> nvmet-auth: generate a DH key pair for each transaction
>
> nvmet_setup_dhgroup() generates a DH key pair when the controller is set
> up, so nvmet_auth_challenge() uses the same DH value for every
> authentication transaction on that controller. Generate a new key pair
> in nvmet_auth_challenge() for each Challenge and free it after
> nvmet_auth_ctrl_sesskey() derives the session key. This moves the cost
> of generating the key pair from controller setup to each Challenge.
>
> The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
> Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
>
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>

[Severity: Low]
This looks like a bug fix for controller-wide DH key reuse.  Should this
include:

  Fixes: 7a277c37d352 ("nvmet-auth: Diffie-Hellman key exchange support")

> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index 3cbe90a432efa..c48d4ffa6c634 100644
> --- a/drivers/nvme/target/auth.c
> +++ b/drivers/nvme/target/auth.c
> @@ -57,22 +57,14 @@ int nvmet_auth_set_key(struct nvmet_host *host, const=
 char *secret,
>  int nvmet_setup_dhgroup(struct nvmet_ctrl *ctrl, u8 dhgroup_id)
>  {
>  	const char *dhgroup_kpp;
> -	int ret =3D 0;
> +	struct crypto_kpp *dh_tfm;
> =20
>  	pr_debug("%s: ctrl %d selecting dhgroup %d\n",
>  		 __func__, ctrl->cntlid, dhgroup_id);
> =20
> -	if (ctrl->dh_tfm) {
> -		if (ctrl->dh_gid =3D=3D dhgroup_id) {
> -			pr_debug("%s: ctrl %d reuse existing DH group %d\n",
> -				 __func__, ctrl->cntlid, dhgroup_id);
> -			return 0;
> -		}
> -		crypto_free_kpp(ctrl->dh_tfm);
> -		ctrl->dh_tfm =3D NULL;
> -		ctrl->dh_gid =3D 0;
> -	}
> -
> +	if (ctrl->dh_gid =3D=3D dhgroup_id)
> +		return 0;
> +	ctrl->dh_gid =3D NVME_AUTH_DHGROUP_NULL;
>  	if (dhgroup_id =3D=3D NVME_AUTH_DHGROUP_NULL)
>  		return 0;

[ ... ]

> +	dh_tfm =3D crypto_alloc_kpp(dhgroup_kpp, 0, 0);
> +	if (IS_ERR(dh_tfm))
> +		return PTR_ERR(dh_tfm);
> +	crypto_free_kpp(dh_tfm);
> +	ctrl->dh_gid =3D dhgroup_id;
> +	return 0;
>  }

[Severity: Medium]
Can unsynchronized updates to ctrl->dh_gid race with the new per-SQ DH
state across queues?

When host->dhchap_dhgroup_id changes via configfs, admin queue
re-authentication calls nvmet_setup_dhgroup() under only qid 0's
sq->auth_lock, transiently clearing ctrl->dh_gid to
NVME_AUTH_DHGROUP_NULL before sleeping in crypto_alloc_kpp().

Meanwhile, an I/O queue holds only its own sq->auth_lock.  Because
nvmet_auth_reply() now checks per-SQ req->sq->dhchap_tfm while
nvmet_auth_host_hash() and nvmet_auth_ctrl_hash() still check shared
ctrl->dh_gid, the two can diverge:

CPU0 (qid 0, auth_lock)           CPU1 (qid > 0, auth_lock)
nvmet_execute_auth_send()
  nvmet_setup_auth()
    nvmet_setup_dhgroup()
      ctrl->dh_gid =3D 0
                                  nvmet_auth_challenge()
                                    nvmet_auth_sq_gen_dhkey()
                                      ctrl->dh_gid =3D=3D 0 -> skip DH
      crypto_alloc_kpp()
      ctrl->dh_gid =3D dhgroup_id
                                  nvmet_auth_reply()
                                    sq->dhchap_tfm =3D=3D NULL -> ok
                                    nvmet_auth_host_hash()
                                      ctrl->dh_gid !=3D 0
                                      nvme_auth_augmented_challenge(
                                        ..., skey=3DNULL, 0, ...)
                                        <-- NULL/0 HMAC key

In __hmac_sha256_preparekey(), this passes a NULL source pointer to
memcpy() and computes the HMAC with an all-zero key.  Conversely, if
ctrl->dh_gid becomes NVME_AUTH_DHGROUP_NULL after Challenge, hash
computation skips challenge augmentation.

nvmet_auth_sq_gen_dhkey() and nvmet_auth_challenge() also read
ctrl->dh_gid multiple times without caching, so a concurrent change can
pass "null" to crypto_alloc_kpp() (-ENOENT) or send a data->dhgid that
does not match sq->dhchap_pubkey.

Snapshotting the negotiated dh_gid onto struct nvmet_sq during
negotiation (with synchronized access to ctrl->dh_gid) and using that
per-SQ field across challenge, reply, and hash helpers would keep
per-transaction state consistent.

[ ... ]

> @@ -218,6 +227,7 @@ void nvmet_auth_sq_free(struct nvmet_sq *sq)
>  	kfree(sq->dhchap_skey);
>  	sq->dhchap_skey =3D NULL;
>  	sq->dhchap_skey_len =3D 0;
> +	nvmet_auth_sq_free_dhkey(sq);
>  }

[Severity: Low]
Does nvmet_auth_expired_work() leave the new per-SQ DH keypair allocated
when an authentication transaction times out?

When a transaction expires, nvmet_auth_expired_work() resets
sq->dhchap_step and sq->dhchap_tid under sq->auth_lock without calling
nvmet_auth_sq_free().  On a live queue that does not start a new
negotiation, sq->dhchap_tfm (holding the ephemeral private key) and
sq->dhchap_pubkey stay allocated until nvmet_sq_destroy().

[ ... ]

> @@ -437,15 +440,18 @@ int nvmet_auth_ctrl_sesskey(struct nvmet_req *req,
>  	struct nvmet_ctrl *ctrl =3D req->sq->ctrl;
>  	int ret;
> =20
> +	if (!req->sq->dhchap_tfm)
> +		return -ENOKEY;
>  	req->sq->dhchap_skey_len =3D nvme_auth_hmac_hash_len(ctrl->shash_id);
>  	req->sq->dhchap_skey =3D kzalloc(req->sq->dhchap_skey_len, GFP_KERNEL);
>  	if (!req->sq->dhchap_skey)
>  		return -ENOMEM;
> -	ret =3D nvme_auth_gen_session_key(ctrl->dh_tfm,
> +	ret =3D nvme_auth_gen_session_key(req->sq->dhchap_tfm,
>  					pkey, pkey_size,
>  					req->sq->dhchap_skey,
>  					req->sq->dhchap_skey_len,
>  					ctrl->shash_id);
> +	nvmet_auth_sq_free_dhkey(req->sq);
>  	if (ret)
>  		pr_debug("failed to compute session key, err %d\n", ret);

[Severity: Low]
Does the -ENOMEM path in nvmet_auth_ctrl_sesskey() skip freeing the DH
keypair?

If kzalloc() fails, it returns before nvmet_auth_sq_free_dhkey(req->sq)
and leaves sq->dhchap_skey_len non-zero with sq->dhchap_skey NULL.  On
nvme_auth_gen_session_key() failure, sq->dhchap_skey also stays allocated
until a new negotiation or queue teardown.

> diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target=
/fabrics-cmd-auth.c
> index 8b60065cbc2d9..acbfcd082b44f 100644
> --- a/drivers/nvme/target/fabrics-cmd-auth.c
> +++ b/drivers/nvme/target/fabrics-cmd-auth.c

[ ... ]

> @@ -438,12 +438,15 @@ static int nvmet_auth_challenge(struct nvmet_req *r=
eq, void *d, u32 al)
>  {
>  	struct nvmf_auth_dhchap_challenge_data *data =3D d;
>  	struct nvmet_ctrl *ctrl =3D req->sq->ctrl;
> -	int ret =3D 0;
> +	int ret;
>  	int hash_len =3D nvme_auth_hmac_hash_len(ctrl->shash_id);
>  	size_t data_size =3D sizeof(*data) + hash_len;
> =20
> -	if (ctrl->dh_tfm)
> -		data_size +=3D ctrl->dh_keysize;
> +	ret =3D nvmet_auth_sq_gen_dhkey(req);
> +	if (ret)
> +		return ret;
> +	if (req->sq->dhchap_tfm)
> +		data_size +=3D req->sq->dhchap_pubkey_len;
>  	if (al < data_size) {
>  		pr_debug("%s: buffer too small (al %u need %zu)\n", __func__,
>  			 al, data_size);

[Severity: High]
Can an unauthenticated peer abuse nvmet_auth_challenge() to trigger
repeated DH keypair generation with undersized allocation lengths?

nvmet_auth_sq_gen_dhkey() performs full FFDHE keypair generation before
checking al < data_size.  Because nvmet_auth_receive_data_len() passes
the peer-supplied al through unchanged and nvmet_execute_auth_receive()
leaves req->sq->dhchap_step at NVME_AUTH_DHCHAP_MESSAGE_CHALLENGE on
error, a remote host can send back-to-back undersized auth-receive
commands (such as al =3D 1) and monopolize high-priority nvmet_tcp_wq
workers, starving co-located I/O queues.

In addition, returning -EINVAL on al < data_size or -ENOMEM when
req->sq->dhchap_c1 allocation fails does not free sq->dhchap_tfm or
sq->dhchap_pubkey, leaving them pinned on the queue until a new
negotiation or queue teardown.

Validating al < data_size using the DH group's fixed public key size
before generating the keypair, and freeing the per-SQ DH state on error
exits, would address both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212175856.3682=
2-1-bugs@stellman-greene.com?part=3D1

