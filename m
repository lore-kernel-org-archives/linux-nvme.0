Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDEC8606A31A
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 17:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cdb9Eyso;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ExfgikZf;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=D6z2dBnH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=S0mseF/sOhpkJR24PEDn4DhAtmitVaiP9TFSBT7fAUw=; b=cdb9EysodP5ILXRrOZ8KxrveEz
	bcy3ymohaLzdp3O+c4jLgp3zNjqAuwK6O2VQUpKAKzS0dG0Pyzl8yMABLE0Ot7CbbsgenXRWtur8Y
	gpAqG2l0CfBURlvOaX69ZgwUbc7sR5qam2hsLfW5y6mJOtY+G71oIazVapPv/Ma92pm6jTHpXYucL
	r5sos1G6GUkw+fI5Fv7zgHhtwfbRHbOBfLnJ0ryDcXCrMeqmpSlXKNtqThi8OdvJHYMBiSSXzewUy
	Yjgt/t683eTHeav2W9Pseq8EnyVp0T7cwsMnqjNV4//vHJQpKbnxNptYPn0IGQDLhy0KdooAFrf5T
	pqpIPxng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRZT-00000008ubt-3yI3;
	Tue, 01 Dec 2026 17:23:15 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRZS-00000008uau-3H1a
	for linux-nvme@bombadil.infradead.org;
	Tue, 01 Dec 2026 17:23:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=MIME-Version:Content-Transfer-Encoding
	:Content-Type:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=S0mseF/sOhpkJR24PEDn4DhAtmitVaiP9TFSBT7fAUw=; b=ExfgikZf8nz/Po6Qx+a2MrO6oE
	MPL6qAPsOKGjvZyFOeR2Dpqm/sJ9wiv/GxJGXgbdMdEDUuHpkjMUofPBSY3DmchaSs+fWjhBWdpIh
	Er8QkJI+Omh9ce7WqeMxDR7YNCNC61fHZLb0m5qTImB7PMH0tzA/UuK9iCdu5NWII4BNJIrpxvOkG
	bHhidhVo/sfo7oV2seKtINiP+REtl3NTeq3Amm7oqjpO0RMdlo1PZ4lJXuwCN35YdsRlocKOZOnW/
	xI9FHe++LhFBoSfobTWBpZ41Um+j5WoS2xropPko4/CM+C6MqK8VcwRYWJDobjZzCAYRv5vP9smQM
	jP+fnnYw==;
Received: from m16.mail.126.com ([220.197.31.9])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRZP-0000000BJo6-16dG
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 17:23:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=S0mseF/sOhpkJR24PEDn4DhAtmitVaiP9TFSBT7fAUw=;
	b=D6z2dBnH7Pg/uxylDOyYVkCC3itRJrVUSQu3tuStKMzdCH6kGNF5KFAkbof3Fx
	wPqipHelC+5RJumflRWPCXDa7r8++PJs6N4t2nkJ136fE833i+Ut/mUuZBq3X2hZ
	EpqiD6ROV42jo8p0vLvgZD8JO8sblr251W1gcwzSI8YhU=
From: Bilal Hashim <AeeSec@126.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Keith Busch <kbusch@kernel.org>, Chaitanya Kulkarni <kch@nvidia.com>,
 Guixin Liu <kanie@linux.alibaba.com>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: pr: fix use-after-free of per-controller ref during
 preempt-and-abort
Date: Wed, 02 Dec 2026 01:21:50 +0800
Message-ID: <179614571010.1268.3635657573115762278@126.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PCkvCgAn5c0xAg9rbhJqDA--.15585S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3XF4kuw1fAF4DuF4rCF43Awb_yoWxAFWfpr
	4fA347trs7GrsYqwn3AF48C3yft3yDJFs8G3s7Cw13Cw4fKF93XF4qg3Wjvrs8Gwn7Gr43
	GFW3Zw1rJa1UAwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jwdbbUUUUU=
X-CM-SenderInfo: 5dhh2vbf6rjloofrz/xtbBrQ4yzGsPAk73jQAA3P
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_172311_938017_835BE30C 
X-CRM114-Status: GOOD (  13.61  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In nvmet_ctrl_free(), nvmet_ctrl_destroy_pr() erases each controller's
struct nvmet_pr_per_ctrl_ref from ns->pr_per_ctrl_refs and immediately
calls percpu_ref_exit(&pc_ref->ref) and kfree(pc_ref) while holding only
subsys->lock (not ns->pr.pr_sem).

Concurrently, a Reservation Acquire with PREEMPT_AND_ABORT from another
host holds ns->pr.pr_sem (not subsys->lock) and iterates
ns->pr_per_ctrl_refs via xa_for_each() in both nvmet_pr_set_ctrl_to_abort()
and nvmet_pr_do_abort(). Because xa_for_each() only protects the XArray
lookup itself, nvmet_ctrl_destroy_pr() can erase, exit, and free pc_ref
while nvmet_pr_set_ctrl_to_abort() or nvmet_pr_do_abort() is dereferencing
pc_ref, waiting on pc_ref->confirm_done / pc_ref->free_done, calling
reinit_completion(), or calling percpu_ref_resurrect(&pc_ref->ref),
resulting in a slab use-after-free.

Note that holding subsys->lock across
wait_for_completion(&pc_ref->free_done) in nvmet_pr_do_abort() would
invert locking with commands that already hold pc_ref (via
nvmet_req_find_ns()) and subsequently acquire subsys->lock (such as
nvmet_execute_identify_ns_zns()).

Fix this by reference-counting struct nvmet_pr_per_ctrl_ref with a kref
and deferring percpu_ref_exit() and kfree() via call_rcu(). Acquire a
kref under rcu_read_lock() using kref_get_unless_zero() before dropping
rcu_read_lock() to operate on pc_ref in nvmet_pr_set_ctrl_to_abort() and
nvmet_pr_do_abort().

Found by manual code inspection. Verified in a 4-vCPU QEMU guest using
nvmet + nvme-loop with CONFIG_PROVE_LOCKING=y and
CONFIG_DEBUG_ATOMIC_SLEEP=y by running concurrent PREEMPT_AND_ABORT
commands against controller teardown across multiple rounds with zero
lockdep, RCU, or sleeping-in-atomic warnings.

Fixes: 5a47c2080a73 ("nvmet: support reservation feature")
Cc: stable@vger.kernel.org
Signed-off-by: Bilal Hashim <AeeSec@126.com>
---
 drivers/nvme/target/nvmet.h |  2 ++
 drivers/nvme/target/pr.c    | 62 +++++++++++++++++++++++++++++++++++----------
 2 files changed, 50 insertions(+), 14 deletions(-)

diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index e33884a..ced6832 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -96,6 +96,8 @@ struct nvmet_pr_per_ctrl_ref {
 	struct completion	free_done;
 	struct completion	confirm_done;
 	uuid_t			hostid;
+	struct kref		kref;
+	struct rcu_head		rcu;
 };
 
 struct nvmet_ns {
diff --git a/drivers/nvme/target/pr.c b/drivers/nvme/target/pr.c
index 8c818f2..e5eb83a 100644
--- a/drivers/nvme/target/pr.c
+++ b/drivers/nvme/target/pr.c
@@ -474,19 +474,45 @@ static void nvmet_pr_confirm_ns_pc_ref(struct percpu_ref *ref)
 	complete(&pc_ref->confirm_done);
 }
 
+static void nvmet_pr_free_pc_ref_rcu(struct rcu_head *rcu)
+{
+	struct nvmet_pr_per_ctrl_ref *pc_ref =
+		container_of(rcu, struct nvmet_pr_per_ctrl_ref, rcu);
+
+	percpu_ref_exit(&pc_ref->ref);
+	kfree(pc_ref);
+}
+
+static void nvmet_pr_free_pc_ref(struct kref *kref)
+{
+	struct nvmet_pr_per_ctrl_ref *pc_ref =
+		container_of(kref, struct nvmet_pr_per_ctrl_ref, kref);
+
+	call_rcu(&pc_ref->rcu, nvmet_pr_free_pc_ref_rcu);
+}
+
 static void nvmet_pr_set_ctrl_to_abort(struct nvmet_req *req, uuid_t *hostid)
 {
 	struct nvmet_pr_per_ctrl_ref *pc_ref;
 	struct nvmet_ns *ns = req->ns;
 	unsigned long idx;
 
+	rcu_read_lock();
 	xa_for_each(&ns->pr_per_ctrl_refs, idx, pc_ref) {
-		if (uuid_equal(&pc_ref->hostid, hostid)) {
-			percpu_ref_kill_and_confirm(&pc_ref->ref,
-						nvmet_pr_confirm_ns_pc_ref);
-			wait_for_completion(&pc_ref->confirm_done);
-		}
+		if (!uuid_equal(&pc_ref->hostid, hostid))
+			continue;
+		if (!kref_get_unless_zero(&pc_ref->kref))
+			continue;
+		rcu_read_unlock();
+
+		percpu_ref_kill_and_confirm(&pc_ref->ref,
+					    nvmet_pr_confirm_ns_pc_ref);
+		wait_for_completion(&pc_ref->confirm_done);
+		kref_put(&pc_ref->kref, nvmet_pr_free_pc_ref);
+
+		rcu_read_lock();
 	}
+	rcu_read_unlock();
 }
 
 static u16 nvmet_pr_unreg_all_host_by_prkey(struct nvmet_req *req, u64 prkey,
@@ -631,14 +657,23 @@ static void nvmet_pr_do_abort(struct work_struct *w)
 	/*
 	 * The target does not support abort, just wait per-controller ref to 0.
 	 */
+	rcu_read_lock();
 	xa_for_each(&ns->pr_per_ctrl_refs, idx, pc_ref) {
+		if (!kref_get_unless_zero(&pc_ref->kref))
+			continue;
+		rcu_read_unlock();
+
 		if (percpu_ref_is_dying(&pc_ref->ref)) {
 			wait_for_completion(&pc_ref->free_done);
 			reinit_completion(&pc_ref->confirm_done);
 			reinit_completion(&pc_ref->free_done);
 			percpu_ref_resurrect(&pc_ref->ref);
 		}
+		kref_put(&pc_ref->kref, nvmet_pr_free_pc_ref);
+
+		rcu_read_lock();
 	}
+	rcu_read_unlock();
 
 	up(&ns->pr.pr_sem);
 	nvmet_req_complete(req, NVME_SC_SUCCESS);
@@ -1058,6 +1093,7 @@ static int nvmet_pr_alloc_and_insert_pc_ref(struct nvmet_ns *ns,
 	init_completion(&pc_ref->free_done);
 	init_completion(&pc_ref->confirm_done);
 	uuid_copy(&pc_ref->hostid, hostid);
+	kref_init(&pc_ref->kref);
 
 	ret = xa_insert(&ns->pr_per_ctrl_refs, idx, pc_ref, GFP_KERNEL);
 	if (ret)
@@ -1104,8 +1140,7 @@ free_per_ctrl_refs:
 		if (ns->pr.enable) {
 			pc_ref = xa_erase(&ns->pr_per_ctrl_refs, ctrl->cntlid);
 			if (pc_ref)
-				percpu_ref_exit(&pc_ref->ref);
-			kfree(pc_ref);
+				kref_put(&pc_ref->kref, nvmet_pr_free_pc_ref);
 		}
 	}
 	return ret;
@@ -1124,8 +1159,7 @@ void nvmet_ctrl_destroy_pr(struct nvmet_ctrl *ctrl)
 		if (ns->pr.enable) {
 			pc_ref = xa_erase(&ns->pr_per_ctrl_refs, ctrl->cntlid);
 			if (pc_ref)
-				percpu_ref_exit(&pc_ref->ref);
-			kfree(pc_ref);
+				kref_put(&pc_ref->kref, nvmet_pr_free_pc_ref);
 		}
 	}
 }
@@ -1156,9 +1190,9 @@ int nvmet_pr_init_ns(struct nvmet_ns *ns)
 
 free_per_ctrl_refs:
 	xa_for_each(&ns->pr_per_ctrl_refs, idx, pc_ref) {
-		xa_erase(&ns->pr_per_ctrl_refs, idx);
-		percpu_ref_exit(&pc_ref->ref);
-		kfree(pc_ref);
+		pc_ref = xa_erase(&ns->pr_per_ctrl_refs, idx);
+		if (pc_ref)
+			kref_put(&pc_ref->kref, nvmet_pr_free_pc_ref);
 	}
 	return ret;
 }
@@ -1180,8 +1214,8 @@ void nvmet_pr_exit_ns(struct nvmet_ns *ns)
 		 * No command on ns here, we can safely free pc_ref.
 		 */
 		pc_ref = xa_erase(&ns->pr_per_ctrl_refs, idx);
-		percpu_ref_exit(&pc_ref->ref);
-		kfree(pc_ref);
+		if (pc_ref)
+			kref_put(&pc_ref->kref, nvmet_pr_free_pc_ref);
 	}
 
 	xa_destroy(&ns->pr_per_ctrl_refs);


