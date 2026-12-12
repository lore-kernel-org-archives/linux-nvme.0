Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D933B606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 18:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FMnhw1gc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdcPbPJO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1EETfRc2WGW6VHNdip8UZnb3lUHZqCGxE8snDqppiGQ=; b=FMnhw1gcVBcNBj
	2jiXF3vlBaIBIenfFP8ccd7vfyofztapE/GIYcJqtwKRpLDgY5jtcWBA6fVI/3dYI4LG27TUfm9S7
	N7LnTdBT17A8YRgV2FfpNitoCW4+cYxzufmtXsFzh421di1zDr2H1UwRX167nPZlavjz88hrpaafD
	sbSn0Ed44hMfOwNauAkJS67xt/vwY3m+9737sssc0vZCBkcn/PRMD5ytdLs+hCF8vSLvaHnLMjtC6
	NdLeQZF2q9ZE2DbVgEJhZEbm90/ke1N1V5WMSNk7DrqATbwylBV3/CgC2tADfyPTbVkG3eD4eWFz/
	imRStMG2yFkK4rkwtzww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRbe-00000003P3B-25qB;
	Sat, 12 Dec 2026 18:14:02 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRbc-00000003P2q-2D4R
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 18:14:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9039C6175A;
	Sat, 12 Dec 2026 18:13:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 372A01F00936;
	Sat, 12 Dec 2026 18:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099239;
	bh=1EETfRc2WGW6VHNdip8UZnb3lUHZqCGxE8snDqppiGQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CdcPbPJOtnwAbtEYMDS6d0cYuQqaSvlb5uvD8lkluRfT/X4sJvXc9ZUg8GuoMQHnd
	 mu+KzkTeI6rbM7Y/NZ8v79fitgW0G4mXQagEm56KoCgqlK4Z5sZZ5azXHNPbbvi2Uc
	 P9AArNSN1gKty/m6jV8xZadrSBoCIdsTo2CjBzRzvMnQ40cmdzLnmMtBF3xheZKr7d
	 8Hv6x526RFLbDqQvYq7fEJCE53jgsUPQ8o+yk1qiZoS8q9HZQlXmc4uQcfCTNG6e0r
	 DIaWNfCpuP0qRu01Hk5CKc+EvKt6V7+wKHXaAAypSKeJK9JUDxnXjPvuJedZv2idpt
	 G5LAvqu/aWMAg==
Message-ID: <sashiko-outbox-265861@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] nvmet-auth: keep PSK inputs until AUTH_Success2
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261212175852.36779-1-bugs@stellman-greene.com>
References: <20261212175852.36779-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 18:13:58 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] nvmet-auth: duplicated expiry timer rearm logic in auth send and
  receive
- [Low] nvmet-auth: unlocked double-read race on ctrl->kato in auth
  expiry
--

commit 96e9a0c83e5dafda2b0db21631995408685c40a6
Author: Andrew Stellman <astellman@stellman-greene.com>

nvmet-auth: keep PSK inputs until AUTH_Success2

This patch retains C1, C2, and the DH-HMAC-CHAP session key after
AUTH_Success1 when secure channel concatenation is requested, and rearms
auth_expired_work so they are freed if AUTH_Success2 never arrives.  It
also avoids freeing them when nvmet_execute_auth_send() rejects a command
while waiting for AUTH_Success2.

> diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target=
/fabrics-cmd-auth.c
> index 8b60065cbc2d9..c9a8db109607f 100644
> --- a/drivers/nvme/target/fabrics-cmd-auth.c
> +++ b/drivers/nvme/target/fabrics-cmd-auth.c

[ ... ]

> @@ -633,7 +636,17 @@ void nvmet_execute_auth_receive(struct nvmet_req *re=
q)
>  	status =3D nvmet_copy_to_sgl(req, 0, d, al);
>  	kfree(d);
>  done:
> -	if (req->sq->dhchap_step =3D=3D NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2)
> +	if (req->sq->dhchap_step =3D=3D NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2 &&
> +	    req->sq->sc_c !=3D NVME_AUTH_SECP_NOSC && req->sq->dhchap_s2) {
> +		if (!status) {
> +			unsigned long auth_expire =3D min_t(u64, MAX_JIFFY_OFFSET,
> +				(u64)(ctrl->kato ? ctrl->kato : 120) * HZ);

[Severity: Low]
Can this double read of ctrl->kato race with nvmet_set_feat_kato()?

During re-authentication, Set Features (NVME_FEAT_KATO) can run
concurrently with AUTH_Receive on transports like nvme-loop.
nvmet_set_feat_kato() writes ctrl->kato without sq->auth_lock or
WRITE_ONCE(), so this unlocked ternary read is a data race.

CPU0                                  CPU1
nvmet_execute_auth_receive()          nvmet_set_feat_kato()
  /* load 1: ctrl->kato !=3D 0 */
                                        ctrl->kato =3D 0;
  /* load 2: ctrl->kato =3D=3D 0 */
  auth_expire =3D 0;
  mod_delayed_work(..., 0);  <-- expires immediately

If the compiler reloads ctrl->kato and sees 0 on the second load,
auth_expire becomes 0 and nvmet_auth_expired_work() immediately frees
the retained PSK inputs before AUTH_Success2 arrives.

Reading ctrl->kato once with READ_ONCE() (paired with WRITE_ONCE() in
nvmet_set_feat_kato()) fixes both the data race and the zero timeout.

> +
> +			req->sq->auth_expiry_active =3D true;
> +			mod_delayed_work(system_percpu_wq,
> +					 &req->sq->auth_expired_work, auth_expire);
> +		}

[Severity: Low]
This rearm block duplicates the identical timeout calculation,
auth_expiry_active assignment, and mod_delayed_work() call in
nvmet_execute_auth_send().  Could both sites share a small static helper
such as nvmet_auth_rearm_expiry(struct nvmet_sq *sq)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212175852.3677=
9-1-bugs@stellman-greene.com?part=3D1

