Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BD0606A338
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 07:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BgUOjXOX;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=bLsolGUr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Nzsc+WHG4DOlXjMMxwU0I5LoT+3Jlvh+8l04HN1TOGw=; b=BgUOjXOX7phqjuMi3f7Hg8hXtE
	NyVwXYz32VvY/Di7gzTmJBd1vU0rykGdcZ8FB9hYNBQm9K1FK+aphqa9Llyggnxt10Bl5ZgmQK5E/
	BOfWzclD2U9TCXGoLutZHXgKXWo2BDgERZt9hwLBQyuaEY+H8x+dCjMxwiMldySxOFN6Wo5QicPOm
	Unzy24Dn3EAhc42vl9ye2hem4jN7CGDBPgyKwrZASAPkDxkOj4LI/U1uzrSgAf9G0MAZ2D+mX3FIp
	QEYrybWGw/sLTgHmBbT0UYyr29o+DgqqFf0Q0ZjKibSHu3+Yx0Sk/ksEubPKyjQtjqaD2SLrGXPjs
	Baii6GUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRyP-00000001QRd-3zhE;
	Fri, 18 Dec 2026 07:01:53 +0000
Received: from m16.mail.126.com ([117.135.210.6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRxd-00000001Q6U-262q
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 07:01:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=Nzsc+WHG4DOlXjMMxwU0I5LoT+3Jlvh+8l04HN1TOGw=;
	b=bLsolGUriwtugZcoQzl4reiBB7AVEvcaL3CpiBsMGcgcKzA++z53bKmB74vRUX
	VSa6rqXC+YfP12YqklmtAtNcdktJPy60TTviS+RNaeXxksF3VNIqmLhY7FGmtn1Z
	HEQdWNH9lll1FQUYgoBYe5HNi2r5hoRz8pQqOTy9QyhCE=
From: Bilal Hashim <AeeSec@126.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: delete discovery controllers when disabling a port
Date: Fri, 18 Dec 2026 14:57:21 +0800
Message-ID: <179757704138.21560.3201005066469613289@126.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PSkvCgB3P+pP2SRrHZ7GEg--.23105S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WF17Gr1xZFyfGw17WFW3Wrg_yoW8ur1rpF
	WkJrnrCFZrKFWv9a17Ja15JFWUX3ZrX34DJ3s3Ka43A3Z8Kry5ZrWjk3ZY9FZ8WFyIgFy3
	Cr4vyr1jqwn8ZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UWwZxUUUUU=
X-CM-SenderInfo: 5dhh2vbf6rjloofrz/xtbBrBNuCWsk2VMuFwAA3k
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_230108_439191_744CEB27 
X-CRM114-Status: UNSURE (   9.20  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the last subsystem is unlinked from a port in
nvmet_port_subsys_drop_link(), nvmet_port_del_ctrls() is only called for
the unlinked I/O subsystem and never for nvmet_disc_subsys.
nvmet_disable_port() then calls ops->remove_port(port) without deleting
any active discovery controllers attached to that port.

For transports such as nvme-loop, nvme_loop_remove_port() only removes
the port from nvme_loop_ports and flushes nvme_delete_wq, leaving any
live discovery controller holding a dangling pointer to struct nvmet_port.
Once the port is removed via configfs rmdir, nvmet_port_release() frees
the port via kfree(port). Any subsequent command on the discovery
controller (for example, Get Log Page for the discovery log) dereferences
the freed struct nvmet_port, triggering a slab-use-after-free in
nvmet_execute_disc_get_log_page().

Call nvmet_port_del_ctrls(port, nvmet_disc_subsys) in nvmet_disable_port()
before invoking ops->remove_port(port), so discovery controllers attached
to the port are torn down before the transport removes and releases it.

Tested in QEMU (x86_64, KASAN + lockdep) with nvme-loop: unlinking the
last subsystem and removing the port with an active discovery controller
reproduces a KASAN slab-use-after-free in
nvmet_execute_disc_get_log_page() before this patch, and cleanly tears
down the discovery controller with no KASAN or lockdep warnings after
applying it.

Signed-off-by: Bilal Hashim <AeeSec@126.com>
---
 drivers/nvme/target/core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index 111111111111..222222222222 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -398,6 +398,7 @@ void nvmet_disable_port(struct nvmet_port *port)
 
 	ops = port->tr_ops;
 	port->enabled = false;
+	nvmet_port_del_ctrls(port, nvmet_disc_subsys);
 	ops->remove_port(port);
 	port->tr_ops = NULL;
 	module_put(ops->owner);
-- 
2.47.0


