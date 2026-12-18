Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF8F606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 09:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mT5hEXow;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZiHfppFV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IC0CrNBwavsj661CnpkPo6814QPXqjQV0+du3//QE1w=; b=mT5hEXowRnKS88
	2FGq4AoYPNt1epVR+6gf3rdeAnQZ+WrHXhdgoo3IzmxReDEE6aq+CdJARLxyrDax3LD+zNKxMS/1e
	ryEffeTHenuvUSCju6Rx4FFeCuFJ3juCIsc0vohCDBUiDPAQi18RcCei9sztF1QnSvF0f1fe1svvG
	Nc7lS6k2TvPc8h1+T0IdRl2K/gIpxy2aSum7dl1jQWcA0VC6ZdfR2v6kxZaueBTmk7/V3TlDG8uda
	NEHDNMWRO6HKX67PKz3M/G1nJw+3V9RNLB4r+CYf3w/uTHqPJrJCb184dBIj+iS6+rCM+AvYH9FnZ
	2kDlnTlYfOcGAS40YKCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUaE-00000001tA9-1o8H;
	Fri, 18 Dec 2026 09:49:02 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUaB-00000001t9S-1dN2
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 09:49:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D596F450E5;
	Fri, 18 Dec 2026 09:48:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A70711F000D9;
	Fri, 18 Dec 2026 09:48:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587338;
	bh=IC0CrNBwavsj661CnpkPo6814QPXqjQV0+du3//QE1w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZiHfppFV04930R8WEq3PFlRmcUhxGGYLhMP07UKUMabaK0SSLRh1vu+UbDBfWhhiQ
	 Ir0x8yG8Wr2qJ+Nad4VoZ30M4MRYR3doGtqbrQAGWVbwmuKcLf/yOcxX2Gm9epigVt
	 j2xL1jsDoaaxe4mhwZE2iPPKYsq/kDrsi03JkL3wQLctW8oH9zhU6ulS32u0Rr1zr+
	 nyRX88irITTur7vnZbL2IvrFRRmTQbigHul4EuB6s2JxHcvzan9G28OUB1DL7h03vx
	 UnrCVcd4SjEGXfMJ0fDe4k+uEUr8DTOCjTKUMIQlaD6DD5eUVIE6KNJHj5MLplwMFH
	 TiU0UAI9c62VA==
Message-ID: <sashiko-outbox-277229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet: don't export a zero lba_shift for file-backed
 namespaces
To: "Soumyadip Saha" <soumyadipsaha1990@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261218093959.48196-1-soumyadipsaha1990@gmail.com>
References: <20261218093959.48196-1-soumyadipsaha1990@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:48:58 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvmet: nvmet_file_fallback_blksize_shift() bypasses sb_bdev
  on overlayfs
--

commit 45332278314d1c9a4ec11e8fafbccd61c90e290e
Author: Soumyadip Saha <soumyadipsaha1990@gmail.com>

nvmet: don't export a zero lba_shift for file-backed namespaces

This commit adds nvmet_file_fallback_blksize_shift() to compute a fallback
LBA size from STATX_DIOALIGN, the backing filesystem's block device logical
block size, or 512 bytes when i_blkbits is below SECTOR_SHIFT.

> diff --git a/drivers/nvme/target/io-cmd-file.c b/drivers/nvme/target/io-c=
md-file.c
> index f3bec4073e136..9307cd0b5bf39 100644
> --- a/drivers/nvme/target/io-cmd-file.c
> +++ b/drivers/nvme/target/io-cmd-file.c
> @@ -30,6 +30,25 @@ void nvmet_file_ns_disable(struct nvmet_ns *ns)
>  	}
>  }
> =20
> +/*
> + * Some file systems, e.g. overlayfs, leave i_blkbits at zero.  Fall bac=
k to
> + * the direct I/O alignment of the backing file like loop does.
> + */
> +static u8 nvmet_file_fallback_blksize_shift(struct file *file)
> +{
> +	struct block_device *sb_bdev =3D file->f_mapping->host->i_sb->s_bdev;
> +	unsigned int size =3D SECTOR_SIZE;
> +	struct kstat st;
> +
> +	if (!vfs_getattr(&file->f_path, &st, STATX_DIOALIGN, 0) &&
> +	    (st.result_mask & STATX_DIOALIGN) && st.dio_mem_align)
> +		size =3D st.dio_offset_align;
> +	else if (sb_bdev)
> +		size =3D bdev_logical_block_size(sb_bdev);
> +
> +	return ilog2(clamp(size, SECTOR_SIZE, 4096U));
> +}

[Severity: Medium]
Is sb_bdev always NULL on overlayfs?

Overlayfs mounts a nodev superblock whose s_bdev is NULL, and ovl_open()
leaves file->f_mapping->host pointing at the overlayfs inode rather than the
underlying file's inode.  The else if (sb_bdev) fallback is therefore never
taken on overlayfs.

When overlayfs is stacked over a filesystem without STATX_DIOALIGN on a 4Kn
block device (such as ext2), this falls back to 512 bytes.  Because
nvmet_file_ns_enable() opens the backing file with O_DIRECT by default,
non-4K-aligned host I/O then fails with -EINVAL (NVME_SC_INVALID_FIELD).

Unwrapping the backing inode via d_real_data_inode() (as file_check_backing=
()
already does) or falling back to st.blksize from vfs_getattr() would pick up
the underlying alignment instead of collapsing to 512 bytes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218093959.4819=
6-1-soumyadipsaha1990@gmail.com?part=3D1

