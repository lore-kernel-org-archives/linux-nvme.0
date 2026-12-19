Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A32606A32D
	for <linux-nvme@archiver.kernel.org>; Sat, 19 Dec 2026 03:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j51GKimL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTHbDsKY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RnyQSrrZxWmyAOhSk9gaFnFL0kP6T+nFRoPrEP3pRmg=; b=j51GKimLHuZ8r2
	Srj7wSFQ+83OKOvh2vpqdulV0XGAeeo0DjMCalVIQRgFJKTL2UdCLHh+nmhnAzZoOX3Xsn5AisTrP
	XJhLCW3yRuPMuKk7JftmuXlUPOmHt0lnunVs2rZkyjo8XWOd4CjAuA0Z2qmtr1moM2O/rUZHMvdTI
	n73CjYG2Hfh7VuLDfK9Cw+HFV7lYnJn4IQ204euDw5SGDdcO1UdqyelEuv2V+UQr3IpDNCQWb+AC1
	hX6Qo7DmFuEKKxMAQqNnBQWti8YIJW6GPXSpruz9nOWXxHYbf6HVa0fPM30omHbpYgfz3AtOVQrdj
	lNhz5AsQJfgyabX7z/4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xel0G-00000003ypV-0mPc;
	Sat, 19 Dec 2026 03:21:00 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xel0E-00000003ypP-1kRz
	for linux-nvme@lists.infradead.org;
	Sat, 19 Dec 2026 03:20:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 80FD0600FE;
	Sat, 19 Dec 2026 03:20:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25E0A1F000D9;
	Sat, 19 Dec 2026 03:20:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797650457;
	bh=RnyQSrrZxWmyAOhSk9gaFnFL0kP6T+nFRoPrEP3pRmg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GTHbDsKYZgGuxxZRVcJmQdyErmplCkcYCYn0CSGVEOA7gxat37awASYa/FqN3YsoA
	 e8orpJBRkraM8dyMq2JB4mk5DT/XZ/r9tLCz/z1y3F09Rl4mdHqQed+kzqjNJubme7
	 +6Tf9NGVjudmJ5Eu9jS2cd86saf1qEG9K0tAqvQ+NSCHHWZCLQTbiti+ZRpA0nc7YT
	 7NW7sGPpYm/X/BtWoeAgo8E6IYUb8v6xnb76uyUILULeYFQKQ2+RqRUC1tW3RUfnB8
	 BzZ8LWJ5R/pUnOqmSsUipBgP1eDIZa+Pbt6Q0/ZrJmHSZWyX6vPODy6g/BKde0ZIrZ
	 rF7UYoA0UVTdg==
Message-ID: <sashiko-outbox-278946@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvme: hold transport module during sysfs controller
 deletion
To: l1za0.sec@gmail.com
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261219030547.3439736-1-l1za0.sec@gmail.com>
References: <20261219030547.3439736-1-l1za0.sec@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 03:20:56 +0000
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nvme: Fixes tag cites 70fbfc47a392 instead of introducing commit
  b9c77583b0a2
--

commit 68c8c97853ea9c9669e699c1c5cbe4d7f7621371
Author: Haocheng Yu <l1za0.sec@gmail.com>

> nvme: hold transport module during sysfs controller deletion
>
> The sysfs delete_controller operation deletes a controller synchronously
> outside nvme_delete_wq. A transport module exit that flushes the deletion
> workqueue can therefore finish while the sysfs thread is still executing
> transport teardown callbacks.
>
> Pin the controller transport before removing the sysfs attribute and
> release it after synchronous deletion completes. If the transport is
> already going away, leave the attribute in place and return an error.
> Save the module pointer before deleting the controller, which may release
> the controller object.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 70fbfc47a392 ("nvme-fc: do not wait in vain when unloading module")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>

[Severity: Low]
Should the Fixes: tag cite b9c77583b0a2 ("nvme: avoid that deleting a
controller triggers a circular locking complaint") instead of
70fbfc47a392 ("nvme-fc: do not wait in vain when unloading module")?

The cited commit only changed nvme-fc to flush nvme_delete_wq on module
exit, while nvme-tcp, nvme-rdma, and nvme-loop already flushed it.  The
race began when nvme_delete_ctrl_sync() was changed to call
nvme_do_delete_ctrl() directly outside nvme_delete_wq.

With Cc: stable@vger.kernel.org, citing the later nvme-fc commit can
cause stable backporting to skip older longterm trees (such as 6.6.y and
6.1.y) that are still affected on those transports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219030547.3439=
736-1-l1za0.sec@gmail.com?part=3D1

