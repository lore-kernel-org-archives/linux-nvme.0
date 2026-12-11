Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA8D606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 19:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bAHICy3a;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6/8UuN7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0DjZ9DNuD4etq1vL5KBJm7n7TzX7kw2TjfdBbX0CCPg=; b=bAHICy3ajcc5ra
	2Mh2hpObP3j1DceRl2qDaBTfZq00N6cF+4sStvWRIC/EItzxl2Muy7HPKT85AdC6qcvpzdYDv/zwT
	KnBipnm7g01+fYFkbJoEJ4HFtMSc+Y3XxTFCOCDQx5cvJr7N68oidjJ25dVn4CU2k6lR2xWtkcR0X
	KCDL8HYr24IoAY/xvVPtU5BdGbFiaFaPcx54V9co9WXn2pWhHM+0E+uyq7syRRc/QtGSbPILuY3PX
	yF0bij2XR3cjN8F2SVdUGm9A2+LlzGbC7UcDlzRgWPNdt2l9uwHgrCi5xEvv0VFwHa7YaPYozdh40
	U9FcCYSPywU/TSWQLF6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5sF-00000001jvu-0ytR;
	Fri, 11 Dec 2026 19:01:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5sD-00000001jvm-3Y6O
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 19:01:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 732AA40803;
	Fri, 11 Dec 2026 19:01:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4285C1F01563;
	Fri, 11 Dec 2026 19:01:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015701;
	bh=0DjZ9DNuD4etq1vL5KBJm7n7TzX7kw2TjfdBbX0CCPg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e6/8UuN7yq3Zl/zpolf3Sy+8gBnj8t+zXQbyMgaDnZiKu+ee9QLXMSJLf3tjDHMx6
	 LQ1n+I2aZSEjQFK3GiaWFk4Ot7rvxPbl6AxpXcuetDkEoV6Vc9P8t9u+aeGcv1rTqf
	 NSkZVfCNaFdmFxjDXWdmPZ3832otpspJ2/4pmhbWvYDTjGYeOCcbAVKv0HoNTSpI5T
	 V+Pn9UhRnlrXgl/R9ac3R/+3k5OCtp4eQ5LnTQY+pC8506UmKlcP3lAXnx1K1UoBg+
	 EdDrA4kSNQedmnSU//uHUBOCJ09FWpNVc9WY1yRt7zJRqL1P6uH8sy854+8S4MXv0/
	 7Vl5UY0PmCm7g==
Message-ID: <sashiko-outbox-264357@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet-auth: keep PSK inputs until AUTH_Success2
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261211184452.74067-1-bugs@stellman-greene.com>
References: <20261211184452.74067-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 19:01:40 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] nvmet-auth: unlocked ctrl->concat read in
  nvmet_execute_auth_receive()
- [Medium] nvmet-auth: early errors in nvmet_execute_auth_send() drop
  PSK inputs
- [Medium] nvmet-auth: nvmet_execute_auth_receive() skips expiry rearm
  on SUCCESS2
--

commit d36dd914b3d483a392c327ec5762e95bc9530027
Author: Andrew Stellman <astellman@stellman-greene.com>

nvmet-auth: keep PSK inputs until AUTH_Success2

This commit defers freeing dhchap_c1, dhchap_c2, and dhchap_skey in
nvmet_execute_auth_receive() until AUTH_Success2 when bidirectional
authentication is used with secure channel concatenation, and frees them
in nvmet_auth_expired_work() on timeout.

> diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target=
/fabrics-cmd-auth.c
> index 8b60065cbc2d9..be741f288549a 100644
> --- a/drivers/nvme/target/fabrics-cmd-auth.c
> +++ b/drivers/nvme/target/fabrics-cmd-auth.c

[ ... ]

> @@ -633,7 +634,8 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
>  	status =3D nvmet_copy_to_sgl(req, 0, d, al);
>  	kfree(d);
>  done:
> -	if (req->sq->dhchap_step =3D=3D NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2)
> +	if (req->sq->dhchap_step =3D=3D NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2 &&
> +	    !(ctrl->concat && req->sq->dhchap_s2))
>  		nvmet_auth_sq_free(req->sq);
>  	else if (req->sq->dhchap_step =3D=3D NVME_AUTH_DHCHAP_MESSAGE_FAILURE1)=
 {
>  		nvmet_auth_sq_free(req->sq);

[Severity: High]
Can reading controller-wide ctrl->concat here race with the admin queue and
expose ctrl->tls_key to concurrent updates from I/O queues?

nvmet_auth_negotiate() sets ctrl->concat under sq0->auth_lock, while
nvmet_execute_auth_receive() holds only req->sq->auth_lock.  I/O queues can
run auth commands concurrently via nvmet_parse_fabrics_io_cmd(), so once
ctrl->concat is set they retain PSK inputs into AUTH_Success2:

CPU0 (admin sq0)                CPU1 (I/O sq1)
nvmet_auth_negotiate()
  ctrl->concat =3D true
                                nvmet_execute_auth_receive()
                                  ctrl->concat && sq1->dhchap_s2  <-- race
                                  (retains PSK inputs on qid > 0)
nvmet_auth_insert_psk(sq0)      nvmet_auth_insert_psk(sq1)
  key_put(ctrl->tls_key)          key_put(ctrl->tls_key)  <-- double put
  ctrl->tls_key =3D tls_key         ctrl->tls_key =3D tls_key

Concurrent nvmet_auth_insert_psk() calls then race on sq->ctrl->tls_key
without synchronization, causing a double key_put() use-after-free or a
leaked key reference.  Checking per-SQ req->sq->sc_c !=3D NVME_AUTH_SECP_NO=
SC
instead stays under req->sq->auth_lock and is always false on I/O queues.

[Severity: Medium]
Can an early error in nvmet_execute_auth_send() drop the preserved PSK
inputs before AUTH_Success2 is processed?

While dhchap_step is NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2, an early validation
error (such as an invalid secp) or kmalloc() failure in
nvmet_execute_auth_send() jumps to done with status !=3D 0 and falls through
to nvmet_auth_sq_free():

drivers/nvme/target/fabrics-cmd-auth.c:nvmet_execute_auth_send() {
	...
	if (req->sq->dhchap_step !=3D NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2 &&
	    req->sq->dhchap_step !=3D NVME_AUTH_DHCHAP_MESSAGE_FAILURE2) {
		...
		goto complete;
	}
	/* Final states, clear up variables */
	nvmet_auth_sq_free(req->sq);
	...
}

This frees dhchap_c1, dhchap_c2, and dhchap_skey and cancels
auth_expired_work while dhchap_step stays at SUCCESS2.  A later valid
AUTH_Success2 then fails nvmet_auth_insert_psk() with -EINVAL (producing no
TLS PSK) while still completing with NVME_SC_SUCCESS.

[Severity: Medium]
Should auth_expired_work be rearmed here when keeping PSK inputs for
AUTH_Success2?

auth_expired_work is only armed in nvmet_execute_auth_send().  When this
path skips nvmet_auth_sq_free() without calling mod_delayed_work(),
AUTH_Success2 does not get a fresh timeout, and a timer left over from
AUTH_Reply can fire right as AUTH_Success1 finishes:

CPU0 (auth_receive)             CPU1 (kworker)
mutex_lock(&sq->auth_lock)
                                nvmet_auth_expired_work()
                                  mutex_lock(&sq->auth_lock)  (blocks)
dhchap_step =3D SUCCESS2
(skips nvmet_auth_sq_free(),
 does not rearm work)
mutex_unlock(&sq->auth_lock)
                                  delayed_work_pending() =3D=3D false
                                  sq->dhchap_step =3D NEGOTIATE
                                  nvmet_auth_sq_free(sq)  <-- wipes state

Because auth_expiry_active is still true and delayed_work_pending() is
false, nvmet_auth_expired_work() immediately resets dhchap_step and frees
the PSK inputs after AUTH_Success1 is sent, causing the host's
AUTH_Success2 to fail with a step mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211184452.7406=
7-1-bugs@stellman-greene.com?part=3D1

