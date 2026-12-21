Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED22606A333
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 13:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g0h2/Pt7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irIJQksV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c2Fvyd6cGB0UWg0bNhBW5MadX4S5gf29OqJyzKJ4+yM=; b=g0h2/Pt7D3StW2
	UolSfccl/obIiomHavGM8A/QHmIf+MGAqrfyIl8m+ORpYYOnj46FdZCXOyWPf5v8WGLj/42DvMsmr
	OdPffLMWM53x/qN/7roOY81SfEzwKA8DmdsANAHK3lsDlAMngX94tVXLDmMGqz5537MJRVCPxuDne
	uzOyyMvQPHOQNOzuIldyXl7QqlaEjKjZzqWux52bFtXm6eyuvOutd6i7OeEdSgY5m7iDEei8WhQoR
	9g/LrukmXC/r3xQQSbzD2ZTKiCfnGubrOqRsRN7D9qyde6ZzHd3L3pH2jbtnlRUMiLo/v20K0lqQ6
	VgtOqHlsbBA9mu/bp0PA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdKM-0000000869S-3hmJ;
	Mon, 21 Dec 2026 13:21:22 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdKK-0000000866J-2cLV
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 13:21:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 607E141094;
	Mon, 21 Dec 2026 13:21:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EF371F000DA;
	Mon, 21 Dec 2026 13:21:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859280;
	bh=c2Fvyd6cGB0UWg0bNhBW5MadX4S5gf29OqJyzKJ4+yM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=irIJQksVXtR4PvknUYeX5cnPWHl+dX/NWMF1fBhLI1ATyf4qBjYY3JqKuWxzWnPM/
	 ltXigZFv9QTXkUr27hKnDePVOyrS6+sK3uDjNokuRVEzvk0V2LpGyDDZvqJfnbmYhC
	 QgVbUP5Y2tdNidMincjL1L4AWdWGVQFO2fcNZRsioy1H13X2p8slIXBPfaci2IJFxh
	 uRd2s8JmXJCyfgIKdY4m+ef02Zlz1z4ta2ttRdyUKSlfSY7ybGreI7LoE6LC8516Vp
	 vlXoOdqMWAoJ0N77T4sAkilwS66lMz4A4B6XYBYYi7aR6sDcvOs40d3oWr3H0rZPMY
	 3Yh0nSaZ6CExA==
From: Sasha Levin <sashal@kernel.org>
To: Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>
Cc: Daniel Wagner <wagi@kernel.org>,
	James Smart <jsmart2021@gmail.com>,
	linux-nvme@lists.infradead.org
Subject: [PATCH 5/5] nvmet-fcloop: use the named local port when a remote port is re-added
Date: Mon, 21 Dec 2026 08:21:13 -0500
Message-ID: <20261221132113.1887818-5-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221132113.1887818-1-sashal@kernel.org>
References: <20261221132113.1887818-1-sashal@kernel.org>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A remote port of nvme-fcloop that is deleted and added again on another
local port, while a target port of the same name keeps its nport, is
registered on the local port it was first created on. If nvme-fc has
freed that local port by then, the registration is handed freed memory.

Since commit d54a9d7f6d74 ("nvmet-fcloop: refactor fcloop_nport_alloc
and track lport"), fcloop_alloc_nport() stores the local port in
nport->lport only when none is set yet, and fcloop_create_remote_port()
registers the remote port on nport->lport->localport.

Replace nport->lport with the local port the write names and drop the
reference to the previous one. The old remote port is then a separate
nvme-fc remote port that can still be torn down after the new one is
registered; __unlink_remote_port() has already cleared nport->rport for
it, so drop the clear from its delete callback, as for target ports.
fcloop_t2h_host_traddr() reads the local port names through the nvme-fc
remote port, as rport->lport may point to a freed local port.

Found while reviewing a fix for a report from slockdep.

Fixes: d54a9d7f6d74 ("nvmet-fcloop: refactor fcloop_nport_alloc and track lport")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/fcloop.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
index 2eeb249ad62eb..18545ea94ba27 100644
--- a/drivers/nvme/target/fcloop.c
+++ b/drivers/nvme/target/fcloop.c
@@ -543,8 +543,8 @@ fcloop_t2h_host_traddr(void *hosthandle, u64 *wwnn, u64 *wwpn)
 {
 	struct fcloop_rport *rport = hosthandle;
 
-	*wwnn = rport->lport->localport->node_name;
-	*wwpn = rport->lport->localport->port_name;
+	*wwnn = rport->remoteport->localport->node_name;
+	*wwpn = rport->remoteport->localport->port_name;
 	return 0;
 }
 
@@ -1116,7 +1116,6 @@ fcloop_remoteport_delete(struct nvme_fc_remote_port *remoteport)
 	spin_lock_irqsave(&fcloop_lock, flags);
 	if (!test_and_set_bit(PORT_DELETED, &rport->flags))
 		put_port = true;
-	rport->nport->rport = NULL;
 	spin_unlock_irqrestore(&fcloop_lock, flags);
 
 	if (put_port) {
@@ -1420,10 +1419,8 @@ fcloop_alloc_nport(const char *buf, size_t count, bool remoteport)
 		nport->port_role = opts->roles;
 	if (opts->mask & NVMF_OPT_FCADDR)
 		nport->port_id = opts->fcaddr;
-	if (lport && !nport->lport) {
-		nport->lport = lport;
-		lport = NULL;
-	}
+	if (lport)
+		swap(nport->lport, lport);
 	spin_unlock_irqrestore(&fcloop_lock, flags);
 
 	if (lport)
-- 
2.53.0


