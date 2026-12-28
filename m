Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E39FD606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 06:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rv7EMgB/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T/rYBVpb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Pn2c5dQtGN0ygZrfkMY0FHxZELHtHkDdFXbgyP/vp+Q=; b=Rv7EMgB/bNF42y
	S4blIxzc3sSbFRhuVtapvmH3yYffJHDrqD2eyP2P/6q8kaP2HIwY9c+OUo20XvjbsP7Yc1CwmCFOW
	v9UFn6PzXF0TLyVxu4nnpe04xLuFKq0l29RjTDzvBFbIuX8PspMjROOnFB8tOBxAFOlobc2KpXZMP
	ABg4mw8ocSBGTGfzX8JvD0tajpFORUM3csi87VuayepsETXFOH2buIqcn/x0sFuRiADS8km8gOUdt
	OQG6cI0rPKe6p1JXspGV29oCSJrPOvYYLqlYRINPhceFpsYXH+C5Kk3UJYdHdRpZLgAqh0iTNEQ5Z
	8YxvbN4PbRmE6kIeEGEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3nu-00000001fXf-2jtc;
	Mon, 28 Dec 2026 06:01:54 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3nt-00000001fXV-1opP
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 06:01:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 91F9360F1B;
	Mon, 28 Dec 2026 06:01:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3570C1F000DB;
	Mon, 28 Dec 2026 06:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798437712;
	bh=Pn2c5dQtGN0ygZrfkMY0FHxZELHtHkDdFXbgyP/vp+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T/rYBVpbTSDIcOeCW0anE8HAnE/4TV1vMSvmrvR5TcOBKe9QESyluGQcFHfOze2ju
	 Eaih7ii2l9K203acheugaZ2C3tNTUZRSy3Mdd5EaUstYKh+tRANRWboCOeDmcPnzgq
	 /WlhMoZKMR3wdncr2AcoXDTqX9Lt/5/JXwNXXPqnXM+/MVX5JQ7T3sfi996I+gwA8o
	 iDWrwWqEoLf7EbhxwMSIyT+sQwUKq1GhX4AzwI888qfoUYeLDjUtOsloadGWQPwoPR
	 U7SL+gBtmysfMrW9PjrZxHAark7+x74gEsqviJ9j+JCByy5OAI3V5jI4tVrnzCjTXp
	 NIgvScbMwrr7Q==
Message-ID: <sashiko-outbox-290032@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] nvme: include CQE Dword 1 in the NVME_AEN uevent
To: "Guixin Liu" <kanie@linux.alibaba.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261228055114.3422885-3-kanie@linux.alibaba.com>
References: <20261228055114.3422885-1-kanie@linux.alibaba.com>
 <20261228055114.3422885-3-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 06:01:51 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] nvme: variable-width %#08x format for 32-bit NVME_AEN_DW1 in
  nvme_aen_uevent()
- [Medium] nvme: unsynchronized aen_result and aen_dw1 accesses allow
  torn AEN uevents
- [Low] nvme: unchecked kasprintf() failure drops NVME_AEN_DW1 in
  nvme_aen_uevent()
--

commit 17b10d9c48dbad063addce1ce47098111fb8fd07
Author: Guixin Liu <kanie@linux.alibaba.com>

nvme: include CQE Dword 1 in the NVME_AEN uevent

This commit adds an NVME_AEN_DW1 environment variable to the NVME_AEN
uevent to pass CQE Dword 1 for sanitize and vendor specific asynchronous
events.

> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> index cb27737733981..854d61e020e36 100644
> --- a/drivers/nvme/host/core.c
> +++ b/drivers/nvme/host/core.c
> @@ -4894,17 +4894,21 @@ static void nvme_change_uevent(struct nvme_ctrl *=
ctrl, char *envdata)
> =20
>  static void nvme_aen_uevent(struct nvme_ctrl *ctrl)
>  {
> -	char *envp[2] =3D { NULL, NULL };
> +	char *envp[3] =3D { NULL, NULL, NULL };
>  	u32 aen_result =3D ctrl->aen_result;
> +	u32 aen_dw1 =3D ctrl->aen_dw1;
> =20
>  	ctrl->aen_result =3D 0;
> +	ctrl->aen_dw1 =3D 0;

[Severity: Medium]
Can concurrent updates from nvme_complete_async_event() produce torn
NVME_AEN and NVME_AEN_DW1 pairs here?

ctrl->aen_result and ctrl->aen_dw1 are written with two separate unlocked
stores in nvme_complete_async_event() and read and cleared separately here.
During a PCIe reset, nvme_dev_disable() reaps admin CQEs (which can queue
ctrl->async_event_work), and neither nvme_dev_disable() nor
nvme_reset_work() flushes async_event_work before marking the controller
NVME_CTRL_LIVE and calling nvme_start_ctrl() -> nvme_enable_aen().  The
earlier work item can submit an AER after the LIVE transition while
nvme_enable_aen() queues async_event_work again, letting that AER complete
concurrently with nvme_aen_uevent():

CPU0 (kworker)                    CPU1 (<hardirq>)
nvme_aen_uevent()                 nvme_complete_async_event()
                                    ctrl->aen_result =3D result;
  aen_result =3D ctrl->aen_result;
  aen_dw1 =3D ctrl->aen_dw1;        <-- reads stale 0
  ctrl->aen_result =3D 0;
  ctrl->aen_dw1 =3D 0;
                                    ctrl->aen_dw1 =3D dw1;

Userspace then gets a sanitize completion uevent with NVME_AEN_DW1=3D0
instead of the target NSID, leaving a stale dw1 behind.  If a second AEN
arrives between reading aen_result and clearing both fields, this can also
pair one event's DW0 with another's DW1 and drop the second event.

Protecting both fields under ctrl->lock with spin_lock_irqsave(), or
packing them into a single atomic64_t consumed with atomic64_xchg(), would
prevent tearing and lost updates.

>  	if (!aen_result)
>  		return;
> =20
>  	envp[0] =3D kasprintf(GFP_KERNEL, "NVME_AEN=3D%#08x", aen_result);
>  	if (!envp[0])
>  		return;
> +	envp[1] =3D kasprintf(GFP_KERNEL, "NVME_AEN_DW1=3D%#08x", aen_dw1);

[Severity: Medium]
Should NVME_AEN_DW1 use %#010x (or 0x%08x) instead of %#08x?

In lib/vsprintf.c:number(), the # flag counts the 0x prefix against the
8-character field width, leaving only 6 hex digits of zero padding.
Unlike CQE Dword 0 (where bits 31:24 are reserved 0), CQE Dword 1 carries
a full 32-bit value such as a namespace ID (including NVME_NSID_ALL,
0xffffffff), so %#08x emits variable-width 6-, 7-, or 8-hex-digit strings
across the 32-bit range and breaks fixed-width matching in udev rules.

>  	kobject_uevent_env(&ctrl->device->kobj, KOBJ_CHANGE, envp);

[Severity: Low]
Can a failed kasprintf() for envp[1] silently drop NVME_AEN_DW1 from the
uevent?

Unlike envp[0], envp[1] is not checked for NULL before calling
kobject_uevent_env(), which stops scanning envp_ext at the first NULL
entry.  Because ctrl->aen_result and ctrl->aen_dw1 are already cleared, a
failed allocation broadcasts NVME_AEN without NVME_AEN_DW1 and loses the
sanitize target NSID.  Checking envp[1] (and freeing envp[0] on failure),
or formatting both short strings into stack buffers with snprintf(), would
avoid emitting a partial uevent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228055114.3422=
885-1-kanie@linux.alibaba.com?part=3D2

