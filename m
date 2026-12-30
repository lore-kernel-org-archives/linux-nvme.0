Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E064606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 11:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ULRTKVRP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVKdlwu/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kR7WqIBRR7r3EtTlnpjtVIwh98CKG1a31gykS/GDNY4=; b=ULRTKVRPqdJiZK
	8Hoeh+p73vHH5SEnG5ZKf5PFBDelWz2eiQTToHle0CLEO3h/vkn0oA8rloPUYdyBuScz7EO17WdWo
	QmLrPoNxaflC22xAZE8qAPkHdc7do3CgZko7wZVFd9dCC9qeBo5alUmmSX2z/12luTQ0LJW8Sj3LZ
	Pvt1WVnm1uOAHLhPQLCL4LdmDESBgQqSoEWFVFgqW/z3xlV/BZjIqTVaHZ8HkFaAce42a8yglbkzh
	KRkeSJdeSCApFDphPZ3Uo8LGxlye3FPGMU0U3YgEp6rf3x48QlheDbN7h4aK7L31ok3By168NxRsN
	SLakqE3IOu8LL0z/3PYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xis6A-00000005XDT-36fZ;
	Wed, 30 Dec 2026 11:44:06 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xis68-00000005XD6-3dyU
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 11:44:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0950F609E1;
	Wed, 30 Dec 2026 11:44:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A32B21F000D9;
	Wed, 30 Dec 2026 11:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798631043;
	bh=kR7WqIBRR7r3EtTlnpjtVIwh98CKG1a31gykS/GDNY4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bVKdlwu/0uadx9TD3dVkMniqpGgd0lmmExJVmV/ve/iJwVNWCanA9xALF1qzAKL9X
	 F0CfF7GPLfFteTENmHKVH16QUfL5bqwYh99BDp+0xxVYQ1I1Je8m1s5HOYDyhML0GH
	 mpOF+jGmlTOz0xfoJO3mru6izS8LsCG3DrudanP2hk6ONQ9iEhHIwJ6g/QCrZahDTl
	 xVUCYd7jDDj94QDH4yzZyQrI9qMEa8yZYiGGwaBs5EtcWouCZMMCkNT0fRC0p9eDQ3
	 BO8WPRf+yyszhHanTMwR+uQlmCjlZZUyp6cQo8JHnM6v96RSPfIWvP9ZuSke+PNT8f
	 jgfNJlHSdedHA==
Message-ID: <sashiko-outbox-292765@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] nvme: emit capacity and read-only uevents after
 unfreezing queue
To: "Zong Cao" <zong.carry@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261229114331.694765-3-zong.carry@gmail.com>
References: <20261229114331.694765-1-zong.carry@gmail.com>
 <20261229114331.694765-3-zong.carry@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 11:44:03 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nvme: unfrozen queue window before set_disk_ro() updates
  GD_READ_ONLY
--

commit 42fa08c47878406930f92c27577d832f4de21310
Author: Zong Cao <zong.carry@gmail.com>

nvme: emit capacity and read-only uevents after unfreezing queue

This commit splits capacity updates in nvme_update_ns_info_block() and
nvme_update_ns_info() into set_capacity() while frozen and
disk_notify_capacity_change() after unfreezing, and moves set_disk_ro()
after blk_mq_unfreeze_queue() at all three namespace update sites.

> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> index cb27737733981..126c0271ae3a6 100644
> --- a/drivers/nvme/host/core.c
> +++ b/drivers/nvme/host/core.c

[ ... ]

> @@ -2561,11 +2562,14 @@ static int nvme_update_ns_info_block(struct nvme_=
ns *ns,
>  		goto out;
>  	}
> =20
> -	set_capacity_and_notify(ns->disk, capacity);
> -	set_disk_ro(ns->disk, nvme_ns_is_readonly(ns, info));
> +	old_capacity =3D get_capacity(ns->disk);
> +	set_capacity(ns->disk, capacity);
>  	set_bit(NVME_NS_READY, &ns->flags);
>  	blk_mq_unfreeze_queue(ns->disk->queue, memflags);
> =20
> +	disk_notify_capacity_change(ns->disk, old_capacity, capacity);
> +	set_disk_ro(ns->disk, nvme_ns_is_readonly(ns, info));
> +
>  	if (blk_queue_is_zoned(ns->queue)) {
>  		ret =3D blk_revalidate_disk_zones(ns->disk);
>  		if (ret && !nvme_first_scan(ns->disk))

[Severity: Medium]
Can moving set_disk_ro() after blk_mq_unfreeze_queue() and
disk_notify_capacity_change() allow writes to slip through during a
read-write to read-only transition?

Unlike set_capacity() and disk_notify_capacity_change(), set_disk_ro()
updates GD_READ_ONLY and emits the uevent together.  After unfreezing,
disk_notify_capacity_change() can block in kobject_uevent_env() on
uevent_sock_mutex and GFP_KERNEL allocations before GD_READ_ONLY is set:

CPU0                                  CPU1
nvme_update_ns_info_block()
  set_bit(NVME_NS_READY, ...)
  blk_mq_unfreeze_queue(...)
  disk_notify_capacity_change(...)
    kobject_uevent_env(...)           blkdev_write_iter()
                                        bdev_read_only(bdev) =3D=3D false
                                        ...  <-- write submitted to RO disk
  set_disk_ro(...)

During this window, concurrent writers see the disk as writable and can
submit writes onto the unfrozen queue.  For ZNS namespaces marked
NVME_NS_FORCE_RO in nvme_query_zone_info(), GD_READ_ONLY is the only
write guard because the device is not hardware write-protected.

The same unfrozen window exists for the multipath head disk in
nvme_update_ns_info(), where nvme_mpath_revalidate_paths() also schedules
head->requeue_work before set_disk_ro() runs.

Splitting the GD_READ_ONLY bit update (while frozen) from the uevent
notification (after unfreezing), analogous to set_capacity() and
disk_notify_capacity_change(), would keep the transition atomic with
respect to I/O while still avoiding the lock inversion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229114331.6947=
65-1-zong.carry@gmail.com?part=3D2

