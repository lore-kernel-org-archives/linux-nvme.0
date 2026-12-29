Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A952606A31F
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 12:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Brsd13bD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6BB9GgC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fgPkDrtvDuuTg4SGfp6Awveh8FpxanS6GEPriNDcDhI=; b=Brsd13bDeq5CdHnDMxwl6TgVhV
	tgsCb+mRnf89fUM9vw+QUlDF1cpRlGrsexuvHs/JaSOaJJIOfCAgTypAJb3c2bTr7uki+XKdGiJla
	d/XJy8Mc/R+37K8Qdvwh0fu+TpWF8cmT4+lsGVUklaOv+i34Ef2DoA+6sZ2NzvJjNZHyxpl7ZfiNI
	JYAwz5Ir5EKuDcbIvBv1j+Et/fKxlbSQoZwuUzOdOaBeFKtQ3awFI1T5qG7r/nxB9939GmcwR8xV+
	7fBVRRpQLllPi6EcLgsAFqiLBrR/rabsi+/GsnPXTbB6tqvi91kg70488o/bAyQZFHpePhT9+ABTU
	xYgiRO/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWQU-00000003wh9-41MY;
	Tue, 29 Dec 2026 12:35:38 +0000
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWQS-00000003wfd-1t33
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 12:35:37 +0000
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-ce1dcf62bcbso288164a12.3
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 04:35:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798547735; x=1799152535; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fgPkDrtvDuuTg4SGfp6Awveh8FpxanS6GEPriNDcDhI=;
        b=x6BB9GgCfESa/IN8Z+H356qG4sLPFzpFMoaXY9NvPEpIiJFpZArUWFdBtMO6v4+D5E
         NMy6OsrQwxylpjyQQWRqwASqFVwqGMucSYzEaqUOq4WnaYj7zcDWkG6HjuZXlHUSaCh8
         UFDT6eofSzzL1YqrlBAxxoETTEym22E7GWT7y48gUiVg8bBoTN6ZK4xqu1wsWolNYTFi
         w+ugNMV5wSXZzbogIkPWGckRb8KHPMqn4GbkiO9NkW9zPecid1txO3qgWkeu9skYFtjt
         pE4YNFO9hX3utvPvjqZik5i/55GF91/DRwzUyP5iU0uF8QnMGmxecYhS9WY8Ozp4zmQZ
         vw7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798547735; x=1799152535;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fgPkDrtvDuuTg4SGfp6Awveh8FpxanS6GEPriNDcDhI=;
        b=Wp2fLRizrT1put+y2Wc0XvCB/Ei2HFVkYRTthuIOX1lOxxw8H37vschR6P1acZAbys
         rKiHjxnWa1wYxjH6SUyxDouwN35RtQRTOFu/J7pvfU/jD3wD6SpIjle7xlBWJTnpGPOK
         tx8cx9RA5rApyWR93EmJoOmJHH3i2Zk6D5rwWnpi9e2hgGDHcixWMsdpD1ebzDXHdGH8
         ZlhYpDgjm34Kab3caaUH4g17Wmwn8uWgMi1YWO9nAP2r6yElwq4+agOP8E93887dve2W
         jnem7mxXS0YyPMlXDSu9yJ34Zn1scv7GMC3loR0vERMafi2t29iszID76FChnWgz9L4J
         1dBg==
X-Gm-Message-State: AB4q+uEPBD5qGn+JErWwyBTPliUjNlaFll2m65UG5jBzWw0rexgOdIoz
	KjKObbC/HVYHW80OCSzjn5dac0bwr1U+ckmgwHIV2KHCTpBoanruPk5F
X-Gm-Gg: AZFdTZc9SWArDfQMwaj+UNZsem6EuJZsdDClSo49KgEAsVPsLmb6LPFoZZnh5XpSimK
	xX0UoJeU6EvtZJ1yOvworXA1XChSVAAfgGrKsf0e/5nzBYatI2MnV26t7qvenstqBwl9olYHITI
	e5vJqY83enVtScZMH3fjg7KrTXvdNW9O2oKHTEY7gL7+rmH1CiSNGuhpRJOkNPlREzb2iumTiiJ
	ktErvX52WZzMUpW/3sU88l8SQSF+MfZgortisnwMQzeYb++sDx17ot5YcNlF9u14XAIisJ9iJ0N
	RJuryHYWOjEMPNid2IKIpMbBFnGyspiErZIV6gFpLKk+j4dhMf6FXPPhgsCoccbtHUSkKixzKCG
	stTn32juIQ0wLcwR4rvUexfHg/iO6PypKzZK5frQT1Bsk7IaRoa20SsWrNtHYYuxGonB9QVda1m
	HJos+PPuyHcUuSEMnJ72BadtdnaWsBBcCYbjqLa5DU26BaqwDEjfnd4V5IeCINIIg6nCuS7EeMp
	i0klK7fDjzVHKbxm4L+Vcgi8Jj+FD94Dj43N9+rjK3D3DtbpAyISMtk932Cg0+QpfX5ZfE0CrPd
	fePbgfQOooHelb+KDDvRoUcJnYkriumeck13Hj34pNFnp3u8SQ/6zjYq3FgTCwkkjFvp4Ys=
X-Received: by 2002:a05:6300:2757:20b0:432:1542:b517 with SMTP id adf61e73a8af0-4321542be15mr18791871637.1.1798547735092;
        Tue, 29 Dec 2026 04:35:35 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143adcsm21169002a12.14.2026.12.29.04.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:35:34 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] nvme-loop: a discovery controller keeps a raw ctrl->port pointer past the port's removal (use-after-free)
Date: Tue, 29 Dec 2026 12:35:31 +0000
Message-ID: <20261229203530.88881734-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_043536_495768_9A262D01 
X-CRM114-Status: GOOD (  19.40  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

removing an nvmet loop port from configfs while a loop discovery
controller is connected leaves that controller with a dangling
ctrl->port, and the next admin command on it reads freed memory.

Since fe4a97918de0 ("nvme-loop: add support for multiple ports") every
loop host controller stores a raw pointer to the nvmet_port it
connected through (nvme_loop_create_ctrl():

	ctrl->port = nvme_loop_find_port(&ctrl->ctrl);

). The pointer is never invalidated: nvme_loop_remove_port() only takes
the port off the nvme_loop_ports list and flushes nvme_delete_wq, which
only waits for controllers that are already queued for deletion.

nvmet_port_subsys_drop_link() deletes only the controllers of the
subsystem being unlinked (nvmet_port_del_ctrls(port, subsys)). A
discovery controller created via the well-known discovery NQN lives on
nvmet_disc_subsys instead, so it survives both the unlink and the
subsequent rmdir of the port. nvmet_port_release() then kfree()s the
struct nvmet_port while the discovery controller is still connected.

The next admin command on that controller copies the stale pointer into
iod->req.port (nvme_loop_queue_rq(): iod->req.port = queue->ctrl->port)
and the discovery handlers dereference the freed object: the discovery
log page walk reads req->port->subsystems in
discovery_log_entries()/nvmet_execute_disc_get_log_page(), the
identify-discovery reply reads req->port->inline_data_size, and a
reconnect would touch ctrl->port->max_queue_size in nvmet_init_cap().

Reproducer (root in a VM, CONFIG_NVME_TARGET_LOOP=y + CONFIG_KASAN=y):

  mkdir /sys/kernel/config/nvmet/subsystems/kvt0090
  mkdir /sys/kernel/config/nvmet/ports/1
  echo loop > /sys/kernel/config/nvmet/ports/1/addr_trtype
  echo loop0 > /sys/kernel/config/nvmet/ports/1/addr_traddr
  ln -s /sys/kernel/config/nvmet/subsystems/kvt0090 \
        /sys/kernel/config/nvmet/ports/1/subsystems/kvt0090
  echo "transport=loop traddr=loop0 nqn=nqn.2014-08.org.nvmexpress.discovery" \
      > /dev/nvme-fabrics
  rm /sys/kernel/config/nvmet/ports/1/subsystems/kvt0090
  rmdir /sys/kernel/config/nvmet/ports/1
  # then issue a Get Log Page (LID 0x70) on the controller, e.g. via
  # NVME_IOCTL_ADMIN_CMD on /dev/nvme0

Result on c44104f3642d (v7.4-rc3-803), KASAN + lockdep: the report
fires in the target's nvmet_wq worker while processing the discovery log
page:

  BUG: KASAN: slab-use-after-free in nvmet_execute_disc_get_log_page+0xb15/0xc10
  Read of size 8 at addr ff110001052e2520 by task kworker/u8:0/13
  CPU: 1 UID: 0 PID: 13 Comm: kworker/u8:0 Not tainted 7.4.0-rc3 #1 PREEMPT(lazy)
  Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
  Workqueue: nvmet-wq nvme_loop_execute_work
  Call Trace:
   <TASK>
   dump_stack_lvl+0x66/0xa0
   print_report+0xd0/0x630
   kasan_report+0xe4/0x120
   nvmet_execute_disc_get_log_page+0xb15/0xc10
   process_one_work+0x8ac/0x1940
   worker_thread+0x4ee/0xe70
   kthread+0x2ce/0x3b0
   ret_from_fork+0x52e/0x780
   ret_from_fork_asm+0x1a/0x30
   </TASK>
  Allocated by task 253:
   __kmalloc_cache_noprof+0x21b/0x560
   nvmet_ports_make+0xed/0x9d0
   configfs_mkdir+0x485/0xf20
   vfs_mkdir+0x2b2/0x710
   filename_mkdirat+0x10d/0x460
   __x64_sys_mkdir+0x66/0x90
   do_syscall_64+0x10b/0x5f0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
  Freed by task 253:
   kfree+0x2e7/0x510
   config_item_cleanup+0x115/0x190
   configfs_rmdir+0x7e5/0xa10
   vfs_rmdir+0x291/0x7b0
   filename_rmdir+0x395/0x560
   __x64_sys_rmdir+0x41/0x60
   do_syscall_64+0x10b/0x5f0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

The allocation and the free are the configfs mkdir and rmdir of the
port. The read is the req->port->subsystems walk of the freed port.

Fix: delete the port's discovery controllers in nvme_loop_remove_port(),
before the flush of nvme_delete_wq (which then waits for those
deletions to finish), so no controller outlives the port. The diff is
below.

With the patch, removing the port also removes the discovery
controllers connected through it (the /dev/nvme node disappears) and
the same sequence completes without a KASAN report. The deletion does
not need nvmet_config_sem, so calling it while nvmet_disable_port()
holds the semaphore for write is safe; the unlink path already runs
nvmet_port_del_ctrls() under the same semaphore.

nvme_loop_remove_port() is the same on master ec4bfec84a86 (2026-12-29);
the only change to the file since the tested commit is in the queue
teardown (7fbfa0feb7bf).

I can send the reproducer and the full log if you want them.

Thanks,
Junzhe Yu
junzheyu1@gmail.com

Fixes: fe4a97918de0 ("nvme-loop: add support for multiple ports")
---
 drivers/nvme/target/loop.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/nvme/target/loop.c b/drivers/nvme/target/loop.c
index d04be1f..76c5a18 100644
--- a/drivers/nvme/target/loop.c
+++ b/drivers/nvme/target/loop.c
@@ -656,6 +656,15 @@ static int nvme_loop_add_port(struct nvmet_port *port)
 
 static void nvme_loop_remove_port(struct nvmet_port *port)
 {
+	/*
+	 * Discovery controllers reached through this port live on
+	 * nvmet_disc_subsys, which nvmet_port_subsys_drop_link() never
+	 * deletes.  They keep a raw ctrl->port pointer, so they must be
+	 * gone before the configfs release frees the port.  The flush of
+	 * nvme_delete_wq below waits for the queued deletions to finish.
+	 */
+	nvmet_port_del_ctrls(port, nvmet_disc_subsys);
+
 	mutex_lock(&nvme_loop_ports_mutex);
 	list_del_init(&port->entry);
 	mutex_unlock(&nvme_loop_ports_mutex);

