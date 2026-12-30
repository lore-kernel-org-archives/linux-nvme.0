Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F0D606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 12:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GEZeETft;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eAwyGTCF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Inn7wAI4099S90cJ55UH3DHvC1EHVfctpsg42FnQOl4=; b=GEZeETftbgwLHW
	aKMmUoHH2wAv8J7HSkdbIvtugg/1rZvyczSM9ZVD018ii7R0sD/z/8EV0YDh4UDN3aaXoLAJ51b/2
	vaJB39l94Nr9WdBQ7HLfDdYE/9v2s41Fgi4njEnlPFMxUiiVIqklnBQj59K3GvsnvCIdu/A0o4xCf
	X0FwhlNp3cyHG2okC0cpMN5UANMBp1fIMG4HwtSFInPTtHGszRtsRCaVJFhCAxWpuxdPM0by1Utu4
	ZutSFaDQqNxDkyg9KSyQ/uzrt29jKxyA3Vy6OT55JD1LzBpa+z1xFLc/tlcfXDqmREIVL6qE3e0CE
	NNHhlbsxxvsN4vk2B+Lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisTE-00000005Yte-0PDD;
	Wed, 30 Dec 2026 12:07:56 +0000
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisT5-00000005Ysc-1OEH
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 12:07:48 +0000
Received: by mail-lj1-x229.google.com with SMTP id 38308e7fff4ca-3bed8664bbcso59346771fa.1
        for <linux-nvme@lists.infradead.org>; Wed, 30 Dec 2026 04:07:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798632465; cv=none;
        d=google.com; s=arc-20260327;
        b=P6QAo5usOaXkNwvCP+B18jXX8wj/Umjx3gwXyUojPpaSdG5urSHTJxD0JcTfyNsDHN
         UTPykEJME8x5vV5nyT7XLo8sTyvTWRWIxVwMfCyHCE096imRnow15OSlwQvZ+Z4GxKmj
         7WmEV5mj64E+301hYmkzurzSFgwj9UR8x4Qkw3NdJHGKwTEDcvpSATMfVdn/evcG6A3g
         pvvYWCE44xpvEq3V7MLQ0GPc62y2Gj7qMMrrsrR4zHFvVijVd9Zz2tBsKO4Hxk1eO/ib
         eKJAt6GdfFAkwZTr4IQ6YKUXZtbz42q6HZ77BF7Z8kdW6vJ9TjuGAwOM8fBXHcGf1Gcc
         f7dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Inn7wAI4099S90cJ55UH3DHvC1EHVfctpsg42FnQOl4=;
        fh=1l/GI9WoMNfzIb99azrWy2pVVfsmQDoxhcAB34McNfw=;
        b=iubeb6QnmU7vp4GQD1qUfqyCeFPlOKb0kK4BCfzb/qFJVkHNw7desthkuRYT1pGjIu
         Q+3ox4UCu3YVCSK/UFW8FBfvUD16jyhr0G+mltGdK4SmkurOElYZAkeLinPyQLJ3FaHL
         eNGwuKeud8zrRb+1h9NyozXZVcsjny+rE3nz5BJKEM6yjAPUGwGDh8GPYPM6VQgxfQ/x
         mqWPneG40t7oQ90RH3uAV4FzDccDU3+KjhrNmTWBH8GK6+7f/Cbzwou7nBTVNm63UKU+
         fs6vv4wkd2r0wwpPRVLKOV6nu3k+FIZjk9Hr9NIZbaT0LKKC0y9W+5Hka6i3rkuHxwaT
         EWRQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632465; x=1799237265; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Inn7wAI4099S90cJ55UH3DHvC1EHVfctpsg42FnQOl4=;
        b=eAwyGTCFBAMBN6mSVzOWDQZNS5eZ6kcT3MYXFw40lM+fer2r9HRJLa6FPdchkfoWuA
         mj+BEeikZVwVQosIBStbYvWBjsF+8BFHvZzj8KHf0w0HTb7ri/fPGo60/E54SC7OuAot
         JgqidnyjaCw5XilnjpvlYY0Hh10DmWV8cCOj2bQd5CxhAaLnmkei3f9Umy7o6pt1KWBX
         Gkq69vBfXrmUFMii0y2+GyjTAt+XvMytZLdQ5Wb8dGtjGkFJvjtlRNAwF0+KYakIeiGo
         sx9mIFHTZ/Ts7DoMDleHGu6krNhAoUYn9cQTaOufsiBYmoYirGxUmsa9c5axtH1/xCTj
         ffEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632465; x=1799237265;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Inn7wAI4099S90cJ55UH3DHvC1EHVfctpsg42FnQOl4=;
        b=FyHI5vcFJPalBgbo7GH1xumXXawAyJkbPEAxVmE9ZBrbA1qpwk8kSLiP150fg8A66N
         XwrlPd24uAwfFFaoJvKD24f+/+BnzRNNT5qL6uBltzzMsWokPu3ZlVmZj0zr22NtRhVQ
         +B1HKceABKq66cSF1xEKcz4JLq+eVZU/28ddnhgskK4VIWRqgrg6Q6eIDPs5sTlkamib
         hF4WYDbx5IdtP1jtviyY1s16P2nubmetAsqvOk/sNZew8XvcAB255bLqWMTBkMDS+Tiq
         gVO/97zvUhDKsYr9bJyWHKYA6IDJ7Ia2hZeWziD0/gtR2U4TgMhACIPQhGt1hxllHZqL
         62XA==
X-Gm-Message-State: AB4q+uFF2/hFVt6VWmy6G3Gro3j/M+TteB1uXVsHX9FKxLwF06ymcbLw
	XOq3m28AR/8LyJDJi6N22/LLL168JTMu1puLVePNmzP8FQItg9ZDdNpX3+azkv28mdKOdZI/Xde
	TT2EfqudiKtKXvDf55374WqfKp65bB9hZD1++l2KfoQ==
X-Gm-Gg: AZFdTZe1WZBiZXn1b2EUuG1B0ReYGFEbJElwvdqON0/JKXcAvWah5c/ZX8LJckuGiSU
	XMVFeB8oyrGmoguRoKYk3di9H/JvSka9KkR9u2E1Qdxmf6QuaJF0t3/eqaP8aqOAbY4ogRYNr9p
	wfeM/Gni9DkFK/0vkvpkTSi+9b1I9t+/TcLyzZgPnDPCx5da9dvTcKtx28OXXeI8BK0rShciI+b
	JIGQdp/a7nNEp6RLYxrXtiQkG53W0iCRKLSQHp7ipbTHkCxk+wl4IquiOjTuU0ueqU1OwytPPBb
	D1H94HoI939aFPO44zbxwfmSHfE8jVj9C4Zjfh5I/MD5IbZbAmsE0v5bi/wsjUSF3vDCmNg76YT
	k/YLDQhdQHBMlyVk6euNCVvlKFaSSzI0EuXX/dgo/heBuWfHFDVNCnXCt5PUQ
X-Received: by 2002:a05:651c:2106:b0:3bc:cff7:2e8f with SMTP id
 38308e7fff4ca-3c25367e384mr60088921fa.9.1798632464772; Wed, 30 Dec 2026
 04:07:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230100616.927035-1-diangangli@gmail.com> <sashiko-outbox-292683@kernel.org>
In-Reply-To: <sashiko-outbox-292683@kernel.org>
From: Li Diangang <diangangli@gmail.com>
Date: Wed, 30 Dec 2026 20:07:32 +0800
X-Gm-Features: Aa3M54pYf4WfqyEengnsipdP34O9W39-LSq2HuRA31FLT83IR3-z0qGMdv3Vjvg
Message-ID: <CADPgJOtr0EHfFwF1wJ=EW+s5LLmBVK5-nuLL=JvZyHq2zY2jpw@mail.gmail.com>
Subject: Re: [PATCH] nvme-pci: tear down controller on pci_channel_io_perm_failure
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org, linux-pci@vger.kernel.org, 
	Diangang Li <lidiangang@bytedance.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_040747_402931_9DD47A37 
X-CRM114-Status: GOOD (  22.74  )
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 at 18:19, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] nvme-pci: permanent failure teardown leaves multipath
>   requeue_list bios hung
> - [Medium] nvme-pci: pci_channel_offline() check skips teardown in
>   nvme_error_detected()
> --
>
> commit c46bae0e32883c810f811357222e64ccc725e583
> Author: Diangang Li <lidiangang@bytedance.com>
>
> nvme-pci: tear down controller on pci_channel_io_perm_failure
>
> This commit updates nvme_error_detected() to transition the controller
> through NVME_CTRL_DELETING to NVME_CTRL_DEAD and queue ctrl.reset_work
> on pci_channel_io_perm_failure when the PCI channel is offline.  It also
> updates nvme_reset_work() to jump directly to teardown without reset
> failure warnings when the controller is already NVME_CTRL_DEAD.
>
> > diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
> > index d594160b14e51..9599f0c6384ca 100644
> > --- a/drivers/nvme/host/pci.c
> > +++ b/drivers/nvme/host/pci.c
>
> [ ... ]
>
> > @@ -3753,6 +3756,7 @@ static void nvme_reset_work(struct work_struct *w=
ork)
> >       dev_warn(dev->ctrl.device, "Disabling device after reset failure:=
 %d\n",
> >                result);
> >       nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DELETING);
> > + out_dead:
> >       nvme_dev_disable(dev, true);
> >       nvme_sync_queues(&dev->ctrl);
> >       nvme_mark_namespaces_dead(&dev->ctrl);
>
> [Severity: High]
> Does this teardown path leave multipath bios stranded on
> head->requeue_list?
>
> When pci_channel_io_frozen moves the controller to NVME_CTRL_RESETTING,
> nvme_available_path() still returns true for NVME_CTRL_RESETTING, so
> failed-over and newly submitted bios with no other live path are queued
> onto head->requeue_list in nvme_ns_head_submit_bio().
>
> On pci_channel_io_perm_failure, nvme_change_ctrl_state() only calls
> nvme_kick_requeue_lists() on transitions to NVME_CTRL_LIVE, and
> nvme_mark_namespaces_dead() only marks per-path ns->disk instances dead.
>
> Because nvme_remove() does not run here, bios on head->requeue_list hang
> indefinitely.  Clearing controller paths or synchronizing head->srcu and
> kicking head->requeue_work after marking the controller dead would drain
> and fail them.
>

The existing nvme_reset_work() failure path has the same behavior since
commit c7c16c5b1967 ("nvme-pci: don't unbind the driver on reset
failure").  nvme_mpath_clear_ctrl_paths() and nvme_kick_requeue_lists()
are internal to nvme-core, so draining head->requeue_list when a
controller enters NVME_CTRL_DEAD is better handled in a separate
nvme-core patch.

> [ ... ]
>
> > @@ -4350,8 +4354,13 @@ static pci_ers_result_t nvme_error_detected(stru=
ct pci_dev *pdev,
> >               nvme_dev_disable(dev, false);
> >               return PCI_ERS_RESULT_NEED_RESET;
> >       case pci_channel_io_perm_failure:
> > +             if (!pci_channel_offline(pdev))
> > +                     return PCI_ERS_RESULT_DISCONNECT;
> >               dev_warn(dev->ctrl.device,
> >                       "failure state error detected, request disconnect=
\n");
> > +             nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DELETING);
> > +             if (nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DEAD))
> > +                     queue_work(nvme_reset_wq, &dev->ctrl.reset_work);
> >               return PCI_ERS_RESULT_DISCONNECT;
> >       }
> >       return PCI_ERS_RESULT_NEED_RESET;
>
> [Severity: Medium]
> Can pci_channel_offline(pdev) be false here even after a prior
> pci_channel_io_frozen?
>
> In Xen PCI passthrough, pcifront_common_process() in
> drivers/pci/xen-pcifront.c forwards both pci_channel_io_frozen and
> pci_channel_io_perm_failure to ->error_detected() without updating
> pcidev->error_state.
>
> When Dom0 recovery fails, this early return skips the disconnect warning
> and teardown, leaving the guest controller hung in NVME_CTRL_RESETTING
> with frozen queues.
>

Before this patch, nvme_error_detected() did not tear down the
controller on pci_channel_io_perm_failure either, and
xen_pcibk_error_detected() calls kill_domain_by_device() on
PCI_ERS_RESULT_DISCONNECT anyway.  pcifront_common_process() never
updates pcidev->error_state, which already affects nvme_timeout() and
nvme_pci_ctrl_is_dead(), so any fix for DomU belongs in xen-pcifront
rather than dropping the pci_channel_offline() check here.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230100616.92=
7035-1-diangangli@gmail.com?part=3D1

