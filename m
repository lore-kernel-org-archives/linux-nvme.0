Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512B4606A334
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 10:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qAr/+xI8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVf40MAI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uV3kxuoH4P5G8nEYohNqe6/6MVdWS7fsiyj2Qoh34SM=; b=qAr/+xI8YHQJ8U0YBqC/VntoSd
	djxagLqamTdUnuhrdhjBoPo5qyxR45eearbNPsFfeicJL0KEZ4m78pHGuzFBeV43po+91J69Pirm8
	75ABTznm/xnIL6PW0Hd/fQ/uTJHRq+Y76iAvlwdrH7Nidv7S/vU4tjW2tcxkGVABR9jcuh7Pzwf8H
	aKtkZ+hOjOA4dKp+TNW73Ejlx55O0UwZVn+H+k7RT1gI4EoII6aaGzpQksq6g4D7lZfSg3jdqkLuR
	W0sRAvBUQ/ZjZ7xmUIgbT65NuLs0WCFJfpBhsx4w7InQKPH2MvMmIPmxC51ukJn0Pt/inrQ3CovXR
	pNxFAzLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfaio-00000007j9V-02UV;
	Mon, 21 Dec 2026 10:34:26 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfail-00000007j9M-31b8
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 10:34:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6D7AE42E29;
	Mon, 21 Dec 2026 10:34:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797849263;
	b=xOoaodq/IDxmWV3hgepEeSbh/cGzwjY4OztBfX7ftYddkAUj1bG49D/Y2cZVaWNlvpXe
	 Ibvu3j9iA7ah6vrwXzPb5aS68AAQdkeW1zCu1dxdHTfbIQaw2qdwajF+Qyzr5D969qnA1
	 F57sxYYphe1aF61wY1pXLayeQtJRUfAtz2BewPMMMc8V6cJNPyXHY6utSzBRvYvhjFUeR
	 iZMJIo2iQgM+Vkqv+E2O14jTD/1/klmGW3GcyXUIdknLsDTdj94FfJ1UxQO8pmA+oDMHM
	 Nn2R+r5SbxmNleK+Rk7A425fKCVb9puegYz4wJaZ/LycAErjjGNBTcG71lTvRrHQOow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797849263;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uV3kxuoH4P5G8nEYohNqe6/6MVdWS7fsiyj2Qoh34SM=;
	b=AK6BDzd8e5OTlyDxLGWwmZ+RmA0yxbGkGrnAav0Fg3JU4vENEuoGKEBfXVWLb5THFtXS
	 iUUyj4yN5d5E7f0zBGRqGcFgKD1MEA7/J/1Kf/UaPoeAd2G8v9Gf3NwA3ev6YrhCvX+F0
	 q7LnyHeKLMKz8FnjgU2qVn3TPoAKrDUinic0XmxK2Lhdw1kmbIkRzp9/mYPwgbqioeAcd
	 Vsms1yWbLkQmo70/EXd1a8sKkz5VHDqmyzdzaCckRfQEVUAKgcWihhimfNFzIENYvsn9x
	 mGgnhFOCSB3opDyAeR8BhH6TngJzq9isEmob9h18i3eV4x9eu4SSCkWFPjnsLBIYTCw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC8881F000DA;
	Mon, 21 Dec 2026 10:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849263;
	bh=uV3kxuoH4P5G8nEYohNqe6/6MVdWS7fsiyj2Qoh34SM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mVf40MAIM5+knugO9R4/RxIyrMDGKWOrh3vYK2uXXmb2EElah3ZWe5sn/4zvfGI4n
	 1ZReCk6cLGLNHJ2kJBhWQAy4yX9xrMzfF3Yp4giaTJofd3jYSMQSShasTzZSXPT2LV
	 0GbqIIITWxS7V6faMNU4XhtMz5WF44DM/3TAxldQGXROmw5Dn4xpM+ZVCZAqUNCfzX
	 MmkRDNvhRvaSXnjsl+InLF8MTHspyM/Zh/P5WEeZJQH90zx77B8blk5OP4uz/VeZLF
	 s9ZiqqjreibUsIq/DebNw1pcsiT9zLUX/mN6iy3UpjxrkbZsyj9RcQLGrGksCrdgT3
	 MauzpLGH2K0Ig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4DEF15618A;
	Mon, 21 Dec 2026 10:34:22 +0000 (UTC)
From: Sihyeon Park via B4 Relay <devnull+me.7xz.dev@kernel.org>
Date: Mon, 21 Dec 2026 19:34:21 +0900
Subject: [PATCH] nvmet: check the TLS PSK identity against the Connect data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-nvmet-psk-identity-fix-v1-1-917fc58ced1d@7xz.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2M0QqDMAxFf0XybKAJKnO/MnyQGmcYdtKWMpH++
 4KP5x7uuSBJVEnwbC6IUjTpNxhQ24Df5vAW1MUY2PFAzISh7JLxSB8TErLmE1f94ej54bueaSU
 Hdj6i2HyHX1Otfz6dAspoAAAA
X-Change-ID: 20261221-nvmet-psk-identity-fix-9c28c4521f10
To: Hannes Reinecke <hare@suse.de>, Christoph Hellwig <hch@lst.de>, 
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, 
 Keith Busch <kbusch@kernel.org>
Cc: Hannes Reinecke <hare@kernel.org>, linux-nvme@lists.infradead.org, 
 Mykola Marzhan <mykola@meshstor.io>, stable@vger.kernel.org, 
 Sihyeon Park <me@7xz.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797849261; l=6193;
 i=me@7xz.dev; s=20261218; h=from:subject:message-id;
 bh=TksTDLAcr8SfC+fM4/A7b6FrV/DdzDINVDqyJjkdWO0=;
 b=WEgRPfUJOQUZIt0Heg8pFsoaDOmnH/4OpI7irpak7wlUo4Rkl3r/wSV/j8W5LWqsueAj4leDJ
 eQ/y0uA8l1eBtAwGcYTqFkba1iUZdDtyithpvWPOyYOX625ZJcpmEiw
X-Developer-Key: i=me@7xz.dev; a=ed25519;
 pk=lYky2gsIcPW+uVpKPuhniUu5fxwShp/FaNs+A+fIzIQ=
X-Endpoint-Received: by B4 Relay for me@7xz.dev/20261218 with auth_id=1924
X-Original-From: Sihyeon Park <me@7xz.dev>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: me@7xz.dev
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sihyeon Park <me@7xz.dev>

The identity of a TLS PSK names the host NQN and the subsystem NQN the
PSK was configured or generated for. nvmet-tcp keeps the key that was
used for the handshake, but nothing checks that it belongs to the host
and the subsystem named in the Connect data. A host holding the PSK of
one allowed host can therefore connect to a subsystem as another
allowed host. Since commit fa2e0f8bbc68 ("nvmet-tcp: support secure
channel concatenation") DH-HMAC-CHAP is skipped on TLS connections, so
a DH-HMAC-CHAP key configured for that other host does not prevent it
either.

Check the PSK identity when allocating a controller and on I/O queue
Connect, and fail the Connect with Invalid Host when it does not name
the host NQN and the subsystem NQN of the Connect data. For the
discovery subsystem only the host NQN is checked, as a host may reach it
with a PSK for another subsystem.

Tested in QEMU on v7.4-rc7 with Linux hosts using configured PSKs on a
port that requires TLS, and with a Linux host using secure channel
concatenation: the hosts connect, do I/O and reach the discovery
controller as before, and a Connect naming a host other than the one in
the PSK identity is rejected, for an I/O subsystem and for discovery.

This was found and fixed with AI assistance.

Fixes: 675b453e0241 ("nvmet-tcp: enable TLS handshake upcall")
Cc: stable@vger.kernel.org
Signed-off-by: Sihyeon Park <me@7xz.dev>
---
This applies on top of "nvmet: tie I/O queues to the admin queue's
authentication" v3:
https://lore.kernel.org/linux-nvme/20261221-nvmet-io-connect-fix-v3-1-eab7be900f15@7xz.dev/
Both change nvmet_execute_io_connect(). A version for mainline alone
is ready if preferred.
---
 drivers/nvme/target/core.c        | 52 +++++++++++++++++++++++++++++++++++++++
 drivers/nvme/target/fabrics-cmd.c |  8 ++++++
 drivers/nvme/target/nvmet.h       |  9 +++++++
 3 files changed, 69 insertions(+)

diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index 52f9048036..3e58181b19 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -1613,10 +1613,47 @@ static void nvmet_fatal_error_handler(struct work_struct *work)
 	ctrl->ops->delete_ctrl(ctrl);
 }
 
+#ifdef CONFIG_NVME_TARGET_TCP_TLS
+/*
+ * The PSK identity of a TLS connection is the description of its key:
+ * "NVMe<version><R|G><hash> <hostnqn> <subsysnqn>", optionally followed by
+ * " <digest>". It names the host and the subsystem the PSK was configured
+ * or generated for. Check that it names the host and the subsystem given in
+ * the Connect data; a NULL subsysnqn only checks the host.
+ */
+bool nvmet_tls_identity_match(struct nvmet_sq *sq, const char *hostnqn,
+			      const char *subsysnqn)
+{
+	const char *id;
+	size_t len;
+
+	if (!sq || !sq->tls_key)
+		return true;
+
+	id = sq->tls_key->description;
+	if (!id || strncmp(id, "NVMe", 4) || strnlen(id, 9) < 9 || id[8] != ' ')
+		return false;
+	id += 9;
+
+	len = strlen(hostnqn);
+	if (strncmp(id, hostnqn, len) || id[len] != ' ')
+		return false;
+	if (!subsysnqn)
+		return true;
+	id += len + 1;
+
+	len = strlen(subsysnqn);
+	if (strncmp(id, subsysnqn, len))
+		return false;
+	return id[len] == '\0' || id[len] == ' ';
+}
+#endif
+
 struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 {
 	struct nvmet_subsys *subsys;
 	struct nvmet_ctrl *ctrl;
+	const char *tls_subsysnqn;
 	u32 kato = args->kato;
 	u8 dhchap_status;
 	int ret;
@@ -1649,6 +1686,21 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 	}
 	up_read(&nvmet_config_sem);
 
+	/*
+	 * A TLS PSK only authenticates the host it was configured or generated
+	 * for. The discovery subsystem may be reached with a PSK for another
+	 * subsystem, so only the host is checked there.
+	 */
+	tls_subsysnqn = nvmet_is_disc_subsys(subsys) ? NULL : args->subsysnqn;
+	if (!nvmet_tls_identity_match(args->sq, args->hostnqn, tls_subsysnqn)) {
+		pr_warn("connect by host %s for subsystem %s: TLS PSK identity does not match\n",
+			args->hostnqn, args->subsysnqn);
+		args->result = IPO_IATTR_CONNECT_DATA(hostnqn);
+		args->status = NVME_SC_CONNECT_INVALID_HOST | NVME_STATUS_DNR;
+		args->error_loc = offsetof(struct nvme_common_command, dptr);
+		goto out_put_subsystem;
+	}
+
 	args->status = NVME_SC_INTERNAL;
 	ctrl = kzalloc_obj(*ctrl);
 	if (!ctrl)
diff --git a/drivers/nvme/target/fabrics-cmd.c b/drivers/nvme/target/fabrics-cmd.c
index 43c13b36bc..4661c7ffa5 100644
--- a/drivers/nvme/target/fabrics-cmd.c
+++ b/drivers/nvme/target/fabrics-cmd.c
@@ -372,6 +372,14 @@ static void nvmet_execute_io_connect(struct nvmet_req *req)
 		goto out;
 	}
 
+	if (!nvmet_tls_identity_match(req->sq, d->hostnqn, d->subsysnqn)) {
+		pr_warn("ctrl %d qid %d: TLS PSK identity does not match\n",
+			ctrl->cntlid, qid);
+		req->cqe->result.u32 = IPO_IATTR_CONNECT_DATA(hostnqn);
+		status = NVME_SC_CONNECT_INVALID_HOST | NVME_STATUS_DNR;
+		goto out_ctrl_put;
+	}
+
 	/*
 	 * The Connect data only names the subsystem, the host NQN and the
 	 * controller ID, none of which is secret. An I/O queue may only join
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index fd4f397c7a..c232ab8e85 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -990,9 +990,18 @@ static inline void nvmet_sq_put_tls_key(struct nvmet_sq *sq)
 		sq->tls_key = NULL;
 	}
 }
+
+bool nvmet_tls_identity_match(struct nvmet_sq *sq, const char *hostnqn,
+			      const char *subsysnqn);
 #else
 static inline key_serial_t nvmet_queue_tls_keyid(struct nvmet_sq *sq) { return 0; }
 static inline void nvmet_sq_put_tls_key(struct nvmet_sq *sq) {}
+static inline bool nvmet_tls_identity_match(struct nvmet_sq *sq,
+					    const char *hostnqn,
+					    const char *subsysnqn)
+{
+	return true;
+}
 #endif
 #ifdef CONFIG_NVME_TARGET_AUTH
 u32 nvmet_auth_send_data_len(struct nvmet_req *req);

---
base-commit: f5514ca8b7236bd7c2ad701205a4cadccfd085ec
change-id: 20261221-nvmet-psk-identity-fix-9c28c4521f10

Best regards,
-- 
Sihyeon Park <me@7xz.dev>



