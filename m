Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87864606A325
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 15:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uQbwNN2I;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRcd0T5Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2+ySxORGrQBbS9x2GvE0GF5JB2RY+9LjhlCpJWoAJFQ=; b=uQbwNN2IMsCBPz
	nKnr1nNycFUfQxnYzzvn2nkmRpkjYKsocyI+hzVn+Jcd5GqxiYxWwjZbrHKBxwdzh5in20NkSyWH/
	A4FSeiWkhl09zTSoPv9GVL+nI7JJLoz/+dq528uzer+78e+5Hq3ZPhK6Z0R8gWdizyh7SmCKIQCMh
	/Zhmy69qpjnmRQ/le167AUeFOouy+ewZnmRXtA4d7+sdfc7txvNp/ORt2MpLQIXlASUmaEhE1TzBf
	vZRZvXBlwqBnf5oi52n3JmVqa89ek/RMQCWDQhB0aN3G3OAGTJB/6SVzEOUjTroarsy2q/3usfu6k
	fNi+MyWFaFvpyQ3dKUEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPKr-00000003GWo-3xIX;
	Sat, 12 Dec 2026 15:48:33 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPKn-00000003GW1-0z5D
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 15:48:30 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f037bc348dso15875575ad.0
        for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 07:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797090508; x=1797695308; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2+ySxORGrQBbS9x2GvE0GF5JB2RY+9LjhlCpJWoAJFQ=;
        b=kRcd0T5Zwe4VU00nlUSzKzEC+fBfUnttC+yGI//1afibRMYkCOguBDBjbx7Vs2B92N
         YRoFd4irhN5lOfEmLp481iAKTj9PAwBCnNaFwwSabvPEJDGt9cG/qB/2zxaEx6/Ty/BM
         S0EtKGbRJpj4KXe1ZPOZanVO2wXm5WKd7vN6ocbf2T+Hh146Y3sUjHvqlDD7wzDTXQu+
         slID0G/RfBgmieaNCl/HiB72G+CdpsaHOPGZWfqbcyg4S4K5B5af1PGpq0qNGcGO94MK
         6gzMQ0CNaAT3dTs1p4Hxt/fWZWaSd93bBcgU3tor8gQSAdGhzBI5EM2BtMz9yCSu6LSe
         dBwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090508; x=1797695308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2+ySxORGrQBbS9x2GvE0GF5JB2RY+9LjhlCpJWoAJFQ=;
        b=iCU68YfLyIallHwU/yiOqIwfmdFNKh0V/1KGsu3ro/A32+buxLiGdDp/RoBTuKp2Af
         OyggM1G9EOJNr2FJNGO+9paNQ6yqjHu2YlH6VhO4f8w389FUs7cN4//20DimkK4OrzM2
         YynHfEh/VIRKHegvh0YmJVGKXFFlh17p0bnk3IItd1O3bHlzpd+kWCJX72gYBjrAx+T0
         9LTBeUZ0byUkKyMHKJhiWHOZOX+KYA5A4WUrEUAToySDv3JqGxbnjUlP5T+W3R7KdoxU
         Rp1UTtwdzFJAzLXGfbozJmFrnxVfQdOVf9xSlnF47n5u6mBg0E+wzV/ctJV2ce3JY9YI
         O1/Q==
X-Gm-Message-State: AB4q+uEytD883jESXnOXCw8h3mOSGdpNjKzUzNVXm9YE295GQuO+psDL
	VtO5S24CnmW550YMm7oqZVmVhnIr4OWroVA8HPRE1lR8DBIkUY1q2V7QTqQZrw==
X-Gm-Gg: AZFdTZea8WVDqdzX7KC7n1md2Gl8XYwm9siNDjXKuNR5PfHioe03/z5Mwc+CqGR6qBb
	4g2Q/6K0AxEt0EBg40jLBfNVrVPCTRgxeVCcxqXq57oO/AhTLjyWeh3Vu835sH32hO5aAUXQ0fl
	5USi15Zuk/dPitAU4p4voIvNQf5DU8dq7Bijop0Sp9q7JdR6QlERV3Uiz8UmYLwj6KzPa8ySHnQ
	7pWTjw6K/IUo1JlCwXt+53TYrWx7o7YdvFimWIwHmyJasRA1DpBIx3na0b9FdAih8bu1nmTe3td
	Ym36sRp5i6/OsLwStmxeEB0B7R6yNSK5ubTEev6DQjLgfmn8pBqPDx4B+1H8TBwwl4wV4+FocZS
	b7cS2SvkIt8alRY8yrfW4nTObGJNKvqaMpJmqJtytW0b1EYUBK9bjan4DnrTCAH32FxN4xpqmmW
	4/lGqKdLET+gGGmPcPnX3QSuMz3BUsWOqV7/pjfWQUcK+YhU+As2notFVKvzhf/RT1kYHR4oASR
	1VbRYUv9tEAaajX4bYfCT/BVK1JDsRxzbR8TIjFyejXEPC3+VqLozatIJT4MBcvgrvIr/TYgLgG
	m7JLnO3nIjl2iKqeNty0Ryf9JbdsRfaUlJ39uxAxUWbaiMj36+t2DnzNEQnAe5+fyhp1QcVVlFR
	x6vLAdi1ptIms18S22VWDnQHM7LICJY6+d+THGzJU7ryojiUlYcpvrRw0e86XLA==
X-Received: by 2002:a17:902:e80a:b0:2ef:f37c:723 with SMTP id d9443c01a7336-2f49f52898cmr17988855ad.9.1797090508335;
        Sat, 12 Dec 2026 07:48:28 -0800 (PST)
Received: from localhost.localdomain ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm4994275ad.16.2026.12.12.07.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:48:27 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hare@kernel.org,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] nvmet-auth: serialize the controller authentication state
Date: Sat, 12 Dec 2026 22:48:00 +0700
Message-ID: <20261212154801.1981-2-ihopenre@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261212154801.1981-1-ihopenre@gmail.com>
References: <20261212154801.1981-1-ihopenre@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_074829_284166_7277E938 
X-CRM114-Status: GOOD (  17.36  )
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

Add a mutex to the controller and hold it for as long as an
authentication command is processed.  It nests inside sq->auth_lock.
Take it around the initial nvmet_setup_auth() as well, since the
controller is already on the list of its subsystem by then and an I/O
queue can attach to it.

The mutex is not placed under CONFIG_NVME_TARGET_AUTH so that
nvmet_alloc_ctrl() needs no #ifdef.

This was found by code review with the help of an AI coding assistant
(Claude), which also drafted this patch. The use-after-free was
reproduced under KASAN over nvmet-tcp on v7.4-rc3 and no longer shows
with this patch applied.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: stable@vger.kernel.org
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 drivers/nvme/target/auth.c             | 2 ++
 drivers/nvme/target/core.c             | 3 +++
 drivers/nvme/target/fabrics-cmd-auth.c | 6 ++++++
 drivers/nvme/target/nvmet.h            | 2 ++
 4 files changed, 13 insertions(+)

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
index 34c2e14d0bd9..fe068dd5d450 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -269,6 +269,7 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
 	u8 dhchap_status;
 
 	mutex_lock(&req->sq->auth_lock);
+	mutex_lock(&ctrl->auth_lock);
 
 	if (req->cmd->auth_send.secp != NVME_AUTH_DHCHAP_PROTOCOL_IDENTIFIER) {
 		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
@@ -297,6 +298,7 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
 	}
 	if (unlikely(tl != req->transfer_len)) {
 		pr_debug("%s: transfer length mismatch (%u)\n", __func__, tl);
+		mutex_unlock(&ctrl->auth_lock);
 		mutex_unlock(&req->sq->auth_lock);
 		nvmet_check_transfer_len(req, tl);
 		return;
@@ -444,6 +446,7 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
 		nvmet_ctrl_fatal_error(ctrl);
 
 complete:
+	mutex_unlock(&ctrl->auth_lock);
 	mutex_unlock(&req->sq->auth_lock);
 	nvmet_req_complete(req, status);
 }
@@ -564,6 +567,7 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 	u16 status = 0;
 
 	mutex_lock(&req->sq->auth_lock);
+	mutex_lock(&ctrl->auth_lock);
 
 	if (req->cmd->auth_receive.secp != NVME_AUTH_DHCHAP_PROTOCOL_IDENTIFIER) {
 		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
@@ -592,6 +596,7 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 	}
 	if (unlikely(al != req->transfer_len)) {
 		pr_debug("%s: transfer length mismatch (%u)\n", __func__, al);
+		mutex_unlock(&ctrl->auth_lock);
 		mutex_unlock(&req->sq->auth_lock);
 		nvmet_check_transfer_len(req, al);
 		return;
@@ -653,6 +658,7 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 		nvmet_auth_sq_free(req->sq);
 		nvmet_ctrl_fatal_error(ctrl);
 	}
+	mutex_unlock(&ctrl->auth_lock);
 	mutex_unlock(&req->sq->auth_lock);
 	nvmet_req_complete(req, status);
 }
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index e33884a81efc..fbd28c7177ec 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -308,6 +308,8 @@ struct nvmet_ctrl {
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


