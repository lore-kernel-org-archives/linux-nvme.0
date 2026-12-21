Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 004B4606A31A
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 13:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yskyDhvt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hv9V0X0g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ppoFVdsQiMfHK3o930IKcqFgE76LwCs79R9SWq62g4A=; b=yskyDhvtE1Sf6a
	sYlwBaXgzeP5x8WlwidAvMEqB+B4Aak8uVXHVWIYog2VNFa7eRPsmruVwzoi024ytEs/q9cJoq9ZC
	lbBuDEOPPgf0L9OhF78+urb6v9OEhperQKlODtxsoaPuWb36tiHnVRyuqXxgNsb2bXg3kmUPze55s
	eWFadLaKpK770mtspqv52N22g3+rdZDeskAe3EK47ipPqIaQnrGzGpu1MrNBB5dQkFrDUcEaa0zJC
	w4OW7CXM1gmA73EEcs8ZNU9mtM5B6KQKA7wxS7eu9F+490pezDHC1pzOnc1h4mg2sPrdRRtXboGIq
	GQC292bSa/pr6Zf8ID7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdKK-0000000866R-2VGs;
	Mon, 21 Dec 2026 13:21:20 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdKI-0000000863Q-0j1B
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 13:21:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E0C79404A8;
	Mon, 21 Dec 2026 13:21:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D19AE1F000D9;
	Mon, 21 Dec 2026 13:21:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859277;
	bh=ppoFVdsQiMfHK3o930IKcqFgE76LwCs79R9SWq62g4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hv9V0X0gfMWnT/38ITQ+qh0Cyqm4BvIPAiwtXz0OvQaUflt/9ggd0wH5nRx0Dn2Kt
	 1dw4E2deMRdBn2y4zhmPjigms/LWcPjLL01jCeRrreZPaZ4T0flOYuSiMHyZ+M0gTW
	 hQA9KFDAJhhJoRGQcg2/kCu3Akm9PCk8/T1FBz4fJe+oWjMnocJto8J4b8weihLG/v
	 U3pgilhyL45KJhPinYXDA71Qch+UqPi8VFGAgoYtQNHA0zYVDG7ZMSTFgbSmpDEJ+e
	 NDlrzLW+YUHPOKGm4n+2nPgq34y3kmB83IoJCcPijSDpjiY3pKzDrm2BhiqJ3KYpCC
	 m4DRDhh7ci+lg==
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
Subject: [PATCH 3/5] nvmet-fcloop: serialize the port configuration stores
Date: Mon, 21 Dec 2026 08:21:11 -0500
Message-ID: <20261221132113.1887818-3-sashal@kernel.org>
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

Concurrent add_target_port writes for one new name can all succeed in
nvme-fcloop. Only the last of the new target ports can be deleted again,
and rmmod nvme-fcloop never returns: fcloop_exit() keeps finding the
nport that the other target ports still hold references to.

fcloop_alloc_nport() checks under fcloop_lock that the nport has no
target port yet, but fcloop_create_target_port() stores the new port in
nport->tport only after nvmet_fc_register_targetport(), which accepts a
second port of the same name. The other stores have similar windows:
add_remote_port can pass nvme_fc_register_remoteport() a localport that
a concurrent del_local_port frees, an add_target_port between the slot
clear and the unregister of a del_target_port of the same name loses
its port to the old port's delete callback, and remote and local ports
of one name can be added more than once.

Serialize the six port stores with one mutex, held until the new port
is published or the old one is unregistered.

Found while reviewing a fix for a report from slockdep.

Fixes: 475d0fe79551 ("nvme-fabrics: Add FC LLDD loopback driver to test FC-NVME")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/fcloop.c | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
index eb80738298072..0dcc4f028e744 100644
--- a/drivers/nvme/target/fcloop.c
+++ b/drivers/nvme/target/fcloop.c
@@ -201,6 +201,7 @@ fcloop_parse_nm_options(struct device *dev, u64 *nname, u64 *pname,
 
 
 static DEFINE_SPINLOCK(fcloop_lock);
+static DEFINE_MUTEX(fcloop_port_mutex);
 static LIST_HEAD(fcloop_lports);
 static LIST_HEAD(fcloop_nports);
 
@@ -1226,6 +1227,7 @@ fcloop_create_local_port(struct device *dev, struct device_attribute *attr,
 	pinfo.port_role = opts->roles;
 	pinfo.port_id = opts->fcaddr;
 
+	mutex_lock(&fcloop_port_mutex);
 	ret = nvme_fc_register_localport(&pinfo, &fctemplate, NULL, &localport);
 	if (!ret) {
 		/* success */
@@ -1240,6 +1242,7 @@ fcloop_create_local_port(struct device *dev, struct device_attribute *attr,
 		list_add_tail(&lport->lport_list, &fcloop_lports);
 		spin_unlock_irqrestore(&fcloop_lock, flags);
 	}
+	mutex_unlock(&fcloop_port_mutex);
 
 out_free_opts:
 	kfree(opts);
@@ -1335,11 +1338,15 @@ fcloop_delete_local_port(struct device *dev, struct device_attribute *attr,
 	if (ret)
 		return ret;
 
+	mutex_lock(&fcloop_port_mutex);
 	lport = fcloop_lport_lookup(nodename, portname);
-	if (!lport)
+	if (!lport) {
+		mutex_unlock(&fcloop_port_mutex);
 		return -ENOENT;
+	}
 
 	ret = __localport_unreg(lport);
+	mutex_unlock(&fcloop_port_mutex);
 	fcloop_lport_put(lport);
 
 	return ret ? ret : count;
@@ -1449,9 +1456,12 @@ fcloop_create_remote_port(struct device *dev, struct device_attribute *attr,
 	unsigned long flags;
 	int ret;
 
+	mutex_lock(&fcloop_port_mutex);
 	nport = fcloop_alloc_nport(buf, count, true);
-	if (!nport)
+	if (!nport) {
+		mutex_unlock(&fcloop_port_mutex);
 		return -EIO;
+	}
 
 	memset(&pinfo, 0, sizeof(pinfo));
 	pinfo.node_name = nport->node_name;
@@ -1463,6 +1473,7 @@ fcloop_create_remote_port(struct device *dev, struct device_attribute *attr,
 						&pinfo, &remoteport);
 	if (ret || !remoteport) {
 		fcloop_nport_put(nport);
+		mutex_unlock(&fcloop_port_mutex);
 		return ret;
 	}
 
@@ -1484,6 +1495,7 @@ fcloop_create_remote_port(struct device *dev, struct device_attribute *attr,
 	}
 	nport->rport = rport;
 	spin_unlock_irqrestore(&fcloop_lock, flags);
+	mutex_unlock(&fcloop_port_mutex);
 
 	return count;
 }
@@ -1527,6 +1539,7 @@ fcloop_delete_remote_port(struct device *dev, struct device_attribute *attr,
 	if (!nport)
 		return -ENOENT;
 
+	mutex_lock(&fcloop_port_mutex);
 	spin_lock_irqsave(&fcloop_lock, flags);
 	rport = __unlink_remote_port(nport);
 	spin_unlock_irqrestore(&fcloop_lock, flags);
@@ -1539,6 +1552,7 @@ fcloop_delete_remote_port(struct device *dev, struct device_attribute *attr,
 	ret = __remoteport_unreg(nport, rport);
 
 out_nport_put:
+	mutex_unlock(&fcloop_port_mutex);
 	fcloop_nport_put(nport);
 
 	return ret ? ret : count;
@@ -1555,9 +1569,12 @@ fcloop_create_target_port(struct device *dev, struct device_attribute *attr,
 	unsigned long flags;
 	int ret;
 
+	mutex_lock(&fcloop_port_mutex);
 	nport = fcloop_alloc_nport(buf, count, false);
-	if (!nport)
+	if (!nport) {
+		mutex_unlock(&fcloop_port_mutex);
 		return -EIO;
+	}
 
 	tinfo.node_name = nport->node_name;
 	tinfo.port_name = nport->port_name;
@@ -1567,6 +1584,7 @@ fcloop_create_target_port(struct device *dev, struct device_attribute *attr,
 						&targetport);
 	if (ret) {
 		fcloop_nport_put(nport);
+		mutex_unlock(&fcloop_port_mutex);
 		return ret;
 	}
 
@@ -1586,6 +1604,7 @@ fcloop_create_target_port(struct device *dev, struct device_attribute *attr,
 		nport->rport->targetport = targetport;
 	nport->tport = tport;
 	spin_unlock_irqrestore(&fcloop_lock, flags);
+	mutex_unlock(&fcloop_port_mutex);
 
 	return count;
 }
@@ -1629,6 +1648,7 @@ fcloop_delete_target_port(struct device *dev, struct device_attribute *attr,
 	if (!nport)
 		return -ENOENT;
 
+	mutex_lock(&fcloop_port_mutex);
 	spin_lock_irqsave(&fcloop_lock, flags);
 	tport = __unlink_target_port(nport);
 	spin_unlock_irqrestore(&fcloop_lock, flags);
@@ -1641,6 +1661,7 @@ fcloop_delete_target_port(struct device *dev, struct device_attribute *attr,
 	ret = __targetport_unreg(nport, tport);
 
 out_nport_put:
+	mutex_unlock(&fcloop_port_mutex);
 	fcloop_nport_put(nport);
 
 	return ret ? ret : count;
-- 
2.53.0


