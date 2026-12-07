Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE11606A31D
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 09:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zHMkrjGM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaKnRac9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yxhRZ6/GR9QomQz97BkqzPKkP8Y5w814FetGT4mzoKg=; b=zHMkrjGMuydYdWz/VfzDQWWohA
	6nP9ERoKWHibWrThB8aVCj5UL581EGdqyxHqFV41GHqzYIjKZ0rmF1k5RizvRfQjkFmT1p+Z98j7K
	PkjWiZx4sxthoH4E2RG2G8+7FDh7/Flyt/F4dGOyuN/yJU2PLoQHnG1mLLIzuFvWHtLbNJRMTbmKb
	Zj5T3iPo4itTpeIAMTdFzMMcMY2TZHOhbNhr3+QSho73Tg2dFyZuepR0QWd8JnuNp26rNrwQC9nVg
	rbWo97H0rox1Wl5U7G2WEZLfRVLr2HufhhkqxonHZ9QXhvKL2eWy+z4dG9GWD7JFtmna5EZZsVkIw
	ie5HhZFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVUz-00000005Afe-0EJs;
	Mon, 07 Dec 2026 09:59:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVUx-00000005AfR-2aC5
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 09:59:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BB20560F08;
	Mon,  7 Dec 2026 09:59:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6557D1F00936;
	Mon,  7 Dec 2026 09:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637546;
	bh=yxhRZ6/GR9QomQz97BkqzPKkP8Y5w814FetGT4mzoKg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IaKnRac9FjxfJ3Gpsduh32HFLwU/JSIrUJZvWnUFLEQYDRzcDg5tNc53LmREhWgmo
	 42TSyDw1JuOFAJjR1EOpXnnDw5ZOw37BXXgSRsbnesEz1hWZp6goswuVuX7WPgGHOQ
	 cVicLFc+hi6UQijgdwyb/7Jp2iQ4vGLMmYgV5uMDr2KY1xTavPEWil4ErYEJNt1s1t
	 bcIN2YTGLjjQS09wncTh7b9PKqJdYZ3M/Tw/E+V6bIYJtUELr2qyJ4XZJvRqfTqybl
	 edTnlAGJwRb/NJfR8Ti8piZC65LL0lcntMypb0P+NtvNwG3We7iDXdOgaGPwUk/3BV
	 jwFf6MdRBqYgg==
Message-ID: <sashiko-outbox-253745@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] nvme: round physical block size down to a power of
 two
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261207094206.3060084-1-dayou5941@163.com>
References: <20261207094206.3060084-1-dayou5941@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:59:06 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nvme: rounddown_pow_of_two(0) UB in nvme_update_disk_info()
- [Medium] nvme: nvme_update_disk_info() rounds physical_block_size to
  non-divisor
--

commit b36f4e51d8f028da6ec9ad0765b3f268db382b2e
Author: Li Youhong <liyouhong@kylinos.cn>

nvme: round physical block size down to a power of two

This commit guards the NPWG byte-size multiplication in
nvme_update_disk_info() against overflow and rounds physical_block_size
down to a power of two while leaving io_min set to the NPWG-derived value.

> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> index d602425e05295..e9591c426d843 100644
> --- a/drivers/nvme/host/core.c
> +++ b/drivers/nvme/host/core.c

[ ... ]

> @@ -2147,6 +2153,14 @@ static bool nvme_update_disk_info(struct nvme_ns *=
ns, struct nvme_id_ns *id,
>  	 */
>  	lim->logical_block_size =3D bs;
>  	lim->physical_block_size =3D min(phys_bs, atomic_bs);
> +	/*
> +	 * NPWG is only a preferred write granularity and need not yield a
> +	 * power-of-two size (e.g. LBA=3D512, NPWG=3D2 -> 1536). The block layer
> +	 * requires physical_block_size to be a power of two.
> +	 */
> +	if (!is_power_of_2(lim->physical_block_size))
> +		lim->physical_block_size =3D
> +			rounddown_pow_of_two(lim->physical_block_size);

[Severity: Medium]
Can this call rounddown_pow_of_two(0) when atomic_bs overflows?

nvme_configure_atomic_write() computes (1 + le16_to_cpu(id->nawupf)) * bs
without checking for 32-bit overflow.  With a 64 KiB logical block size
and id->nawupf =3D=3D 0xffff, atomic_bs wraps to 0 and makes
lim->physical_block_size 0.

Because is_power_of_2(0) is false, rounddown_pow_of_two(0) evaluates
1UL << (fls_long(0) - 1).  That triggers shift-out-of-bounds undefined
behavior (and yields 0x80000000 on 32-bit modulo-shift CPUs) instead of
letting blk_validate_limits() clamp 0 to logical_block_size as before.

Checking for zero before rounding, or guarding the multiplication in
nvme_configure_atomic_write() with check_mul_overflow(), avoids this.

>  	lim->io_min =3D phys_bs;
>  	lim->io_opt =3D io_opt;

[Severity: Medium]
Does rounding physical_block_size down to a non-divisor of phys_bs break
io_min and alignment_offset on stacked and multipath disks?

Whenever phys_bs is not a power of two and phys_bs <=3D atomic_bs (such as
1536 for 512-byte LBAs with NPWG=3D2), rounddown_pow_of_two() yields a
power of two strictly between phys_bs / 2 and phys_bs (1024), which can
never divide phys_bs.

Native multipath stacks path limits in nvme_update_ns_info() via
queue_limits_stack_bdev() -> blk_stack_limits().  There, io_min not being
a multiple of physical_block_size resets io_min to physical_block_size,
sets BLK_FLAG_MISALIGNED (alignment_offset becomes -1), and logs a notice.

Even on single-path disks, blk_validate_limits() rounds io_opt down to a
multiple of physical_block_size, truncating odd multiples of NPWG (for
example NOWS=3D2 yields io_opt 1024 < io_min 1536).

Using the largest power-of-two divisor of phys_bs capped by the atomic
limit (e.g. min(phys_bs & -phys_bs, rounddown_pow_of_two(atomic_bs)))
keeps physical_block_size a power of two that divides phys_bs and
NPWG-aligned io_opt.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207094206.3060=
084-1-dayou5941@163.com?part=3D1

