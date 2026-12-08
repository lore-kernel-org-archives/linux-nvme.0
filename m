Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA38606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z1fH/29j;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lABV7Iw/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jqgjaMiqD8+d2mZ/3bghhNMXvCHHtCJ+zW3PmTdV5KI=; b=Z1fH/29jmoz1aI
	R9L5l1hT7wFPCcHOWotCJUy2kJ0aomAEo9P+B6xMqKr2IcoUGnrsbLb7OKBkCY7xiQHS43ilwG576
	rZMmv1jQM5XxsQgafRBsTptw6x+UCJ5/vm1nFW2KkdQRipTWBCD2Y8VHcCjOQAGWtmgNf9X5ou6YM
	i7UeuAzRiCrGOchy/VvztO2KRhRtM+XChUtQ1CpA7TK0YjcKrkr4m4H/7YrGuWf3PbnIQ+bp7fXw4
	4t8O17+5AKqJ9SCq0Kl2qLmMNkaAYVYXnQLk/dvO8nRR8XCcPJu1+99+T8pdIdt5KRZhhDecqT7xi
	xKJovG/5FD6DiOp0q/ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauCR-00000008vBk-2bHY;
	Tue, 08 Dec 2026 12:21:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauCO-00000008vBR-1LpS
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:21:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 18784411DC;
	Tue,  8 Dec 2026 12:21:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B5E71F0092B;
	Tue,  8 Dec 2026 12:21:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732496;
	bh=jqgjaMiqD8+d2mZ/3bghhNMXvCHHtCJ+zW3PmTdV5KI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lABV7Iw/tzRGA9vxpg3vnmOGkrg3w521BISPLLq3FbRMp6wAuLGRkZLCKALKPefV6
	 bBs4Op3PFcHTqGTogBc0UG4cQzU5bM7DhE0B8FZ4OMGwF1Pitt+GMgmv3AKvho2Odc
	 /JATKWcabUi5W3rr3Fb5BMLwputl6DdinV6TXgZPH7U4HjOwCa415CQGNiBi3QvDZU
	 sfl0TKKACmykpIXrbJFyhd8piIi00vQbb8Aoigsn3cyjrkIUBkr2iGyBB9/epudPRH
	 iy5HxoI0Vof3cK6HobPOhT/y6+IOV53jeKeI8INAmpKQ0M2gN7SFdZhfu5Z9F6iwfi
	 wFWNSaMPSMwnA==
From: Hannes Reinecke <hare@kernel.org>
Date: Tue, 08 Dec 2026 13:21:05 +0100
Subject: [PATCH v8 03/15] nvme-keyring: drop nvme_tls_psk_revoked()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-dhchap-keyring-v4-v8-3-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
In-Reply-To: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, 
 Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>, 
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>, 
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org, 
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-hardening@vger.kernel.org, Hannes Reinecke <hare@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796732478; l=7037;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=GCSRxgEtaK20l8nVXq7BBj7NXhRRbZhb17kKbYhVkQA=;
 b=Yj727G6xOFAAAOsBnW2V4aVamtOhTb5a7kLrbhTJb175rIW1X0F7xCETSly2P1EYjbmTp2rqq
 34/M5vlsQZzDHytmrAwRzzREhEE+29lzgKHMIZFIEJ3ya+eze9YpNce
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace nvme_tls_psk_revoked() with the built-in function key_validate()
and implement nvme_tls_psk_validate_key() to separate lookup from
validation of TLS PSK keys. With that the original nvme_tls_key_lookup()
function can be dropped, and callers use key_lookup() followed by
nvme_tls_psk_validate_key().

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/common/keyring.c | 38 +++++++++++++++-----------------------
 drivers/nvme/host/fabrics.c   | 16 ++++++++++++----
 drivers/nvme/host/tcp.c       | 23 ++++++++++++++++-------
 drivers/nvme/target/tcp.c     | 13 +++++++++++--
 include/linux/nvme-keyring.h  |  6 +++---
 5 files changed, 57 insertions(+), 39 deletions(-)

diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
index f3b6fb60b312be8160135d497ada0c31bae2ef0d..4a176e5f91a9d7257475c3d16f037ad9a8c162ae 100644
--- a/drivers/nvme/common/keyring.c
+++ b/drivers/nvme/common/keyring.c
@@ -19,29 +19,6 @@ key_serial_t nvme_keyring_id(void)
 }
 EXPORT_SYMBOL_GPL(nvme_keyring_id);
 
-static bool nvme_tls_psk_revoked(struct key *psk)
-{
-	return test_bit(KEY_FLAG_REVOKED, &psk->flags) ||
-		test_bit(KEY_FLAG_INVALIDATED, &psk->flags);
-}
-
-struct key *nvme_tls_key_lookup(key_serial_t key_id)
-{
-	struct key *key = key_lookup(key_id);
-
-	if (IS_ERR(key)) {
-		pr_err("key id %08x not found\n", key_id);
-		return key;
-	}
-	if (nvme_tls_psk_revoked(key)) {
-		pr_err("key id %08x revoked\n", key_id);
-		key_put(key);
-		return ERR_PTR(-EKEYREVOKED);
-	}
-	return key;
-}
-EXPORT_SYMBOL_GPL(nvme_tls_key_lookup);
-
 static bool nvme_tls_psk_match(const struct key *key,
 			       const struct key_match_data *match_data)
 {
@@ -118,6 +95,21 @@ static struct key *nvme_tls_psk_lookup(struct key *keyring,
 	return key_ref_to_ptr(keyref);
 }
 
+int nvme_tls_psk_validate_key(struct key *key)
+{
+	int ret;
+
+	if (IS_ERR_OR_NULL(key))
+		return -ENOKEY;
+	down_read(&key->sem);
+	ret = key_validate(key);
+	if (!ret && key->type != &nvme_tls_psk_key_type)
+		ret = -EKEYREJECTED;
+	up_read(&key->sem);
+	return ret;
+}
+EXPORT_SYMBOL_GPL(nvme_tls_psk_validate_key);
+
 /**
  * nvme_tls_psk_refresh - Refresh TLS PSK
  * @keyring: Keyring holding the TLS PSK
diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
index 5ed91557f07065a284e664950a9c71d771614ec2..1f732ea2fd0c8c2e23c82b3fcc710a77759990f6 100644
--- a/drivers/nvme/host/fabrics.c
+++ b/drivers/nvme/host/fabrics.c
@@ -660,17 +660,25 @@ static struct nvmf_transport_ops *nvmf_lookup_transport(
 static struct key *nvmf_parse_key(int key_id)
 {
 	struct key *key;
+	int ret;
 
 	if (!IS_ENABLED(CONFIG_NVME_TCP_TLS)) {
 		pr_err("TLS is not supported\n");
 		return ERR_PTR(-EINVAL);
 	}
 
-	key = nvme_tls_key_lookup(key_id);
-	if (IS_ERR(key))
+	key = key_lookup(key_id);
+	if (IS_ERR(key)) {
 		pr_err("key id %08x not found\n", key_id);
-	else
-		pr_debug("Using key id %08x\n", key_id);
+		return ERR_CAST(key);
+	}
+	ret = nvme_tls_psk_validate_key(key);
+	if (ret < 0) {
+		pr_err("key id %08x invalid\n", key_id);
+		key_put(key);
+		return ERR_PTR(ret);
+	}
+	pr_debug("Using key id %08x\n", key_serial(key));
 	return key;
 }
 
diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 62a594b8ab9bfa51a6f47b10ef2400839f9dd18e..55710558b4ea74da3a7ec7f96ccf83f30cfe2ca3 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -2028,6 +2028,7 @@ static void nvme_tcp_tls_done(void *data, int status, key_serial_t pskid)
 	struct nvme_tcp_ctrl *ctrl = queue->ctrl;
 	int qid = nvme_tcp_queue_id(queue);
 	struct key *tls_key;
+	int ret;
 
 	dev_dbg(ctrl->ctrl.device, "queue %d: TLS handshake done, key %x, status %d\n",
 		qid, pskid, status);
@@ -2037,18 +2038,26 @@ static void nvme_tcp_tls_done(void *data, int status, key_serial_t pskid)
 		goto out_complete;
 	}
 
-	tls_key = nvme_tls_key_lookup(pskid);
+	tls_key = key_lookup(pskid);
 	if (IS_ERR(tls_key)) {
-		dev_warn(ctrl->ctrl.device, "queue %d: Invalid key %x\n",
+		dev_warn(ctrl->ctrl.device, "queue %d: key %08x not found\n",
 			 qid, pskid);
 		queue->tls_err = -ENOKEY;
-	} else {
-		queue->tls_enabled = true;
-		if (qid == 0)
-			ctrl->ctrl.tls_pskid = key_serial(tls_key);
+		goto out_complete;
+	}
+	ret = nvme_tls_psk_validate_key(tls_key);
+	if (ret) {
 		key_put(tls_key);
-		queue->tls_err = 0;
+		dev_warn(ctrl->ctrl.device, "queue %d: key %08x invalid\n",
+			 qid, pskid);
+		queue->tls_err = ret;
+		goto out_complete;
 	}
+	queue->tls_enabled = true;
+	if (qid == 0)
+		ctrl->ctrl.tls_pskid = key_serial(tls_key);
+	key_put(tls_key);
+	queue->tls_err = 0;
 
 out_complete:
 	complete(&queue->tls_complete);
diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index 8a2e0e056131b3d0f1f1c91f3a5023d8c63880cd..4e3cfbbe8448eeff288abe42ad133cd679f3aa6a 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -1868,7 +1868,7 @@ static int nvmet_tcp_try_peek_pdu(struct nvmet_tcp_queue *queue)
 static int nvmet_tcp_tls_key_lookup(struct nvmet_tcp_queue *queue,
 				    key_serial_t peerid)
 {
-	struct key *tls_key = nvme_tls_key_lookup(peerid);
+	struct key *tls_key = key_lookup(peerid);
 	int status = 0;
 
 	if (IS_ERR(tls_key)) {
@@ -1877,7 +1877,16 @@ static int nvmet_tcp_tls_key_lookup(struct nvmet_tcp_queue *queue,
 		spin_lock_bh(&queue->state_lock);
 		queue->state = NVMET_TCP_Q_FAILED;
 		spin_unlock_bh(&queue->state_lock);
-		status = PTR_ERR(tls_key);
+		return PTR_ERR(tls_key);
+	}
+	status = nvme_tls_psk_validate_key(tls_key);
+	if (status) {
+		pr_warn("%s: queue %d invalid key %08x\n",
+			__func__, queue->idx, peerid);
+		spin_lock_bh(&queue->state_lock);
+		queue->state = NVMET_TCP_Q_FAILED;
+		spin_unlock_bh(&queue->state_lock);
+		key_put(tls_key);
 	} else {
 		pr_debug("%s: queue %d using TLS PSK %x\n",
 			 __func__, queue->idx, peerid);
diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
index ab8971afa9734a276d9197076b780321460dddc2..7064639b46969411c7b5fc9d1afec594d3adf31c 100644
--- a/include/linux/nvme-keyring.h
+++ b/include/linux/nvme-keyring.h
@@ -17,7 +17,7 @@ key_serial_t nvme_tls_psk_default(struct key *keyring,
 		const char *hostnqn, const char *subnqn);
 
 key_serial_t nvme_keyring_id(void);
-struct key *nvme_tls_key_lookup(key_serial_t key_id);
+int nvme_tls_psk_validate_key(struct key *key);
 #else
 static inline struct key *nvme_tls_psk_refresh(struct key *keyring,
 		const char *hostnqn, char *subnqn, u8 hmac_id,
@@ -34,9 +34,9 @@ static inline key_serial_t nvme_keyring_id(void)
 {
 	return 0;
 }
-static inline struct key *nvme_tls_key_lookup(key_serial_t key_id)
+static inline int nvme_tls_psk_validate_key(struct key *key)
 {
-	return ERR_PTR(-ENOTSUPP);
+	return -EKEYREJECTED;
 }
 #endif /* !CONFIG_NVME_KEYRING */
 #endif /* _NVME_KEYRING_H */

-- 
2.51.0


