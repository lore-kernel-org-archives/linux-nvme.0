Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CE2606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 07:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KityVB4Q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6aMZDHy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AE7Gni8eNHTTMl7Ci3oIYE4xEPwUAw8KYHL48vSh5ok=; b=KityVB4QmpMyCh
	+P0XbxRPaagW8JbXzHqJqZ80j1wsnWzrrbRcDmkLaCBFxymRCutQH0fkRAnpbwoEdtHr/G/52UgUa
	iy3Jnrs9Q1z+Tbg6+9Iof5zMJBnP7xJNs7NIQK9xysl8Kg5Dp+B5VayPxijGV8DlLTskG3pkB/HRw
	3tOTCYWu8loPLkawRH3zNhHwpHDaqUFe0VfbD9RIMhdlgCgYZE4GIqYBS4UZ5xmBnFoIl/K1QgJcH
	R1tCo48gbAc+rb+U0dv6rKaRqgAUOV82S9kdj6Ljgr9MNuRNLzdUFxUf6P1Ewr6jOVYcrQQLSiJdv
	xL6kYBQq1qkg8zP1V05w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSDv-00000001Rty-2UYz;
	Fri, 18 Dec 2026 07:17:51 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSDt-00000001RtV-3gQR
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 07:17:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 57B6844E16;
	Fri, 18 Dec 2026 07:17:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2740E1F000DB;
	Fri, 18 Dec 2026 07:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578269;
	bh=AE7Gni8eNHTTMl7Ci3oIYE4xEPwUAw8KYHL48vSh5ok=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f6aMZDHy95Eb8aiKOyDEaerpClniArFvkP5wi6Zp9gyTwZUBiVMOM6qK5XCeWRuav
	 SfV2C6yx876sMQkSJIIApP+ucVg2gNkL/ofzyqs2M3NO4quD+TTElKgSYy/c3LLYfC
	 7TBPKlrxYxFKY9bAiq0rS4ik+ceVqU/lMHh1vnTgu4JeF6fBGgShnbR00Jor9cLz18
	 tsynrjf3iKmLfhe6Z/NAO3ai8JEiQ1Lvi49uUoNotgmaH5uiyBeMGq+6QtOuiTkNUZ
	 Hk6BSY63Yn9cNgiMnW6fMF5pDsugwqIbR8WkMnKp2UTw+ogmdX0jdNykqa+owyNSx7
	 oVMCDYDDqxu4Q==
Message-ID: <sashiko-outbox-276896@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nvmet: delete discovery controllers when disabling a
 port
To: "Bilal Hashim" <AeeSec@126.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <179757704138.21560.3201005066469613289@126.com>
References: <179757704138.21560.3201005066469613289@126.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 07:17:48 +0000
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] nvmet: AB-BA deadlock in nvmet_disable_port() with nvme-loop
- [Medium] nvmet: NULL deref of delete_ctrl in nvmet_disable_port() on
  pci-epf
- [Medium] nvmet: quadratic queue/assoc rescans in nvmet_disable_port()
- [Low] nvmet: missing Fixes trailer in bug-fix commit message
--

commit 292cb7930f6da871e5916c04d42d01eac26b5b45
Author: Bilal Hashim <AeeSec@126.com>

> nvmet: delete discovery controllers when disabling a port
>
> When the last subsystem is unlinked from a port in
> nvmet_port_subsys_drop_link(), nvmet_port_del_ctrls() is only called for
> the unlinked I/O subsystem and never for nvmet_disc_subsys.
> nvmet_disable_port() then calls ops->remove_port(port) without deleting
> any active discovery controllers attached to that port.
>
> For transports such as nvme-loop, nvme_loop_remove_port() only removes
> the port from nvme_loop_ports and flushes nvme_delete_wq, leaving any
> live discovery controller holding a dangling pointer to struct nvmet_port.
> Once the port is removed via configfs rmdir, nvmet_port_release() frees
> the port via kfree(port). Any subsequent command on the discovery
> controller (for example, Get Log Page for the discovery log) dereferences
> the freed struct nvmet_port, triggering a slab-use-after-free in
> nvmet_execute_disc_get_log_page().
>
> Call nvmet_port_del_ctrls(port, nvmet_disc_subsys) in nvmet_disable_port()
> before invoking ops->remove_port(port), so discovery controllers attached
> to the port are torn down before the transport removes and releases it.
>
> Tested in QEMU (x86_64, KASAN + lockdep) with nvme-loop: unlinking the
> last subsystem and removing the port with an active discovery controller
> reproduces a KASAN slab-use-after-free in
> nvmet_execute_disc_get_log_page() before this patch, and cleanly tears
> down the discovery controller with no KASAN or lockdep warnings after
> applying it.
>
> Signed-off-by: Bilal Hashim <AeeSec@126.com>

[Severity: Low]
This fixes a use-after-free on struct nvmet_port when disabling a port
with active discovery controllers.  Should this include:

  Fixes: a07b4970f464 ("nvmet: add a generic NVMe target")

> diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
> index c544d9aade920..e9f17fb61bcc4 100644
> --- a/drivers/nvme/target/core.c
> +++ b/drivers/nvme/target/core.c
> @@ -408,6 +408,7 @@ void nvmet_disable_port(struct nvmet_port *port)
> =20
>  	ops =3D port->tr_ops;
>  	port->enabled =3D false;
> +	nvmet_port_del_ctrls(port, nvmet_disc_subsys);
>  	ops->remove_port(port);
>  	port->tr_ops =3D NULL;
>  	module_put(ops->owner);

[Severity: High]
Can calling nvmet_port_del_ctrls() before ops->remove_port() under
nvmet_config_sem deadlock with nvme-loop?

nvmet_port_subsys_drop_link() holds nvmet_config_sem for write across both
nvmet_port_disc_changed() and nvmet_disable_port().  That notification
sends NVME_AER_NOTICE_DISC_CHANGED and prompts the host to submit a
Discovery Get Log Page command right during teardown:

CPU0                  CPU1                  CPU2
nvmet_port_subsys_drop_link()
  down_write(&nvmet_config_sem)
  nvmet_port_disc_changed()
  nvmet_disable_port()
    nvmet_port_del_ctrls()
      nvme_delete_ctrl()
                                            nvmet_req_init()
                                              percpu_ref_get(&sq->ref)
                      nvme_delete_ctrl_work()
                        ...
                        nvmet_sq_destroy()
                          wait_for_completion(&sq->free_done)
    nvme_loop_remove_port()
      flush_workqueue(nvme_delete_wq)
                                            nvmet_execute_disc_get_log_page=
()
                                              down_read(&nvmet_config_sem)
                                                <-- deadlock

CPU0 holds nvmet_config_sem for write waiting on nvme_delete_wq,
nvme_delete_wq waits for sq->ref to drain, and nvmet_wq holds sq->ref
waiting on nvmet_config_sem, wedging all nvmet configfs and discovery
operations until reboot.

nvme_do_delete_ctrl() also calls flush_work(&ctrl->reset_work), which hits
the same cycle if a controller reset is waiting on nvmet_config_sem inside
nvmet_alloc_ctrl().

[Severity: Medium]
Will nvmet_port_del_ctrls() dereference a NULL ctrl->ops->delete_ctrl on
nvmet-pci-epf?

nvmet_pci_epf_fabrics_ops leaves .delete_ctrl unset, and
nvmet_port_del_ctrls() invokes ctrl->ops->delete_ctrl(ctrl) without a NULL
check.  If a PCI EPF endpoint is configured with a discovery NQN via
configfs so nvmet_pci_epf_create_ctrl() attaches it to
nvmet_disc_subsys->ctrls, unlinking the last subsystem from that port
crashes the kernel with a NULL pointer dereference.

[Severity: Medium]
Does calling nvmet_port_del_ctrls() here turn port teardown into quadratic
global list rescans on TCP, RDMA, and FC?

Those transports already disconnect all queues or associations for the port
in a single pass inside ops->remove_port().  Calling
nvmet_port_del_ctrls(port, nvmet_disc_subsys) first walks every discovery
controller on the port under nvmet_config_sem (write) and
nvmet_disc_subsys->lock, and each delete_ctrl() rescans the global
transport list under its global lock (nvmet_tcp_queue_mutex,
nvmet_rdma_queue_mutex, or nvmet_fc_tgtlock with IRQs disabled).

On targets with many persistent discovery controllers and active I/O
queues, this adds O(C_disc * Q_total) global lock contention during port
teardown.  Tearing down loopback discovery controllers inside
nvme_loop_remove_port() would match the other transports and avoid the
extra rescans.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179757704138.21560.=
3201005066469613289@126.com?part=3D1

