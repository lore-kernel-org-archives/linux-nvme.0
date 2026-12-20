Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A181606A31A
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 08:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PQYUsjbm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPw6W+b6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=slCDCdlnFE6Hv5qiuZ/xuZiKnkZh09ZUZFBoeOntLXQ=; b=PQYUsjbm2j5QGz
	4XFzzMq3T8+35u2QNf8WbGCzQkICXSv01pBL4CM2hu4WJYLdnFi/7dAUhRypRVno6+ZYo2Lal7Yuj
	i0wV7d16wdYjuy3k2MsEm7quzCrtdIgb74uUkPXT61EdedIhhp6RCgEq2UwjzXZDZIWO6deMwDpxM
	QwH/PRvYudTxS/cIopNjyUZgSo5Kv6DXMxh6nmfMU12xW+J/Xm4FQ/yVsC//Co85hbzpOaXMi46jG
	jNjm0sRg1xjj8BlejfPjRixPfIvJhdHtTNrHGy7ulZxNiJ+2R5OBaxovfAAxlI5V8/HRsyAtFekoQ
	fQUdAZgBaHXlskBI5x4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfByV-00000005qN2-2DgF;
	Sun, 20 Dec 2026 08:08:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfByT-00000005qMw-0QHs
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 08:08:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8A25F403F0;
	Sun, 20 Dec 2026 08:08:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47D0D1F000D9;
	Sun, 20 Dec 2026 08:08:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797754135;
	bh=slCDCdlnFE6Hv5qiuZ/xuZiKnkZh09ZUZFBoeOntLXQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MPw6W+b6WL2+csMc6tMeTp+IgmX+ErkjtdFt3nrqoJOZCTK8ZCFVZGC9T+FyflVkB
	 cndGMNV8JI0q5NcaxkGlSHXRbB6TF7r3ZMew5+LjiD1zke3oI/ZQnDXFNN/8/tmmCf
	 Sv+wFaCpGF0v9ZNHpt0uRtSp/3Q1wJ2JJAag+TGtqSBudcaFtMjaXl3P/0z06cMYPK
	 udd3jYsWUMsPPKw8dhc498tcZM6ZMoEVG6TEfNJDMdmdp/jSJ2gIOXdagaqMASEbhh
	 BMXu+johDvNoJSHeWRfJSKzLP9SaU9sy7599idieW2xPrPM6kInZSCoIGqQYZgTVEW
	 HvywP8BUYfYTg==
Message-ID: <sashiko-outbox-280154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] nvme-pci: do not shut the controller down before a
 hibernation restore
To: =?utf-8?b?UmFtw7NuIEplc8O6cyBNaXJhbmRh?= <ramonjesusmiranda@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261220075435.1269722-2-ramonjesusmiranda@gmail.com>
References: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
 <20261220075435.1269722-2-ramonjesusmiranda@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 08:08:54 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] nvme-pci: nvme_simple_suspend() skips unquiesce and can
  deadlock CPU offline
- [High] nvme-pci: global shutdown bypass on restore risks write cache
  data loss
- [Medium] nvme-pci: nvme_pm_restoring leaks into poweroff, kexec, Xen,
  and hibernate
- [Medium] nvme-pci: shutdown=3Dfalse breaks resume detection on restore
  recovery
- [Low] nvme-pci: nvme_pm_restoring unused-but-set warning with
  CONFIG_PM_SLEEP=3Dn
- [Low] nvme-pci: PM_RESTORE_PREPARE tracking misses
  HIBERNATION_TEST_RESUME restores
- [Low] nvme-pci: restore reset path adds 2300 ms stall on
  DELAY_BEFORE_CHK_RDY drives
--

commit 02b0811301f823c14f61ca63c82a055cf22e7243
Author: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

nvme-pci: do not shut the controller down before a hibernation restore

This commit adds a PM notifier to track hibernation restore and skips
normal NVMe controller shutdown in nvme_simple_suspend() while restoring.

> diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
> index ab4ed0ac23a7f..522068cfacb6f 100644
> --- a/drivers/nvme/host/pci.c
> +++ b/drivers/nvme/host/pci.c
> @@ -4190,6 +4190,26 @@ static void nvme_remove(struct pci_dev *pdev)
>  	nvme_uninit_ctrl(&dev->ctrl);
>  }
> =20
> +/*
> + * Set between PM_RESTORE_PREPARE and PM_POST_RESTORE, i.e. while the bo=
ot
> + * kernel quiesces devices before jumping to the hibernation image.
> + */
> +static bool nvme_pm_restoring;
> +
> +static int nvme_pm_notify(struct notifier_block *nb, unsigned long event,
> +			  void *unused)
> +{
> +	if (event =3D=3D PM_RESTORE_PREPARE)
> +		nvme_pm_restoring =3D true;
> +	else if (event =3D=3D PM_POST_RESTORE)
> +		nvme_pm_restoring =3D false;
> +	return NOTIFY_OK;
> +}

[Severity: Medium]
Can nvme_pm_restoring leak into unrelated PM transitions?

When userspace opens /dev/snapshot O_WRONLY, snapshot_open() emits
PM_RESTORE_PREPARE before calling create_basic_memory_bitmaps().  If that
allocation fails, PM_POST_RESTORE is never sent and nvme_pm_notify()
leaves nvme_pm_restoring stuck true across all subsequent hibernations.

Because nvme_dev_pm_ops shares nvme_simple_suspend() between .freeze and
.poweroff, invoking SNAPSHOT_POWER_OFF on an O_WRONLY /dev/snapshot fd
also skips normal NVMe shutdown right before cutting platform power.

In addition, snapshot_open() releases system_transition_mutex while the
fd stays open, so kernel_kexec() (CONFIG_KEXEC_JUMP) or Xen do_suspend()
can run .freeze with nvme_pm_restoring true on a live system.

[Severity: Low]
Does tracking only PM_RESTORE_PREPARE miss HIBERNATION_TEST_RESUME?

In test_resume mode, hibernate() emits PM_HIBERNATION_PREPARE and calls
load_image_and_restore() -> hibernation_restore() without ever sending
PM_RESTORE_PREPARE, so nvme_simple_suspend() still requests a normal
controller shutdown on affected hardware.

> +
> +static struct notifier_block nvme_pm_nb =3D {
> +	.notifier_call =3D nvme_pm_notify,
> +};
> +
>  #ifdef CONFIG_PM_SLEEP

[Severity: Low]
Will nvme_pm_restoring trigger an unused-but-set-variable warning when
CONFIG_PM_SLEEP=3Dn?

The notifier state and callback sit outside #ifdef CONFIG_PM_SLEEP, while
nvme_simple_suspend() is inside it, so under W=3D1 builds with
CONFIG_PM_SLEEP=3Dn nvme_pm_restoring is written but never read and dead
notifier code is compiled in.  Guarding the notifier definitions and the
register/unregister calls in nvme_init()/nvme_exit() with
#ifdef CONFIG_PM_SLEEP avoids this.

[ ... ]

> @@ -4306,7 +4326,12 @@ static int nvme_simple_suspend(struct device *dev)
>  {
>  	struct nvme_dev *ndev =3D pci_get_drvdata(to_pci_dev(dev));
> =20
> -	return nvme_disable_prepare_reset(ndev, true);
> +	/*
> +	 * Before a restore the controller is handed over to the image kernel
> +	 * within milliseconds and nothing is mounted: disable it, but do not
> +	 * request a normal shutdown.
> +	 */
> +	return nvme_disable_prepare_reset(ndev, !nvme_pm_restoring);
>  }

[Severity: High]
Can passing shutdown=3Dfalse here deadlock secondary CPU offline during
hibernation restore?

When nvme_dev_disable(dev, false) runs, it skips
nvme_wait_freeze_timeout() and skips nvme_unquiesce_io_queues() and
nvme_unquiesce_admin_queue(), assuming the caller schedules
nvme_reset_work() to restart the queues.  nvme_simple_suspend() does not
schedule a reset.

Any request already entered into ns->queue in MQ_RQ_IDLE state (for
example from an unfreezable workqueue or a kernel thread under uswsusp,
which does not freeze kernel threads) is ignored by nvme_cancel_tagset()
and holds q_usage_counter and a blk-mq tag on the quiesced queue.

Immediately afterward, hibernate_resume_nonboot_cpu_disable() runs
blk_mq_hctx_notify_offline(), where percpu_ref_tryget() succeeds while
count is non-zero and while (blk_mq_hctx_has_requests(hctx)) msleep(5)
spins forever because the quiesced queue cannot dispatch or fail the
request.

[Severity: High]
Should skipping normal NVMe shutdown be limited to a platform/device
quirk instead of applying globally to all NVMe PCIe controllers?

Passing shutdown=3Dfalse makes nvme_disable_ctrl() issue an abrupt
Controller Level Reset (CC.EN=3D0) instead of a Normal Shutdown
Notification (CC.SHN=3D01b), which does not flush volatile write caches and
increments SMART unsafe_shutdowns on every restore across unaffected
hardware.

Even when no filesystems are mounted, software_resume() calls
swsusp_check() to overwrite HIBERNATE_SIG via hib_submit_io_sync() with
neither REQ_FUA nor a cache flush right before hibernation_restore(), so
losing that write from a volatile cache can leave the stale image
signature on disk.  Filesystems can also be mounted when restore is
triggered via /sys/power/resume or /dev/snapshot.  Scoping this via
check_vendor_combination_bug() and an NVME_QUIRK_* flag would avoid
affecting other platforms.

[Severity: Medium]
Does passing shutdown=3Dfalse break resume detection if hibernation restore
fails and falls back to PMSG_RECOVER?

nvme_disable_ctrl(&dev->ctrl, false) clears NVME_CC_SHN_NORMAL in
dev->ctrl.ctrl_config.  When dpm_resume_end(PMSG_RECOVER) invokes
nvme_simple_resume() -> nvme_reset_work(), was_suspend evaluates to
false, so nvme_pci_csts_readable() skips its post-resume CSTS MMIO
readiness polling loop (failing with -ENODEV if CSTS transiently reads
all-ones) and nvme_configure_opal() skips opal_unlock_from_suspend().

[Severity: Low]
Does redirecting all NVMe PCIe controllers onto the shutdown=3Dfalse path
introduce a 2.3-second restore stall on DELAY_BEFORE_CHK_RDY drives?

In nvme_disable_ctrl(), the shutdown=3Dfalse branch unconditionally calls
msleep(NVME_QUIRK_DELAY_AMOUNT) (2300 ms) for controllers with
NVME_QUIRK_DELAY_BEFORE_CHK_RDY (such as Samsung PM1725/X5 and Seagate
Nytro), adding that delay per controller to every hibernation restore on
unrelated hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220075435.1269=
722-1-ramonjesusmiranda@gmail.com?part=3D1

