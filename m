Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 613B3606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 12:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uzx5ijqZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQQmzrbI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AlcEdsxxizH9l9aIlin7LeCbAlnEZSUoAXnGY5ajbbE=; b=uzx5ijqZLGj//z
	kHy+N/OttPu5LPNGlAv2DGIEanPp5Q/oUIVl9R/tJb20BYnHmHmlU756JeMWhSCbGXoMNXuPmUzKF
	2hFAZbM7mWv5d7NhnSa26Mg40a6hqU/f5leFXATOMNpfelR6ub3/KVWUxwtbo0CvbPvA/mpDDIsry
	gHkIBCT8QGwwe63OoopfuIcwLoE7On140XVOtbizmKLw5hUy/wasBOOsILxPc0vE1aINcXv021w5K
	EdO5bW7LadDK6bQ70EI95ceNn6Jn4JYJMWAAb1uuROVXqvKU29TPzv2r/NKhLXFAiP8kSo0BkpwAV
	RAttRGoF+n44RfQkJ95w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdUh-0000000F4KZ-2Ul7;
	Thu, 10 Dec 2026 12:43:31 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdUg-0000000F4KH-2MTs
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 12:43:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4E85D40132;
	Thu, 10 Dec 2026 12:43:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2018C1F0092B;
	Thu, 10 Dec 2026 12:43:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906610;
	bh=AlcEdsxxizH9l9aIlin7LeCbAlnEZSUoAXnGY5ajbbE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AQQmzrbI9WCSSNIt65OWBzMZcIL55nb745fXK/tBdHVoeI2CXk6BbAyHIxQae9eN7
	 AEWOHs6ITOSnBrqzasbqs0MBVZgynCN35bQYZ8ZK239faKXkPWIasWm2tALVtgEZZ6
	 1FDZL+r1bRhLgpydlh7GqKD5yGHWDQoekrzPSKXFr3suFgWCnBpvj8TEoByB0+Bi6J
	 jXzxAAR9h+R6oWc/DQIVrQG++nqrAvtOsSAMIkXv5H9s8vd3WeLo6zEDAmN0LJLErb
	 xf13ivJqDfZukqgCT+rFYT8aBnhko7qhG2z9212jTHf+SH5s3QMzs1rrX6Nfpf3gWN
	 RqLFUSGtgpaYw==
Message-ID: <sashiko-outbox-261071@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] nvmet: fix passthru reference lifecycle and locking
 races
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261210122630.497-1-luob87709@gmail.com>
References: <20261210122630.497-1-luob87709@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 12:43:29 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvmet: unnecessary per-I/O smp_load_acquire() on
  subsys->passthru loads
--

commit e1f1469abddb84a3d5bede9a76be61074d91cf88
Author: Bin Luo <luob87709@gmail.com>

nvmet: fix passthru reference lifecycle and locking races

This commit publishes subsys->passthru and NVMET_PASSTHRU_ENABLED with
release ordering, moves passthru reference acquisition into
nvmet_req_init(), and adds nvmet_is_passthru_subsys_locked() to serialize
passthru checks under subsys->lock.

> diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
> index 2c2460ef5e2b7..5986c4c59a92e 100644
> --- a/drivers/nvme/target/nvmet.h
> +++ b/drivers/nvme/target/nvmet.h

[ ... ]

> @@ -815,39 +815,63 @@ u16 nvmet_parse_passthru_admin_cmd(struct nvmet_req=
 *req);
>  u16 nvmet_parse_passthru_io_cmd(struct nvmet_req *req);
>  static inline bool nvmet_is_passthru_subsys(struct nvmet_subsys *subsys)
>  {
> -	return subsys->passthru &&
> -		test_bit(NVMET_PASSTHRU_ENABLED, &subsys->passthru->flags);
> +	/* Pairs with smp_store_release() in nvmet_subsys_passthru() */
> +	struct nvmet_passthru *passthru =3D smp_load_acquire(&subsys->passthru);
> +
> +	return passthru &&
> +		test_bit(NVMET_PASSTHRU_ENABLED, &passthru->flags);
> +}

[ ... ]

>  static inline bool nvmet_get_passthru_ref(struct nvmet_req *req)
>  {
> -	if (!percpu_ref_tryget_live(&nvmet_req_subsys(req)->passthru->ref))
> -		return false;
> -
> -	req->p.ref_held =3D true;
> -	return true;
> +	struct nvmet_passthru *passthru;
> +	bool ret =3D false;
> +
> +	rcu_read_lock();
> +	/* Pairs with smp_store_release() in nvmet_subsys_passthru() */
> +	passthru =3D smp_load_acquire(&nvmet_req_subsys(req)->passthru);
> +	if (passthru &&
> +	    test_bit_acquire(NVMET_PASSTHRU_ENABLED, &passthru->flags) &&
> +	    percpu_ref_tryget_live_rcu(&passthru->ref)) {
> +		req->passthru =3D passthru;
> +		ret =3D true;
> +	}
> +	rcu_read_unlock();
> +	return ret;
>  }

[Severity: Low]
Can these two smp_load_acquire() loads of subsys->passthru be weakened to
READ_ONCE()?

nvmet_parse_io_cmd() calls nvmet_is_passthru_subsys() on every NVMe I/O
command, including non-passthru subsystems where subsys->passthru is NULL,
and passthru I/O hits a second smp_load_acquire() in
nvmet_get_passthru_ref().

On weakly-ordered architectures (ARM64, PowerPC, RISC-V), this adds
unnecessary acquire barriers to the I/O hot path.  All accesses to *passthru
here (&passthru->flags and &passthru->ref) are address-dependent on the
loaded pointer, so READ_ONCE() suffices to pair with smp_store_release().

test_bit_acquire() in nvmet_get_passthru_ref() is still needed because the
reads of passthru->ref and passthru->ctrl are only control-dependent on
passthru->flags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210122630.497-=
1-luob87709@gmail.com?part=3D1

