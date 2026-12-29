Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A168E606A686
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 12:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nvzY4NUO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WNu5U5Hz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HAMSsWpTGd49hZX9Qrn7nQgnh18Fi6+wqID0wM05wR8=; b=nvzY4NUORBZD82
	N/RL0XxQZ8kXMKKxfbKMCC0EQiNWAxP6bLySpbYY4u+MamPo/AljkrxPgyzjQtNx4NAkoYai4jnC7
	CK9+6+523+HbLB1tnBvWSOGL/9i39WE4HzRgiaVubbiknAsA1HmwBKE1wjDa+RnXZVEOWV4W8B5ZY
	2I/zkJxN5N0L9Lj9ydWvBuYlEWK2AsgRVFTXa3kmtPwtmKeh3UW+tk+/H5vyeelAn4tvf4cxdjpbW
	I6kLOShPOcxHqlbfeOXjFrLAm+FT9CIV80fjdoQNuO3VJXKbnXrzrkje3XAC6kfC4Vs1hnaDj/mM+
	5rRIg3bs5lUQHTnLfbyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWaL-00000003xP9-1CIa;
	Tue, 29 Dec 2026 12:45:49 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWaK-00000003xOv-3l1g
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 12:45:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0C3B660E60;
	Tue, 29 Dec 2026 12:45:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A62881F000D9;
	Tue, 29 Dec 2026 12:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548347;
	bh=HAMSsWpTGd49hZX9Qrn7nQgnh18Fi6+wqID0wM05wR8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WNu5U5HzPbRM95tPepNEecqI0M9zOgDog8BnV8c1+QwJlvGcPzZicsfXvkkVXUTbR
	 4Ca7mAVeDCTehOMowOHuOTFgzpaPF29YP2UrHCB/rnJmYZ1zjXTiBUdgSLf30Oay23
	 u0N0NsUZhuJ1Zc4NKQ5cjGp5B60OxWXMkOCI4tTkt+QheYllTnS3pOZRlC+EBajqte
	 ZwejAhwrCSqOcLBqY3RKUafLVBDAhhcB2sCZdvSpZqN0pmHDXbC5zBMq4iX8oGXdKa
	 vqBQLJ9Cz+eO8OhpjWzU0Vw3spfi1CkjlA04AKRovZnklAfcT1Vjq6l5rzZu1e4fEW
	 G2hnmPdnVIi8g==
Message-ID: <sashiko-outbox-291526@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [BUG] nvme-loop: a discovery controller keeps a raw ctrl->port
 pointer past the port's removal (use-after-free)
To: "Junzhe Yu" <junzheyu1@gmail.com>
Cc: linux-nvme@lists.infradead.org
In-Reply-To: <20261229203530.88881734-1-junzheyu1@gmail.com>
References: <20261229203530.88881734-1-junzheyu1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 12:45:47 +0000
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] nvme-loop: missing Signed-off-by trailer in commit message
- [High] nvme-loop: modular build fails on unexported nvmet core symbols
- [High] nvme-loop: deadlock flushing nvme_delete_wq under
  nvmet_config_sem
- [Medium] nvme-loop: ordering and create/reset races leave dangling
  ctrl->port
--

commit b4481fbe3a1eb16c691cf96e27b7869b8470902e
Author: Junzhe Yu <junzheyu1@gmail.com>

> nvme-loop: a discovery controller keeps a raw ctrl->port pointer past the=
 port's removal (use-after-free)
>
> Hello,
>
> removing an nvmet loop port from configfs while a loop discovery
> controller is connected leaves that controller with a dangling
> ctrl->port, and the next admin command on it reads freed memory.
>
> Since fe4a97918de0 ("nvme-loop: add support for multiple ports") every
> loop host controller stores a raw pointer to the nvmet_port it
> connected through (nvme_loop_create_ctrl():
>
>         ctrl->port =3D nvme_loop_find_port(&ctrl->ctrl);
>
> ). The pointer is never invalidated: nvme_loop_remove_port() only takes
> the port off the nvme_loop_ports list and flushes nvme_delete_wq, which
> only waits for controllers that are already queued for deletion.
>
> nvmet_port_subsys_drop_link() deletes only the controllers of the
> subsystem being unlinked (nvmet_port_del_ctrls(port, subsys)). A
> discovery controller created via the well-known discovery NQN lives on
> nvmet_disc_subsys instead, so it survives both the unlink and the
> subsequent rmdir of the port. nvmet_port_release() then kfree()s the
> struct nvmet_port while the discovery controller is still connected.
>
> The next admin command on that controller copies the stale pointer into
> iod->req.port (nvme_loop_queue_rq(): iod->req.port =3D queue->ctrl->port)
> and the discovery handlers dereference the freed object: the discovery
> log page walk reads req->port->subsystems in
> discovery_log_entries()/nvmet_execute_disc_get_log_page(), the
> identify-discovery reply reads req->port->inline_data_size, and a
> reconnect would touch ctrl->port->max_queue_size in nvmet_init_cap().
>
> Reproducer (root in a VM, CONFIG_NVME_TARGET_LOOP=3Dy + CONFIG_KASAN=3Dy):
>
>   mkdir /sys/kernel/config/nvmet/subsystems/kvt0090
>   mkdir /sys/kernel/config/nvmet/ports/1
>   echo loop > /sys/kernel/config/nvmet/ports/1/addr_trtype
>   echo loop0 > /sys/kernel/config/nvmet/ports/1/addr_traddr
>   ln -s /sys/kernel/config/nvmet/subsystems/kvt0090 \
>         /sys/kernel/config/nvmet/ports/1/subsystems/kvt0090
>   echo "transport=3Dloop traddr=3Dloop0 nqn=3Dnqn.2014-08.org.nvmexpress.=
discovery" \
>       > /dev/nvme-fabrics
>   rm /sys/kernel/config/nvmet/ports/1/subsystems/kvt0090
>   rmdir /sys/kernel/config/nvmet/ports/1
>   # then issue a Get Log Page (LID 0x70) on the controller, e.g. via
>   # NVME_IOCTL_ADMIN_CMD on /dev/nvme0
>
> Result on c44104f3642d (v7.4-rc3-803), KASAN + lockdep: the report
> fires in the target's nvmet_wq worker while processing the discovery log
> page:
>
>   BUG: KASAN: slab-use-after-free in nvmet_execute_disc_get_log_page+0xb1=
5/0xc10
>   Read of size 8 at addr ff110001052e2520 by task kworker/u8:0/13
>   CPU: 1 UID: 0 PID: 13 Comm: kworker/u8:0 Not tainted 7.4.0-rc3 #1 PREEM=
PT(lazy)
>   Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1=
996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
>   Workqueue: nvmet-wq nvme_loop_execute_work
>   Call Trace:
>    <TASK>
>    dump_stack_lvl+0x66/0xa0
>    print_report+0xd0/0x630
>    kasan_report+0xe4/0x120
>    nvmet_execute_disc_get_log_page+0xb15/0xc10
>    process_one_work+0x8ac/0x1940
>    worker_thread+0x4ee/0xe70
>    kthread+0x2ce/0x3b0
>    ret_from_fork+0x52e/0x780
>    ret_from_fork_asm+0x1a/0x30
>    </TASK>
>   Allocated by task 253:
>    __kmalloc_cache_noprof+0x21b/0x560
>    nvmet_ports_make+0xed/0x9d0
>    configfs_mkdir+0x485/0xf20
>    vfs_mkdir+0x2b2/0x710
>    filename_mkdirat+0x10d/0x460
>    __x64_sys_mkdir+0x66/0x90
>    do_syscall_64+0x10b/0x5f0
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>   Freed by task 253:
>    kfree+0x2e7/0x510
>    config_item_cleanup+0x115/0x190
>    configfs_rmdir+0x7e5/0xa10
>    vfs_rmdir+0x291/0x7b0
>    filename_rmdir+0x395/0x560
>    __x64_sys_rmdir+0x41/0x60
>    do_syscall_64+0x10b/0x5f0
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>
> The allocation and the free are the configfs mkdir and rmdir of the
> port. The read is the req->port->subsystems walk of the freed port.
>
> Fix: delete the port's discovery controllers in nvme_loop_remove_port(),
> before the flush of nvme_delete_wq (which then waits for those
> deletions to finish), so no controller outlives the port. The diff is
> below.
>
> With the patch, removing the port also removes the discovery
> controllers connected through it (the /dev/nvme node disappears) and
> the same sequence completes without a KASAN report. The deletion does
> not need nvmet_config_sem, so calling it while nvmet_disable_port()
> holds the semaphore for write is safe; the unlink path already runs
> nvmet_port_del_ctrls() under the same semaphore.
>
> nvme_loop_remove_port() is the same on master ec4bfec84a86 (2026-12-29);
> the only change to the file since the tested commit is in the queue
> teardown (7fbfa0feb7bf).
>
> I can send the reproducer and the full log if you want them.
>
> Thanks,
> Junzhe Yu
> junzheyu1@gmail.com
>
> Fixes: fe4a97918de0 ("nvme-loop: add support for multiple ports")

[Severity: High]
This commit is missing the mandatory Signed-off-by: trailer required by
Documentation/process/submitting-patches.rst for the Developer Certificate
of Origin.

> diff --git a/drivers/nvme/target/loop.c b/drivers/nvme/target/loop.c
> index 9f644b3c02b23..0a79d8ac2360c 100644
> --- a/drivers/nvme/target/loop.c
> +++ b/drivers/nvme/target/loop.c
> @@ -659,6 +659,15 @@ static int nvme_loop_add_port(struct nvmet_port *por=
t)
> =20
>  static void nvme_loop_remove_port(struct nvmet_port *port)
>  {
> +	/*
> +	 * Discovery controllers reached through this port live on
> +	 * nvmet_disc_subsys, which nvmet_port_subsys_drop_link() never
> +	 * deletes.  They keep a raw ctrl->port pointer, so they must be
> +	 * gone before the configfs release frees the port.  The flush of
> +	 * nvme_delete_wq below waits for the queued deletions to finish.
> +	 */
> +	nvmet_port_del_ctrls(port, nvmet_disc_subsys);

[Severity: High]
Does this break modular builds with CONFIG_NVME_TARGET_LOOP=3Dm?

nvme-loop.ko is built as a separate module from nvmet.ko, and neither
nvmet_port_del_ctrls() (in drivers/nvme/target/core.c) nor nvmet_disc_subsys
(in drivers/nvme/target/discovery.c) is exported, so modpost fails with
undefined symbol errors.  Tearing down port-associated controllers via
nvme_loop_ctrl_list (matching ctrl->port =3D=3D port) or handling discovery
controller removal inside nvmet core would avoid reaching into unexported
core symbols.

[Severity: High]
Can queueing discovery controller deletions and flushing nvme_delete_wq
here deadlock against nvmet_config_sem?

nvmet_port_subsys_drop_link() holds nvmet_config_sem for write across
nvmet_port_disc_changed() and nvmet_disable_port() ->
nvme_loop_remove_port().  The discovery-changed notification prompts a
connected discovery controller to issue a Get Log Page command, which
runs nvmet_execute_disc_get_log_page() on nvmet_wq while holding sq->ref:

configfs                 nvme_delete_wq         nvmet_wq
--------                 --------------         --------
down_write(nvmet_config_sem)
nvmet_port_disc_changed()
                                                nvmet_req_init() [sq->ref]
nvme_loop_remove_port()
  nvmet_port_del_ctrls()
                         nvme_do_delete_ctrl()
                           nvmet_sq_destroy()
  flush_workqueue(
    nvme_delete_wq)        wait(sq->free_done)
                                                down_read(nvmet_config_sem)
                                                  <-- deadlock

On nvme_delete_wq, nvme_do_delete_ctrl() reaches nvmet_sq_destroy() via
nvme_loop_delete_ctrl_host() -> nvme_loop_destroy_admin_queue() and waits
in sq->free_done for nvmet_execute_disc_get_log_page() to release sq->ref,
while nvmet_execute_disc_get_log_page() blocks on nvmet_config_sem.  A
concurrent nvme_loop_reset_ctrl_work() hits the same cycle through
flush_work(&ctrl->reset_work) and nvmet_alloc_ctrl().  This also
contradicts the commit message claim that deleting discovery controllers
under nvmet_config_sem is safe.

> +
>  	mutex_lock(&nvme_loop_ports_mutex);
>  	list_del_init(&port->entry);
>  	mutex_unlock(&nvme_loop_ports_mutex);

[Severity: Medium]
Can a concurrent nvme_loop_create_ctrl() still keep a dangling ctrl->port
past nvme_loop_remove_port()?

Because nvmet_port_del_ctrls() runs before list_del_init(&port->entry)
removes port from nvme_loop_ports, a racing create path can still find the
port after the scan completes and connect to nvmet_disc_subsys, since
nvmet_find_get_subsys() does not check port->enabled:

CPU0                                CPU1
nvme_loop_remove_port()
  nvmet_port_del_ctrls()
                                    nvme_loop_create_ctrl()
                                      nvme_loop_find_port() [gets port]
  list_del_init(&port->entry)
  flush_workqueue(nvme_delete_wq)
nvmet_port_release()
  kfree(port)
                                      nvme_loop_configure_admin_queue()
                                        ...  <-- use-after-free on port

Two further races remain even if list_del_init(&port->entry) is moved
first.  First, nvme_loop_create_ctrl() holds an unpinned ctrl->port before
adding ctrl to nvme_loop_ctrl_list, so nvme_loop_remove_port() can run
before the target controller exists or before nvme_loop_delete_ctrl() can
find ctrl on nvme_loop_ctrl_list.  Second, during nvme_loop_reset_ctrl_work=
(),
nvme_loop_shutdown_ctrl() removes the target controller from
nvmet_disc_subsys->ctrls while keeping the raw ctrl->port, so
nvmet_port_del_ctrls() skips it and the reset work later uses the freed
port.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229203530.8888=
1734-1-junzheyu1@gmail.com?part=3D1

