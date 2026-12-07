Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11702606A31D
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 03:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iJernblC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2cKRd5Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PjnKIoRlH77J7YYPTPl9dl/0HjSJooPjfK4DWuC+A0U=; b=iJernblCiuOaZFspOu3yTRl4o2
	ljCMPBAO3D6rAjUlHx/2QhC7KJH+9BqduG+sjgaSbFuU67usLtzxiuRfrXSjO0n9MeNoJK8Sqz2I6
	1WVmhAWoB3bBbD1TnzGFthktB8pQPhIFvYVo6JaspU0eQSP4mK60+VXBorPR0baJZUi2zgV6x+FGv
	09s9NzJrhLbvyZtWEBFvGQzXYamOflP+hJbMIntB0GV08AeMnGN6g/5+rVPcXPPv5ofXYjR2pp/fY
	yG0+0zD7TMWEyhSI9vrX9nNZ3z7BT5DhiFIn9cvsrqVQSgDr1edvh/T3wgEOnyYbuA621V2PVdIPV
	lEOJBCag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPJV-00000004X4F-1c21;
	Mon, 07 Dec 2026 03:22:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPJT-00000004X3t-2s5F
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 03:22:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 600C040F7F;
	Mon,  7 Dec 2026 03:22:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33BFD1F0093B;
	Mon,  7 Dec 2026 03:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613771;
	bh=PjnKIoRlH77J7YYPTPl9dl/0HjSJooPjfK4DWuC+A0U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V2cKRd5Y4AebXjMksyOT/+5ECttDimw9UlrhdYD335qThX5YPRSgMHpKQoGQTD7Go
	 bgoGCnmyPTrx7I7WQdYfGs65K+onKl0tkGhRXUBtClieaavwOdunXYDcptWjSywJCr
	 TjpDB7eoWmi4m09+J8qPAzh8B66ELcwzJIWEjbCfJX5uqCWc4o1pSjeliDiLGP5a62
	 F2aqxf61op3NJiIQud+sl8p8WffIh7EyQgAUOdfz1bgLwG9ekauzR+DobdDon8Cpqy
	 F96Ylj9YcNHhdcKFRRzsqEnBwZkzqcVoDEGvEN9bso+6Bw7vTo2slWzXECe6NE8aJT
	 BVZfGiWqZ9BEQ==
Message-ID: <sashiko-outbox-253205@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvme-fabrics: drop nvmf_dev_mutex in nvmf_dev_show() to
 avoid deadlock
To: "Mostafa Amin" <mostafa.amin@windriver.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261206-fix-krn-2026-0010-v1-1-2b3188ac1d78@windriver.com>
References: <20261206-fix-krn-2026-0010-v1-1-2b3188ac1d78@windriver.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:22:50 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvme-fabrics: unpaired READ_ONCE() on ctrl->cntlid in
  nvmf_dev_show()
--

commit dd9dbfbeda4767ffc5d90451bf70a31366ca4abd
Author: Mostafa Amin <mostafa.amin@windriver.com>

nvme-fabrics: drop nvmf_dev_mutex in nvmf_dev_show() to avoid deadlock

This commit removes nvmf_dev_mutex from nvmf_dev_show() and uses
smp_store_release()/smp_load_acquire() to publish seq_file->private
between nvmf_dev_write() and nvmf_dev_show().

> diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
> index 5ed91557f0706..4a59d8e34254b 100644
> --- a/drivers/nvme/host/fabrics.c
> +++ b/drivers/nvme/host/fabrics.c

[ ... ]

> @@ -1455,18 +1456,18 @@ static int nvmf_dev_show(struct seq_file *seq_fil=
e, void *private)
>  {
>  	struct nvme_ctrl *ctrl;
> =20
> -	mutex_lock(&nvmf_dev_mutex);
> -	ctrl =3D seq_file->private;
> +	/*
> +	 * Pair with smp_store_release() in nvmf_dev_write().  Once published,
> +	 * ctrl stays valid until nvmf_dev_release() after all readers finish.
> +	 */
> +	ctrl =3D smp_load_acquire(&seq_file->private);
>  	if (!ctrl) {
>  		__nvmf_concat_opt_tokens(seq_file);
> -		goto out_unlock;
> +		return 0;
>  	}
> =20
>  	seq_printf(seq_file, "instance=3D%d,cntlid=3D%d\n",
> -			ctrl->instance, ctrl->cntlid);
> -
> -out_unlock:
> -	mutex_unlock(&nvmf_dev_mutex);
> +		   ctrl->instance, READ_ONCE(ctrl->cntlid));

[Severity: Low]
Should nvmf_connect_admin_queue() also use WRITE_ONCE() when updating
ctrl->cntlid?

nvmf_connect_admin_queue() still does a plain store (ctrl->cntlid =3D
result & 0xFFFF) during reconnects.  Racing with READ_ONCE() here still
triggers a data race under CONFIG_KCSAN_STRICT=3Dy and does not prevent
store tearing on the write side.

Pairing this with WRITE_ONCE(ctrl->cntlid, result & 0xFFFF) in
nvmf_connect_admin_queue() would avoid the unpaired access.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-fix-krn-20=
26-0010-v1-1-2b3188ac1d78@windriver.com?part=3D1

