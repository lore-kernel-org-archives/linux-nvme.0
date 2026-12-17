Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A33F606A682
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 08:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fNW0izL0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkEGwfaL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:To:Subject:From
	:Message-ID:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uFOblsa3seK7EX71stQGtu53hCxm1wftm764Gxk9UHw=; b=fNW0izL0p4Bc42
	L4zHT+DeiFh4Qve40lDcHZ0X8SM+WRexcXqX26W6fCQsG3vFP8+AnWX2fITksEoW4dKjQCGWJrY+6
	BvOdCv6hSJ4Gm0mfUf7KmOV3697R1X/PdYRjPihXxOV9HxZrgznbssGucEKYOO6+OuyjlTmnjOlId
	N3pfkCl3GsNRtEEsBnrdJGc677R1ubd09hER1GT+4fWU3CkrrlB3V/l973OQlqU89pWcptPv7NUol
	3FkLrL/idkkILnaPjbhktYw2zrmNGN6NYZ+VVb56uzM/zY1hmJkk9y4+N4PLjraKUMQipLkowi0f6
	kIhn7b1MtFg67cYUftCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7Ax-0000000G7mL-2JTm;
	Thu, 17 Dec 2026 08:49:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7Av-0000000G7mF-3Pnk
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 08:49:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B8AE341FE8;
	Thu, 17 Dec 2026 08:49:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 897E91F00936;
	Thu, 17 Dec 2026 08:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497360;
	bh=uFOblsa3seK7EX71stQGtu53hCxm1wftm764Gxk9UHw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LkEGwfaLOIV6VnR8X8jgw1z072obWjvHi+S11U4TDBdziCTF7SpEBjui6k4AUgG4R
	 F5oP8/FwVExWoxMEzkoooiGvGND6fuo7TQrcExkDgOsw6vtOrrQUesmGj9ZpDRRyM9
	 g1JMel6HpH0ldD4JFNEffCg7o5GAbkxM3BJtbxUBXSZAlwNtIJuOZPu0Falla1I6nh
	 OZupy3r6ccUZGh11VeoT8G6O52MegYsnnzu8w2gGrcEmIO3ZSwkdkEZg5sAUx9vJ8D
	 8lJQI+eAElxq9jiGkuhmX/cM/4dY4KukHYMt2hW76bzOfsRebaHLObi6+tFH2BrHrN
	 h9rVEA46vY5mw==
Message-ID: <sashiko-outbox-274819@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] nvme-fabrics: bound ctrl_loss_tmo
To: "Martin George" <martinus.gpy@gmail.com>, linux-nvme@lists.infradead.org
In-Reply-To: <20261217083822.8174-2-martinus.gpy@gmail.com>
References: <20261217083822.8174-1-martinus.gpy@gmail.com>
 <20261217083822.8174-2-martinus.gpy@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:49:20 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] nvme-fabrics: rejecting INT_MAX ctrl_loss_tmo breaks sysfs
  round-tripping
- [Medium] nvme-sysfs: DIV_ROUND_UP() wraparound bypasses ctrl_loss_tmo
  overflow check
- [Medium] nvme-sysfs: unlocked reconnect_delay reads race in
  nvme_ctrl_loss_tmo_store()
- [Low] nvme-fabrics: commit message contradicts unbounded timeout sysfs
  stores
--

commit 2ea2b890ce5e09c6d66a78abd91bd928ffb58072
Author: Martin George <marting@netapp.com>

nvme-fabrics: bound ctrl_loss_tmo

This commit rejects ctrl_loss_tmo values whose computed max_reconnects
multiplied by reconnect_delay would exceed INT_MAX, in both
nvmf_parse_options() and nvme_ctrl_loss_tmo_store().

> Reject a ctrl_loss_tmo whose max_reconnects * reconnect_delay does not
> fit in an int, in both the parser and the sysfs store, returning -EINVAL
> as reconnect_delay and fast_io_fail_tmo already do. This completes the
> bounding of the fabrics timeout options and keeps ctrl_loss_tmo within
> the range nvme_ctrl_loss_tmo_show() can represent.

[Severity: Low]
Is this description accurate for the current tree?
nvme_ctrl_reconnect_delay_store() returns the error from kstrtou32()
(such as -ERANGE) rather than -EINVAL and applies no lower or upper
bounds, accepting 0 and values up to UINT_MAX.  fast_io_fail_tmo also has
no upper bound beyond signed int parsing in either nvmf_parse_options()
or nvme_ctrl_fast_io_fail_tmo_store().

> diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
> index c1a23757f642c..d89db7302ab09 100644
> --- a/drivers/nvme/host/fabrics.c
> +++ b/drivers/nvme/host/fabrics.c
> @@ -1097,6 +1097,11 @@ static int nvmf_parse_options(struct nvmf_ctrl_opt=
ions *opts,
>  	} else {
>  		opts->max_reconnects =3D DIV_ROUND_UP(ctrl_loss_tmo,
>  						opts->reconnect_delay);
> +		if (opts->max_reconnects > INT_MAX / opts->reconnect_delay) {
> +			pr_err("Invalid ctrl_loss_tmo %d\n", ctrl_loss_tmo);
> +			ret =3D -EINVAL;
> +			goto out;
> +		}

[Severity: Medium]
Does rejecting INT_MAX here and in nvme_ctrl_loss_tmo_store() cause a
userspace regression and break sysfs round-tripping?

Because INT_MAX (2147483647) is prime, DIV_ROUND_UP(INT_MAX, delay)
exceeds INT_MAX / delay for every reconnect_delay from 2 through
INT_MAX - 1, including the default of 10.  Callers passing INT_MAX to
the connect parser or sysfs now get -EINVAL, and the clamped INT_MAX
value emitted by nvme_ctrl_loss_tmo_show() (added in 437e412b9130
("nvme-sysfs: avoid overflow in ctrl_loss_tmo_show()")) can no longer be
written back to nvme_ctrl_loss_tmo_store().

> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 65850d38337a3..34ce2e55341d6 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -612,9 +612,19 @@ static ssize_t nvme_ctrl_loss_tmo_store(struct devic=
e *dev,
> =20
>  	if (ctrl_loss_tmo < 0)
>  		opts->max_reconnects =3D -1;
> -	else
> -		opts->max_reconnects =3D DIV_ROUND_UP(ctrl_loss_tmo,
> -						opts->reconnect_delay);
> +	else {
> +		int max_reconnects =3D DIV_ROUND_UP(ctrl_loss_tmo,
> +						  opts->reconnect_delay);
> +
> +		/*
> +		 * nvme_ctrl_loss_tmo_show() returns ctrl_loss_tmo as the
> +		 * product of max_reconnects and reconnect_delay in an int.
> +		 * Reject values that would cause this product to overflow.
> +		 */
> +		if (max_reconnects > INT_MAX / opts->reconnect_delay)
> +			return -EINVAL;
> +		opts->max_reconnects =3D max_reconnects;
> +	}

[Severity: Medium]
Can 32-bit unsigned wraparound in DIV_ROUND_UP() bypass the new overflow
check?

opts->reconnect_delay is an unsigned int that
nvme_ctrl_reconnect_delay_store() allows setting up to UINT_MAX.  When
opts->reconnect_delay is UINT_MAX and ctrl_loss_tmo is 600,
ctrl_loss_tmo + opts->reconnect_delay - 1 wraps modulo 2^32 to 598, so
DIV_ROUND_UP() evaluates to 0.  The guard then tests 0 > 0, passes, and
stores opts->max_reconnects =3D 0, causing nvmf_should_reconnect() to give
up immediately on disconnect instead of returning -EINVAL.

Bounding reconnect_delay to INT_MAX or computing the division in 64-bit
arithmetic avoids this wraparound.

[Severity: Medium]
Can concurrent writes to reconnect_delay race with the three unlocked
reads of opts->reconnect_delay in nvme_ctrl_loss_tmo_store()?

DIV_ROUND_UP() evaluates opts->reconnect_delay twice and the new check
reads it a third time, while nvme_ctrl_reconnect_delay_store() updates it
without locking or WRITE_ONCE():

CPU0                                     CPU1
nvme_ctrl_loss_tmo_store() /* 0 */
  numerator: read reconnect_delay (1000)
                                         nvme_ctrl_reconnect_delay_store()
                                           opts->reconnect_delay =3D 1
  divisor: read reconnect_delay (1)
  max_reconnects =3D (0 + 1000 - 1) / 1
  opts->max_reconnects =3D 999             <-- bogus value for input 0

A concurrent store between DIV_ROUND_UP() and the bounds check can also
spuriously return -EINVAL if reconnect_delay increases, or divide by zero
if 0 is written.  Snapshotting opts->reconnect_delay once with
READ_ONCE() (or serializing the timeout stores with a lock) prevents the
inconsistent reads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217083822.8174=
-1-martinus.gpy@gmail.com?part=3D1

