Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46120606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 10:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NrP2Wutx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NlEOBSWO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uakSwTiz9HbdqfO+NCLTqAp9+kVugk3XrwSDPo1fupQ=; b=NrP2WutxsfcuMj
	HNKHU5/ONrx0S2GWPppV/eNjXYQFjvBrVmy3e5yZRRm9o4nEhaqhjRogl90Ly6swqdVkEbfYdRch6
	Db1ZGvJ/IAOITZpYUj8/srsN7mEZN8P6SXl+oqUQB+RD8K8qlsyvAj0sdKn52MFWQWAxEIXCQng9Y
	3b6Lrdobw7SR6RRqokS8d28SA0bLv/Kp9p8k72g1WPi6t940aNf0Hx9c7Y9jnfEbxJnWJGGzorgtG
	zE04NYO4ZemAsvuImcrAFVwNf1OPP4vLDm2vRFGDmUl6oQYk0WxCB/7R0bhbfFU54IB8rmW73U2ty
	k02cuj/ZfBPPhaLiATHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqmE-00000005OvF-3Jvn;
	Wed, 30 Dec 2026 10:19:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqmD-00000005Ov9-1pb7
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 10:19:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 369D161940;
	Wed, 30 Dec 2026 10:19:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C79991F000DC;
	Wed, 30 Dec 2026 10:19:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625963;
	bh=uakSwTiz9HbdqfO+NCLTqAp9+kVugk3XrwSDPo1fupQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NlEOBSWO+UCOSZ4CaJ4N1xIKHcpsOTwQQqBuUkNwoFJsUUtdjdcAjtjYM9bltl5Sp
	 WaesnkWvodP6eP6WxdNv5xGvDxAPUh4wt77mL10yYOoDHDWpXz0fZzSC2UsCVF9JHk
	 nqGxd8R2aK46v6J3sPdMLMqpvYl4GgJI3n5lVK4NmfcODEkfOp/FOrjbY03dYqNLg9
	 wWJ7aXy7cKIciXH7EUmQQXefuvolfh1KZ1fUadpdkO273xy6TmrU1DkLnct+DRyRv8
	 Z6/5/mT17BjaOXZzOeSQ3DErMz9TE5n5vS7c6IaVGOUbaG0smCUqW4QD937X9krRZX
	 mtsKH9FtwcbUw==
Message-ID: <sashiko-outbox-292683@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvme-pci: tear down controller on
 pci_channel_io_perm_failure
To: "Diangang Li" <diangangli@gmail.com>
Cc: linux-nvme@lists.infradead.org, linux-pci@vger.kernel.org
In-Reply-To: <20261230100616.927035-1-diangangli@gmail.com>
References: <20261230100616.927035-1-diangangli@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 10:19:23 +0000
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
- [High] nvme-pci: permanent failure teardown leaves multipath
  requeue_list bios hung
- [Medium] nvme-pci: pci_channel_offline() check skips teardown in
  nvme_error_detected()
--

commit c46bae0e32883c810f811357222e64ccc725e583
Author: Diangang Li <lidiangang@bytedance.com>

nvme-pci: tear down controller on pci_channel_io_perm_failure

This commit updates nvme_error_detected() to transition the controller
through NVME_CTRL_DELETING to NVME_CTRL_DEAD and queue ctrl.reset_work
on pci_channel_io_perm_failure when the PCI channel is offline.  It also
updates nvme_reset_work() to jump directly to teardown without reset
failure warnings when the controller is already NVME_CTRL_DEAD.

> diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
> index d594160b14e51..9599f0c6384ca 100644
> --- a/drivers/nvme/host/pci.c
> +++ b/drivers/nvme/host/pci.c

[ ... ]

> @@ -3753,6 +3756,7 @@ static void nvme_reset_work(struct work_struct *wor=
k)
>  	dev_warn(dev->ctrl.device, "Disabling device after reset failure: %d\n",
>  		 result);
>  	nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DELETING);
> + out_dead:
>  	nvme_dev_disable(dev, true);
>  	nvme_sync_queues(&dev->ctrl);
>  	nvme_mark_namespaces_dead(&dev->ctrl);

[Severity: High]
Does this teardown path leave multipath bios stranded on
head->requeue_list?

When pci_channel_io_frozen moves the controller to NVME_CTRL_RESETTING,
nvme_available_path() still returns true for NVME_CTRL_RESETTING, so
failed-over and newly submitted bios with no other live path are queued
onto head->requeue_list in nvme_ns_head_submit_bio().

On pci_channel_io_perm_failure, nvme_change_ctrl_state() only calls
nvme_kick_requeue_lists() on transitions to NVME_CTRL_LIVE, and
nvme_mark_namespaces_dead() only marks per-path ns->disk instances dead.

Because nvme_remove() does not run here, bios on head->requeue_list hang
indefinitely.  Clearing controller paths or synchronizing head->srcu and
kicking head->requeue_work after marking the controller dead would drain
and fail them.

[ ... ]

> @@ -4350,8 +4354,13 @@ static pci_ers_result_t nvme_error_detected(struct=
 pci_dev *pdev,
>  		nvme_dev_disable(dev, false);
>  		return PCI_ERS_RESULT_NEED_RESET;
>  	case pci_channel_io_perm_failure:
> +		if (!pci_channel_offline(pdev))
> +			return PCI_ERS_RESULT_DISCONNECT;
>  		dev_warn(dev->ctrl.device,
>  			"failure state error detected, request disconnect\n");
> +		nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DELETING);
> +		if (nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DEAD))
> +			queue_work(nvme_reset_wq, &dev->ctrl.reset_work);
>  		return PCI_ERS_RESULT_DISCONNECT;
>  	}
>  	return PCI_ERS_RESULT_NEED_RESET;

[Severity: Medium]
Can pci_channel_offline(pdev) be false here even after a prior
pci_channel_io_frozen?

In Xen PCI passthrough, pcifront_common_process() in
drivers/pci/xen-pcifront.c forwards both pci_channel_io_frozen and
pci_channel_io_perm_failure to ->error_detected() without updating
pcidev->error_state.

When Dom0 recovery fails, this early return skips the disconnect warning
and teardown, leaving the guest controller hung in NVME_CTRL_RESETTING
with frozen queues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230100616.9270=
35-1-diangangli@gmail.com?part=3D1

