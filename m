Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4E0606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 19:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pchdP8Qu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5PrV9Jv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ULt9FhGbqofQsQsopN5KhY2k9+UcNjMyI2KAT9WzzRI=; b=pchdP8QuV3532G
	G24EbqXzZnbjsOQz8rx4ZcD9OPQmUKXFNCogDlpgBfqDHADfVjoul06zMrcvnNKN7kk9eZhH9WK1g
	2LnkcxkCT9K458XYxiU/yYKATB8Ky8Xi1aGZi1iUBV0CkocY28/x4zAh41quR9eM1wDS3Ja4yzgNN
	+Ibn0VLUNL0FKgkcQkAi/fHLJE+NRpuVZf04W2NmyFcUTdtMVRfnLOYdzAUHGok9F4HLYq2I65/BM
	kzh9lCLDd9kw8fcREgkygXxinBtl2VBdaRkcXFtkTJ+kJPYGaozoVM8DRjl64lsVyl+322KTq0hzf
	lAEb4P/DsO2ETO+iPjaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcSbb-00000003VBs-3iva;
	Sat, 12 Dec 2026 19:18:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcSba-00000003VBl-3BKO
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 19:18:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E16B860D9D;
	Sat, 12 Dec 2026 19:18:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87B181F00936;
	Sat, 12 Dec 2026 19:18:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797103081;
	bh=ULt9FhGbqofQsQsopN5KhY2k9+UcNjMyI2KAT9WzzRI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=E5PrV9JvhutZ6ehc5d73ilheIABrwzsoIphlgLBIzm5JFG4a/ZKlb1GsfpCQzJiMd
	 skpKUxyNI2qJ4PlU78zwecMbhvN1B8vhZbFFKBEi1nRjLcXG/h5PKpOvXupiAPleb2
	 EwLCQu3sryMtpBVI7yQH82+2jqmc+2dFMIgk9qT8ZbTKVchPzQ3MyXLn9dB/le7xl5
	 CF9nesfFkkUERJ/WxOYtFWuc/Iln3oHYyGbOHd/ilj0zE9FNkPgd5VdDVJIz5hXhYU
	 mrJaSbnuJyH1FLMdjM5j2zGB/j5u2T91YHMUdTprtJgYTh3jnIe0HqX9AeydEtE4F/
	 a0LT2oEOJKhMg==
Message-ID: <sashiko-outbox-265953@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] nvmet-auth: fail the transaction when the hash
 was changed
To: "Lee Seong Hyeon" <ihopenre@gmail.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261212190417.45849-3-ihopenre@gmail.com>
References: <20261212190417.45849-1-ihopenre@gmail.com>
 <20261212190417.45849-3-ihopenre@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 19:18:01 +0000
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
- [Medium] nvmet-auth: missing FAILURE1 transition on
  nvmet_auth_success1() error
- [Medium] nvmet-auth: shared ctrl->shash_id mutation leaves
  NEGOTIATE-CHALLENGE window
- [Low] nvmet-auth: unnecessary fatal error on SUCCESS2 hash change
  without concat
--

commit ee210fa59f0527acf24049f3b14a175bb10dd50f
Author: Lee Seong Hyeon <ihopenre@gmail.com>

nvmet-auth: fail the transaction when the hash was changed

This commit records the hash ID used to generate each queue's challenge
in sq->dhchap_hash_id and fails the authentication transaction if
ctrl->shash_id has changed by the time Reply, Success1, or Success2 is
processed.

> diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target=
/fabrics-cmd-auth.c
> index 7b35757c00dc0..88793a584b79b 100644
> --- a/drivers/nvme/target/fabrics-cmd-auth.c
> +++ b/drivers/nvme/target/fabrics-cmd-auth.c

[ ... ]

> @@ -381,6 +390,26 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
>  			NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
>  		goto done_kfree;
>  	}
> +	/*
> +	 * The challenge values of this transaction have the length of the
> +	 * hash they were generated for.  Any queue can make the controller
> +	 * switch to another hash, so do not go on with a different one.
> +	 */
> +	if ((data->auth_id =3D=3D NVME_AUTH_DHCHAP_MESSAGE_REPLY ||
> +	     data->auth_id =3D=3D NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2) &&
> +	    !nvmet_auth_hash_unchanged(req)) {
> +		req->sq->authenticated =3D false;
> +		req->sq->dhchap_status =3D NVME_AUTH_DHCHAP_FAILURE_HASH_UNUSABLE;
> +		/*
> +		 * Success2 is the last message of the host, it does not read
> +		 * a Failure1 afterwards, so end the transaction right here.
> +		 */
> +		if (data->auth_id =3D=3D NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2)
> +			req->sq->dhchap_step =3D NVME_AUTH_DHCHAP_MESSAGE_FAILURE2;
> +		else
> +			req->sq->dhchap_step =3D NVME_AUTH_DHCHAP_MESSAGE_FAILURE1;
> +		goto done_kfree;
> +	}

[Severity: Low]
Does rejecting NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2 here unnecessarily kill
the controller with nvmet_ctrl_fatal_error() when ctrl->concat is false?

In nvmet_execute_auth_send(), the Success2 branch only sets
req->sq->authenticated =3D true when !ctrl->concat and never reads
dhchap_c1, dhchap_c2, dhchap_skey, or ctrl->shash_id.  Even with
ctrl->concat set, nvmet_execute_auth_receive() already ran
nvmet_auth_sq_free() after sending Success1.

Failing Success2 unconditionally with Failure2 tears down an otherwise
valid controller if another queue switches ctrl->shash_id between
Success1 and Success2, and the commit message's claim that Success2 uses
C1, C2, and the session key does not hold for the non-concat path.

[ ... ]

> @@ -478,6 +507,7 @@ static int nvmet_auth_challenge(struct nvmet_req *req=
, void *d, u32 al)
>  	req->sq->dhchap_c1 =3D kmalloc(data->hl, GFP_KERNEL);
>  	if (!req->sq->dhchap_c1)
>  		return -ENOMEM;
> +	req->sq->dhchap_hash_id =3D ctrl->shash_id;

[Severity: Medium]
Does recording sq->dhchap_hash_id only here in nvmet_auth_challenge()
leave the Negotiate-to-Challenge window open while nvmet_auth_negotiate()
still mutates controller-wide ctrl->shash_id?

If queue A negotiates SHA-256 and queue B then runs nvmet_auth_negotiate()
offering only SHA-512, queue B overwrites ctrl->shash_id with
fallback_hash_id.  Queue A's subsequent nvmet_auth_challenge() then sends
a Challenge for a hash queue A never offered, or fails with
NVME_SC_INTERNAL if al was sized for SHA-256.  Cross-queue hash switches
after Challenge also trigger nvmet_ctrl_fatal_error() and tear down the
whole controller.

Setting sq->dhchap_hash_id in nvmet_auth_negotiate() without mutating
ctrl->shash_id, and using sq->dhchap_hash_id across the transaction,
would close this window and avoid tearing down unrelated queues.

[ ... ]

> @@ -504,6 +534,8 @@ static int nvmet_auth_success1(struct nvmet_req *req,=
 void *d, u32 al)
>  	data->auth_id =3D NVME_AUTH_DHCHAP_MESSAGE_SUCCESS1;
>  	data->t_id =3D cpu_to_le16(req->sq->dhchap_tid);
>  	data->hl =3D hash_len;
> +	if (!nvmet_auth_hash_unchanged(req))
> +		return NVME_AUTH_DHCHAP_FAILURE_HASH_UNUSABLE;

[Severity: Medium]
Does returning an error from nvmet_auth_success1() leave the queue stuck
in NVME_AUTH_DHCHAP_MESSAGE_SUCCESS1 without cleaning up or failing the
controller?

In nvmet_execute_auth_receive(), a non-zero return from
nvmet_auth_success1() sends Failure1 without setting req->sq->dhchap_step
to NVME_AUTH_DHCHAP_MESSAGE_FAILURE1:

drivers/nvme/target/fabrics-cmd-auth.c:nvmet_execute_auth_receive() {
	...
	case NVME_AUTH_DHCHAP_MESSAGE_SUCCESS1:
		status =3D nvmet_auth_success1(req, d, al);
		if (status) {
			req->sq->dhchap_status =3D status;
			req->sq->authenticated =3D false;
			nvmet_auth_failure1(req, d, al);
			pr_warn("ctrl %d qid %d: success1 status (%x)\n",
				ctrl->cntlid, req->sq->qid,
				req->sq->dhchap_status);
			break;
		}
		req->sq->dhchap_step =3D NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2;
		break;
	...
done:
	if (req->sq->dhchap_step =3D=3D NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2)
		nvmet_auth_sq_free(req->sq);
	else if (req->sq->dhchap_step =3D=3D NVME_AUTH_DHCHAP_MESSAGE_FAILURE1) {
		nvmet_auth_sq_free(req->sq);
		nvmet_ctrl_fatal_error(ctrl);
	}
	...
}

Because dhchap_step stays NVME_AUTH_DHCHAP_MESSAGE_SUCCESS1, both
nvmet_auth_sq_free() and nvmet_ctrl_fatal_error() are skipped, leaving
dhchap_c1, dhchap_c2, dhchap_skey, and auth_expired_work active.  If
another queue switches ctrl->shash_id back, a subsequent AUTH_Receive can
re-enter nvmet_auth_success1() and advance to Success2 even though
Failure1 was already sent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212190417.4584=
9-1-ihopenre@gmail.com?part=3D2

