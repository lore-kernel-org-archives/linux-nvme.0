Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46023606A31D
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 19:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t8WBIjll;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDGT5T8/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=B6Di2El76qDaIqAG4smZ5rTsoRhiwBjuPqhtMyLxYNY=; b=t8WBIjllK9oFqUtvfGy1QApow7
	HcMV9YkY1RzsvHuuw4AMuDDqLuk9fX8j486J/PkAnn9u35lEVMUYpHFapCxLBSCez8w4RDS/F2nsO
	fjpzlpLuPnXAngQ3sC5liE7/ujBCo/HzX/RoYz/B9NEEQk3EKK8nANT3sairze6Cew//02VfqedMx
	F8xIa376QIuMLES5Tcv7U8sWtUG0Iqkd4dbuN/AybWoD7quw7m8tjCihawgx7t5JmeQthBVs5rHH/
	Hvagvac190b1tAz84e7BA6wmDFLqqHQWXiIeHFiQUEMonKPC/19JDhPo5DvKA8pEVzE0aNlYeC5d/
	CDwscNiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdY3S-0000000BRaW-3Ye2;
	Tue, 15 Dec 2026 19:19:18 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdY3Q-0000000BRa0-1Db3
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 19:19:17 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8ef7387257fso47254b3a.0
        for <linux-nvme@lists.infradead.org>; Tue, 15 Dec 2026 11:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797362354; x=1797967154; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B6Di2El76qDaIqAG4smZ5rTsoRhiwBjuPqhtMyLxYNY=;
        b=vDGT5T8/ViTVDTgH1PJPPsDDAGlHfOVwGEzekp0vlRgnwRivuxkj3wuQiSL5EVG598
         CnKp108PqMRi9IhBg8WMFjH5qJDrObSOsKsqv5YdhMT1hYKLKKl5nofK9vSqsbaIpJlk
         lwtM4mUD9irD+zfZ0vGCJ/cFRycyw51FeTVOS48iJVE7ghhJwMGNS5nKqTHADDpuf/gA
         88McxFsFxfl3wLRqExbKEpOb4hTuOtBmlNhIQ2ffsE9ifW/+yTXFUQV/o1M+eJy2ttFf
         duQuT4kXdysV9wEay3yYhnJX1Qqr/kKAN8M78vKkys3OQaR/opRyvj1YA3KxAjI9skMP
         +bbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797362354; x=1797967154;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B6Di2El76qDaIqAG4smZ5rTsoRhiwBjuPqhtMyLxYNY=;
        b=1B4tNUN5QtzFo4IazRsCQV6U8B2Yh5rJukCp/V+1DVh1MSkRZK0qQrRR7t2ZDmlLsQ
         zqk/ncVv3B+FTBLFz4RG1dhIEB8OVdbVoyek1CGXe/kdHNT4nYtT5bV4VUqrJBvBwoAL
         JoJA8ujy/wFC96RkkntE6KSwykVscsDZYys4Guson9MltQ+kQKy2Ra/ND7K4WZsMKBMB
         MiSqFvOon+DNmFv3KpMaGEv+EOg3z3vVJnHk1MqEit9CQshG3HyjLQJW6uaORDs9lg5o
         4kHZXtkG0TD/lpIsuO+RymVq1+EmiH3x1/iWOcty5Sf6kOedOY4RkJz+pgS0WdnD/2be
         Ew2g==
X-Forwarded-Encrypted: i=1; AL+hErE0SYZBl4lE2Oot7LZ/C1oRXd//J4ooI7AaR3ga6QB0fr3sL/Eqf08f1w8X9EFIKuRMayZg0xFlkVTh@lists.infradead.org
X-Gm-Message-State: AB4q+uEMgxAfnCI9esZ7xWvZrT/oBwqao4nhPuOudvyT8/e+HgcZJTwg
	1b9xWGlUwjgWUkXLS4bqSDChKZ2TuBxRpJEIkiu2S6pTW6wqNf5zCj0UgMTIL+um
X-Gm-Gg: AZFdTZcvzlFm9saWBIPFA1L5ywpcZOVzDmAzuJeqBUS8KKGyHP3enoL7G/Hj1nIceGq
	OE8sHLKpm2+E70vetixAXNgfv+9kmOKbBmP6Yfydkgi3KdtjWKg17RfWb8v/s6wqtgTdK28EUwE
	a9P1oFRy3dGd1mSY6RXulbfx2tQOQ1OxBb3D4/x0X1hRxGOjKRhhyNKyW8LsRpjBPtvipU9cCNE
	WyYR7l/wevmyMlnJ7MIAX4a/pSraHwGzxkRRs9GP+IoxUmUOoWPD0cSBXL7fgxplqhpvPK3uoCl
	roJ9/yoi/gqlX9KrMCOax6oczybhbGX4/5Y6xLo/DQkEc/NrwBT1C53SXko67+3TAmZUjeo4u7Y
	Qr0Zbxn4pswaN4TjG+LLDmwT0ODUk7BCWfpicv97DduG/0Tyt0YG9lF1SOngtA5ZPNIxPd6M6qP
	DC8TJ2FUs3KhE473YRUNERWEH0tivUc5DKVj2muhVGh84sQliotQtrUvolyGYOq5qrpZumD37nH
	xXBg5VFXcx8K0bg9nceqIVYfsJvKLa1gyd9DSioOFo/g7g1JzczTpRDBKftLcS9tAn9un8j6PdX
	rpgp+XR47CjE/IOtkN+AynVUTBOVsPmjAEetwRSWV16nAqNxCd6384HBeWZk
X-Received: by 2002:a05:6a00:6b83:20b0:8bc:52de:d208 with SMTP id d2e1a72fcca58-8f0871b5df9mr106041b3a.0.1797362354130;
        Tue, 15 Dec 2026 11:19:14 -0800 (PST)
Received: from lima-ssd.hitronhub.home ([104.28.255.57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a2b0f34sm2974851b3a.41.2026.12.15.11.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:19:13 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Hannes Reinecke <hare@suse.de>,
	Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] nvmet-tcp: use an aligned buffer for the TLS record type
Date: Wed, 16 Dec 2026 03:18:26 +0800
Message-ID: <20261215191826.110245-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_111916_333699_F7329030 
X-CRM114-Status: GOOD (  19.73  )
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

The buffers that receive the TLS record type are char arrays.
put_cmsg() and tls_get_record_type() access them as struct cmsghdr,
which needs a stricter alignment than a char array has. The buffer in
struct nvmet_tcp_cmd is misaligned in practice: recv_cbuf sits at
offset 516 of the struct on arm64 and at 508 on x86_64 (defconfig), so
every receive of command data on a TLS queue stores the 8-byte
cmsg_len at an address that is 4 modulo 8.

Use a union with struct cmsghdr, sized with CMSG_SPACE(), as the host
does since commit 1193566c35ea ("nvme-tcp: use an aligned buffer for
the TLS record type"), and pass struct cmsghdr to
nvmet_tcp_tls_record_ok().

Fixes: a1c5dd8355b1 ("nvmet-tcp: control messages for recvmsg()")
Fixes: 70525e5d82f6 ("nvmet-tcp: peek icreq before starting TLS")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
Found by following commit 1193566c35ea, which fixed the same kind of
buffer in the host driver.

Tested on arm64 in a virtme-ng guest with CONFIG_UBSAN_ALIGNMENT:
nvme-tcp connects to nvmet-tcp on 127.0.0.1 over TLS 1.3, with header
and data digests, writes 32 MiB and reads it back.

- Before: UBSAN reports misaligned struct cmsghdr accesses, three in
  put_cmsg() and two in tls_get_record_type(). The first comes from
  nvmet_tcp_try_recv_pdu(). UBSAN reports each line only once.
- After: none. The data reads back the same.

On nvme-7.5 the header digest also gives misaligned PDUs. Mainline
has fixed those ("nvmet-tcp: reserve connect header digest and align
PDUs"); this patch doesn't touch them.

pahole: recv_cbuf is at offset 516 of struct nvmet_tcp_cmd on arm64
(gcc, defconfig) and at 508 on x86_64 (clang, defconfig); with this
patch it is at 520 and 512. W=1 builds of drivers/nvme/target/tcp.o
with gcc for arm64 and with clang for x86_64 have no warnings.

Claude Code (Claude Opus 5.5, an AI coding assistant) found the
target's buffers, wrote this patch and this changelog, and ran the
tests above, after I asked it to find bugs to fix in the NVMe drivers.
I reviewed them.

 drivers/nvme/target/tcp.c | 41 ++++++++++++++++++++++-----------------
 1 file changed, 23 insertions(+), 18 deletions(-)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index 4757122617c5..4604e627da2f 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -130,6 +130,12 @@ enum nvmet_tcp_recv_state {
 	NVMET_TCP_RECV_ERR,
 };
 
+/* control message buffer for the TLS record type */
+union nvmet_tcp_tls_cmsg {
+	struct cmsghdr	cmsg;
+	u8		buf[CMSG_SPACE(sizeof(u8))];
+};
+
 enum {
 	NVMET_TCP_F_INIT_FAILED = (1 << 0),
 	NVMET_TCP_F_R2T_SENT	= (1 << 1),
@@ -150,7 +156,7 @@ struct nvmet_tcp_cmd {
 	u32				pdu_len;
 	u32				pdu_recv;
 	int				sg_idx;
-	char				recv_cbuf[CMSG_LEN(sizeof(char))];
+	union nvmet_tcp_tls_cmsg	recv_cbuf;
 	struct msghdr			recv_msg;
 	struct bio_vec			*iov;
 	u32				flags;
@@ -1204,9 +1210,8 @@ static inline bool nvmet_tcp_pdu_valid(u8 type)
 }
 
 static int nvmet_tcp_tls_record_ok(struct nvmet_tcp_queue *queue,
-		struct msghdr *msg, char *cbuf)
+		struct msghdr *msg, struct cmsghdr *cmsg)
 {
-	struct cmsghdr *cmsg = (struct cmsghdr *)cbuf;
 	u8 ctype, level, description;
 	int ret = 0;
 
@@ -1243,22 +1248,22 @@ static int nvmet_tcp_try_recv_pdu(struct nvmet_tcp_queue *queue)
 	struct nvme_tcp_hdr *hdr = &queue->pdu.cmd.hdr;
 	int len, ret;
 	struct kvec iov;
-	char cbuf[CMSG_LEN(sizeof(char))] = {};
+	union nvmet_tcp_tls_cmsg u = {};
 	struct msghdr msg = { .msg_flags = MSG_DONTWAIT };
 
 recv:
 	iov.iov_base = (void *)&queue->pdu + queue->offset;
 	iov.iov_len = queue->left;
 	if (queue->tls_pskid) {
-		msg.msg_control = cbuf;
-		msg.msg_controllen = sizeof(cbuf);
+		msg.msg_control = &u;
+		msg.msg_controllen = sizeof(u);
 	}
 	len = kernel_recvmsg(queue->sock, &msg, &iov, 1,
 			iov.iov_len, msg.msg_flags);
 	if (unlikely(len < 0))
 		return len;
 	if (queue->tls_pskid) {
-		ret = nvmet_tcp_tls_record_ok(queue, &msg, cbuf);
+		ret = nvmet_tcp_tls_record_ok(queue, &msg, &u.cmsg);
 		if (ret < 0)
 			return ret;
 	}
@@ -1316,7 +1321,7 @@ static int nvmet_tcp_try_recv_data(struct nvmet_tcp_queue *queue)
 	while (msg_data_left(&cmd->recv_msg)) {
 		if (queue->tls_pskid) {
 			/* The last receive has used it up */
-			cmd->recv_msg.msg_control = cmd->recv_cbuf;
+			cmd->recv_msg.msg_control = &cmd->recv_cbuf;
 			cmd->recv_msg.msg_controllen = sizeof(cmd->recv_cbuf);
 		}
 		len = sock_recvmsg(cmd->queue->sock, &cmd->recv_msg,
@@ -1325,7 +1330,7 @@ static int nvmet_tcp_try_recv_data(struct nvmet_tcp_queue *queue)
 			return len;
 		if (queue->tls_pskid) {
 			ret = nvmet_tcp_tls_record_ok(cmd->queue,
-					&cmd->recv_msg, cmd->recv_cbuf);
+					&cmd->recv_msg, &cmd->recv_cbuf.cmsg);
 			if (ret < 0)
 				return ret;
 		}
@@ -1350,7 +1355,7 @@ static int nvmet_tcp_try_recv_ddgst(struct nvmet_tcp_queue *queue)
 {
 	struct nvmet_tcp_cmd *cmd = queue->cmd;
 	int ret, len;
-	char cbuf[CMSG_LEN(sizeof(char))] = {};
+	union nvmet_tcp_tls_cmsg u = {};
 	struct msghdr msg = { .msg_flags = MSG_DONTWAIT };
 	struct kvec iov = {
 		.iov_base = (void *)&cmd->recv_ddgst + queue->offset,
@@ -1358,15 +1363,15 @@ static int nvmet_tcp_try_recv_ddgst(struct nvmet_tcp_queue *queue)
 	};
 
 	if (queue->tls_pskid) {
-		msg.msg_control = cbuf;
-		msg.msg_controllen = sizeof(cbuf);
+		msg.msg_control = &u;
+		msg.msg_controllen = sizeof(u);
 	}
 	len = kernel_recvmsg(queue->sock, &msg, &iov, 1,
 			iov.iov_len, msg.msg_flags);
 	if (unlikely(len < 0))
 		return len;
 	if (queue->tls_pskid) {
-		ret = nvmet_tcp_tls_record_ok(queue, &msg, cbuf);
+		ret = nvmet_tcp_tls_record_ok(queue, &msg, &u.cmsg);
 		if (ret < 0)
 			return ret;
 	}
@@ -1555,7 +1560,7 @@ static int nvmet_tcp_alloc_cmd(struct nvmet_tcp_queue *queue,
 		goto out_free_data;
 
 	if (queue->state == NVMET_TCP_Q_TLS_HANDSHAKE) {
-		c->recv_msg.msg_control = c->recv_cbuf;
+		c->recv_msg.msg_control = &c->recv_cbuf;
 		c->recv_msg.msg_controllen = sizeof(c->recv_cbuf);
 	}
 	c->recv_msg.msg_flags = MSG_DONTWAIT | MSG_NOSIGNAL;
@@ -1820,10 +1825,10 @@ static int nvmet_tcp_try_peek_pdu(struct nvmet_tcp_queue *queue)
 		.iov_base = (u8 *)&queue->pdu + queue->offset,
 		.iov_len = sizeof(struct nvme_tcp_hdr),
 	};
-	char cbuf[CMSG_LEN(sizeof(char))] = {};
+	union nvmet_tcp_tls_cmsg u = {};
 	struct msghdr msg = {
-		.msg_control = cbuf,
-		.msg_controllen = sizeof(cbuf),
+		.msg_control = &u,
+		.msg_controllen = sizeof(u),
 		.msg_flags = MSG_PEEK,
 	};
 
@@ -1838,7 +1843,7 @@ static int nvmet_tcp_try_peek_pdu(struct nvmet_tcp_queue *queue)
 		return len;
 	}
 
-	ret = nvmet_tcp_tls_record_ok(queue, &msg, cbuf);
+	ret = nvmet_tcp_tls_record_ok(queue, &msg, &u.cmsg);
 	if (ret < 0)
 		return ret;
 

base-commit: c39d0347ad6ecd2c4047b5112f322fcf134f17be
-- 
2.53.0


