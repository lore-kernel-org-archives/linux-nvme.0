Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32AC606A688
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 10:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R7hhQ09/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSSCmxpC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wAOGEm6Yx63O1tX/wzxTAcB42Pyn64l/lAyft7tZ5UE=; b=R7hhQ09/6G8KYu9HbZ3CLtS8XS
	C7GjvlllJ4MDFUm6ikt9o5UMXOfqyXeZNhkD27SzULTPzv8jkLV808u1hrpJ8pCZXYNgkLweY6Tom
	cCe9EcaOblj5xUNwWUYfUKtlQlfDq37Jky6ISsPH5ndPyT+bawBEZN/ebbL+Wbz92sVgTIHZ9Ugud
	lLMlOLG29V+dgdsp8Y8vcD3gMPn4Nt0KHFIcLVcoonc7QAiCoRRWMIqfAm/aP0vRGvCdfkNNxtPCf
	VEKFXEDEFey77IiAWetin00Jtuyx+OvV/uRbjoNdv904g2kkikm28Rs9S1ZE3hcBKEMtMiihfIB6o
	BFSCVblQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfafv-00000007ise-2bYf;
	Mon, 21 Dec 2026 10:31:27 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfafu-00000007isT-2i5V
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 10:31:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 125784112C;
	Mon, 21 Dec 2026 10:31:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797849086;
	b=eyQqvbwotphghxZv7WpteNVqJFwVGqzlRQUSXNKnBzo4/56OFNyoDVxXGVHW+yFbvl9s
	 nKLyGnZeqk0vPTaCxIDLqJuHDhUJCKQ78Zh5WdR8nJoL2HI/KCuGisVz3Eo9ntAsHVHFf
	 bDTOBKxQZLLorEIlDmo0j04+nCaiRy6Q5ykMrnq9D847pj7HCrhVUbvmlpYWoIDqP+F6d
	 yS6OO0SzN5fZ2P9cXZiMyiREy8DvNa/q8Ycr21SfNpHNHGTNTrhxA9YARGWQ/VcIwKen3
	 mnftZYsuI+cGrW99+heK4xmJJGPlDX4A+tJRst/xurM3TL7vQGo3sMwPoYIl6inVJPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797849086;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wAOGEm6Yx63O1tX/wzxTAcB42Pyn64l/lAyft7tZ5UE=;
	b=lra+LF6z/DU9eMKtjJMHysghY2fK4wAdu2fVjb2cPNcLVyUc9ypUCyat+ahsmYjnSf9N
	 0IlxxHAFS+GvMYMAZOk3PhZ9XFaTmS2fpeEH8XebY4Sh46MBVyy9KID9l4F2Rg44jyiXu
	 tx1WV3sCRmCvCm/1AWoOeNW8KwcLK3h8nOpOhIpUv3PwuD8S/T1wogzqSSQzN6z85EJ+i
	 XlnKv1mmZ7xNJWRVTc3FEhpsJfCei3I6Pr/62I4fu63EYCqyYSMV/BbD/HjXldvl5xns5
	 L76IKN/XRqb1Cxx1lEjs836+voxMkMSfcSBSH4lcsGAgY+9kZtvpwG5+F1hd4A41h/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 42CF11F000D9;
	Mon, 21 Dec 2026 10:31:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849085;
	bh=wAOGEm6Yx63O1tX/wzxTAcB42Pyn64l/lAyft7tZ5UE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=BSSCmxpCc/hUN9yOrDWuzhdhoCsHXUjmYvjIXdEBQi4Okdkp+CinQzCZ3OiwbCw6I
	 N76tU7SwPsFb2St1bLyksfNWYXbGz5T/FNQHuIR9Y8ca7wpKH4XBw9ChRfxP+ICI5K
	 iKnUZ8kw2cWccwvv0Vn6wxpKN3lUtZam7F+5sA5Uuns4exy4ckAVBkcfkoswdROqaE
	 YDgzcwl58wElP48idCFhVjlW9FVche2qL/CgJhy7Du/Y8FR22mxWHxme8gstvA9wA4
	 wVUO9q6CFA0LLiQanOo77KDVTLlKPV0G99/w+C/60D2yX+XwPlSEeQATS8I3NnaGrz
	 CtFq8FL8lGzHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C934756194;
	Mon, 21 Dec 2026 10:31:24 +0000 (UTC)
From: Sihyeon Park via B4 Relay <devnull+me.7xz.dev@kernel.org>
Date: Mon, 21 Dec 2026 19:31:21 +0900
Subject: [PATCH v3] nvmet: tie I/O queues to the admin queue's
 authentication
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-nvmet-io-connect-fix-v3-1-eab7be900f15@7xz.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XOPQ7CMAwF4KtUmTGqE/rHxD0QQ5MYmoEEJVVUq
 Hp33E5dEON7kr/nWSSKjpI4F7OIlF1ywXNQh0KYofcPAmc5C1nKGiW24POTRnABTPCezAh3N4G
 qtUKrO41NJ/j0FYnrjb3eOA8ujSG+t5WMa/sHzAgIsifdKqzJnKpLM32OlrJYuSz3RPeDkExoX
 TX8nEUsd8SyLF/XJ91D+QAAAA==
X-Change-ID: 20261218-nvmet-io-connect-fix-36b31db9b179
To: Hannes Reinecke <hare@suse.de>, Christoph Hellwig <hch@lst.de>, 
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, 
 Keith Busch <kbusch@kernel.org>
Cc: Hannes Reinecke <hare@kernel.org>, linux-nvme@lists.infradead.org, 
 Mykola Marzhan <mykola@meshstor.io>, Josef Bacik <josef@toxicpanda.com>, 
 Lee Seong Hyeon <ihopenre@gmail.com>, stable@vger.kernel.org, 
 Sihyeon Park <me@7xz.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797849083; l=8812;
 i=me@7xz.dev; s=20261218; h=from:subject:message-id;
 bh=k+PBcTfeMB2rYFOZ3DDU1y+j89t5rnkjCuheW38vfDY=;
 b=iiNYqBlOC5ELrzKsEEwWGXjPunXUEc45G17z1rMYUdvIl5XNONJbL3lWAQAsBCrwodLq/2NY8
 aAUqiAxUFIVAzllUtpXx+D7f3+3ge0Ut2HG8Ryb9Xy1BDp4pKsv3XgG
X-Developer-Key: i=me@7xz.dev; a=ed25519;
 pk=lYky2gsIcPW+uVpKPuhniUu5fxwShp/FaNs+A+fIzIQ=
X-Endpoint-Received: by B4 Relay for me@7xz.dev/20261218 with auth_id=1924
X-Original-From: Sihyeon Park <me@7xz.dev>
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
Reply-To: me@7xz.dev
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sihyeon Park <me@7xz.dev>

Since commit c91a20129185 ("nvmet-auth: authenticate on admin queue
only") I/O queues do not run DH-HMAC-CHAP and rely on the admin queue
having authenticated. nvmet_execute_io_connect() however attaches an I/O
queue to an existing controller based only on the subsystem NQN, host NQN
and controller ID from the Connect data, none of which is secret. Nothing
ties the new queue to the connection that authenticated the admin queue,
so a peer that does not hold the host's DH-HMAC-CHAP secret can add an
I/O queue to an authenticated and enabled controller and access its
namespaces.

The same holds for controllers whose admin queue uses TLS, which
includes secure channel concatenation: nvmet_setup_auth() skips
DH-HMAC-CHAP on a TLS admin queue, and on a port that does not require
TLS (which secure channel concatenation needs) an I/O queue Connect over
plain TCP is accepted for such a controller.

A TLS PSK alone does not tie an I/O queue to a controller either: a
peer whose PSK the port accepts can attach I/O queues to a controller
that another host created over TLS with a different PSK, with or
without DH-HMAC-CHAP.

Record the admin queue's TLS PSK in the controller and accept an I/O
queue Connect only over a connection using the same PSK, or using no TLS
when the admin queue did not use TLS. I/O queues without TLS have to
authenticate on their own again, as they did before that commit. I/O
queues that use the admin queue's PSK keep relying on the admin queue's
authentication, which secure channel concatenation needs because the
host does not authenticate its I/O queues there.

Tested in QEMU on v7.4-rc7 with a Linux host using DH-HMAC-CHAP and
with a Linux host using secure channel concatenation: the hosts connect
and do I/O as before, and an I/O queue Connect from a peer without the
secret, or over plain TCP to a TLS controller, can no longer be used for
I/O.

This was found and fixed with AI assistance.

Fixes: c91a20129185 ("nvmet-auth: authenticate on admin queue only")
Fixes: fa2e0f8bbc68 ("nvmet-tcp: support secure channel concatenation")
Fixes: 675b453e0241 ("nvmet-tcp: enable TLS handshake upcall")
Cc: stable@vger.kernel.org
Signed-off-by: Sihyeon Park <me@7xz.dev>
---
Changes in v3:
- Run nvmet_setup_auth() before the controller is added to
  subsys->ctrls, so an I/O queue Connect cannot find it before its
  host key is set (reported by Sashiko).
- Say in the commit message that this also stops a peer with another
  host's PSK from attaching I/O queues to a TLS controller, and add
  the Fixes tag for that (suggested by Mykola Marzhan).
- Mykola's Tested-by on v2 is not carried over, since
  nvmet_alloc_ctrl() changed.
- This does not depend on Lee Seong Hyeon's cross-queue authentication
  fixes; those can go on top:
  https://lore.kernel.org/linux-nvme/20261213013009.244493-1-ihopenre@gmail.com/
- Link to v2: https://lore.kernel.org/r/20261219-nvmet-io-connect-fix-v2-1-bb5736bd1105@7xz.dev

Changes in v2:
- Set ctrl->admin_tls_keyid before the controller is added to
  subsys->ctrls, so an I/O queue Connect cannot see it unset
  (reported by Sashiko).
- Link to v1: https://lore.kernel.org/r/20261218-nvmet-io-connect-fix-v1-1-2aeb8316ec45@7xz.dev
---
 drivers/nvme/target/auth.c        |  6 +++++-
 drivers/nvme/target/core.c        | 35 ++++++++++++++++++++---------------
 drivers/nvme/target/fabrics-cmd.c | 16 ++++++++++++----
 drivers/nvme/target/nvmet.h       |  1 +
 4 files changed, 38 insertions(+), 20 deletions(-)

diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
index a4a2a5cfd8..e1dba6338a 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -281,7 +281,11 @@ void nvmet_destroy_auth(struct nvmet_ctrl *ctrl)
 bool nvmet_check_auth_status(struct nvmet_req *req)
 {
 	if (req->sq->ctrl->host_key) {
-		if (req->sq->qid > 0)
+		/*
+		 * An I/O queue that uses the admin queue's TLS PSK (checked at
+		 * Connect time) relies on the admin queue's authentication.
+		 */
+		if (req->sq->qid > 0 && nvmet_queue_tls_keyid(req->sq))
 			return true;
 		if (!req->sq->authenticated)
 			return false;
diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index e31d65228c..52f9048036 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -1681,6 +1681,8 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 	memcpy(ctrl->hostnqn, args->hostnqn, NVMF_NQN_SIZE);
 	if (args->hostid)
 		uuid_copy(&ctrl->hostid, args->hostid);
+	/* Set before the controller can be found by I/O queue Connect */
+	ctrl->admin_tls_keyid = nvmet_queue_tls_keyid(args->sq);
 
 	kref_init(&ctrl->ref);
 	ctrl->subsys = subsys;
@@ -1706,6 +1708,20 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 	ctrl->err_counter = 0;
 	spin_lock_init(&ctrl->error_lock);
 
+	/*
+	 * Set up authentication before the controller is added to
+	 * subsys->ctrls, where an I/O queue Connect can find it.
+	 */
+	dhchap_status = nvmet_setup_auth(ctrl, args->sq, false);
+	if (dhchap_status) {
+		pr_err("Failed to setup authentication, dhchap status %u\n",
+		       dhchap_status);
+		if (dhchap_status == NVME_AUTH_DHCHAP_FAILURE_FAILED)
+			args->status =
+				NVME_SC_CONNECT_INVALID_HOST | NVME_STATUS_DNR;
+		goto out_destroy_auth;
+	}
+
 	down_read(&nvmet_config_sem);
 	mutex_lock(&subsys->lock);
 
@@ -1714,7 +1730,7 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 
 	ctrl->sqs = kzalloc_objs(struct nvmet_sq *, ctrl->max_qid + 1);
 	if (!ctrl->sqs)
-		goto out_free_changed_ns_list;
+		goto out_unlock;
 
 	ctrl->cqs = kzalloc_objs(struct nvmet_cq *, ctrl->max_qid + 1);
 	if (!ctrl->cqs)
@@ -1740,19 +1756,6 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 
 	nvmet_start_keep_alive_timer(ctrl);
 
-	dhchap_status = nvmet_setup_auth(ctrl, args->sq, false);
-	if (dhchap_status) {
-		pr_err("Failed to setup authentication, dhchap status %u\n",
-		       dhchap_status);
-		nvmet_ctrl_put(ctrl);
-		if (dhchap_status == NVME_AUTH_DHCHAP_FAILURE_FAILED)
-			args->status =
-				NVME_SC_CONNECT_INVALID_HOST | NVME_STATUS_DNR;
-		else
-			args->status = NVME_SC_INTERNAL;
-		return NULL;
-	}
-
 	args->status = NVME_SC_SUCCESS;
 
 	pr_info("Created %s controller %d for subsystem %s for NQN %s%s%s%s.\n",
@@ -1770,9 +1773,11 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 	kfree(ctrl->cqs);
 out_free_sqs:
 	kfree(ctrl->sqs);
-out_free_changed_ns_list:
+out_unlock:
 	mutex_unlock(&subsys->lock);
 	up_read(&nvmet_config_sem);
+out_destroy_auth:
+	nvmet_destroy_auth(ctrl);
 	kfree(ctrl->changed_ns_list);
 out_free_ctrl:
 	kfree(ctrl);
diff --git a/drivers/nvme/target/fabrics-cmd.c b/drivers/nvme/target/fabrics-cmd.c
index 35d8c2abfc..43c13b36bc 100644
--- a/drivers/nvme/target/fabrics-cmd.c
+++ b/drivers/nvme/target/fabrics-cmd.c
@@ -253,10 +253,6 @@ static u32 nvmet_connect_result(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq)
 	bool needs_auth = nvmet_has_auth(ctrl, sq);
 	key_serial_t keyid = nvmet_queue_tls_keyid(sq);
 
-	/* Do not authenticate I/O queues */
-	if (sq->qid)
-		needs_auth = false;
-
 	if (keyid)
 		pr_debug("%s: ctrl %d qid %d should %sauthenticate, tls psk %08x\n",
 			 __func__, ctrl->cntlid, sq->qid,
@@ -376,6 +372,18 @@ static void nvmet_execute_io_connect(struct nvmet_req *req)
 		goto out;
 	}
 
+	/*
+	 * The Connect data only names the subsystem, the host NQN and the
+	 * controller ID, none of which is secret. An I/O queue may only join
+	 * a controller over the same secure channel as its admin queue.
+	 */
+	if (nvmet_queue_tls_keyid(req->sq) != ctrl->admin_tls_keyid) {
+		pr_warn("ctrl %d qid %d: TLS PSK does not match the admin queue\n",
+			ctrl->cntlid, qid);
+		status = NVME_SC_CONNECT_INVALID_HOST | NVME_STATUS_DNR;
+		goto out_ctrl_put;
+	}
+
 	if (unlikely(qid > ctrl->max_qid)) {
 		pr_warn("invalid queue id (%d)\n", qid);
 		status = NVME_SC_CONNECT_INVALID_PARAM | NVME_STATUS_DNR;
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index e33884a81e..fd4f397c7a 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -308,6 +308,7 @@ struct nvmet_ctrl {
 	struct nvme_error_slot	slots[NVMET_ERROR_LOG_SLOTS];
 	bool			pi_support;
 	bool			concat;
+	key_serial_t		admin_tls_keyid;
 #ifdef CONFIG_NVME_TARGET_AUTH
 	struct nvme_dhchap_key	*host_key;
 	struct nvme_dhchap_key	*ctrl_key;

---
base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
change-id: 20261218-nvmet-io-connect-fix-36b31db9b179

Best regards,
-- 
Sihyeon Park <me@7xz.dev>



