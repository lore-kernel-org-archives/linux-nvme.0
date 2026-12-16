Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D0B606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 15:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qyWQFnxX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VADJagx0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=00s3gKzqrgo35LZIeXavRobYiVho+nliUl7mEBVch5U=; b=qyWQFnxXyF9fvyUKqtvILcIgax
	+35ee/d26ydbdZuUURy47Lx0H5FgKn0YQETY2K5Xe+x26w3lzTflTTGsp10zv467q08PFMiTXZFqD
	cyPwMQMiuxron1XTnJwVAwlX/JsDbHP9bFiVoyRLwkvI1hMRRiOaLmyJyKzK2x33GPf2twJ1zNzG3
	EwUNL+0Q0IWmh1BDsQV4W7n3fY7VJvABHUcre5ZDZxoXCj1LQosoPo4pNf4Cgf2kX7pBE7MA3Juyo
	KOXUKF7Do/WoEMdX+Jq3E9YO6zhpqORwFg8CP+pdtVllrCnaKrBz3PncKs+fjfpP4RYRExEHRF06v
	BRrwQsoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrKC-0000000EFFQ-35dK;
	Wed, 16 Dec 2026 15:53:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrKC-0000000EFFG-069U
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 15:53:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C2B6D412BE;
	Wed, 16 Dec 2026 15:53:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D16841F01566;
	Wed, 16 Dec 2026 15:53:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436431;
	bh=00s3gKzqrgo35LZIeXavRobYiVho+nliUl7mEBVch5U=;
	h=From:To:Cc:Subject:Date;
	b=VADJagx0subGmeXDjBIYM9AQHrifzSB6Hzq0+fPYeADX80eUcUpdQotOtJDYNXmxb
	 rE2PWJ4NQ6LgV+b7Xyn2fFGM+k/mLmX+KAWvIQqgaPkFVUIAi+IS/GrB3rMgY5wZeP
	 K1WhDUM8v6X/kGC7xXurT5WfzpyLep4qpOslP8c4Y0B3TPsDtNSCFmSMLl2SpqiIu1
	 3Chi6TJPd8k1E7xe2QrNeFZsMcOXSGMZUcd1JfXlFeL3ckwCSdCthFNpxAWLWHfQzd
	 9uMEapnPu6TePn3r42G/6LMERi9TASWdx0WZc2Rcp+D/buC2I259xylWtqknbyIlEh
	 0aszvQUhBZQGw==
From: Sasha Levin <sashal@kernel.org>
To: Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Hannes Reinecke <hare@suse.de>,
	Daniel Wagner <wagi@kernel.org>,
	linux-nvme@lists.infradead.org
Subject: [PATCH] nvmet-fcloop: drop fcloop_lock before putting references in alloc_nport
Date: Wed, 16 Dec 2026 10:53:49 -0500
Message-ID: <20261216155349.896087-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Creating a remote or target port can hang the CPU that does it.
fcloop_alloc_nport() looks up local ports with fcloop_lock held and
drops the lookup reference again before it releases the lock: when the
new port names an existing local port, when the nport of a new remote
port already has a local port, and on the error path for a remote port
that already exists. If a concurrent del_local_port write for the
looked-up local port has dropped its own references in the meantime,
such a put can be the last one, and fcloop_lport_put() takes fcloop_lock
again to unlink the port. The CPU then spins forever on a lock it
already holds, with interrupts disabled:

  WARNING: possible recursive locking detected
  7.4.0-rc7+ #1 Not tainted
  --------------------------------------------
  fcrace/319 is trying to acquire lock:
  ffffffffc013a618 (fcloop_lock){....}-{3:3}, at: fcloop_lport_put+0x29/0x80 [nvme_fcloop]

  but task is already holding lock:
  ffffffffc013a618 (fcloop_lock){....}-{3:3}, at: fcloop_alloc_nport.isra.0+0xd7/0x270 [nvme_fcloop]
  [...]
  Call Trace:
   _raw_spin_lock_irqsave+0x35/0x50
   fcloop_lport_put+0x29/0x80 [nvme_fcloop]
   fcloop_alloc_nport.isra.0+0x199/0x270 [nvme_fcloop]
   fcloop_create_target_port+0x4a/0x1d0 [nvme_fcloop]
   kernfs_fop_write_iter+0x187/0x240
   vfs_write+0x271/0x690
   ksys_pwrite64+0x5c/0xd0

Root can hit this through the fcloop control files by writing to
add_remote_port or add_target_port while another write to
del_local_port removes the local port the first write names.

Unlock first and put the references afterwards, as the other fcloop
paths already do. The nport reference dropped on the error path cannot
be the last one while fcloop_lock is held, but it moves out of the lock
as well, so no put runs under fcloop_lock any more. The function returns
the same result on every path as before.

Found with slockdep.

Fixes: d54a9d7f6d74 ("nvmet-fcloop: refactor fcloop_nport_alloc and track lport")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/fcloop.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
index e0ce7c5d5ed5a..32a26ab5ee51c 100644
--- a/drivers/nvme/target/fcloop.c
+++ b/drivers/nvme/target/fcloop.c
@@ -1347,7 +1347,7 @@ fcloop_delete_local_port(struct device *dev, struct device_attribute *attr,
 static struct fcloop_nport *
 fcloop_alloc_nport(const char *buf, size_t count, bool remoteport)
 {
-	struct fcloop_nport *newnport, *nport;
+	struct fcloop_nport *newnport, *nport = NULL;
 	struct fcloop_lport *lport;
 	struct fcloop_ctrl_options *opts;
 	unsigned long flags;
@@ -1383,15 +1383,14 @@ fcloop_alloc_nport(const char *buf, size_t count, bool remoteport)
 	lport = __fcloop_lport_lookup(opts->wwnn, opts->wwpn);
 	if (lport) {
 		/* invalid configuration */
-		fcloop_lport_put(lport);
-		goto out_free_newnport;
+		goto out_unlock;
 	}
 
 	if (remoteport) {
 		lport = __fcloop_lport_lookup(opts->lpwwnn, opts->lpwwpn);
 		if (!lport) {
 			/* invalid configuration */
-			goto out_free_newnport;
+			goto out_unlock;
 		}
 	}
 
@@ -1400,7 +1399,7 @@ fcloop_alloc_nport(const char *buf, size_t count, bool remoteport)
 		if ((remoteport && nport->rport) ||
 		    (!remoteport && nport->tport)) {
 			/* invalid configuration */
-			goto out_put_nport;
+			goto out_unlock;
 		}
 
 		/* found existing nport, discard the new nport */
@@ -1414,23 +1413,24 @@ fcloop_alloc_nport(const char *buf, size_t count, bool remoteport)
 		nport->port_role = opts->roles;
 	if (opts->mask & NVMF_OPT_FCADDR)
 		nport->port_id = opts->fcaddr;
-	if (lport) {
-		if (!nport->lport)
-			nport->lport = lport;
-		else
-			fcloop_lport_put(lport);
+	if (lport && !nport->lport) {
+		nport->lport = lport;
+		lport = NULL;
 	}
 	spin_unlock_irqrestore(&fcloop_lock, flags);
 
+	if (lport)
+		fcloop_lport_put(lport);
+
 	kfree(opts);
 	return nport;
 
-out_put_nport:
+out_unlock:
+	spin_unlock_irqrestore(&fcloop_lock, flags);
 	if (lport)
 		fcloop_lport_put(lport);
-	fcloop_nport_put(nport);
-out_free_newnport:
-	spin_unlock_irqrestore(&fcloop_lock, flags);
+	if (nport)
+		fcloop_nport_put(nport);
 	kfree(newnport);
 out_free_opts:
 	kfree(opts);
-- 
2.53.0


