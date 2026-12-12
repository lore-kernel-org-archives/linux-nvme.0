Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A642F606A329
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 19:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C4ZgjCND;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xa653Tea
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A164FtDY0JBH/aIsxIKdKUhku3KItMd7hAWzzA8CasE=; b=C4ZgjCNDRNh7vN
	FpcL8GClrlMdlWHl7NTFPcfyPfLH9vZsMnakRgzfQmdqzSoKMxdbSlw03EOEBzSouGT7KkC7hsJMD
	9lB4XrIEOj6cWYMlL/74uewd2pDXk8KyFVnRcogibJ5of0IFDbqfWFDA+uJhEkGELbgmcqaVZcMMM
	Ul9yP8qU55ODfFmpT/kLOdymYl6e9WdqTloU2Vg+s7JdGZqaZBF5tjTcu+lY9r761IOOOQC4pSZ0q
	uiyCLURCsX1/eREYGYfQjlFn/iMsF3rZWaTQRYFdmv/QKis0tPrcCR+g8Eemzg8CPychEjxlf93GW
	jm9rgTUUJo4I7BbKLA5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcSOf-00000003US8-1cYe;
	Sat, 12 Dec 2026 19:04:41 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcSOc-00000003UPf-24FP
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 19:04:39 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-386ab9ab619so3176850eec.1
        for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 11:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102277; x=1797707077; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A164FtDY0JBH/aIsxIKdKUhku3KItMd7hAWzzA8CasE=;
        b=Xa653Teai4k0jyLiZGrqfAc17P6nODZdoNAVop6Yu640XXEbIdW4lKXPQj95g6946d
         5SX7UcufdXZhMlRDGjRBT5LUgjtgspln1FKoWXZBWg+tmW/BOSTOfaXxLYJUMGQtpDQZ
         XEC806bIzf1GvJh/TP//1wf514SiE/PFd+LOuBlsbrmPv2OhxC7F49AyJzneEAvulULa
         Gj+/xScKjEDzAfN9x7YYnapXfeXgYIkkpZBMKIbDuV3rXxbbi7L1eBn9dpBEP3Ugjh5p
         Wzxui51S8UZ95dBoofTWsE6NqTK0LL4I8M6qxd5fFz/81CZ/6ZOyL8AGVjzpedaLZQXR
         Na2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102277; x=1797707077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A164FtDY0JBH/aIsxIKdKUhku3KItMd7hAWzzA8CasE=;
        b=unkCp2ekgVZcMkNfhNIjZ6Vxjsnr/vXoGt0kRnWGarDqyqzR0dergpqBdiFjFt0dQt
         v43hsQv8k6pcMCJes2pnEbq55xSkZPl6Xt4s+Kcs2GMUTP0UpOn3xvhlCbtGQxb8rBbU
         SxER3L6bP71hPbAJ5MDriQpEAXndDGHkaj/cP5rTpij6cENQyd9qNDE/l6ZSp0narVn1
         w1RihLKK5uOAeTPkn/HsiIFUxJ78XQwxv4ZNBfxzFmIQN58sqYTfrtX9G13fSDnMUUd3
         OQ4oSgpr3YdUmB9jCk5Lfix3isIWwNTGOlPtGHFTEdPMiMpPnUHYK88WqJTDNDi/ylUh
         rslg==
X-Gm-Message-State: AB4q+uFFOSa/OdhEId1h4AtNGtnIRzAC87HZFL9MksHA1Hm8XY3i1U9r
	+iwVRe+g2ag1lKZlmNhsbnKecC+Sd1+xc9E8rLHEbk7O0miPQQkmHJEXz1Hjuzc+
X-Gm-Gg: AZFdTZd1cPuJ0hrqoTbgVuX7jx9eruRuK9JTRGJYI1ZLfZ7Yxby3YAqr93MK6e3IjSS
	6rOJes2GjPsjbvVBPnO+vZpq0WualNmGZ9dYIdUnf82MyMEnRoQ2rQDaevxXuc2XGeJ05HDWZJh
	g+PTamw2rH4wSUWvROXsjjBdGPM6plsO/kwp0E0u3hcF16ZzoQsfW7yLb9lYJ58llLHfQFSalT8
	epmKyig7rgZhk3X43LJaSJSLPRo2/qH3JxU2tu7LMSdt5v9oSJ5sJJuQAmSPRKUoC9Wkp/4chzz
	ay14byOFmhqKQ1xR9DQnTNSv/Mof7cqQctgfsgc23c+ixvePnUdbFtsunWNj9ryFCIyu0bTLb6V
	41jEqDv/uTpHDd1BxwI7Z8QB3c38phD3m0Zzi2dl4KT4dES9zIfoMvo1UnlcJJwUbawfhyGUS75
	uWdMkUyUCXIqu3mbi1O9LOMa2sf0UyH6gbAfnNIX4qyxxhzyQ9vOPxhPus0XPEArIjKnAX+ubCX
	hyLljxJauTj9R711LBvCz2tuU+bolz/YL9RlCE6EeVJ0Rp/DnMNXWgFZM2x8GFj/shmfpJvZOCR
	QtnXgfZe1aZktLJtn6mpJMroI8YO48I8vd4MpSfcY1hxLZXJ7Y4gp9vJO/vDtwZx9Ct1ZhQhM1Q
	ILnW36LpKG9AzMeP61sit+pInFzxCyyarq9bQSX9kvzRKXOymfry7FTI=
X-Received: by 2002:a05:7300:fb8a:b0:387:4e5c:397d with SMTP id 5a478bee46e88-389f6315e6bmr2951945eec.11.1797102277271;
        Sat, 12 Dec 2026 11:04:37 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm9701414eec.23.2026.12.12.11.04.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:04:36 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hare@kernel.org,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	linux-kernel@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] nvmet-auth: fail the transaction when the hash was changed
Date: Sun, 13 Dec 2026 02:04:17 +0700
Message-ID: <20261212190417.45849-3-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212190417.45849-1-ihopenre@gmail.com>
References: <20261212190417.45849-1-ihopenre@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_110438_582706_E64C6FD0 
X-CRM114-Status: GOOD (  25.97  )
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
index 7b35757c00dc..88793a584b79 100644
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
@@ -381,6 +390,26 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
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
@@ -478,6 +507,7 @@ static int nvmet_auth_challenge(struct nvmet_req *req, void *d, u32 al)
 	req->sq->dhchap_c1 = kmalloc(data->hl, GFP_KERNEL);
 	if (!req->sq->dhchap_c1)
 		return -ENOMEM;
+	req->sq->dhchap_hash_id = ctrl->shash_id;
 	get_random_bytes(req->sq->dhchap_c1, data->hl);
 	memcpy(data->cval, req->sq->dhchap_c1, data->hl);
 	if (ctrl->dh_tfm) {
@@ -504,6 +534,8 @@ static int nvmet_auth_success1(struct nvmet_req *req, void *d, u32 al)
 	data->auth_id = NVME_AUTH_DHCHAP_MESSAGE_SUCCESS1;
 	data->t_id = cpu_to_le16(req->sq->dhchap_tid);
 	data->hl = hash_len;
+	if (!nvmet_auth_hash_unchanged(req))
+		return NVME_AUTH_DHCHAP_FAILURE_HASH_UNUSABLE;
 	if (req->sq->dhchap_c2) {
 		if (!ctrl->ctrl_key) {
 			pr_warn("ctrl %d qid %d no ctrl key\n",
@@ -533,7 +565,6 @@ static void nvmet_auth_failure1(struct nvmet_req *req, void *d, int al)
 
 u32 nvmet_auth_receive_data_len(struct nvmet_req *req)
 {
-	struct nvmet_ctrl *ctrl = req->sq->ctrl;
 	u32 al = le32_to_cpu(req->cmd->auth_receive.al);
 	u32 min_len;
 
@@ -547,7 +578,7 @@ u32 nvmet_auth_receive_data_len(struct nvmet_req *req)
 	case NVME_AUTH_DHCHAP_MESSAGE_SUCCESS1:
 		min_len = sizeof(struct nvmf_auth_dhchap_success1_data);
 		if (req->sq->dhchap_c2)
-			min_len += nvme_auth_hmac_hash_len(ctrl->shash_id);
+			min_len += nvme_auth_hmac_hash_len(req->sq->dhchap_hash_id);
 		break;
 	default:
 		min_len = sizeof(struct nvmf_auth_dhchap_failure_data);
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


