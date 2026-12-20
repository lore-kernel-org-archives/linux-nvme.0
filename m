Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 912E2606A335
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 10:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zvGUF8o6;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=al6CIoiI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RrnBGhfEMQeoTxcMvteW0UbeBcvTtowvRNc2ZsYPdYc=; b=zvGUF8o6Ouw0wDraG+fdz0r9Mh
	CrY9oh0Kdmu2e3oLO/dfwQMFv+M7kUVe9EkBOK9cQC15sYKneQbwDXvbu+yvJul6ZbulD+SeSU06u
	jiWzy9FpdunEYZ8EGLv6psvRSRpiLQoDiqTff47Oi6I64nZH4CZSfrqVVNmCJP2UrknniKukPHOAi
	ZmF3gn1M79Zddzz08Q/Adz87HlMirKCurv3bctpLw/OVn1DR/EoT/sOb2ZImqOMiz0gR4m0NXJm0E
	uavTSpJklsmgTwjROsB8LMNTfpkoKP2h4l1ZZ9kmZ3GdNp6rTCnM7+sWCAj1S98OLTOvDNa2Yyx3r
	YjJ4yq/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfEGB-000000064C7-36l9;
	Sun, 20 Dec 2026 10:35:23 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfEG9-000000064BW-1ucR
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 10:35:22 +0000
Received: from PC-202605011814.localdomain (unknown [223.112.146.162])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7190f7701;
	Sun, 20 Dec 2026 18:35:17 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>
Cc: Guixin Liu <kanie@linux.alibaba.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] nvmet: pr: Use non-RCU list traversal under pr_sem
Date: Sun, 20 Dec 2026 19:35:17 +0900
Message-Id: <20261220103517.4087009-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa29305247503a1kunm5bef96b6ac211
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHR4YVkhLGEhLThofS0JOQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSkpJVUpPTVVKTUlZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=al6CIoiIya47G3as0NwC6E9BFxNQpEgLIlJ7znEeZdUq/92tFBi50xTW25hr8gxR7pdYhb78lAfDpBIoD2KJ/GoFTq3cdaCUTlW8lEXA3yyY3RZT7FRHSEjI5VV9H0+HU8/fkoQ66pI2vt2IH+AgaG4AL4DYf0v71+8Cu7OOcFE=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=RrnBGhfEMQeoTxcMvteW0UbeBcvTtowvRNc2ZsYPdYc=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_023521_769392_CFDE7E83 
X-CRM114-Status: GOOD (  10.65  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Several reservation control paths hold down(&pr->pr_sem) without
rcu_read_lock() and traverse pr->registrant_list using the 3-argument
list_for_each_entry_rcu():

- nvmet_pr_unregister()
- nvmet_pr_replace()
- nvmet_execute_pr_acquire()
- nvmet_execute_pr_release()
- nvmet_pr_find_registrant(), when called from nvmet_pr_register() and
  nvmet_pr_resv_released()

Because pr_sem is a semaphore rather than an RCU read-side lock, this
triggers suspicious RCU usage warnings under CONFIG_PROVE_RCU_LIST.

Use plain list_for_each_entry() for these pr_sem-serialized updater
traversals (matching the existing list_for_each_entry_safe() loops under
pr_sem in the same file), and add nvmet_pr_find_registrant_rcu() for the
rcu_read_lock()-protected reader in nvmet_pr_check_cmd_access().

This issue was found by a static analysis tool and reproduced at runtime
in QEMU on x86_64 7.4.0-rc6 with CONFIG_PROVE_LOCKING=y,
CONFIG_PROVE_RCU=y, CONFIG_PROVE_RCU_LIST=y, and
CONFIG_NVME_TARGET_LOOP=y using an nvmet-loop namespace with
resv_enable=1 over /dev/ram0. Issuing NVMe Reservation Register,
Acquire, Report, Release, Replace, and Unregister commands via
NVME_IOCTL_IO_CMD triggered "WARNING: suspicious RCU usage" ("RCU-list
traversed in non-reader section!!") at all five pr_sem-held sites before
this patch, and all six commands succeeded with zero RCU or lockdep
warnings (debug_locks=1) after applying it. Also build-tested with
x86_64 allyesconfig and allmodconfig W=1 builds (GCC 15.2.0,
CONFIG_WERROR disabled; zero warnings in drivers/nvme/target/pr.c). An
LLM assisted with this patch.

Fixes: 5a47c2080a73 ("nvmet: support reservation feature")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/nvme/target/pr.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/nvme/target/pr.c b/drivers/nvme/target/pr.c
index 63ea607d48646..dc87d340a1598 100644
--- a/drivers/nvme/target/pr.c
+++ b/drivers/nvme/target/pr.c
@@ -29,6 +29,18 @@ nvmet_pr_find_registrant(struct nvmet_pr *pr, uuid_t *hostid)
 {
 	struct nvmet_pr_registrant *reg;
 
+	list_for_each_entry(reg, &pr->registrant_list, entry) {
+		if (uuid_equal(&reg->hostid, hostid))
+			return reg;
+	}
+	return NULL;
+}
+
+static struct nvmet_pr_registrant *
+nvmet_pr_find_registrant_rcu(struct nvmet_pr *pr, uuid_t *hostid)
+{
+	struct nvmet_pr_registrant *reg;
+
 	list_for_each_entry_rcu(reg, &pr->registrant_list, entry) {
 		if (uuid_equal(&reg->hostid, hostid))
 			return reg;
@@ -306,7 +318,7 @@ static u16 nvmet_pr_unregister(struct nvmet_req *req,
 	struct nvmet_pr_registrant *reg;
 
 	down(&pr->pr_sem);
-	list_for_each_entry_rcu(reg, &pr->registrant_list, entry) {
+	list_for_each_entry(reg, &pr->registrant_list, entry) {
 		if (uuid_equal(&reg->hostid, &ctrl->hostid)) {
 			if (ignore_key || reg->rkey == le64_to_cpu(d->crkey)) {
 				status = NVME_SC_SUCCESS;
@@ -375,7 +387,7 @@ static u16 nvmet_pr_replace(struct nvmet_req *req,
 	}
 
 	down(&pr->pr_sem);
-	list_for_each_entry_rcu(reg, &pr->registrant_list, entry) {
+	list_for_each_entry(reg, &pr->registrant_list, entry) {
 		if (uuid_equal(&reg->hostid, &ctrl->hostid)) {
 			if (ignore_key || reg->rkey == le64_to_cpu(d->crkey))
 				status = nvmet_pr_update_reg_attr(pr, reg,
@@ -707,7 +719,7 @@ static void nvmet_execute_pr_acquire(struct nvmet_req *req)
 
 	status = NVME_SC_RESERVATION_CONFLICT | NVME_STATUS_DNR;
 	down(&pr->pr_sem);
-	list_for_each_entry_rcu(reg, &pr->registrant_list, entry) {
+	list_for_each_entry(reg, &pr->registrant_list, entry) {
 		if (uuid_equal(&reg->hostid, &ctrl->hostid) &&
 		    reg->rkey == le64_to_cpu(d->crkey)) {
 			status = __nvmet_execute_pr_acquire(req, reg,
@@ -818,7 +830,7 @@ static void nvmet_execute_pr_release(struct nvmet_req *req)
 
 	status = NVME_SC_RESERVATION_CONFLICT | NVME_STATUS_DNR;
 	down(&pr->pr_sem);
-	list_for_each_entry_rcu(reg, &pr->registrant_list, entry) {
+	list_for_each_entry(reg, &pr->registrant_list, entry) {
 		if (uuid_equal(&reg->hostid, &ctrl->hostid) &&
 		    reg->rkey == le64_to_cpu(d->crkey)) {
 			status = __nvmet_execute_pr_release(req, reg,
@@ -999,14 +1011,14 @@ u16 nvmet_pr_check_cmd_access(struct nvmet_req *req)
 	case NVME_PR_WRITE_EXCLUSIVE_REG_ONLY:
 	case NVME_PR_WRITE_EXCLUSIVE_ALL_REGS:
 		if ((nvmet_is_req_write_cmd_group(req)) &&
-		    !nvmet_pr_find_registrant(pr, &ctrl->hostid))
+		    !nvmet_pr_find_registrant_rcu(pr, &ctrl->hostid))
 			status = NVME_SC_RESERVATION_CONFLICT | NVME_STATUS_DNR;
 		break;
 	case NVME_PR_EXCLUSIVE_ACCESS_REG_ONLY:
 	case NVME_PR_EXCLUSIVE_ACCESS_ALL_REGS:
 		if ((nvmet_is_req_read_cmd_group(req) ||
 		    nvmet_is_req_write_cmd_group(req)) &&
-		    !nvmet_pr_find_registrant(pr, &ctrl->hostid))
+		    !nvmet_pr_find_registrant_rcu(pr, &ctrl->hostid))
 			status = NVME_SC_RESERVATION_CONFLICT | NVME_STATUS_DNR;
 		break;
 	default:
-- 
2.34.1


