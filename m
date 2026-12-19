Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D53606A331
	for <linux-nvme@archiver.kernel.org>; Sat, 19 Dec 2026 04:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qG+I5XBu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P54IGr5I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O2RMASrUK9LmibSM+zgTuCkr7x1ZsTAzsuuvRTykLxg=; b=qG+I5XBuM4Xgco
	EUMyODeGr0WiTo6NMK+UPta/JGwb1rCMkCFj/ggOL7reZtvpDPHVjc3794WOzhwLRbg/uu4Ov0cTD
	J8O5slc673+p7a8uU+vuyh0tWjMGokMVtobps2K9IHQ93wgbKCoICviS5pmCBZBvtzNP+lByImfVo
	zaNTvZv99rR8q9ndK1XqV0wtKviUs/Tx8WjbsZE8i4brtJwjHzp8647W7oPMNq4Y0IZe1EzFQBA6u
	CfpPLTUlOsaXrtPaUqRCcUwuVxnRb+aL1q1VqM8vIMyQpH4z00rRaUnLJRChURse7YUaupnkrQsmq
	1ByXICJvg+ubJtLVcurQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xelcl-0000000409a-3spJ;
	Sat, 19 Dec 2026 04:00:47 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xelch-0000000409S-1Kh5
	for linux-nvme@lists.infradead.org;
	Sat, 19 Dec 2026 04:00:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 741D460E1F;
	Sat, 19 Dec 2026 04:00:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1708A1F000D9;
	Sat, 19 Dec 2026 04:00:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797652842;
	bh=O2RMASrUK9LmibSM+zgTuCkr7x1ZsTAzsuuvRTykLxg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P54IGr5IeqQ9cnWf9cSOyf6092SOF/DAJIM+5x8k8yBijr3za8uuZyUfDtDJLvDvy
	 ogw5WFdrK95XLfAK5fRq4d4G1GgwxC+2ArE8LbKmeNcHlX+W9wdZE5oktR/LkhUSpJ
	 3SGaFgxBkuGTCPdoq1HtB//+XvSR/3P8IurNH/tAYoq6R4bkkRM8Rywz3f94OLCpSm
	 oy2seve4VkFxtV+YumGBiYFKxzMG798XfkJXLeLmb46+D7MdM8qvoUO8Zwef/tM3Ge
	 Hruij3ymUFcPoTqNHTa6udJQFP8c897kKXAkKYF4HVNvUcaHXs+7IPiP4qd9TFxE24
	 fCHOIIqCBLD+A==
Message-ID: <sashiko-outbox-278970@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] nvmet: use vfs_getattr() for the size and block size
 of file namespaces
To: "Chung-Wei Lan" <zwwe1f@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261219034741.435692-1-zwwe1f@gmail.com>
References: <20261219034741.435692-1-zwwe1f@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 04:00:41 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvmet: vfs_getattr() checks kworker LSM creds in
  nvmet_file_ns_getattr()
- [Medium] nvmet: AT_STATX_FORCE_SYNC stalls workers in
  nvmet_file_ns_getattr()
--

commit 9da7f4c458e33fefcb93c7c06172b6797836c21c
Author: Chung-Wei Lan <zwwe1f@gmail.com>

nvmet: use vfs_getattr() for the size and block size of file namespaces

This commit replaces direct inode size and i_blkbits reads in the nvmet
file backend with a vfs_getattr() call so filesystems such as overlayfs
report the underlying size and block size, while keeping bdev_nr_bytes()
for block devices opened with buffered_io.

> diff --git a/drivers/nvme/target/io-cmd-file.c b/drivers/nvme/target/io-c=
md-file.c
> index b9d221eeef575..13c592e28db9b 100644
> --- a/drivers/nvme/target/io-cmd-file.c
> +++ b/drivers/nvme/target/io-cmd-file.c
> @@ -13,9 +13,31 @@
> =20
>  #define NVMET_MIN_MPOOL_OBJ		16
> =20
> +/*
> + * Ask the file system for the size and block size rather than reading t=
hem
> + * from the inode: overlayfs, for one, leaves i_blkbits at 0.  getattr r=
eports
> + * the size of the device node for a block device used with buffered_io,=
 so
> + * take its size from the block device.
> + */
> +static int nvmet_file_ns_getattr(struct nvmet_ns *ns, struct kstat *stat)
> +{
> +	int ret;
> +
> +	ret =3D vfs_getattr(&ns->file->f_path, stat, STATX_SIZE,
> +			  AT_STATX_FORCE_SYNC);
> +	if (ret)
> +		return ret;
> +	if (S_ISBLK(stat->mode))
> +		stat->size =3D bdev_nr_bytes(file_bdev(ns->file));
> +	return 0;
> +}
> +
>  void nvmet_file_ns_revalidate(struct nvmet_ns *ns)
>  {
> -	ns->size =3D i_size_read(ns->file->f_mapping->host);
> +	struct kstat stat;
> +
> +	if (!nvmet_file_ns_getattr(ns, &stat))
> +		ns->size =3D stat.size;
>  }

[Severity: Medium]
Should this call vfs_getattr_nosec() instead of vfs_getattr()?

vfs_getattr() runs security_inode_getattr() against current_cred().
When nvmet_execute_identify_ns() calls nvmet_ns_revalidate(), it runs
on a transport kworker rather than with the credentials that opened
ns->file.

Under an enforcing LSM policy that denies getattr to kworker
credentials, security_inode_getattr() returns -EACCES and
nvmet_file_ns_revalidate() silently drops the error, breaking online
size revalidation.

Because ns->file was already opened in nvmet_file_ns_enable(),
vfs_getattr_nosec() avoids re-checking the wrong credentials, matching
lo_calculate_size() in drivers/block/loop.c.

[Severity: Medium]
Can passing AT_STATX_FORCE_SYNC here stall admin-queue workers and
configfs locks on remote or FUSE filesystems?

On NFS, SMB, CephFS, and FUSE, AT_STATX_FORCE_SYNC bypasses the
attribute cache and forces a synchronous network RPC or userspace
upcall; on SMB, cifs_getattr() with STATX_SIZE also waits for in-flight
page-cache writeback via filemap_fdatawait().

nvmet_execute_identify_ns() runs nvmet_ns_revalidate() inline on
transport workers like nvmet_tcp_handle_req(), stalling other admin
commands and Keep-Alive handling, while nvmet_ns_revalidate_size_store()
and nvmet_ns_enable_store() hold subsys->lock and nvmet_config_sem.

Passing 0 (AT_STATX_SYNC_AS_STAT) or AT_STATX_DONT_SYNC avoids forcing
synchronous remote revalidations, as overlayfs does not require
AT_STATX_FORCE_SYNC to report the underlying size and block size.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219034741.4356=
92-1-zwwe1f@gmail.com?part=3D1

