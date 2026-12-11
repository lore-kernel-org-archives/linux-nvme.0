Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 515CD606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 03:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l0eYUNIj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRhIZL8K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CJw2ZbFiENoobroeC81OQzIcFWY+E0fk6OJRI4COIWQ=; b=l0eYUNIjwJ7Clybwf11+gOJs4J
	r1WZL6yx/d5uMLPjcLpPDfRPfxRQBsYvAnZSAtDmkESUVB5M6e9JH8zuBvvKKU4mahjyE94gKablT
	+7F3Zh78W/drhWpbiSx+K18sWi4F38cXyudLsRnE7RFVf8nzulmwdZ+hitTu3EPWP34mkLsZpdi+i
	+gf/CWpsCGEiiWX6ZL5kvXravpjfGZfR0ndM6RiGYhgaGr/wMf35wNKJMOCWEFLBIDHq9MegEkCWX
	Hu/3tuwwNW9ZDc+kHU836/e4n9GtjyiQXrE5l+MvyKz7VIqXfp+vTiJ40Qwl9iSw/emKksgykla3C
	JbAnDGtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrlY-0000000HDvb-2VyE;
	Fri, 11 Dec 2026 03:57:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrlX-0000000HDvR-1wu7
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 03:57:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E4362447A0;
	Fri, 11 Dec 2026 03:57:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796961470;
	b=NZ05BFJ32BIWR2PkXb3i2vOPv5tJBEuQnE7O9jyr85IHjFOAaKudOyYFqzjTBnPiFHSL
	 QLvoW36mBI+F1zGlEYGVXnSnlmwRFRN2UyshJlSQpLFzNDZQqQcKOcwCwESKnShPC8J8d
	 ZfZ7dW8K4264CNxlPfVIPK4vK5JnFHB8oYMDqx45arr3loeAjDR5gCFol4chSq/7kGVD8
	 FdBFU4xMzeYVJw7ZeR7ncErBIm0xcsWIyQBHlSgjK0Ya7Sl9B6MPYmjp/xJ8iS4lEDL3e
	 8LicluMAK+d6eCB2z1l5f1+on4sEnoR3061U5GivI8WG9F7XXObtGx2AAEWoJg+SgkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796961470;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=CJw2ZbFiENoobroeC81OQzIcFWY+E0fk6OJRI4COIWQ=;
	b=gTX7Yu5no/d5C+ge0SmJnCgmSQ0NX4wiPIYOmEKQESEMfhms8qDUxvA5TJzL0/tNEv0/
	 trHHRgl8Yj6oLxY93GZV+WzRjf6dFIC53NOGnymihojYD7CXcg75BlUphjCQyHCjp2chY
	 LDW6ZnNeeqDHv2bnhtD+k52Dcp8W3FmRFL8gQgegN+3snF997BHn9rAbfKq83X30JToYx
	 rYWEtVHsObQbpNxmsAXPUKVcn4eg3VFFupEqy+d4D4CIyROlgEWbistWkV1/OrbuAL86k
	 8hEt0yXXJX19Bz3IcZrVGzWvag77DW+0XW5Dfa3JutQ3Nd2A6k1WgFotyw7rvtjSXFg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C8D531F0092B;
	Fri, 11 Dec 2026 03:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796961470;
	bh=CJw2ZbFiENoobroeC81OQzIcFWY+E0fk6OJRI4COIWQ=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=cRhIZL8KHQUbmUFMBNwxdzDZW9oQiioUJ1vzeV1QNt3kG+xwebfowUsXP9rdoSn4U
	 weCgUGgX5CWuDggXWQeMhq+hBt2ZKgzRDgZCuC2pviyZigS4irjhks29un5ASFcic7
	 moissM9n7C52QNzZNfribgk1pEC6asQGM8VfS2HBi2NEEPei+nvlHHkjBfwunJJGn/
	 EfjV50knxM5lDkqWPWDKGXO5Gvau7PncGlQliTYLSHMFLzlbWu6bKBafAnoA3apzUg
	 4Zdqdr8lOwkxcz6nAktZrwRWDLI/ezOviNxIDkCYTxvSGLVXXyhu6OlWV+BMFsLbO/
	 oOJzrKJ7N6pLA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2BF21524A2;
	Fri, 11 Dec 2026 03:57:49 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, 
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>, 
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4] nvmet: fix passthru reference lifecycle and locking
 races
Date: Fri, 11 Dec 2026 11:57:46 +0800
Message-ID: <20261211035746.500-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796961466; l=17033;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=22HhvWQQ/hZciYsdlGscdZ2Vv2A9QLuDjrQy9Opecjc=;
 b=bpM/GHrwxyNupCq/iX+T9/PyK6r7bXp6AY1JYtO+bCErJbRtgrGFhpo3PYltwTs8kgqbCt+An
 yQK2k3vxfdJBEIFL/u74dwOtMI/PCHMSisP0uecBFxNRXp8kpeqioec
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: luob87709@gmail.com
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bin Luo <luob87709@gmail.com>

Commit 5e12d81874a1 ("nvmet: fix use-after-free in passthru I/O hotpath")
introduced a percpu_ref and NVMET_PASSTHRU_ENABLED flag to drain in-flight
passthru I/Os during disable, but left three lifecycle and locking races:

1. nvmet_get_passthru_ref() is deferred until req->execute runs in
   nvmet_passthru_execute_cmd() or nvmet_passthru_set_host_behaviour(),
   after nvmet_req_init() has already returned. If passthru is disabled
   and re-enabled while a parsed request is still queued,
   nvmet_passthru_ctrl_enable() calls percpu_ref_init(&passthru->ref)
   before initializing passthru->ctrl, nvme_get_ctrl(), __module_get(),
   or setting NVMET_PASSTHRU_ENABLED. A concurrent percpu_ref_tryget_live()
   both violates the percpu_ref init/exit contract and can succeed while
   passthru->ctrl is still NULL, leading to a NULL pointer dereference on
   ctrl->admin_q.

2. nvmet_alloc_ctrl() calls nvmet_init_cap() before taking subsys->lock,
   so nvmet_passthrough_override_cap() dereferences
   ctrl->subsys->passthru->ctrl without holding subsys->lock or a passthru
   reference, racing with __nvmet_passthru_ctrl_disable() clearing and
   releasing passthru->ctrl.

3. __nvmet_passthru_ctrl_disable() clears NVMET_PASSTHRU_ENABLED and
   unlocks subsys->lock while waiting for in-flight requests to drain,
   leaving passthru->ctrl non-NULL. Callers holding subsys->lock
   (nvmet_ns_enable() and nvmet_subsys_attr_version_store_locked()) still
   checked nvmet_is_passthru_subsys(), allowing regular namespaces to be
   enabled concurrently with a draining passthru controller and allowing
   attr_version updates to be clobbered when disable finishes.

Fix these by:
- Publishing subsys->passthru with smp_store_release() (paired with
  READ_ONCE() address-dependent loads in lockless readers) and setting
  NVMET_PASSTHRU_ENABLED with release ordering only after passthru->ref,
  passthru->ctrl, and module/controller references are initialized.
- Acquiring passthru->ref inside nvmet_req_init() (in
  nvmet_setup_passthru_command() and nvmet_parse_passthru_admin_cmd())
  under rcu_read_lock() after test_bit_acquire(NVMET_PASSTHRU_ENABLED),
  mirroring nvmet_req_find_ns(), storing the pinned struct nvmet_passthru
  pointer directly on struct nvmet_req (like req->ns and req->pc_ref),
  and releasing it in nvmet_req_uninit() as well as __nvmet_req_complete().
- Adding nvmet_is_passthru_subsys_locked() to check passthru->ctrl under
  subsys->lock in nvmet_ns_enable(), nvmet_init_cap(), and
  nvmet_subsys_attr_version_store_locked(), and moving nvmet_init_cap()
  under subsys->lock in nvmet_alloc_ctrl().

Fixes: 77d651a65569 ("nvmet: looks at the passthrough controller when initializing CAP")
Fixes: 5e12d81874a1 ("nvmet: fix use-after-free in passthru I/O hotpath")
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v4:
- Restore READ_ONCE() for subsys->passthru loads in
  nvmet_is_passthru_subsys() and nvmet_get_passthru_ref() and document the
  LKMM address-dependency pairing with smp_store_release() in
  nvmet_subsys_passthru() (avoiding unnecessary hotpath acquire barriers
  on weakly-ordered architectures, per Sashiko and Nilay Shroff).

Changes in v3:
- Pair smp_store_release(&subsys->passthru, passthru) with
  smp_load_acquire() in nvmet_is_passthru_subsys() and
  nvmet_get_passthru_ref() (suggested by Nilay Shroff).
- Add Fixes: 77d651a65569 ("nvmet: looks at the passthrough controller when
  initializing CAP") for the unlocked nvmet_init_cap() race.

Changes in v2:
- Store a direct struct nvmet_passthru *passthru pointer on struct nvmet_req
  (replacing req->p.ref_held) so __nvmet_req_complete() and nvmet_req_uninit()
  never chase req->sq->ctrl when nvmet_req_init() fails percpu_ref_tryget_live(&sq->ref).
- Keep percpu_ref_init() before updating subsys->ver in
  nvmet_passthru_ctrl_enable() so an allocation failure does not clobber a
  previously configured attr_version (still guarded from lockless readers by
  NVMET_PASSTHRU_ENABLED being set last with release ordering).
 drivers/nvme/target/configfs.c |  2 +-
 drivers/nvme/target/core.c     | 12 ++++--
 drivers/nvme/target/nvmet.h    | 69 ++++++++++++++++++++++++++--------
 drivers/nvme/target/passthru.c | 68 +++++++++++++++------------------
 4 files changed, 93 insertions(+), 58 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index 0e69aa2fd8c6..9c253a76ab22 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -1357,7 +1357,7 @@ nvmet_subsys_attr_version_store_locked(struct nvmet_subsys *subsys,
 	}
 
 	/* passthru subsystems use the underlying controller's version */
-	if (nvmet_is_passthru_subsys(subsys))
+	if (nvmet_is_passthru_subsys_locked(subsys))
 		return -EINVAL;
 
 	ret = sscanf(page, "%d.%d.%d\n", &major, &minor, &tertiary);
diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index e31d65228c11..9e3c22a51711 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -592,7 +592,7 @@ int nvmet_ns_enable(struct nvmet_ns *ns)
 	mutex_lock(&subsys->lock);
 	ret = 0;
 
-	if (nvmet_is_passthru_subsys(subsys)) {
+	if (nvmet_is_passthru_subsys_locked(subsys)) {
 		pr_info("cannot enable both passthru and regular namespaces for a single subsystem");
 		goto out_unlock;
 	}
@@ -1203,7 +1203,7 @@ bool nvmet_req_init(struct nvmet_req *req, struct nvmet_sq *sq,
 	req->error_loc = NVMET_NO_ERROR_LOC;
 	req->error_slba = 0;
 	req->pc_ref = NULL;
-	req->p.ref_held = false;
+	req->passthru = NULL;
 
 	/* no support for fused commands yet */
 	if (unlikely(flags & (NVME_CMD_FUSE_FIRST | NVME_CMD_FUSE_SECOND))) {
@@ -1257,11 +1257,15 @@ EXPORT_SYMBOL_GPL(nvmet_req_init);
 
 void nvmet_req_uninit(struct nvmet_req *req)
 {
+	struct nvmet_passthru *passthru = nvmet_passthru_ref_held(req);
+
 	percpu_ref_put(&req->sq->ref);
 	if (req->pc_ref)
 		nvmet_pr_put_ns_pc_ref(req->pc_ref);
 	if (req->ns)
 		nvmet_put_namespace(req->ns);
+	if (passthru)
+		nvmet_put_passthru_ref(passthru);
 }
 EXPORT_SYMBOL_GPL(nvmet_req_uninit);
 
@@ -1487,7 +1491,7 @@ static void nvmet_init_cap(struct nvmet_ctrl *ctrl)
 	else
 		ctrl->cap |= ctrl->port->max_queue_size - 1;
 
-	if (nvmet_is_passthru_subsys(ctrl->subsys))
+	if (nvmet_is_passthru_subsys_locked(ctrl->subsys))
 		nvmet_passthrough_override_cap(ctrl);
 }
 
@@ -1685,7 +1689,6 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 	kref_init(&ctrl->ref);
 	ctrl->subsys = subsys;
 	ctrl->pi_support = ctrl->port->pi_enable && ctrl->subsys->pi_support;
-	nvmet_init_cap(ctrl);
 	WRITE_ONCE(ctrl->aen_enabled, NVMET_AEN_CFG_OPTIONAL);
 
 	ctrl->changed_ns_list = kmalloc_objs(__le32,
@@ -1709,6 +1712,7 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 	down_read(&nvmet_config_sem);
 	mutex_lock(&subsys->lock);
 
+	nvmet_init_cap(ctrl);
 	ctrl->max_qid = subsys->max_qid;
 	ctrl->tbkas = subsys->tbkas;
 
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index e33884a81efc..2b7dbb114dfc 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -490,7 +490,6 @@ struct nvmet_req {
 			struct request		*rq;
 			struct work_struct      work;
 			bool			use_workqueue;
-			bool			ref_held;
 		} p;
 #ifdef CONFIG_BLK_DEV_ZONED
 		struct {
@@ -518,6 +517,7 @@ struct nvmet_req {
 	u16			error_loc;
 	u64			error_slba;
 	struct nvmet_pr_per_ctrl_ref *pc_ref;
+	struct nvmet_passthru	*passthru;
 };
 
 #define NVMET_MAX_MPOOL_BVEC		16
@@ -817,39 +817,73 @@ u16 nvmet_parse_passthru_admin_cmd(struct nvmet_req *req);
 u16 nvmet_parse_passthru_io_cmd(struct nvmet_req *req);
 static inline bool nvmet_is_passthru_subsys(struct nvmet_subsys *subsys)
 {
-	return subsys->passthru &&
-		test_bit(NVMET_PASSTHRU_ENABLED, &subsys->passthru->flags);
+	/*
+	 * Pair with smp_store_release() in nvmet_subsys_passthru().
+	 * Loading @passthru using READ_ONCE() and subsequently
+	 * dereferencing it creates an address dependency, which
+	 * provides the required ordering.
+	 */
+	struct nvmet_passthru *passthru = READ_ONCE(subsys->passthru);
+
+	return passthru &&
+		test_bit(NVMET_PASSTHRU_ENABLED, &passthru->flags);
+}
+
+static inline bool nvmet_is_passthru_subsys_locked(struct nvmet_subsys *subsys)
+{
+	lockdep_assert_held(&subsys->lock);
+
+	return subsys->passthru && subsys->passthru->ctrl;
 }
 
 static inline struct nvmet_passthru *nvmet_subsys_passthru(
 		struct nvmet_subsys *subsys)
 {
+	struct nvmet_passthru *passthru;
+
 	lockdep_assert_held(&subsys->lock);
 
-	if (!subsys->passthru) {
-		subsys->passthru = kzalloc_obj(*subsys->passthru);
-		if (!subsys->passthru)
+	passthru = subsys->passthru;
+	if (!passthru) {
+		passthru = kzalloc_obj(*passthru);
+		if (!passthru)
 			return NULL;
+		/* Publish initialized struct before lockless readers see it */
+		smp_store_release(&subsys->passthru, passthru);
 	}
-	return subsys->passthru;
+	return passthru;
 }
 
 static inline struct nvmet_passthru *nvmet_passthru_ref_held(
 		struct nvmet_req *req)
 {
-	if (req->p.ref_held)
-		return nvmet_req_subsys(req)->passthru;
+	struct nvmet_passthru *passthru = req->passthru;
 
-	return NULL;
+	req->passthru = NULL;
+	return passthru;
 }
 
 static inline bool nvmet_get_passthru_ref(struct nvmet_req *req)
 {
-	if (!percpu_ref_tryget_live(&nvmet_req_subsys(req)->passthru->ref))
-		return false;
+	struct nvmet_passthru *passthru;
+	bool ret = false;
 
-	req->p.ref_held = true;
-	return true;
+	rcu_read_lock();
+	/*
+	 * Pair with smp_store_release() in nvmet_subsys_passthru().
+	 * Loading @passthru using READ_ONCE() and subsequently
+	 * dereferencing it creates an address dependency, which
+	 * provides the required ordering.
+	 */
+	passthru = READ_ONCE(nvmet_req_subsys(req)->passthru);
+	if (passthru &&
+	    test_bit_acquire(NVMET_PASSTHRU_ENABLED, &passthru->flags) &&
+	    percpu_ref_tryget_live_rcu(&passthru->ref)) {
+		req->passthru = passthru;
+		ret = true;
+	}
+	rcu_read_unlock();
+	return ret;
 }
 
 static inline void nvmet_put_passthru_ref(struct nvmet_passthru *passthru)
@@ -873,7 +907,12 @@ static inline u16 nvmet_parse_passthru_io_cmd(struct nvmet_req *req)
 }
 static inline bool nvmet_is_passthru_subsys(struct nvmet_subsys *subsys)
 {
-	return NULL;
+	return false;
+}
+
+static inline bool nvmet_is_passthru_subsys_locked(struct nvmet_subsys *subsys)
+{
+	return false;
 }
 static inline struct nvmet_passthru *nvmet_subsys_passthru(
 		struct nvmet_subsys *subsys)
diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
index 2d1aeb84637c..67bf7b6fce90 100644
--- a/drivers/nvme/target/passthru.c
+++ b/drivers/nvme/target/passthru.c
@@ -22,6 +22,8 @@ static DEFINE_XARRAY(passthru_subsystems);
 
 void nvmet_passthrough_override_cap(struct nvmet_ctrl *ctrl)
 {
+	lockdep_assert_held(&ctrl->subsys->lock);
+
 	/*
 	 * Multiple command set support can only be declared if the underlying
 	 * controller actually supports it.
@@ -310,9 +312,9 @@ out_bio_put:
 
 static void nvmet_passthru_execute_cmd(struct nvmet_req *req)
 {
-	struct nvmet_passthru *passthru;
-	struct nvme_ctrl *ctrl;
-	struct request_queue *q;
+	struct nvmet_passthru *passthru = req->passthru;
+	struct nvme_ctrl *ctrl = passthru->ctrl;
+	struct request_queue *q = ctrl->admin_q;
 	struct nvme_ns *ns = NULL;
 	struct request *rq = NULL;
 	unsigned int timeout;
@@ -320,15 +322,6 @@ static void nvmet_passthru_execute_cmd(struct nvmet_req *req)
 	u16 status;
 	int ret;
 
-	if (!nvmet_get_passthru_ref(req)) {
-		status = NVME_SC_INTERNAL | NVME_STATUS_DNR;
-		goto out;
-	}
-
-	passthru = nvmet_req_subsys(req)->passthru;
-	ctrl = passthru->ctrl;
-	q = ctrl->admin_q;
-
 	if (likely(req->sq->qid != 0)) {
 		u32 nsid = le32_to_cpu(req->cmd->common.nsid);
 
@@ -401,17 +394,11 @@ out:
  */
 static void nvmet_passthru_set_host_behaviour(struct nvmet_req *req)
 {
-	struct nvme_ctrl *ctrl;
+	struct nvme_ctrl *ctrl = req->passthru->ctrl;
 	struct nvme_feat_host_behavior *host;
 	u16 status = NVME_SC_INTERNAL;
 	int ret;
 
-	if (!nvmet_get_passthru_ref(req)) {
-		status |= NVME_STATUS_DNR;
-		goto out_complete_req;
-	}
-	ctrl = nvmet_req_subsys(req)->passthru->ctrl;
-
 	host = kzalloc(sizeof(*host) * 2, GFP_KERNEL);
 	if (!host)
 		goto out_complete_req;
@@ -436,9 +423,12 @@ out_complete_req:
 	nvmet_req_complete(req, status);
 }
 
-static u16 nvmet_setup_passthru_command(struct nvmet_req *req)
+static u16 nvmet_setup_passthru_command(struct nvmet_req *req, bool use_wq)
 {
-	req->p.use_workqueue = false;
+	if (!nvmet_get_passthru_ref(req))
+		return NVME_SC_INTERNAL | NVME_STATUS_DNR;
+
+	req->p.use_workqueue = use_wq;
 	req->execute = nvmet_passthru_execute_cmd;
 	return NVME_SC_SUCCESS;
 }
@@ -464,7 +454,7 @@ u16 nvmet_parse_passthru_io_cmd(struct nvmet_req *req)
 		return NVME_SC_INVALID_OPCODE | NVME_STATUS_DNR;
 	}
 
-	return nvmet_setup_passthru_command(req);
+	return nvmet_setup_passthru_command(req, false);
 }
 
 /*
@@ -492,7 +482,7 @@ static u16 nvmet_passthru_get_set_features(struct nvmet_req *req)
 	case NVME_FEAT_HOST_BEHAVIOR:
 	case NVME_FEAT_SANITIZE:
 	case NVME_FEAT_VENDOR_START ... NVME_FEAT_VENDOR_END:
-		return nvmet_setup_passthru_command(req);
+		return nvmet_setup_passthru_command(req, false);
 
 	case NVME_FEAT_ASYNC_EVENT:
 		/* There is no support for forwarding ASYNC events */
@@ -527,7 +517,7 @@ u16 nvmet_parse_passthru_admin_cmd(struct nvmet_req *req)
 	 * Passthru all vendor specific commands
 	 */
 	if (req->cmd->common.opcode >= nvme_admin_vendor_start)
-		return nvmet_setup_passthru_command(req);
+		return nvmet_setup_passthru_command(req, false);
 
 	switch (req->cmd->common.opcode) {
 	case nvme_admin_async_event:
@@ -550,6 +540,8 @@ u16 nvmet_parse_passthru_admin_cmd(struct nvmet_req *req)
 			req->execute = nvmet_execute_set_features;
 			return NVME_SC_SUCCESS;
 		case NVME_FEAT_HOST_BEHAVIOR:
+			if (!nvmet_get_passthru_ref(req))
+				return NVME_SC_INTERNAL | NVME_STATUS_DNR;
 			req->execute = nvmet_passthru_set_host_behaviour;
 			return NVME_SC_SUCCESS;
 		default:
@@ -564,7 +556,7 @@ u16 nvmet_parse_passthru_admin_cmd(struct nvmet_req *req)
 			req->execute = nvmet_execute_get_features;
 			return NVME_SC_SUCCESS;
 		case NVME_FEAT_FDP:
-			return nvmet_setup_passthru_command(req);
+			return nvmet_setup_passthru_command(req, false);
 		default:
 			return nvmet_passthru_get_set_features(req);
 		}
@@ -573,30 +565,24 @@ u16 nvmet_parse_passthru_admin_cmd(struct nvmet_req *req)
 		case NVME_ID_CNS_CS_CTRL:
 			switch (req->cmd->identify.csi) {
 			case NVME_CSI_ZNS:
-				req->execute = nvmet_passthru_execute_cmd;
-				req->p.use_workqueue = true;
-				return NVME_SC_SUCCESS;
+				return nvmet_setup_passthru_command(req, true);
 			}
 			return NVME_SC_INVALID_OPCODE | NVME_STATUS_DNR;
 		case NVME_ID_CNS_CTRL:
 		case NVME_ID_CNS_NS:
 		case NVME_ID_CNS_NS_DESC_LIST:
-			req->execute = nvmet_passthru_execute_cmd;
-			req->p.use_workqueue = true;
-			return NVME_SC_SUCCESS;
+			return nvmet_setup_passthru_command(req, true);
 		case NVME_ID_CNS_CS_NS:
 			switch (req->cmd->identify.csi) {
 			case NVME_CSI_ZNS:
-				req->execute = nvmet_passthru_execute_cmd;
-				req->p.use_workqueue = true;
-				return NVME_SC_SUCCESS;
+				return nvmet_setup_passthru_command(req, true);
 			}
 			return NVME_SC_INVALID_OPCODE | NVME_STATUS_DNR;
 		default:
-			return nvmet_setup_passthru_command(req);
+			return nvmet_setup_passthru_command(req, false);
 		}
 	case nvme_admin_get_log_page:
-		return nvmet_setup_passthru_command(req);
+		return nvmet_setup_passthru_command(req, false);
 	default:
 		/* Reject commands not in the allowlist above */
 		return nvmet_report_invalid_opcode(req);
@@ -655,13 +641,13 @@ int nvmet_passthru_ctrl_enable(struct nvmet_subsys *subsys)
 	if (old)
 		goto out_put_file;
 
+	init_completion(&passthru->disable_done);
 	ret = percpu_ref_init(&passthru->ref, nvmet_release_passthru_ctrl,
-			0, GFP_KERNEL);
+			      0, GFP_KERNEL);
 	if (ret) {
 		xa_erase(&passthru_subsystems, ctrl->instance);
 		goto out_put_file;
 	}
-	init_completion(&passthru->disable_done);
 	passthru->ctrl = ctrl;
 	subsys->ver = ctrl->vs;
 
@@ -673,6 +659,12 @@ int nvmet_passthru_ctrl_enable(struct nvmet_subsys *subsys)
 	}
 	nvme_get_ctrl(ctrl);
 	__module_get(passthru->ctrl->ops->module);
+
+	/*
+	 * Ensure passthru->ctrl and passthru->ref are initialized before
+	 * exposing NVMET_PASSTHRU_ENABLED to lockless RCU readers.
+	 */
+	smp_mb__before_atomic();
 	set_bit(NVMET_PASSTHRU_ENABLED, &passthru->flags);
 	ret = 0;
 
-- 
2.43.0




