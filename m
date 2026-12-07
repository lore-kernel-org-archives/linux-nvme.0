Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D30606A324
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 03:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jr9KTcTD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ne3EVh9x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wKd3GWdLn03ZUL+v8lSK8t0UjyHAYS/8ZI0iVhYtnHA=; b=jr9KTcTDGy1+CC7kNwTMt3bkd2
	cacW3rwGmoUoujrm4+XqLFaeFWntvOb8xHX7dbxinJE6PFeY3XMrUbSjJQh+XHiJqiSCiJos+jrUI
	HNEGv8elgL7GO4UVm9pjy2Xl1me4xnMq5XuK4ukOv1sHkcIj6zdxUuL8xhtAxgSRohxTdhu6L5oAj
	AzvWPmwG00r4c2p8EQTBUtY3j/9HqP4Iha2/MDVI6aa18WihmojTb7DgGELjznvjTRQHQoEpsLBf5
	gAL1xBnJRZWw+0QB3mQ8H9OmNL5RARrSemrx79G4N+SAbFkFWgGW/nPPEWK/ssYrfOffDKQU3Zs22
	j0yynJ8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaP5S-00000004WHh-1vqU;
	Mon, 07 Dec 2026 03:08:22 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaP5R-00000004WHa-0UhV
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 03:08:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6A96E40526;
	Mon,  7 Dec 2026 03:08:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796612900;
	b=1RNL72wg0EhDzJ0aaqtf5iKEsPLCoFSQDoFEkdfTYhtGXBJz0uSgYBbrtR+3z+QFnq73
	 QsKkl0+gw2cwLKcV7iWaGRx3vG6yo4WIvTrRlImAMfLQu81cY0e97ibewqvba/24qIcYt
	 rt+BblMuUg5zQnSPNzYv2G1eAAbH24rCTDjkEES2Ya1ldsnFV4DZ9W93m83cFIH7NRYRs
	 MYlkrEhBWCkGx6Fsz/w6M6rLF92ehOSkUZiPCMwHK1UUuVoAj/vSnieo9HTHzpEtoXQ8Z
	 kQPNVCZ6Zj9lxzo0HOujYy4tmNhBpP7C2ebdgAdXAt+nD2OMsy8MRIsk3HZqPKTvmWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796612900;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=wKd3GWdLn03ZUL+v8lSK8t0UjyHAYS/8ZI0iVhYtnHA=;
	b=brdO9nEALb2iE+14XnLDEeBn781jmhLqCiD8shpgdnHG/+P9e9oUJmaCBCr/AnnFdb99
	 7hA8W6Qyrm0BUpVztO8SMcqlJPTXHsJ/E9P+A6m+4Z6VcnM7A/RRdcARaOp9hqJ/ULhDA
	 j3S6KfTsMYZDCVEswht0kND68IsFSGJ4aWoxF/5vWcrgbopq8QMfW89Lq2IPVuD9Sn01u
	 1mxeuC453wJIw2+XgGekvjnO3/gINgAvUgyZiKXiTIT94Gk5CEeEzpPut0epJmdfL+w2l
	 HCu2pfnLF8dLkH/MauNFcHDQpwcAg5UglxlbJJmaK5zPwoBCbiDP9heWvKjBhDjM/Fw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F04971F0093B;
	Mon,  7 Dec 2026 03:08:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796612900;
	bh=wKd3GWdLn03ZUL+v8lSK8t0UjyHAYS/8ZI0iVhYtnHA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ne3EVh9xsRRhriapoPz7dYw4zwSGPghDNVzKwv5iDOKB2nAKx8avd8V5xTr3R7NPC
	 ky4icMj1e9FSDSLgOttykKw5B30wmBCvChSUJFyptIuwYeCL4Nf393a8E0R4dkkiRf
	 PyxAiJSWj/9/zvcVB2Krguihv3JygUwYzsVOYSWgJUqwkzsIw6RGUEAgM0W33XyBA/
	 c9Z3ZjNUFbrLowPzm++r/Jo9CELuDgZdk4Rlc04mN6kelLL9kw8YI97KxWqjE2tCb8
	 4tc5ngqnKJQ9OX096tL0XW6zg6JdRKw7xULIv4CmQAdM0U9gmT1SDHYEUNAj2nVSLf
	 RlyZ48rCn3cQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6C81F50A7F;
	Mon,  7 Dec 2026 03:08:18 +0000 (UTC)
From: Mostafa Amin via B4 Relay <devnull+mostafa.amin.windriver.com@kernel.org>
Date: Sun, 06 Dec 2026 22:08:17 -0500
Subject: [PATCH] nvme-fabrics: drop nvmf_dev_mutex in nvmf_dev_show() to
 avoid deadlock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-fix-krn-2026-0010-v1-1-2b3188ac1d78@windriver.com>
X-B4-Tracking: v=1; b=H4sIACAjFmsC/x2MUQqAIBAFryL73cIqYdhVoo/QtZbAQiEC6e5Zn
 /OYNxUKZ+ECo6qQ+ZIiR2qgOwV+W9LKKKExGDJWG7IY5cY9J/wGJNKEto+D80NwkRy035m5SX9
 zmp/nBRjpCIFjAAAA
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, 
 Armen Baloyan <armenx.baloyan@intel.com>, Ming Lin <ming.l@ssi.samsung.com>, 
 Jay Freyensee <james.p.freyensee@intel.com>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org, 
 syzbot+2398b0f6924a70b7de12@syzkaller.appspotmail.com, 
 stable@vger.kernel.org, Mostafa Amin <mostafa.amin@windriver.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796612898; l=6026;
 i=mostafa.amin@windriver.com; s=20261126; h=from:subject:message-id;
 bh=FNwAJT8TuZ6O3AS5uipw8Z7XRfolRYTnzqR/CyruzRw=;
 b=jrgxiTRDoKgaL6BxxYoYgqGmGacu9iflP9sjb7YTbS6dADvHJky4e3ORXClPV45rS0clWHFDU
 anyfqxEB92+Ann3WrG8+BxY6USAwVtcW4jfN4x/3+YBpj6l4CxXi1ci
X-Developer-Key: i=mostafa.amin@windriver.com; a=ed25519;
 pk=miyC6GYBn9SqytJ6Cgwe1MLT98rhnwuFEIO8ErmAetY=
X-Endpoint-Received: by B4 Relay for mostafa.amin@windriver.com/20261126
 with auth_id=1656
X-Original-From: Mostafa Amin <mostafa.amin@windriver.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: mostafa.amin@windriver.com
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mostafa Amin <mostafa.amin@windriver.com>

syzbot reported a circular locking dependency involving nvmf_dev_mutex,
sockfs inode_lock, generic netlink cb_lock, IMA iint->mutex, and
seq_file->lock (&p->lock):

  CPU0 (write /dev/nvme-fabrics)    CPU1 (read /dev/nvme-fabrics + IMA)
  ------------------------------    -----------------------------------
  nvmf_dev_write()                  seq_read_iter()
    mutex_lock(&nvmf_dev_mutex)       mutex_lock(&p->lock)
    nvmf_create_ctrl()                nvmf_dev_show()
      nvme_tcp_create_ctrl()            mutex_lock(&nvmf_dev_mutex)
        nvme_tcp_alloc_queue()
          __fput_sync(sock->file)   /* coupled via IMA FILE_CHECK:
            __sock_release()         *   sockfs inode_lock -> cb_lock
              inode_lock(inode)      *   -> iint->mutex -> &p->lock
                                     */

Because seq_open() shares a single lockdep class (&p->lock) across
seq_file instances, acquiring nvmf_dev_mutex inside nvmf_dev_show()
orders nvmf_dev_mutex below seq_file->lock and every lock that reads a
seq_file (such as IMA measuring a sysfs or tracefs file during firmware
loading), while nvmf_dev_write() holds nvmf_dev_mutex across
nvmf_create_ctrl() (which creates and tears down transport sockets,
sysfs attributes, and queues). Holding nvmf_dev_mutex in nvmf_dev_show()
also stalls readers of /dev/nvme-fabrics behind unrelated slow or
timing-out connect attempts.

nvmf_dev_mutex is still needed in nvmf_dev_write() to serialize global
controller creation (preserving the !duplicate_connect check across
transports) and to ensure seq_file->private transitions at most once
from NULL to a live struct nvme_ctrl pointer per open file. However,
nvmf_dev_show() does not need nvmf_dev_mutex: VFS keeps the open struct
file pinned for the duration of read(), so nvmf_dev_release() cannot
drop the controller reference until all nvmf_dev_show() calls finish,
and ctrl->instance is immutable after nvme_init_ctrl().

Publish seq_file->private in nvmf_dev_write() with smp_store_release()
and read it in nvmf_dev_show() with smp_load_acquire(), using
READ_ONCE() for ctrl->cntlid in case a concurrent controller reconnect
updates it. Removing nvmf_dev_mutex from nvmf_dev_show() leaves
nvmf_dev_mutex with no outer lock dependencies and breaks the cycle.

Fixes: 07bfcd09a288 ("nvme-fabrics: add a generic NVMe over Fabrics library")
Reported-by: syzbot+2398b0f6924a70b7de12@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=2398b0f6924a70b7de12
Cc: stable@vger.kernel.org
Signed-off-by: Mostafa Amin <mostafa.amin@windriver.com>
---
Note: this also resolves the reverse-ordered sister syzbot report
"possible deadlock in nvmf_dev_show"
(https://syzkaller.appspot.com/bug?extid=0e8964254f19d55e5679).

Tested on v7.4-rc5 (x86_64 QEMU/KVM, 4 vCPUs, CONFIG_PROVE_LOCKING=y,
CONFIG_KASAN=y, CONFIG_UBSAN=y, CONFIG_DEBUG_ATOMIC_SLEEP=y,
CONFIG_DEBUG_KMEMLEAK=y, CONFIG_NVME_FABRICS=y, CONFIG_NVME_TCP=y,
CONFIG_NVME_TARGET_LOOP=y, CONFIG_CFG80211=y, CONFIG_IMA=y,
CONFIG_IMA_WRITE_POLICY=y, panic_on_warn=1):
  - Deterministic C reproducer (read /dev/nvme-fabrics + IMA FILE_CHECK
    on sysfs/tracefs + NL80211_CMD_RELOAD_REGDB + netlink close +
    /dev/nvme-fabrics failed TCP connect): 3/3 crashes before fix, 0/10
    crashes after fix, and 3/3 crashes with fix reverted.
  - /dev/nvme-fabrics functional & concurrency suite (pre-write token
    listing, TCP connect failure cleanup, live nvme-loop connect +
    post-write read + sequential/concurrent shared-fd duplicate write
    returning -EINVAL, 4-thread read vs write publish stress, and
    reverse-order IMA/nl80211/nvmf_dev_show lockdep check): 1/1 crash
    before fix, 0/5 crashes (all subtests passing) after fix, plus 0/5
    KCSAN data races on nvmf_* under CONFIG_KCSAN=y (kcsan.skip_watch=200).
  - Unmodified syzbot C reproducer (200-fork /dev/nvme-fabrics exit race
    with IMA FILE_CHECK + NL80211_CMD_RELOAD_REGDB): 0/3 crashes after
    fix.
  - W=1 builds of drivers/nvme/host/ on x86_64 debug (GCC), x86_64
    allmodconfig CONFIG_NVME_FABRICS=m (GCC), x86_64 (Clang 18.1.3), and
    arm64 cross-build (Clang 18.1.3), plus sparse (C=2) and
    checkpatch.pl --strict: 0 new warnings, 0 sparse findings, 0
    checkpatch warnings/checks.

Not tested: physical NVMe-oF RDMA/FC fabric hardware, non-x86_64 runtime,
Clang >= 23 CONFIG_WARN_CONTEXT_ANALYSIS (host has Clang 18.1.3),
smatch/coccinelle (not installed on test host).
---
 drivers/nvme/host/fabrics.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
index 5ed91557f070..4a59d8e34254 100644
--- a/drivers/nvme/host/fabrics.c
+++ b/drivers/nvme/host/fabrics.c
@@ -1423,7 +1423,8 @@ static ssize_t nvmf_dev_write(struct file *file, const char __user *ubuf,
 		goto out_unlock;
 	}
 
-	seq_file->private = ctrl;
+	/* Publish ctrl initialization before setting seq_file->private. */
+	smp_store_release(&seq_file->private, ctrl);
 
 out_unlock:
 	mutex_unlock(&nvmf_dev_mutex);
@@ -1455,18 +1456,18 @@ static int nvmf_dev_show(struct seq_file *seq_file, void *private)
 {
 	struct nvme_ctrl *ctrl;
 
-	mutex_lock(&nvmf_dev_mutex);
-	ctrl = seq_file->private;
+	/*
+	 * Pair with smp_store_release() in nvmf_dev_write().  Once published,
+	 * ctrl stays valid until nvmf_dev_release() after all readers finish.
+	 */
+	ctrl = smp_load_acquire(&seq_file->private);
 	if (!ctrl) {
 		__nvmf_concat_opt_tokens(seq_file);
-		goto out_unlock;
+		return 0;
 	}
 
 	seq_printf(seq_file, "instance=%d,cntlid=%d\n",
-			ctrl->instance, ctrl->cntlid);
-
-out_unlock:
-	mutex_unlock(&nvmf_dev_mutex);
+		   ctrl->instance, READ_ONCE(ctrl->cntlid));
 	return 0;
 }
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261206-fix-krn-2026-0010-64f79c7d9f09

Best regards,
-- 
Mostafa Amin <mostafa.amin@windriver.com>



