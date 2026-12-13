Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01982606A31D
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 01:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d8HJiPfE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vxzzQYpn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VHYhYJT0hgGtwYMb+Cu7iXW2B2q01Ml9NhiLRiloLp4=; b=d8HJiPfEGQ81Lg
	YcCTbGhBMzKR+w0tna5UJ22jOWISReFETz85Sn/8MhvscYTUHGZYBvWEaNaynGt0x4Kk087aX66+y
	lW6gqA5bz+1yL9o0GWtA7lbsG6VKPPRTbnmEIrIXErlVrYqLzxgNzspKizAbUPzFP2NrfhkjcTKb/
	kqeoqaiEg0pfgRH84HKFSh5INHII+RbxPQ2TOmX9dwNcdKD80Ed0cqIOXN15xwYjVNRpxK1AKsQ+0
	Ex7ck8BXIWAaLl+9NoTSJadVdH+RJyvf40k0xBzVsT3XX0kpHSCrDo/8MLYjTsXTA/16ReVLvjdzQ
	U642HVKlbyOLTBnb6bZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYQ9-00000003pw8-31Iu;
	Sun, 13 Dec 2026 01:30:37 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYQ6-00000003pus-3aky
	for linux-nvme@lists.infradead.org;
	Sun, 13 Dec 2026 01:30:36 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1618394a12.0
        for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 17:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797125434; x=1797730234; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VHYhYJT0hgGtwYMb+Cu7iXW2B2q01Ml9NhiLRiloLp4=;
        b=vxzzQYpn25kS3Yi7JHVZTSkVvi3HdWwl4fzF0gaMP9xkfIVvfGV9EweWuTjcZMQjqc
         zPTwqzCUb5mdeTGNc/wthbl+hzHrTOhFj1Yd4obpo9669Uo922Cz0DuJow4+5RV8BDlZ
         WYLNsl+63DQRRwf/vlrF2qdatybso+Gglv3mfuDsmUyAKlXzXFP/7yffzVoWkMaTgu+e
         4Rm9CO0y0iffCWOIpoROUCDVEVa6j4nyDjF24wRcpiZ3xjgnE749tyl/es6luRJxHkbr
         p3IniN2AIhQzdcIm2Dgf3ftzGKuR37F41mR6N1cBXQH3Y0bdcDsO0Lv0w1xiHGmXmGtc
         B9QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797125434; x=1797730234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VHYhYJT0hgGtwYMb+Cu7iXW2B2q01Ml9NhiLRiloLp4=;
        b=1nvgui2uYx7TQQo3QukM8E2Wqv4i3YTNptdCjzslXIr1UkgO+lzeImQlEs0viySPiw
         l1wlksUQuk2VjxwtrFLFzfumh2zDmAa/SkDxADZOjV669hIujcuBQN/mr3CApXcEJnfh
         REihrK2jdKkwfJH5F7D5a2lD8WVyRnZ7wPhPYWJWZ6nI+XDAXOu+1dVWshUGg/1kwUSL
         SiUZeQno+GUWclUsNsVz5q+myb+JDcmxgYymc33LHc8Z2B7Xc+bZiuFxCj49hy2zdsWJ
         H0OP/UQ77gAP3dQtBoXm337Aa5Md6P2yTM6QYjXzoF4Kd0Rd3PG/JFUs9K8MlICJ2K7q
         PRHg==
X-Gm-Message-State: AB4q+uHH26x2zhn5RdgVBvnIOCLQbW+1sTl/XwKVB8585SME306XFkS6
	uaECIzLKElPrtxfvoNfVyqjvoFM8g9LEkyPPz6vEMwSwTh8OJHIq3+9H+dJ+10Qz
X-Gm-Gg: AZFdTZfwB8tQbwrFOZhdQeDyhsDwFNFpF4F6wXTuOu7zJMWVj20t3TCyEq8b8/dZEDp
	4ueJ4vNTIXADRF56XJorV7A138XCH5EC6I4DOTmIbsx7DSJY8xR1NzskvjbH/UlhHg19i42x9T4
	slUD0sALEQsP4Uquauqtk4T8Y/L2Ie1j0Oz/SzoOQjucGZ2Xpcg+K1BFV3S5K4qHn4UNsGkApDr
	7SqDHAZWNEoa1f5R8lpZwoQlH3a+J2ZMQj+IUSDwvoDbmBYvtcRJF0Pwb2+7ovKSGh+eCZPXake
	4xN2GGjDKyZNjw8GvbqLCpG0G8ihlfqnGgCo1stDfBnlTLFkvadBkmyvwTBXCpKBTjIooLSznXn
	JlmjHqvKarBOwYc/uIU4xAP+XhZDFfWOLE1D79gaVKR4D/xJ/elFM4ZKy+mfEMPuJ6l84iH3x9O
	4wAvXQ9Y9vArYzuM0fBs0H7MZjWE7BdQnmLr/u0z0aM/le5l4U2pbx6AYHEzeY2UoB+/GyKefu/
	/t0IVaFq6zBR6H63357B4EaaFcExhweUwNCRk+O/89v1AIAV1RIjwQ9qDsz/tZ/IXs5V+oC0uSu
	SUO1PHX4L/kA8hIhLd7YWnbB/IKsTnKCgZL/tD8nS8AB1doqsEWNDBk/LJSAcFZnAtCXfhACYX1
	KpVfYkpEVoiHnXkBWZi9Gt0vmxFNoApmbyRRSea7o1WYOwWZfhtNPzEo=
X-Received: by 2002:a17:90b:2703:b0:3b0:9deb:d994 with SMTP id 98e67ed59e1d1-3b8ea01bademr1349323a91.64.1797125433660;
        Sat, 12 Dec 2026 17:30:33 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm10127164a91.2.2026.12.12.17.30.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:30:33 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hare@kernel.org,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	linux-kernel@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 1/2] nvmet-auth: serialize the controller authentication state
Date: Sun, 13 Dec 2026 08:30:08 +0700
Message-ID: <20261213013009.244493-2-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213013009.244493-1-ihopenre@gmail.com>
References: <20261213013009.244493-1-ihopenre@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_173034_897391_2CFEEE3B 
X-CRM114-Status: GOOD (  20.36  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DH-HMAC-CHAP keys, the hash and the DH group are kept in struct
nvmet_ctrl and shared by all queues of a controller, while each queue
processes its authentication commands from its own context.
sq->auth_lock only serializes the commands of a single queue.

An AUTH_Negotiate on the admin queue restarts the authentication and
calls nvmet_setup_auth(), which frees ctrl->host_key and ctrl->ctrl_key
and installs new ones.  A DH-HMAC-CHAP_Reply processed on another queue
of the same controller at that time still uses the old key:

  BUG: KASAN: slab-use-after-free in nvme_auth_transform_key+0x315/0x350
  Workqueue: nvmet_tcp_wq nvmet_tcp_io_work
  Call Trace:
   nvme_auth_transform_key
   nvmet_auth_host_hash
   nvmet_execute_auth_send
   nvmet_tcp_io_work
  Freed by task 72:
   kfree
   nvmet_setup_auth
   nvmet_execute_auth_send
   nvmet_tcp_io_work

The host does not have to be authenticated for this: a Connect for an
I/O queue is accepted while the admin queue is still unauthenticated,
and both queues take authentication commands.  It only has to use the
NQN of a host which has a DH-HMAC-CHAP key configured.

Replace sq->auth_lock with a mutex in the controller and hold it for
as long as an authentication command is processed.  Nesting it inside
sq->auth_lock would leave nothing under the queue mutex alone, so the
queue mutex is removed.  Its only other user, the transaction expiry
work, takes the controller mutex through sq->ctrl, which stays valid
there: the work is only armed by an authentication command, and
nvmet_sq_destroy() cancels it before it drops the controller reference.
Take the controller mutex around the initial nvmet_setup_auth() as
well, since the controller is already on the list of its subsystem by
then and an I/O queue can attach to it.

The mutex is not placed under CONFIG_NVME_TARGET_AUTH so that
nvmet_alloc_ctrl() needs no #ifdef.

This was found by code review with the help of an AI coding assistant
(Claude), which also drafted this patch. The use-after-free was
reproduced under KASAN over nvmet-tcp on v7.4-rc3 and no longer shows
with this patch applied.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 drivers/nvme/target/auth.c             |  2 ++
 drivers/nvme/target/core.c             |  3 +++
 drivers/nvme/target/fabrics-cmd-auth.c | 22 +++++++++++++---------
 drivers/nvme/target/nvmet.h            |  3 ++-
 4 files changed, 20 insertions(+), 10 deletions(-)

diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
index a4a2a5cfd823..305b5e46f77f 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -152,6 +152,8 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
 	struct nvmet_host *host = NULL;
 	struct nvme_dhchap_key *host_key, *ctrl_key = NULL;
 
+	lockdep_assert_held(&ctrl->auth_lock);
+
 	down_read(&nvmet_config_sem);
 	if (nvmet_is_disc_subsys(ctrl->subsys))
 		goto out_unlock;
diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index e31d65228c11..66d936c8cb12 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -1654,6 +1654,7 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 	if (!ctrl)
 		goto out_put_subsystem;
 	mutex_init(&ctrl->lock);
+	mutex_init(&ctrl->auth_lock);
 
 	ctrl->port = args->port;
 	ctrl->ops = args->ops;
@@ -1740,7 +1741,9 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 
 	nvmet_start_keep_alive_timer(ctrl);
 
+	mutex_lock(&ctrl->auth_lock);
 	dhchap_status = nvmet_setup_auth(ctrl, args->sq, false);
+	mutex_unlock(&ctrl->auth_lock);
 	if (dhchap_status) {
 		pr_err("Failed to setup authentication, dhchap status %u\n",
 		       dhchap_status);
diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index 34c2e14d0bd9..7b35757c00dc 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -18,7 +18,12 @@ static void nvmet_auth_expired_work(struct work_struct *work)
 	struct nvmet_sq *sq = container_of(to_delayed_work(work),
 			struct nvmet_sq, auth_expired_work);
 
-	mutex_lock(&sq->auth_lock);
+	/*
+	 * sq->ctrl stays valid here: the work is only armed by an
+	 * authentication command, and nvmet_sq_destroy() cancels it before
+	 * it drops the controller reference.
+	 */
+	mutex_lock(&sq->ctrl->auth_lock);
 	/* A command may have cancelled or rearmed this timeout. */
 	if (!sq->auth_expiry_active ||
 	    delayed_work_pending(&sq->auth_expired_work))
@@ -30,13 +35,12 @@ static void nvmet_auth_expired_work(struct work_struct *work)
 	sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_NEGOTIATE;
 	sq->dhchap_tid = -1;
 out_unlock:
-	mutex_unlock(&sq->auth_lock);
+	mutex_unlock(&sq->ctrl->auth_lock);
 }
 
 void nvmet_auth_sq_init(struct nvmet_sq *sq)
 {
 	/* Initialize in-band authentication */
-	mutex_init(&sq->auth_lock);
 	INIT_DELAYED_WORK(&sq->auth_expired_work, nvmet_auth_expired_work);
 	sq->auth_expiry_active = false;
 	sq->authenticated = false;
@@ -268,7 +272,7 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
 	u16 status = 0;
 	u8 dhchap_status;
 
-	mutex_lock(&req->sq->auth_lock);
+	mutex_lock(&ctrl->auth_lock);
 
 	if (req->cmd->auth_send.secp != NVME_AUTH_DHCHAP_PROTOCOL_IDENTIFIER) {
 		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
@@ -297,7 +301,7 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
 	}
 	if (unlikely(tl != req->transfer_len)) {
 		pr_debug("%s: transfer length mismatch (%u)\n", __func__, tl);
-		mutex_unlock(&req->sq->auth_lock);
+		mutex_unlock(&ctrl->auth_lock);
 		nvmet_check_transfer_len(req, tl);
 		return;
 	}
@@ -444,7 +448,7 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
 		nvmet_ctrl_fatal_error(ctrl);
 
 complete:
-	mutex_unlock(&req->sq->auth_lock);
+	mutex_unlock(&ctrl->auth_lock);
 	nvmet_req_complete(req, status);
 }
 
@@ -563,7 +567,7 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 	u32 al;
 	u16 status = 0;
 
-	mutex_lock(&req->sq->auth_lock);
+	mutex_lock(&ctrl->auth_lock);
 
 	if (req->cmd->auth_receive.secp != NVME_AUTH_DHCHAP_PROTOCOL_IDENTIFIER) {
 		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
@@ -592,7 +596,7 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 	}
 	if (unlikely(al != req->transfer_len)) {
 		pr_debug("%s: transfer length mismatch (%u)\n", __func__, al);
-		mutex_unlock(&req->sq->auth_lock);
+		mutex_unlock(&ctrl->auth_lock);
 		nvmet_check_transfer_len(req, al);
 		return;
 	}
@@ -653,6 +657,6 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 		nvmet_auth_sq_free(req->sq);
 		nvmet_ctrl_fatal_error(ctrl);
 	}
-	mutex_unlock(&req->sq->auth_lock);
+	mutex_unlock(&ctrl->auth_lock);
 	nvmet_req_complete(req, status);
 }
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index e33884a81efc..b87a96a8de7f 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -162,7 +162,6 @@ struct nvmet_sq {
 	u32			sqhd;
 	bool			sqhd_disabled;
 #ifdef CONFIG_NVME_TARGET_AUTH
-	struct mutex		auth_lock;
 	bool			authenticated;
 	struct delayed_work	auth_expired_work;
 	bool			auth_expiry_active;
@@ -308,6 +307,8 @@ struct nvmet_ctrl {
 	struct nvme_error_slot	slots[NVMET_ERROR_LOG_SLOTS];
 	bool			pi_support;
 	bool			concat;
+	/* serializes the authentication state of all queues */
+	struct mutex		auth_lock;
 #ifdef CONFIG_NVME_TARGET_AUTH
 	struct nvme_dhchap_key	*host_key;
 	struct nvme_dhchap_key	*ctrl_key;
-- 
2.53.0


