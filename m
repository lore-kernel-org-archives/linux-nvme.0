Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E049606A333
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XReBItXI;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=WldJvQhE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7/4So2vgEb6gR1a7T03txytwby/RCnDjKofvKK7v4mA=; b=XReBItXIRfMU7t
	3yu73fo93e+2gw7bpmZMcMAVkCTIgjxm0ClxD/LQ0Ye3D0kSnuquLWwUtTkopaYQfuoMk9Yt6i4kw
	hRwC5yp24sTi5HZpiF4Kci5D1flu1uQFkC7V0xwTC22dvhAYE/1H0bh2I6b4Mg1NUNDhjBqvukWB6
	/rzOpb34EbehpzShN7A0MKdbYQexpEGLA7JRl6vBe5wGgWAeTmZ+BNXeWyYLro7PMSvkQFcIVPJ8D
	jmymn1Gi5Jy2SVkRrZcggoLE9ffSnjsdS6bY9HtxTUh0EcrOobxdSR8XqM4PY5MSnrJpV68FYu5Ha
	rv/DLXRkCGoWKdCIaUKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDz-0000000EQ0n-1qOR;
	Thu, 24 Dec 2026 04:14:43 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDm-0000000EPg2-2zOa
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:14:34 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-387486ad5abso4465216eec.0
        for <linux-nvme@lists.infradead.org>; Wed, 23 Dec 2026 20:14:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085670; x=1798690470; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7/4So2vgEb6gR1a7T03txytwby/RCnDjKofvKK7v4mA=;
        b=WldJvQhEMf1wwZ9ESC/ArjIb61EtuVw45rw0DMmJxpj4po1K16g/psdI9gUH3I0YCL
         YddOBPsrYnB7ehYe/oUkF0VWBxKhhdR1F1qMBnj126je54SJ2e47Pyhx6y9/Axsp7JM3
         B9a9BTKzurVBuuta4yWf95tyvHfQ1oOn31MyADUcUTDrdG7AdGiDCYt+DSf95qaYXft0
         uXkGfoacqlcAxgrAM2OaP50oCCE923aQHthJTy8YrGLL3rhEOtbW/Vr9JHwQscs+DOXv
         5KwfZnM87fF65bpyQc3vz8HlnfEAt3DTU2MpXwyoi4T1h+5Ar+JZuerrBvmDhHvptEKf
         JH1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085670; x=1798690470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7/4So2vgEb6gR1a7T03txytwby/RCnDjKofvKK7v4mA=;
        b=HOSg51Kc2Bka6Yc9MOyt4Pi4WRQ6reH+i7oIttljaf9okoO5+MCYGFM6eDOfK9FSCw
         Wi+OrGN2ePpcxgcGg2JviEKoO32wzZ6Q+tNfhBF/dsatKFnK1zAnYeitSw0tDuVqz0b7
         ctDqpfVu07CAEqXnbvZu4iIntwSTvjVfxJuzSOIRUy1BY+IANByb9k4Zwio9C3rW2e/w
         rX1zMmoU0sdn1m3dUp1pmzVycMbQ/aVeiMlP2b+SrmrBHuUV1X7fo6+yAcUcbQ9ZJmWt
         ySVLtg6yqmHUQq8M+HA+vzS6iNw2fdyNT67r/lD5nsJ0sOzpErMBnbDPzq2oDdCyrJmT
         dOzg==
X-Forwarded-Encrypted: i=1; AL+hErGc0n0/VARwy567UjPNCWrOWJV1bpL7zQcTKRXYSrcldCVBDq+OArLmQlHl5o/FBUAaT6WSdOxjgnJX@lists.infradead.org
X-Gm-Message-State: AB4q+uE94unm2jz1fg25TxAqTWfLcqdUu2ysDfVknqPLJ57+tHuNV4Vo
	FlcOsT38MMG+HxrB6CzyUpEKBLDH6xW0dqk7CQ8gi8eV8zzwBAup6kMi7cXPo+LNIxE=
X-Gm-Gg: AZFdTZc07kgLUQfWjkXT8ft3QD7Tbe30rjbyTTTr5OhV3QwzPJ1IFTjgCzUNo+w219V
	o59sjply/+HiNtwI8VaLIipQYTFEzGT0pAPdT4VrXyBAaextMdwcZ9z/gayqUucLNFvcIEmaUfU
	HTTHOVL9V1wKrqI6mPf2rX2O9n4sGkvIaFVy0NWGwisiLbhaya2gCLgSJuHZvuoFqQrZyYRv/4C
	MwsIKBmM0/rID0qo0TX5UrvBMAv+cf31ALc1AyG/WHzhHtIRDszil33wLoKJP6fmn56WAo/Je+T
	NUgH1K15X+aHLb3gu8po2NTBL8oyKndrsBeCmT6k34Bc7WYhuxlEHm0f/Pg9sK49z/1kmoaYxIs
	K0wv7KRh/Z4+UQtfKRS3szgaQqeGLhJPnMUVt/X6YReiIkIHgGZzEZCtXA8Vwgsmv5iDKBVSOVi
	TlLHP9q3ghrFnjuQeGNIMMDA7IJ9lilP0lE+d1EUnOczdLhUiEAuCewFjdl4odFm/edgKeDrpnn
	Z+O4+b9WEKMjz0YRHYFUF1TsxpcvQinB3MHzeKE1JU0Ti/14pcUggL45McxIVdeok2U85vAmbyn
	aC8UiohfILHWhNwGUIyOkH3TgACE6kZORIQk4csPR2Mj9ReSAkYX5/cIROVHuRtD/Kd4kUo32Z5
	Tp80=
X-Received: by 2002:a05:693c:69c1:b0:38d:233d:423b with SMTP id 5a478bee46e88-38d233d474amr10073eec.7.1798085669788;
        Wed, 23 Dec 2026 20:14:29 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:29 -0800 (PST)
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Dhaval Giani <dgiani@purestorage.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Mohamed Khalfella <mkhalfella@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 16/17] nvmet: Add support for CQT to nvme target
Date: Wed, 23 Dec 2026 21:13:03 -0700
Message-ID: <20261224041350.4091690-17-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224041350.4091690-1-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_201432_273122_1B22B1DE 
X-CRM114-Status: GOOD (  19.91  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TP4129 KATO Corrections and Clarifications defined CQT (Command Quiesce
Time) which is used along with KATO (Keep Alive Timeout) to set an upper
time limit for attempting Cross-Controller Recovery. CQT is added as a
subsystem attribute that defaults to 0 to maintain the current behavior.
Changing attr_cqt disconnects the existing controllers of the subsystem
so that hosts reconnect and read the new value.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
Reviewed-by: Daniel Wagner <dwagner@suse.de>
---
 drivers/nvme/target/admin-cmd.c |  1 +
 drivers/nvme/target/configfs.c  | 36 +++++++++++++++++++++++++++++++++
 drivers/nvme/target/core.c      |  3 +++
 drivers/nvme/target/nvmet.h     |  2 ++
 drivers/nvme/target/passthru.c  |  2 +-
 include/linux/nvme.h            |  5 ++++-
 6 files changed, 47 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index 1917e93d1726..6554b9886987 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -753,6 +753,7 @@ static void nvmet_execute_identify_ctrl(struct nvmet_req *req)
 	id->cntlid = cpu_to_le16(ctrl->cntlid);
 	id->ver = cpu_to_le32(ctrl->subsys->ver);
 	if (!nvmet_is_disc_subsys(ctrl->subsys)) {
+		id->cqt = cpu_to_le16(ctrl->cqt);
 		id->ciu = ctrl->ciu;
 		id->cirn = cpu_to_le64(ctrl->cirn);
 		id->ccrl = NVMF_CCR_LIMIT;
diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index c60d6c8949d2..8a601858b3ab 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -1817,6 +1817,41 @@ static ssize_t nvmet_subsys_attr_pi_enable_store(struct config_item *item,
 CONFIGFS_ATTR(nvmet_subsys_, attr_pi_enable);
 #endif
 
+static ssize_t nvmet_subsys_attr_cqt_show(struct config_item *item,
+					  char *page)
+{
+	return snprintf(page, PAGE_SIZE, "%u\n", to_subsys(item)->cqt);
+}
+
+static ssize_t nvmet_subsys_attr_cqt_store(struct config_item *item,
+					   const char *page, size_t cnt)
+{
+	struct nvmet_subsys *subsys = to_subsys(item);
+	struct nvmet_ctrl *ctrl;
+	u16 cqt;
+
+	if (nvmet_is_disc_subsys(subsys))
+		return -EINVAL;
+
+	if (sscanf(page, "%hu\n", &cqt) != 1)
+		return -EINVAL;
+
+	down_write(&nvmet_config_sem);
+	mutex_lock(&subsys->lock);
+	if (subsys->cqt == cqt)
+		goto out;
+
+	subsys->cqt = cqt;
+	/* Force reconnect */
+	list_for_each_entry(ctrl, &subsys->ctrls, subsys_entry)
+		ctrl->ops->delete_ctrl(ctrl);
+out:
+	mutex_unlock(&subsys->lock);
+	up_write(&nvmet_config_sem);
+	return cnt;
+}
+CONFIGFS_ATTR(nvmet_subsys_, attr_cqt);
+
 static ssize_t nvmet_subsys_attr_qid_max_show(struct config_item *item,
 					      char *page)
 {
@@ -1859,6 +1894,7 @@ static struct configfs_attribute *nvmet_subsys_attrs[] = {
 	&nvmet_subsys_attr_attr_vendor_id,
 	&nvmet_subsys_attr_attr_subsys_vendor_id,
 	&nvmet_subsys_attr_attr_model,
+	&nvmet_subsys_attr_attr_cqt,
 	&nvmet_subsys_attr_attr_qid_max,
 	&nvmet_subsys_attr_attr_ieee_oui,
 	&nvmet_subsys_attr_attr_firmware,
diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index b313009182bb..ec65acb4aec8 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -1985,6 +1985,7 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 	ctrl->cntlid = ret;
 
 	if (!nvmet_is_disc_subsys(ctrl->subsys)) {
+		ctrl->cqt = subsys->cqt;
 		ctrl->ciu = get_random_u8() ? : 1;
 		ctrl->cirn = get_random_u64() ? : 1;
 	}
@@ -2215,10 +2216,12 @@ struct nvmet_subsys *nvmet_subsys_alloc(const char *subsysnqn,
 
 	switch (type) {
 	case NVME_NQN_NVME:
+		subsys->cqt = NVMF_CQT_MS;
 		subsys->max_qid = NVMET_NR_QUEUES;
 		break;
 	case NVME_NQN_DISC:
 	case NVME_NQN_CURR:
+		subsys->cqt = 0;
 		subsys->max_qid = 0;
 		break;
 	default:
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index 108bf65860c8..e25d44c8f07a 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -291,6 +291,7 @@ struct nvmet_ctrl {
 	uuid_t			hostid;
 	u16			cntlid;
 	u16			max_qid;
+	u16			cqt;
 	u8			ciu;
 	u32			kato;
 	u64			cirn;
@@ -382,6 +383,7 @@ struct nvmet_subsys {
 #ifdef CONFIG_NVME_TARGET_DEBUGFS
 	struct dentry		*debugfs_dir;
 #endif
+	u16			cqt;
 	u16			max_qid;
 
 	u64			ver;
diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
index 9f5d0e728412..cfc5a4fc6ac6 100644
--- a/drivers/nvme/target/passthru.c
+++ b/drivers/nvme/target/passthru.c
@@ -106,7 +106,7 @@ static u16 nvmet_passthru_override_id_ctrl(struct nvmet_req *req)
 		goto out_free;
 
 	id->cntlid = cpu_to_le16(ctrl->cntlid);
-	id->cirn = id->ciu = id->ccrl = 0;
+	id->cirn = id->ciu = id->ccrl = id->cqt = 0;
 	id->ver = cpu_to_le32(ctrl->subsys->ver);
 
 	/*
diff --git a/include/linux/nvme.h b/include/linux/nvme.h
index d1736668c5f4..87e8a4205ac5 100644
--- a/include/linux/nvme.h
+++ b/include/linux/nvme.h
@@ -21,6 +21,7 @@
 #define NVMF_TRADDR_SIZE	256
 #define NVMF_TSAS_SIZE		256
 
+#define NVMF_CQT_MS		0
 #define NVMF_CCR_LIMIT		4
 #define NVMF_CCR_PER_PAGE	511
 
@@ -368,7 +369,9 @@ struct nvme_id_ctrl {
 	__u8			anacap;
 	__le32			anagrpmax;
 	__le32			nanagrpid;
-	__u8			rsvd352[160];
+	__u8			rsvd352[34];
+	__le16			cqt;
+	__u8			rsvd388[124];
 	__u8			sqes;
 	__u8			cqes;
 	__le16			maxcmd;
-- 
2.56.1


