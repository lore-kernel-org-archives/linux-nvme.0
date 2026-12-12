Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B421606A327
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 15:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E6hQfeEL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rp0WCSGV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=odEIhO8OWG0Fh1KbIK/lfa8fpL7SQZXtvm4Rx507MB8=; b=E6hQfeELm+ffRk
	oiRnLkCC6r1ohym6Q6NUSc6lPXo7+69jquRaBPDC6NVMIKBlXgbpnMnaBc9TNIFtqPPZ/6De/QHHt
	FUjpiNmprqp+7dmH3PVd3xVpuXZ+axhLr+WyiZucLaG4OBIkrl87Ienj6TmGBU3DnhnnRU8qNsNdA
	8ezqwOPGlamXRk0ZE1gNGA70/0g+8v0dEoc7JV148JQrvtPHc+9fvDXEN+gYxeZdSYSCdTmA98ecl
	uxeb0qnAVqvIs8d3WnfJD0U0Fda2V+C661SHpZZOz/QSspmeMQZRGHXcDB/PPRaUDvRboEDTmohS+
	Kl5G3VDjOvMMAHjwOoMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPKu-00000003GYh-1l1a;
	Sat, 12 Dec 2026 15:48:36 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPKq-00000003GWk-2oHz
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 15:48:34 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f066274caeso12712565ad.2
        for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 07:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797090512; x=1797695312; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=odEIhO8OWG0Fh1KbIK/lfa8fpL7SQZXtvm4Rx507MB8=;
        b=rp0WCSGV4UKyvGyxhYxBePDCxcaXsQBx7afus86xA9u7+Fp9S4cnHkZnHpuZ27Jpsg
         Dg+Q0zGNGddu8wozUAZgnSc5YOTZZPjPTdoBLDLu3BEs5XVT0q2+YMF7pFG/6ptsUmdG
         npRIVmmzeJgODu/ZYSCtR2KjLLhzZHspI+g0Dz2oc4zcDzt13yoc5Ia2KiCVrPrBYpZH
         1+0z7Kf8KUlsoYp0qpTY8Iir/LytePxrd2KjrcfAMVgYbj9Pec2LsBs11iOUMuq0o34s
         XRHCL5p0Udw8G2wlmYRSmpaKxgvO6dBn4P+hGxid/WyLgm2dzU7E79jLT58aGoeDnQ2R
         XwkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090512; x=1797695312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=odEIhO8OWG0Fh1KbIK/lfa8fpL7SQZXtvm4Rx507MB8=;
        b=WNZS8JPwDhJoA+L8aG5tWuWVSFK7K60KKWc9Ba1WXEIW2y7XkCjZ0T9gjJSURrS+ps
         l3wlZJhO4N3f80jr61A8gsbIjaSOLVagP1/OznAMg3WLOJ1dPMsFt2RyHqN2cm55+HBV
         K9Wl27hkBQ5NMY08rpoaQtZe09499kQ4K3F52heH6NtCfOjMLRGxUSGaHUemFZqUItwf
         xe+4OcMIuX8H95dQtW6p/6ymPNO9zU4GlWJP+3CyEw1sVz5iIqnJ9oS7TUr65Z7hFhq+
         AF506wCISkekI0oiH+yKpdwbG7I6RBdnlCP1LVULFU+G0gEVemSjPsf/tFRCWOzlsBpM
         ZVLQ==
X-Gm-Message-State: AB4q+uEnQY8z5zwHRfCb2LRk7F3Oikn2gi60JMESPGSgqzaSqZHB00YG
	8DORWKbiYp4Mur5Xk05ErzPIqGiM0S4qVgzWjTTm42se43jt5ZSdQ7icOlw4NA==
X-Gm-Gg: AZFdTZdQfIagX9L6qZyXsptKIZTLmPToxnH7wjDisZj0aeDt5rqIoJrLjThxRNlYV6u
	QreCtdxyoG0oKN+P88xYtcS43q+/3KRuNxDBfHONGO25Js+YFoCbH1eizpQiQD06SvDIudx2BUM
	AhZt/obyjJOpkb7tsjJMsEfzGX2lCerJmr+MP5yTvtWEWTJjySbEKcwgVRzyKrN2T+RZNhFtS8r
	xhUGDhXqfwvx/UpzyIB6hLAwqFkq/EaYE0gvn62I/hlXBR/dhQfDp4IF2k0Mb+vCZCWQMj3EGlG
	ANb/mxsg1w44AN1tGOPUBX1otSV1IXDe/jPxH+WpAOhM8nuIRKDxWZnOxcwwvjqIyb/BHMpUbHG
	fc23Nz9XLfdxxgD3wtnz2XBRv6FwFvWkyjM7mOwFFGUawSL0k5616h5Wyz6H6KeYyjeYNY3xkIg
	5Wd69KnqwVC5hfyxrKGdVkNQcKPpLZ71giKgChC2CWhxzGMasTyOQRcbYlvATJs+Oyc9667imoy
	BZo2aGu6YeDOjZIrWi1RTaV2F9O/eLHX2XTHk1UC6gxdZjF55MlS6er1a6LDGEdl6H8YOEcfOkw
	RjN949sR1GzgO7wUhv1GHpzvcRXW2fp8PDXRRtsmcxwEU+uh+DSs6St20XUz4uMwVkJ7kiu/7Ti
	U906CSE7jWGvv3CnZNtlqF5sWvCnLc87mxqqjSD2pKER6nW6Qv+T/0PR1HSX5GA==
X-Received: by 2002:a17:903:350d:b0:2ed:3057:4f79 with SMTP id d9443c01a7336-2f4a92b4865mr9090415ad.20.1797090511733;
        Sat, 12 Dec 2026 07:48:31 -0800 (PST)
Received: from localhost.localdomain ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm4994275ad.16.2026.12.12.07.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:48:31 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hare@kernel.org,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] nvmet-auth: fail the transaction when the hash was changed
Date: Sat, 12 Dec 2026 22:48:01 +0700
Message-ID: <20261212154801.1981-3-ihopenre@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261212154801.1981-1-ihopenre@gmail.com>
References: <20261212154801.1981-1-ihopenre@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_074833_580968_0D85DBAB 
X-CRM114-Status: GOOD (  26.90  )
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

The hash negotiated for DH-HMAC-CHAP is kept per controller in
ctrl->shash_id, but the challenge values belong to a queue:
sq->dhchap_c1 is allocated with the digest size of the hash in use when
the challenge is sent, and sq->dhchap_c2 with the one in use when the
reply is received.

nvmet_auth_negotiate() falls back to a hash offered by the host and
writes it to ctrl->shash_id, so an AUTH_Negotiate on one queue changes
the hash under a transaction which is in progress on another queue.
If queue 0 got its challenge for SHA-256 and queue 1 then negotiates
SHA-512, a DH-HMAC-CHAP_Reply with hl = 64 on queue 0 passes the length
check and nvmet_auth_host_hash() reads 64 bytes from the 32 byte C1:

  BUG: KASAN: slab-out-of-bounds in nvmet_auth_host_hash+0x3ae/0x820
  Read of size 64 at addr ffff8880034957c0 by task kworker/0:1H/94
  Workqueue: nvmet_tcp_wq nvmet_tcp_io_work
  Call Trace:
   nvmet_auth_host_hash
   nvmet_execute_auth_send
   nvmet_tcp_io_work
  Allocated by task 72:
   __kmalloc_noprof
   nvmet_execute_auth_receive
   nvmet_tcp_try_recv_pdu
   nvmet_tcp_io_work
  allocated 32-byte region [ffff8880034957c0, ffff8880034957e0)

The host does not have to be authenticated for this: a Connect for an
I/O queue is accepted while the admin queue is still unauthenticated,
and both queues take authentication commands.

Remember in the queue which hash its challenge was generated for, and
fail the transaction with "hash unusable" when the controller uses
another one by the time the reply, the Success1 request or Success2
arrives.  These are all the places where C1, C2 and the session key are
used.  Success2 is the last message from the host, which does not read
a Failure1 after it, so a mismatch there ends the transaction with
Failure2.  The buffer length for Success1 is checked against the hash
of the transaction, so that the host gets the Failure1 rather than an
"invalid field" error.  The check relies on ctrl->auth_lock to keep
ctrl->shash_id stable while a command is processed.

This was found by code review with the help of an AI coding assistant
(Claude), which also drafted this patch. The out-of-bounds read was
reproduced under KASAN over nvmet-tcp on v7.4-rc3 and no longer shows
with this patch applied.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 drivers/nvme/target/fabrics-cmd-auth.c | 35 ++++++++++++++++++++++++--
 drivers/nvme/target/nvmet.h            |  1 +
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index fe068dd5d450..b9a40a08f44d 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -43,6 +43,15 @@ void nvmet_auth_sq_init(struct nvmet_sq *sq)
 	sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_NEGOTIATE;
 }
 
+/*
+ * Tell whether the controller still uses the hash that the challenge of the
+ * transaction on this queue was generated for.
+ */
+static bool nvmet_auth_hash_unchanged(struct nvmet_req *req)
+{
+	return req->sq->dhchap_hash_id == req->sq->ctrl->shash_id;
+}
+
 static u8 nvmet_auth_negotiate(struct nvmet_req *req, void *d, u32 tl)
 {
 	struct nvmet_ctrl *ctrl = req->sq->ctrl;
@@ -379,6 +388,26 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
 			NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
 		goto done_kfree;
 	}
+	/*
+	 * The challenge values of this transaction have the length of the
+	 * hash they were generated for.  Any queue can make the controller
+	 * switch to another hash, so do not go on with a different one.
+	 */
+	if ((data->auth_id == NVME_AUTH_DHCHAP_MESSAGE_REPLY ||
+	     data->auth_id == NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2) &&
+	    !nvmet_auth_hash_unchanged(req)) {
+		req->sq->authenticated = false;
+		req->sq->dhchap_status = NVME_AUTH_DHCHAP_FAILURE_HASH_UNUSABLE;
+		/*
+		 * Success2 is the last message of the host, it does not read
+		 * a Failure1 afterwards, so end the transaction right here.
+		 */
+		if (data->auth_id == NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2)
+			req->sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_FAILURE2;
+		else
+			req->sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_FAILURE1;
+		goto done_kfree;
+	}
 
 	switch (data->auth_id) {
 	case NVME_AUTH_DHCHAP_MESSAGE_REPLY:
@@ -477,6 +506,7 @@ static int nvmet_auth_challenge(struct nvmet_req *req, void *d, u32 al)
 	req->sq->dhchap_c1 = kmalloc(data->hl, GFP_KERNEL);
 	if (!req->sq->dhchap_c1)
 		return -ENOMEM;
+	req->sq->dhchap_hash_id = ctrl->shash_id;
 	get_random_bytes(req->sq->dhchap_c1, data->hl);
 	memcpy(data->cval, req->sq->dhchap_c1, data->hl);
 	if (ctrl->dh_tfm) {
@@ -503,6 +533,8 @@ static int nvmet_auth_success1(struct nvmet_req *req, void *d, u32 al)
 	data->auth_id = NVME_AUTH_DHCHAP_MESSAGE_SUCCESS1;
 	data->t_id = cpu_to_le16(req->sq->dhchap_tid);
 	data->hl = hash_len;
+	if (!nvmet_auth_hash_unchanged(req))
+		return NVME_AUTH_DHCHAP_FAILURE_HASH_UNUSABLE;
 	if (req->sq->dhchap_c2) {
 		if (!ctrl->ctrl_key) {
 			pr_warn("ctrl %d qid %d no ctrl key\n",
@@ -532,7 +564,6 @@ static void nvmet_auth_failure1(struct nvmet_req *req, void *d, int al)
 
 u32 nvmet_auth_receive_data_len(struct nvmet_req *req)
 {
-	struct nvmet_ctrl *ctrl = req->sq->ctrl;
 	u32 al = le32_to_cpu(req->cmd->auth_receive.al);
 	u32 min_len;
 
@@ -546,7 +577,7 @@ u32 nvmet_auth_receive_data_len(struct nvmet_req *req)
 	case NVME_AUTH_DHCHAP_MESSAGE_SUCCESS1:
 		min_len = sizeof(struct nvmf_auth_dhchap_success1_data);
 		if (req->sq->dhchap_c2)
-			min_len += nvme_auth_hmac_hash_len(ctrl->shash_id);
+			min_len += nvme_auth_hmac_hash_len(req->sq->dhchap_hash_id);
 		break;
 	default:
 		min_len = sizeof(struct nvmf_auth_dhchap_failure_data);
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index fbd28c7177ec..de8a75b487e9 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -170,6 +170,7 @@ struct nvmet_sq {
 	u8			sc_c;
 	u8			dhchap_status;
 	u8			dhchap_step;
+	u8			dhchap_hash_id;
 	u8			*dhchap_c1;
 	u8			*dhchap_c2;
 	u32			dhchap_s1;
-- 
2.53.0


