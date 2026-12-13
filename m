Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B60606A325
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 01:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nckazmn9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N5HTjRLW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HmAZTLWSV2ioOCKN3Gcil4wDxCyaKM0svwXmq4F6Ybs=; b=nckazmn9eth0Wr
	Nnucp9E8w02xlLTsOefs1w0nfio7XHkmSZ45Qjsxag4VjDQTWNKT6Q06/lOJanFOeUtO0CPAbZQHS
	2fRP1fN0J9wU8LlJp9LD/XCOUFfFa56iFlKAcK9jG9VyfdCtAFsG3rXhL8spDf1+oFsR/NGBARaPz
	8sZw2HCakb0ivHvhMHRzu4c7lVNMwyma57qGWDmqWURucgFggDAkryDohIGIav0ZP3C3jIdFKid0m
	gTmK+DwRgRPIUzkCQU8vEatdx/UFuTILYg3A5Jwlh+DoeiMELI21ioM9R0ibZqnk36PlkUyEC8bE9
	rNNturLWoztDjRSKYYNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYQD-00000003pxX-3Wnc;
	Sun, 13 Dec 2026 01:30:41 +0000
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYQB-00000003pwc-0OmP
	for linux-nvme@lists.infradead.org;
	Sun, 13 Dec 2026 01:30:40 +0000
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so944471a91.1
        for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 17:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797125438; x=1797730238; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HmAZTLWSV2ioOCKN3Gcil4wDxCyaKM0svwXmq4F6Ybs=;
        b=N5HTjRLW4b13cYPF3HBSm8mi/2ILHt0G2S4eS10FDgcc5ROZ84Dqi00wpCMGGSkE5n
         rQK1EJdh63+Bk+2ZxpGJDpBmK8V0iPOHQd2RbJN4TaZTaVBiKJ89tWuA+zDlUak8rtLV
         XIvXroXWHlDJIkulB0/ixyH7/DwAFiVUZRO4MN0IZvvFCx/8XhrP+lVw/5N4FSREFxeP
         0aPyhntnrA/fSA3Pu/yjnKs5ujavEHnqGL4yrD8njeJi5SBYfRUteUyagrOaX0XdtvBN
         2XRBU0tM1OttEA/Akd7BtqYk/YrHaU0xoqcqa3A4AsHq/Me2ZEuO1Fcs4FqhwU3d3MqQ
         WvXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797125438; x=1797730238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HmAZTLWSV2ioOCKN3Gcil4wDxCyaKM0svwXmq4F6Ybs=;
        b=Q7qxTERqkBf+Epaxi48jC6F+XKOXc22XK3OCS+Ev6dtm+v7Ncmw6LRQ0GSjkPpUVk9
         jZoirVg4CtdKzvMWnpaQkGLnfrAJXZ/zAq742kM0oWZ3FkbnU7pvTK6IhVnK7bfD/czo
         tXV17qsRIz/NGVWjWDJaOWoV9nrnH35bKozYofeaDvDoodUvrz3tVmE6C9+VTd1O6H8X
         msdbc7ZHp1lkJpU5NkOLK1YbYFljqfEQYYIfgj6uT9kWyFlvV0eciRYM6WsV0hEAqevt
         jssCpbTFO631o7H1+EQ3z5e76ZjYOZPDpgPyTVNZos1jgAyCwQwHFbFZTub/XeXpgMeZ
         TOlg==
X-Gm-Message-State: AB4q+uG0PvES5a8f1a4eToDLYmzbsHlPECdrHq+ALUkQjw1mzTpHzucg
	5OG6FknzhcDznk0H1Bw8NnnuYA46kMRpP3pjAy/6FAO4s16vT6YJ/KH9IPGRdMg8
X-Gm-Gg: AZFdTZdy78akvXLZTHH53AMvGKmu6oNXi6ni1hoORMqp9pOnUdMv0isCDZDGDKwusaL
	zhhfkE60zAD0HmR2HzpSaVsN6IzWz714TsdQ57mqYY3bAwfUPyuPBgzc9cNrX9vwblkhoMWI8zA
	GFUSExCPXrqK5gtCrisQwbQnlOa3TJLkmdwZZ1gcE7HKq4XMGyah4nGPdk0l7CaMgsYZ4cqSyNx
	w9eXFl9WZcoaphFsnBiSUoi4VRJvHZEfah/3brHIq8LoI+OjlmY3kH8EGY9ZNdwLo/kAnhdi/Di
	Za7z7O0YBvxkT5lcK0jHJI6bvquQZVGDxv4gvynsCwaHFp/nMCTTCuH3e04IxrGxmflDIT1GD3U
	zGKcJvDAIgJElnUfqjMuQrq5b2epKql2aRss1kiiPjgf+NFrbJQjnCDYqN4luqbQq7lETHz74js
	/DN8C1pt/fmH9wG2Iwy7gzhZT2D0Q1GwtAgKCSaQBs4NpOjBj2nyYyNb5ahuYWbCubIWZqxk0hD
	NKnWCiJz3xOzh3rh9ghFZwprEzH1nMHrtxTmeZpTRL6rv8R0j4p2QmPdn85l8tTTVqxVfq3Urr8
	GuG69LxAWukngmSbV8Wgkyx2AcJxOZ/NzpTSDDxDjOMgGqQIdhuBpbzQEXAevcziWr8lpl0NRpD
	+TVnIwkBy3GrO8Ty4oRelNTxFGv0LhULCPydpSQtpI5Ps9Ibjc1DcWGc=
X-Received: by 2002:a17:90a:c88b:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b8e0746527mr2076131a91.56.1797125438142;
        Sat, 12 Dec 2026 17:30:38 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm10127164a91.2.2026.12.12.17.30.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:30:37 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hare@kernel.org,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	linux-kernel@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4] nvmet-auth: fail the transaction when the hash was changed
Date: Sun, 13 Dec 2026 08:30:09 +0700
Message-ID: <20261213013009.244493-3-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213013009.244493-1-ihopenre@gmail.com>
References: <20261213013009.244493-1-ihopenre@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_173039_143835_F823C76F 
X-CRM114-Status: GOOD (  26.08  )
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
another one by the time the reply or the Success1 request arrives.
These are the only places where C1, C2 and the session key are read:
nvmet_execute_auth_receive() frees them once Success1 has been sent, so
Success2 needs no check.  The buffer length for Success1 is checked
against the hash of the transaction, so that the host gets the Failure1
rather than an "invalid field" error.  The check relies on
ctrl->auth_lock to keep ctrl->shash_id stable while a command is
processed.

When building Success1 fails, the queue is now moved to the Failure1
step like on the other Failure1 paths.  Before, it stayed in the
Success1 step after the Failure1 had been sent, so the challenge values
were not freed and a later AUTH_Receive could still return Success1.

This was found by code review with the help of an AI coding assistant
(Claude), which also drafted this patch. The out-of-bounds read was
reproduced under KASAN over nvmet-tcp on v7.4-rc3 and no longer shows
with this patch applied.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---
 drivers/nvme/target/fabrics-cmd-auth.c | 28 ++++++++++++++++++++++++--
 drivers/nvme/target/nvmet.h            |  1 +
 2 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index 7b35757c00dc..31c4b0880e91 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -47,6 +47,15 @@ void nvmet_auth_sq_init(struct nvmet_sq *sq)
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
@@ -381,6 +390,18 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
 			NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
 		goto done_kfree;
 	}
+	/*
+	 * The challenge values of this transaction have the length of the
+	 * hash they were generated for.  Any queue can make the controller
+	 * switch to another hash, so do not go on with a different one.
+	 */
+	if (data->auth_id == NVME_AUTH_DHCHAP_MESSAGE_REPLY &&
+	    !nvmet_auth_hash_unchanged(req)) {
+		req->sq->authenticated = false;
+		req->sq->dhchap_status = NVME_AUTH_DHCHAP_FAILURE_HASH_UNUSABLE;
+		req->sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_FAILURE1;
+		goto done_kfree;
+	}
 
 	switch (data->auth_id) {
 	case NVME_AUTH_DHCHAP_MESSAGE_REPLY:
@@ -478,6 +499,7 @@ static int nvmet_auth_challenge(struct nvmet_req *req, void *d, u32 al)
 	req->sq->dhchap_c1 = kmalloc(data->hl, GFP_KERNEL);
 	if (!req->sq->dhchap_c1)
 		return -ENOMEM;
+	req->sq->dhchap_hash_id = ctrl->shash_id;
 	get_random_bytes(req->sq->dhchap_c1, data->hl);
 	memcpy(data->cval, req->sq->dhchap_c1, data->hl);
 	if (ctrl->dh_tfm) {
@@ -504,6 +526,8 @@ static int nvmet_auth_success1(struct nvmet_req *req, void *d, u32 al)
 	data->auth_id = NVME_AUTH_DHCHAP_MESSAGE_SUCCESS1;
 	data->t_id = cpu_to_le16(req->sq->dhchap_tid);
 	data->hl = hash_len;
+	if (!nvmet_auth_hash_unchanged(req))
+		return NVME_AUTH_DHCHAP_FAILURE_HASH_UNUSABLE;
 	if (req->sq->dhchap_c2) {
 		if (!ctrl->ctrl_key) {
 			pr_warn("ctrl %d qid %d no ctrl key\n",
@@ -533,7 +557,6 @@ static void nvmet_auth_failure1(struct nvmet_req *req, void *d, int al)
 
 u32 nvmet_auth_receive_data_len(struct nvmet_req *req)
 {
-	struct nvmet_ctrl *ctrl = req->sq->ctrl;
 	u32 al = le32_to_cpu(req->cmd->auth_receive.al);
 	u32 min_len;
 
@@ -547,7 +570,7 @@ u32 nvmet_auth_receive_data_len(struct nvmet_req *req)
 	case NVME_AUTH_DHCHAP_MESSAGE_SUCCESS1:
 		min_len = sizeof(struct nvmf_auth_dhchap_success1_data);
 		if (req->sq->dhchap_c2)
-			min_len += nvme_auth_hmac_hash_len(ctrl->shash_id);
+			min_len += nvme_auth_hmac_hash_len(req->sq->dhchap_hash_id);
 		break;
 	default:
 		min_len = sizeof(struct nvmf_auth_dhchap_failure_data);
@@ -623,6 +646,7 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 		status = nvmet_auth_success1(req, d, al);
 		if (status) {
 			req->sq->dhchap_status = status;
+			req->sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_FAILURE1;
 			req->sq->authenticated = false;
 			nvmet_auth_failure1(req, d, al);
 			pr_warn("ctrl %d qid %d: success1 status (%x)\n",
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index b87a96a8de7f..d45092a09155 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -169,6 +169,7 @@ struct nvmet_sq {
 	u8			sc_c;
 	u8			dhchap_status;
 	u8			dhchap_step;
+	u8			dhchap_hash_id;
 	u8			*dhchap_c1;
 	u8			*dhchap_c2;
 	u32			dhchap_s1;
-- 
2.53.0


