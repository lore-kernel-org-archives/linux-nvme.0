Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B03606A31A
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 06:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eQqFGS1C;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZhcbBFI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oCg2zD6m6Ojbo7cxIRzB1itkUxDUOKJG5dLP7P+CfBU=; b=eQqFGS1Ct9IB/G
	N1/+Aupxxhw26YrTzfyeoZvC3Akojm3HzII3SJ0PLgqI60CYThY9tX241JnNlUwsWTf3rTp1IU3wO
	gxpuuvSy7NBb2N6eqHA0TI5Rj6bVTAclnUoogEumWtEflqZTsSRRiNI4YAGo6KVse6Nk7YHYflen/
	56BLtApUaI6qxovmmf+kf3QSmC5Fjb62Uv6GUUF35PQ9D3waNze4uw7DRqUZgA63BflqWU0r577xe
	A/1sHcbZVTFe1iPu7HFEUBniznYuq08SUnGLdodobJG5jQw61s8BNFSxyDTBEB2Fq6er+XvlgndEP
	qQCyIylRR37HjA0ufEZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfX7U-00000007IAj-2bZw;
	Mon, 21 Dec 2026 06:43:40 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfX7S-00000007I9o-0boh
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 06:43:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 072D160D03;
	Mon, 21 Dec 2026 06:43:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D3A71F000D9;
	Mon, 21 Dec 2026 06:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835416;
	bh=oCg2zD6m6Ojbo7cxIRzB1itkUxDUOKJG5dLP7P+CfBU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZZhcbBFIwHWsX+mpZZtSEEqf/4NqdIpVFCEUJnqpUGCFZuozhZLF7szDAB3EuzE0O
	 yn/rPjBxq4XtC2RYBh5cgsU9mnMZ4xEmU3zlM9t+LCiZ1ulwM79Mb3kZluRrZAh1O2
	 KHUEdZ5WNH329R68YEjCaYErboLQpmrPeTjes89k3WhBGqayWMH5BTpiEPvpJK+rSB
	 p+SybREC4CqWzgCW6d8Pt5hD0cKIQvODax4gp3SfQJ9RHkTUmy2qP0XxpQeeyTchil
	 I2NOX1WTiompcxp4pcL/2a3QIdISU+tcSUBJz39At1+X6w5LvyvRlQqwcYvf061+fa
	 I37MjId2KVqTw==
Message-ID: <sashiko-outbox-281030@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] nvme-pci: add a quirk to skip the shutdown
 before a hibernation restore
To: =?utf-8?b?UmFtw7NuIEplc8O6cyBNaXJhbmRh?= <ramonjesusmiranda@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261221062203.33513-4-ramonjesusmiranda@gmail.com>
References: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
 <20261221062203.33513-4-ramonjesusmiranda@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 06:43:36 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] nvme-pci: nvme_simple_suspend() resets without flushing swap
  signature write
- [Medium] nvme-pci: nvme_pm_restoring leaks into non-restore PM and
  misses test_resume
- [Medium] nvme-pci: nvme_simple_suspend() aborts and fails in-flight
  I/O on restore
- [Medium] nvme-pci: nvme_simple_suspend() leaves IO queues unquiesced
  across reset
--

commit 29d5bca14ed60adc6c8abee0786b5739b5d3dfe8
Author: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

nvme-pci: add a quirk to skip the shutdown before a hibernation restore

This commit adds NVME_QUIRK_NO_SHUTDOWN_BEFORE_RESTORE for the WD SN740
on the Surface Pro 11 and tracks PM_RESTORE_PREPARE/PM_POST_RESTORE via a
PM notifier so nvme_simple_suspend() disables the controller instead of
shutting it down before a hibernation restore.  It also unquiesces the
queues afterward when shutdown is skipped.

> diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
> index 3fb4fe7a59db4..4e6d16514c9a3 100644
> --- a/drivers/nvme/host/pci.c
> +++ b/drivers/nvme/host/pci.c

[ ... ]

> @@ -4300,15 +4310,56 @@ static int nvme_suspend(struct device *dev)
>  	return ret;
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
> +
> +static struct notifier_block nvme_pm_nb =3D {
> +	.notifier_call =3D nvme_pm_notify,
> +};

[Severity: Medium]
Can nvme_pm_restoring leak into non-restore PM transitions and skip normal
NVMe shutdown there?

Opening /dev/snapshot with O_WRONLY emits PM_RESTORE_PREPARE in
snapshot_open() and releases system_transition_mutex while leaving
nvme_pm_restoring set until close.  While that fd is open,
ioctl(SNAPSHOT_POWER_OFF) calls hibernation_platform_enter() -> .poweroff
-> nvme_simple_suspend(), and a concurrent KEXEC_JUMP calls
dpm_suspend_start(PMSG_FREEZE) -> nvme_simple_suspend(); both observe
nvme_pm_restoring =3D=3D true and skip normal shutdown while filesystems may
be mounted and write caches dirty.

Conversely, HIBERNATION_TEST_RESUME enters load_image_and_restore() ->
dpm_suspend_start(PMSG_QUIESCE) without sending PM_RESTORE_PREPARE, so the
quirk is bypassed in test_resume mode.  Querying PM_EVENT_QUIESCE from the
PM core (like pm_hibernate_is_recovering()) strictly in the .freeze
callback would avoid the module-global notifier, keep .poweroff and
non-restore freezes shutting down cleanly, and cover test_resume.

>  static int nvme_simple_suspend(struct device *dev)
>  {
>  	struct nvme_dev *ndev =3D pci_get_drvdata(to_pci_dev(dev));
> +	bool shutdown =3D true;
>  	int ret;
> =20
> -	ret =3D nvme_disable_prepare_reset(ndev, true);
> +	/*
> +	 * Before a restore the controller is handed over to the image kernel
> +	 * within milliseconds and nothing is mounted: only disable it.
> +	 */
> +	if (nvme_pm_restoring &&
> +	    (ndev->ctrl.quirks & NVME_QUIRK_NO_SHUTDOWN_BEFORE_RESTORE))
> +		shutdown =3D false;
> +
> +	ret =3D nvme_disable_prepare_reset(ndev, shutdown);

[Severity: High]
Can clearing CC.EN without a prior flush or NVME_CC_SHN_NORMAL lose the
unmarked swap signature written during software_resume()?

Before loading the image, swsusp_check() clears HIBERNATE_SIG from the
swap header via hib_submit_io_sync(REQ_OP_WRITE | REQ_SYNC, ...) with no
REQ_FUA or REQ_PREFLUSH, and nothing flushes the resume device before
dpm_suspend_start(PMSG_QUIESCE).  Passing shutdown =3D false causes
nvme_disable_ctrl() to clear CC.EN with CC.SHN =3D 0, which does not
guarantee volatile write cache persistence under the NVMe specification
(and increments SMART unsafe_shutdowns).

If the controller drops that uncommitted write across the reset,
HIBERNATE_SIG remains on non-volatile media after the resumed kernel
modifies filesystems, causing a later boot or crash to resume the stale
image and corrupt filesystems.  Flushing the controller's volatile write
cache before disabling it would keep the cleared signature durable.

>  	if (ret)
>  		return ret;
> =20
> +	if (!shutdown) {
> +		/*
> +		 * No reset follows to restart the queues: let entered
> +		 * requests fail, as a shutdown does.
> +		 */
> +		mutex_lock(&ndev->shutdown_lock);
> +		nvme_unquiesce_io_queues(&ndev->ctrl);
> +		if (ndev->ctrl.admin_q && !blk_queue_dying(ndev->ctrl.admin_q))
> +			nvme_unquiesce_admin_queue(&ndev->ctrl);
> +		mutex_unlock(&ndev->shutdown_lock);
> +	}

[Severity: Medium]
Does unquiescing the I/O queues after nvme_disable_prepare_reset(ndev,
false) hard-fail entered and in-flight requests with -EIO?

With shutdown =3D false, nvme_dev_disable() skips nvme_wait_freeze_timeout(=
),
clears NVMEQ_ENABLED, and cancels in-flight requests with
NVME_SC_HOST_ABORTED_CMD, which nvme_decide_disposition() requeues.
Calling nvme_unquiesce_io_queues() right afterward dispatches those
requests into nvme_queue_rq(), which immediately returns BLK_STS_IOERR
while NVMEQ_ENABLED is clear.

Under /dev/snapshot, SNAPSHOT_FREEZE does not freeze filesystems or kernel
threads before SNAPSHOT_ATOMIC_RESTORE enters hibernation_restore(), so
kernel threads can still have I/O entered on the device.  If restore fails
and recovers via PMSG_RECOVER, those -EIO errors propagate to mounted
filesystems or block consumers.

[Severity: Medium]
Does leaving I/O queues unquiesced with NVME_CC_ENABLE cleared break
nvme_reset_work() if hibernation_restore() fails and recovers?

When shutdown =3D false, nvme_disable_ctrl() clears NVME_CC_ENABLE in
ctrl->ctrl_config.  If hibernation_restore() fails after
nvme_simple_suspend() and recovers via PMSG_RECOVER -> nvme_simple_resume()
-> nvme_reset_work(), nvme_reset_work() sees NVME_CC_ENABLE clear and skips
nvme_dev_disable(dev, false), so I/O queues remain unquiesced through
nvme_setup_io_queues() and nvme_dbbuf_set().

Once nvme_create_queue() sets NVMEQ_ENABLED, already-entered or delayed
requeued requests can enter nvme_queue_rq() concurrently with queue retry
teardown or shadow doorbell setup, where a failing nvme_admin_dbbuf frees
DMA doorbell memory before clearing per-queue pointers without sq_lock:

kworker (nvme_reset_work)          blk-mq dispatch
nvme_create_queue()
  nvme_init_queue()
  set NVMEQ_ENABLED
nvme_dbbuf_set()
  nvme_submit_sync_cmd() fails
  nvme_dbbuf_dma_free()
                                   nvme_queue_rq()
                                     nvme_write_sq_db()  <-- use-after-free
  nvme_dbbuf_free()

Ensuring nvme_reset_work() quiesces I/O queues even when NVME_CC_ENABLE is
clear avoids running queue setup and nvme_dbbuf_set() on unquiesced queues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221062203.3351=
3-1-ramonjesusmiranda@gmail.com?part=3D3

