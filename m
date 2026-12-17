Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F932606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 16:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mrnWfIDd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PvPfOQfC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:To:From:
	Subject:Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QdJbOB4xX/ZVKAZJmmPIwkpxynG+rYSNinEPOHadoC4=; b=mrnWfIDdSscv57EPmAY50b6TvS
	UGMRR3hfnQNy7OGY0HnEJmI4XFRl+TLeaMidOSQtFeD9f5G95HpRTjTy94n/UqEJkqbzvs68Wrxfp
	/sB67gIGBFkNHvdfb6iQMy8TOCtv+nk8zpSrsDCnVz96o5+E3GJs9clvkYtDi1c52do4IeetTzzNM
	SPf/bUf1kEXgS4u8o8OxNHjL75GoSqqUZHk/py4a1pbKvIMofsTILJFCvobBhgFax68owwxLRq661
	egZ2FeePC8YI3Vskt3efxVwBbAJ0dtPhGWqgPpwlOporiYXHc/E/sZ2aYG9iN8B0eEQJKKwE80ITr
	HXlJeSgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeES8-0000000HOba-38lk;
	Thu, 17 Dec 2026 16:35:36 +0000
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeERz-0000000HOZ6-2wWT
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 16:35:29 +0000
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so939105a91.0
        for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:35:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797525326; x=1798130126; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QdJbOB4xX/ZVKAZJmmPIwkpxynG+rYSNinEPOHadoC4=;
        b=PvPfOQfCaiqHpaJmT+xHLHTyid9pSg5LbT3faQvsObTwTCzHkMXgG28rFOuWly/y5B
         jsm9jIwjGFRwrf0aEK1k0JJLy6bXkqh3CXZ2IBPA7fn68bGFpm/ynx4JOuH5ldCATc4Y
         WAi02g2UHT0CmTkHITQ2CJk///7RArzkL01ch2hGWCtOQp2BtCq0k1IbeOWcRtNQ9f5X
         qzul80JRicgNxzWncDkX4a24b5Q2O7mO+NJYK0UKcZPInPRcFsnLZGZ227hhx8lMIWwG
         lPmFUx6SRTbSXfxJnzBCbui9TTdiXjmauYDvNvrQkPBai0SVCXVCRhX56jZuRGA3jXgN
         OLzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525326; x=1798130126;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QdJbOB4xX/ZVKAZJmmPIwkpxynG+rYSNinEPOHadoC4=;
        b=mSzVmPM9NK6jmHCKFiFHhj6lO0tRDa8syOu8PbC9VbinXcR4lKFTdnAIXsa9lXxT3k
         5d43GN2WxHWsfNgpcqEWojPDLd+nJvg6NGvaKsNNg6c96wAMYErhr3Wc8huWhVA2fBd5
         jUcGJvjVMhkl2usH9EgaMrYiXT6KVxsU9rsgapv/3pwmL34Q9KbfS8/norM9RTR58jHz
         uDevrQaXZ6zRFpGcUts97CMrT5OwooLCCN+dFPza1keOlKMXtPCCGVJMTgqML99dHV/s
         GAdYKAmh4nc+uInPPvYp4OBIXoO8COYmAW8kPoSlpKdi5O0n14TFKML1Y3ojAwWrcaSu
         C/Pg==
X-Forwarded-Encrypted: i=1; AL+hErGkS2r5RJyXaxWHV4IAvFQ49+Rkse5V6TP4QZ1cgUXueOFdFv3yDTj3QSessU2it8yLaNLVUyGFxO0S@lists.infradead.org
X-Gm-Message-State: AB4q+uEYRuis3vu3EX/M+jA3cZA2rjXfxInteiJ3zsAxP4fHPF6TP+qc
	pQCjiAsIj58AiqVvLNKa1VTKPYZNCs6vB0JUxuDicPbv4Un9V0XZldBO2yb1KIzCpEo=
X-Gm-Gg: AZFdTZd0cuITgbBK3LsR6Q5Qw0Va2MDR0PDHbbigOofSu5McozwA9IBxewOqJcUZZ4L
	lF/glImMJLq4SyfOi06X98zUaYYzTBtZ/vwJmpF8cmY1hdcm1aWnrPa5hMSvTBvFFlE2yMqADFD
	xpNCWScLdll8rCkC+V73EsSzjAEALLpL55ZKvZmBHM2DRcpdp7HpG3n3pXmT3sxbw6p8Y8OWBx5
	m7HhZTOtIbBu6izGTF0vY6i3FovazdsEgBStjocXuUeiVsXam7PG15EYcAzGWDYT8MfbV5537XU
	nwjFkzV2I74AHYBPR0hxYGeKgmcAOI/hVp06B0bCIuF6A8IFDr7yFnggmDHAPec/cbRJNmMhn+w
	NvAPsLKk/8BjbHFM5FNw6z5Y5CLy/wktU4C/ZjyycyDaoav0W0Po/RvAdDFdYkrF0tRNoAq3hrw
	zJEir937zkK75W3qXrHsZA0H5yWlWa/bSzXqnH1VGUQvz+LD30qtjZd6Rtr6gGJxARJ5kS4SPH3
	DZj8t9PAl3O7F9bpZ2S4VfvSdJpzqk4KXAXTnUSanvBvG3SgRcAeNyvF3H9pxQ0/rKi519liQd4
	TkKyc0IDZShveF9YBPCsJWM8bCHvvzaPByyrhbGM2bw588Wi9WUw2FcPUVXT0454OXo=
X-Received: by 2002:a17:90b:3886:b0:3b0:9a0d:b825 with SMTP id 98e67ed59e1d1-3b96ffa9695mr2061311a91.45.1797525326350;
        Thu, 17 Dec 2026 08:35:26 -0800 (PST)
Received: from [10.0.2.15] ([167.103.88.81])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951712b8esm11061609a91.1.2026.12.17.08.35.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:35:25 -0800 (PST)
Message-ID: <3007703085dff759e988a4568fcd5301c017408a.camel@gmail.com>
Subject: Re: [PATCH 1/2] nvme-fabrics: bound ctrl_loss_tmo
From: Martin George <martinus.gpy@gmail.com>
To: sashiko-reviews@lists.linux.dev, linux-nvme@lists.infradead.org
Date: Thu, 17 Dec 2026 22:05:22 +0530
In-Reply-To: <sashiko-outbox-274819@kernel.org>
References: <20261217083822.8174-1-martinus.gpy@gmail.com>
	 <20261217083822.8174-2-martinus.gpy@gmail.com>
	 <sashiko-outbox-274819@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_083527_750632_6435DE69 
X-CRM114-Status: GOOD (  28.25  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-12-17 at 08:49 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Is this description accurate for the current tree?
> nvme_ctrl_reconnect_delay_store() returns the error from kstrtou32()
> (such as -ERANGE) rather than -EINVAL and applies no lower or upper
> bounds, accepting 0 and values up to UINT_MAX.=C2=A0 fast_io_fail_tmo als=
o
> has
> no upper bound beyond signed int parsing in either
> nvmf_parse_options()
> or nvme_ctrl_fast_io_fail_tmo_store().
>=20

Both bound their values and return -EINVAL in the nvme-7.4 tree (not
yet merged in the current nvme-7.5 tree): reconnect_delay rejects !v ||
v > INT_MAX / HZ (via commit af904d3b2c6d), and fast_io_fail_tmo
rejects > INT_MAX / HZ (via commit ed666c3cbdce). The commit message
follows exactly that precedent, so the description is accurate IMO.


> > diff --git a/drivers/nvme/host/fabrics.c
> > b/drivers/nvme/host/fabrics.c
> > index c1a23757f642c..d89db7302ab09 100644
> > --- a/drivers/nvme/host/fabrics.c
> > +++ b/drivers/nvme/host/fabrics.c
> > @@ -1097,6 +1097,11 @@ static int nvmf_parse_options(struct
> > nvmf_ctrl_options *opts,
> > =C2=A0	} else {
> > =C2=A0		opts->max_reconnects =3D DIV_ROUND_UP(ctrl_loss_tmo,
> > =C2=A0						opts-
> > >reconnect_delay);
> > +		if (opts->max_reconnects > INT_MAX / opts-
> > >reconnect_delay) {
> > +			pr_err("Invalid ctrl_loss_tmo %d\n",
> > ctrl_loss_tmo);
> > +			ret =3D -EINVAL;
> > +			goto out;
> > +		}
>=20
> [Severity: Medium]
> Does rejecting INT_MAX here and in nvme_ctrl_loss_tmo_store() cause a
> userspace regression and break sysfs round-tripping?
>=20
> Because INT_MAX (2147483647) is prime, DIV_ROUND_UP(INT_MAX, delay)
> exceeds INT_MAX / delay for every reconnect_delay from 2 through
> INT_MAX - 1, including the default of 10.=C2=A0 Callers passing INT_MAX t=
o
> the connect parser or sysfs now get -EINVAL, and the clamped INT_MAX
> value emitted by nvme_ctrl_loss_tmo_show() (added in 437e412b9130
> ("nvme-sysfs: avoid overflow in ctrl_loss_tmo_show()")) can no longer
> be
> written back to nvme_ctrl_loss_tmo_store().
>=20

This is the intended trade-off. ctrl_loss_tmo =3D INT_MAX with the
default reconnect_delay =3D 10 is a ~68-year timeout whose max_reconnects
* reconnect_delay product isn't representable in the int that _show()
reports. It was previously accepted and read back clamped/garbage;
-EINVAL is the honest outcome, matching how reconnect_delay,
fast_io_fail_tmo and keep_alive_tmo already reject out-of-range input.
The lossy INT_MAX clamp in _show() doesn't make that value legitimately
round-trippable.


> > diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> > index 65850d38337a3..34ce2e55341d6 100644
> > --- a/drivers/nvme/host/sysfs.c
> > +++ b/drivers/nvme/host/sysfs.c
> > @@ -612,9 +612,19 @@ static ssize_t nvme_ctrl_loss_tmo_store(struct
> > device *dev,
> > =C2=A0
> > =C2=A0	if (ctrl_loss_tmo < 0)
> > =C2=A0		opts->max_reconnects =3D -1;
> > -	else
> > -		opts->max_reconnects =3D DIV_ROUND_UP(ctrl_loss_tmo,
> > -						opts-
> > >reconnect_delay);
> > +	else {
> > +		int max_reconnects =3D DIV_ROUND_UP(ctrl_loss_tmo,
> > +						=C2=A0 opts-
> > >reconnect_delay);
> > +
> > +		/*
> > +		 * nvme_ctrl_loss_tmo_show() returns ctrl_loss_tmo
> > as the
> > +		 * product of max_reconnects and reconnect_delay
> > in an int.
> > +		 * Reject values that would cause this product to
> > overflow.
> > +		 */
> > +		if (max_reconnects > INT_MAX / opts-
> > >reconnect_delay)
> > +			return -EINVAL;
> > +		opts->max_reconnects =3D max_reconnects;
> > +	}
>=20
> [Severity: Medium]
> Can 32-bit unsigned wraparound in DIV_ROUND_UP() bypass the new
> overflow
> check?
>=20
> opts->reconnect_delay is an unsigned int that
> nvme_ctrl_reconnect_delay_store() allows setting up to UINT_MAX.=C2=A0
> When
> opts->reconnect_delay is UINT_MAX and ctrl_loss_tmo is 600,
> ctrl_loss_tmo + opts->reconnect_delay - 1 wraps modulo 2^32 to 598,
> so
> DIV_ROUND_UP() evaluates to 0.=C2=A0 The guard then tests 0 > 0, passes,
> and
> stores opts->max_reconnects =3D 0, causing nvmf_should_reconnect() to
> give
> up immediately on disconnect instead of returning -EINVAL.
>=20
> Bounding reconnect_delay to INT_MAX or computing the division in 64-
> bit
> arithmetic avoids this wraparound.
>=20

This isn't reachable: reconnect_delay is bounded to INT_MAX / HZ in
nvme_ctrl_reconnect_delay_store() (via commit af904d3b2c6d), so the sum
can't wrap a 32-bit unsigned for any HZ >=3D 1. The same check rejects 0,
so there's no divide-by-zero either.


> [Severity: Medium]
> Can concurrent writes to reconnect_delay race with the three unlocked
> reads of opts->reconnect_delay in nvme_ctrl_loss_tmo_store()?
>=20
> DIV_ROUND_UP() evaluates opts->reconnect_delay twice and the new
> check
> reads it a third time, while nvme_ctrl_reconnect_delay_store()
> updates it
> without locking or WRITE_ONCE():
>=20
> CPU0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 CP=
U1
> nvme_ctrl_loss_tmo_store() /* 0 */
> =C2=A0 numerator: read reconnect_delay (1000)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0
> nvme_ctrl_reconnect_delay_store()
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 opts->reconnect_delay =3D 1
> =C2=A0 divisor: read reconnect_delay (1)
> =C2=A0 max_reconnects =3D (0 + 1000 - 1) / 1
> =C2=A0 opts->max_reconnects =3D 999=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 <-- bogus value for input 0
>=20
> A concurrent store between DIV_ROUND_UP() and the bounds check can
> also
> spuriously return -EINVAL if reconnect_delay increases, or divide by
> zero
> if 0 is written.=C2=A0 Snapshotting opts->reconnect_delay once with
> READ_ONCE() (or serializing the timeout stores with a lock) prevents
> the
> inconsistent reads.

Well, the existing DIV_ROUND_UP() already reads reconnect_delay twice,
so this race isn't new. reconnect_delay is always >=3D 1 (0 rejected on
store), so no divide-by-zero; worst case is a slightly off
max_reconnects, which _show() anyways clamps.

-Martin

