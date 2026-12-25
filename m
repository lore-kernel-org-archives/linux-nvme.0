Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B6C606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 25 Dec 2026 19:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D1pWBYmE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HaPigUyu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lN3TSDPsCpcgxPWbm+5FSL9t6cmLvA/ie2na6EFE9sc=; b=D1pWBYmE75Njca
	u8UmFSNCBENLyDqPtJrNCy4t2c4NvsMGUnJsI7TmOaCUHc1RUmoV9caZuGTb0lRPGI8T8fyHEuDeR
	4uFI/I7aiM3fFBA9Dsq8mmt93+u+7WFrEUrUu8e0CBp0BUnjgNdOx2VNBiU+Cs1P8P6Aw/4+FFarj
	qTXd0UvsC+Tdv2NHRkJcotkm8JS9VIKvbfRpNxRw/1leE/lgLL3CNXhAb4Z4xOSj3J50Gs42IpUnh
	PKCcKbvQM6MAlnZfPgXs7jDP6BmKWlczr4Pqa9ZIwCABg6wVH+gBQLcnziEtZ9s0C6pG8vEMrSyal
	SLai63fSTV64Tm5MzFwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhBH0-0000000GiuO-0dGV;
	Fri, 25 Dec 2026 19:48:18 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhBGy-0000000GiuA-2bzP
	for linux-nvme@lists.infradead.org;
	Fri, 25 Dec 2026 19:48:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0610B40643;
	Fri, 25 Dec 2026 19:48:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C93271F000D9;
	Fri, 25 Dec 2026 19:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798228095;
	bh=lN3TSDPsCpcgxPWbm+5FSL9t6cmLvA/ie2na6EFE9sc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=HaPigUyuCwCBjLQGOvv4crjNEDkojrlotBgRMNnry2mCKvurSFLVV0fRsB4vLzHkj
	 ja3GPoFpS6Jb/ITZuOzowxXVtt7FsYpBPcDEKXH2S4FFpV9PSexat/QHhxaUVmD37e
	 stLqDGEK/MmJbyiFRdodlwHMmO5awl28qn1aalf42tjAPae58GU86EZFiordZYnA9S
	 fBboqyU3oCdnXQ0s1eD5oTtd70YV4Tx1KpRGlaYwtrax8AiO7NRScVploQ0wKO9w1s
	 cjSVptfuVzh47sUOatioP3hWZFZSOGT8FB/heGelhNpnK3idiFpTyGB4ndsdQ6hmMI
	 hexgfETIdoJbQ==
Message-ID: <sashiko-outbox-288409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvme-auth: validate controller DH public value length
 and range
To: "Daniel Owens" <dowens@arescorporation.com>, =?utf-8?b?bGludXgtbnZt?=
 =?utf-8?b?ZUBsaXN0cy5pbmZyYWRlYWQub3Jn?= <linux-nvme@lists.infradead.org>
In-Reply-To: <PH1P110MB13636450853444008437E9C8DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
References: <PH1P110MB13636450853444008437E9C8DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 19:48:15 +0000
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] nvme-auth: incomplete DH public key range check accepts y >=3D
  p
- [Medium] nvme-auth: unratelimited pr_warn() in
  nvme_auth_gen_session_key()
- [Medium] nvmet: wrong DH-HMAC-CHAP failure status in
  nvmet_auth_reply()
- [Low] nvme-auth: missing Fixes trailer on DH key validation bug fix
- [Low] nvme-auth: non-constant-time check in nvme_auth_dh_degenerate()
--

commit dcdf867159776a5afc3458fe30f0a698421be778
Author: Daniel Owens <dowens@arescorporation.com>

> nvme-auth: validate controller DH public value length and range
>
> Per NVM Express Base Specification Revision 2.3, section 8.3.5.5.3, when
> a non-null Diffie-Hellman (DH) group is selected during DH-HMAC-CHAP
> authentication, the host must verify the controller-supplied DH public
> value and reject the challenge with AUTH_Failure2 (incorrect payload) if
> the value is invalid, including when it equals 0, 1, or p - 1.
>
> Currently, drivers/nvme/host/auth.c only checks that the total payload
> fits within CHAP_BUF_SIZE, without verifying that dhvlen matches the
> negotiated DH group's exact key size. Furthermore,
> nvme_auth_gen_session_key() passes the peer public value directly to
> crypto_kpp_compute_shared_secret(), whose software DH implementation
> (crypto/dh.c) only enforces public-key range checks when fips_enabled
> is set.
>
> On non-FIPS systems, a malicious or compromised controller can supply a
> degenerate public value (such as 0, 1, or p - 1) and force the computed
> shared secret and resulting session key to collapse to a fixed,
> attacker-predictable constant regardless of the host's ephemeral private
> key.
>
> Fix this by:
> 1. Verifying in drivers/nvme/host/auth.c before session key derivation
>    that chap->ctrl_key_len equals chap->host_key_len (the negotiated DH
>    group byte length), rejecting mismatches with
>    NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD.
> 2. Unconditionally validating in nvme_auth_gen_session_key() that
>    public_key_len matches crypto_kpp_maxsize(dh_tfm) and rejecting
>    degenerate public values (0, 1) and degenerate shared secrets
>    (0, 1, or equal to the peer public value, which catches p - 1).
>
> Reported by Daniel Owens of ARES, Ron Edgerson of Amtrust, Cory Dunn
> of Citizens Bank, Logan Coulson of RSM
>
> Link: https://seclists.org/fulldisclosure/2026/Dec/58
> Cc: stable@vger.kernel.org
> Reported-by: Daniel Owens <dowens@arescorporation.com>
> Signed-off-by: Daniel Owens <dowens@arescorporation.com>

[Severity: Low]
This fixes missing DH public key validation introduced with DH key
exchange support.  Should this include:

  Fixes: b61775d185a3 ("nvme-auth: Diffie-Hellman key exchange support")

> diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
> index 1fdc4e4ed0b94..c0d0f7e966dce 100644
> --- a/drivers/nvme/common/auth.c
> +++ b/drivers/nvme/common/auth.c

[ ... ]

> @@ -414,6 +415,21 @@ int nvme_auth_gen_pubkey(struct crypto_kpp *dh_tfm,
>  }
>  EXPORT_SYMBOL_GPL(nvme_auth_gen_pubkey);
> =20
> +/*
> + * Return true if the big-endian value @val is 0 or 1, the two Diffie-He=
llman
> + * values whose powers do not depend on the exponent at all.
> + */
> +static bool nvme_auth_dh_degenerate(const u8 *val, size_t val_len)
> +{
> +	size_t i;
> +
> +	for (i =3D 0; i + 1 < val_len; i++)
> +		if (val[i])
> +			return false;
> +
> +	return val_len !=3D 0 && val[val_len - 1] <=3D 1;
> +}

[Severity: Low]
Should nvme_auth_dh_degenerate() avoid an early return when scanning
val?

nvme_auth_gen_session_key() calls this on dh_secret and combines it
with || before crypto_memneq(), leaking leading zero bytes of the
shared secret via branch timing and undermining the constant-time
comparison.  Accumulating the leading bytes with bitwise-or and
avoiding short-circuiting before crypto_memneq() keeps both checks on
dh_secret constant-time.

[ ... ]

> @@ -453,6 +469,29 @@ int nvme_auth_gen_session_key(struct crypto_kpp *dh_=
tfm,
>  	}
> =20
>  	dh_secret_len =3D crypto_kpp_maxsize(dh_tfm);
> +
> +	/*
> +	 * NIST SP 800-56A rev3, sec. 5.6.2.3.2 requires the peer's public value
> +	 * to be validated to lie in the range 2 <=3D y <=3D p - 2, but the gen=
eric
> +	 * Diffie-Hellman implementation only does so when fips_enabled is set.
> +	 * Without it a peer can pick a degenerate public value and force the
> +	 * session key, and with it the channel binding of the DH-HMAC-CHAP
> +	 * exchange, to a value it can predict without knowing the local private
> +	 * key.  The group prime is not reachable through the kpp API, so
> +	 * enforce what can be enforced without it: the public value has to be
> +	 * exactly as wide as the negotiated group and must not be 0 or 1.
> +	 */
> +	if (public_key_len !=3D dh_secret_len) {
> +		pr_warn("%s: public key missized (%zu !=3D %zu)\n",
> +			__func__, public_key_len, dh_secret_len);
> +		return -EINVAL;
> +	}
> +
> +	if (nvme_auth_dh_degenerate(public_key, public_key_len)) {
> +		pr_warn("%s: degenerate public key\n", __func__);
> +		return -EINVAL;
> +	}

[Severity: Medium]
Can an unauthenticated remote peer flood the kernel log through these
unratelimited pr_warn() calls?

On the target side, nvmet_auth_reply() -> nvmet_auth_ctrl_sesskey()
calls nvme_auth_gen_session_key() before verifying the host HMAC.  On
-EINVAL, the target does not tear down the controller until
AUTH_RECEIVE, so the host can loop NEGOTIATE messages and flood dmesg.

The same applies to the pr_warn() below for degenerate shared secrets
and the dev_warn() in nvme_auth_dhchap_exponential().  Switching these
to pr_warn_ratelimited() and dev_warn_ratelimited() would prevent log
flooding.

[Severity: Medium]
Does returning -EINVAL here cause the target to report the wrong
DH-HMAC-CHAP failure code?

nvmet_auth_reply() maps every negative return from
nvmet_auth_ctrl_sesskey() to NVME_AUTH_DHCHAP_FAILURE_DHGROUP_UNUSABLE:

drivers/nvme/target/fabrics-cmd-auth.c:nvmet_auth_reply() {
    ...
	if (dhvlen) {
		if (!ctrl->dh_tfm)
			return NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
		if (nvmet_auth_ctrl_sesskey(req, data->rval + 2 * data->hl,
					    dhvlen) < 0)
			return NVME_AUTH_DHCHAP_FAILURE_DHGROUP_UNUSABLE;
    ...
}

When a host sends a missized or degenerate DH public value, the target
now reports DHGROUP_UNUSABLE instead of
NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD as required by the NVMe
specification and done on the host side.

[ ... ]

> @@ -477,6 +516,19 @@ int nvme_auth_gen_session_key(struct crypto_kpp *dh_=
tfm,
>  	if (ret)
>  		goto out_free_secret;
> =20
> +	/*
> +	 * Sec. 5.7.1.1 likewise requires the computed secret to be rejected
> +	 * if it is 0, 1 or p - 1.  A secret identical to the peer's public
> +	 * value is what the latter, the non-trivial element of the subgroup
> +	 * of order two, yields for an odd private key.
> +	 */
> +	if (nvme_auth_dh_degenerate(dh_secret, dh_secret_len) ||
> +	    !crypto_memneq(dh_secret, public_key, dh_secret_len)) {
> +		pr_warn("%s: degenerate shared secret\n", __func__);
> +		ret =3D -EINVAL;
> +		goto out_free_secret;
> +	}

[Severity: Medium]
Does this still accept out-of-range DH public values y >=3D p on non-FIPS
kernels?

For y =3D p + k (k >=3D 2), k^x mod p is smaller than p and neither 0, 1,
nor equal to y, so values in [p + 2, 2^(8 * p_size) - 1] pass both
checks.  This violates the 2 <=3D y <=3D p - 2 rule in NIST SP 800-56A and
NVMe 2.3, and sends unvalidated bases y >=3D p to qat-dh and hpre-dh.

Without safe-prime subgroup validation, order-2q elements such as p - 2
are also still accepted, leaking one bit (x mod 2) of the target DH
private key reused by nvmet_setup_dhgroup().

Since crypto/dh.c already has the group prime in
dh_safe_prime_compute_shared_secret() and dh_is_pubkey_valid(),
enforcing the range check unconditionally there would cover both
software and hardware backends without prime-less heuristics here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/PH1P110MB1363645085=
3444008437E9C8DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM?part=3D1

