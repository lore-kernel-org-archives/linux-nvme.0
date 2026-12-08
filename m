Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB50B606A330
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YKqdBM8S;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVhxmR0c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HyS1MdzjkU0Z2VehwgR/i/55aV+GEV9XwWrFs0WXahg=; b=YKqdBM8SNRNuG5
	Ea528xSVevm03TC4962rgm1L3V/FeEltIBXTeTk7dnaHVONFVrCmjIJueHdlCvLeiXNLNP/Kr0FCO
	dSrMm55cA9+TB+eUU3EXFmKFNOB7QyqBOL2POxtoM/7e2slS8Nj+bHq9jPiiFdMEQw9tdDTE4i3m/
	1wzAoE3dgj+akAduZ9TnEZbvLfuVuapg7TFcnHMEdT1cT2Qsagi177+6Eqr4cFayeuP5xe8sd8pYq
	YvdUMniNOBLsk3j0Rqc1m9cyUuq479C6+XUW//bixs1tPNw5ZPik5Z5Gl1bVzAtql8N/lA3VIZEZC
	vlY/C1In09a9NRlGpXGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauD6-00000008vqu-1Phy;
	Tue, 08 Dec 2026 12:22:22 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauD5-00000008vpv-39WU
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:22:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 32F856256A;
	Tue,  8 Dec 2026 12:22:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 183E41F00A06;
	Tue,  8 Dec 2026 12:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732538;
	bh=HyS1MdzjkU0Z2VehwgR/i/55aV+GEV9XwWrFs0WXahg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NVhxmR0cDG4hB5VKctUVplsTvJ9xITxaGsu2TeJOIJukRucPPqG5xLWooqzDYTxi8
	 wjL0xpw1U62tuNNS6JR4wGDoS5+7ljn3ZURZEzATy3qvkfn0EHxt1AdJ8qcaVX+KUO
	 IeFpXPRYC31mefrdSFl+jF8oXPD1oLf1rZ40A8kV/h+zxX6kM0c+bLcjx99y0liYDR
	 fJK4IDDsimbWs7HJAhtgNH5ogVIoJ3/ESTLkeTq9BDD6NjSO+/99RpfEwaRBUqTqu5
	 1f04Bu9nqhp2hXTrYlxENzsFIoiAmKroe7Suj8/6FlN6rLaofKwzumusimlxi6UEKS
	 uSNYcsxVGXW8Q==
From: Hannes Reinecke <hare@kernel.org>
Date: Tue, 08 Dec 2026 13:21:15 +0100
Subject: [PATCH v8 13/15] nvme-fabrics: allow to pass in keyring by name
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-dhchap-keyring-v4-v8-13-78b559207d47@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796732478; l=4526;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=JFnqkqsCl9OHbV1y1VIHS7BoKzhylJxpBAVWdSjJTX8=;
 b=FOd0JxrEegbGPGfclYU4Sigpmzc6ddW+aP2V2GWIVMChNcvo2WS7d1kYzk6/38dtcJx4DdlOz
 wv2ZdowqD8WDEEOmWeWervXnsRudQIdNA39uzAF08TaaimAMK0sQvWz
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

The current interface of passing in keyrings by serial number is very
impractical for configuration scripts, as the serial number is not
persistent across reboots, and so any configuration files will need
to be adjusted.
This patch allows to specify the keyring by name in addition to
the serial number to simplify configuration file handling and makes
it depend on NVME_KEYRING as this solely depending on the keyring..

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/common/keyring.c | 15 +++++++++++++++
 drivers/nvme/host/fabrics.c   | 43 +++++++++++++++++++++++++++++++++++++------
 include/linux/nvme-keyring.h  |  5 +++++
 3 files changed, 57 insertions(+), 6 deletions(-)

diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
index 7b6d6bb0c18e96469a5b58d24c355d3c587e8852..e1d55eec5107eee36c5f13c4fd7a380fa3621f2d 100644
--- a/drivers/nvme/common/keyring.c
+++ b/drivers/nvme/common/keyring.c
@@ -216,6 +216,21 @@ struct key *nvme_dhchap_psk_create(const char *data, size_t data_len)
 }
 EXPORT_SYMBOL_GPL(nvme_dhchap_psk_create);
 
+int nvme_validate_keyring(struct key *key)
+{
+	int ret;
+
+	if (!key)
+		return -ENOKEY;
+	down_read(&key->sem);
+	ret = key_validate(key);
+	if (!ret && key->type != &key_type_keyring)
+		ret = -EKEYREJECTED;
+	up_read(&key->sem);
+	return ret;
+}
+EXPORT_SYMBOL_GPL(nvme_validate_keyring);
+
 static int __init nvme_keyring_init(void)
 {
 	nvme_keyring = keyring_alloc(".nvme",
diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
index 0dd7e5fd0711eb7dda02c99d1420975d1f48f858..a7023c429718b5b540b2c6b27bab4d82ffc86039 100644
--- a/drivers/nvme/host/fabrics.c
+++ b/drivers/nvme/host/fabrics.c
@@ -684,6 +684,24 @@ static struct key *nvmf_parse_key(int key_id)
 	return key;
 }
 
+#if IS_ENABLED(CONFIG_NVME_KEYRING)
+static struct key *nvmf_parse_keyring(int keyring_id)
+{
+	struct key *key;
+	int ret;
+
+	key = key_lookup(keyring_id);
+	if (IS_ERR(key))
+		return ERR_CAST(key);
+	ret = nvme_validate_keyring(key);
+	if (ret) {
+		key_put(key);
+		return ERR_PTR(ret);
+	}
+	return key;
+}
+#endif
+
 static const match_table_t opt_tokens = {
 	{ NVMF_OPT_TRANSPORT,		"transport=%s"		},
 	{ NVMF_OPT_TRADDR,		"traddr=%s"		},
@@ -705,8 +723,10 @@ static const match_table_t opt_tokens = {
 	{ NVMF_OPT_NR_WRITE_QUEUES,	"nr_write_queues=%d"	},
 	{ NVMF_OPT_NR_POLL_QUEUES,	"nr_poll_queues=%d"	},
 	{ NVMF_OPT_TOS,			"tos=%d"		},
+#if IS_ENABLED(CONFIG_NVME_KEYRING)
+	{ NVMF_OPT_KEYRING,		"keyring=%s"		},
+#endif
 #ifdef CONFIG_NVME_TCP_TLS
-	{ NVMF_OPT_KEYRING,		"keyring=%d"		},
 	{ NVMF_OPT_TLS_KEY,		"tls_key=%d"		},
 #endif
 	{ NVMF_OPT_FAIL_FAST_TMO,	"fast_io_fail_tmo=%d"	},
@@ -1001,17 +1021,28 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 			opts->tos = token;
 			break;
 		case NVMF_OPT_KEYRING:
-			if (match_int(args, &key_id) || key_id <= 0) {
-				ret = -EINVAL;
+#if IS_ENABLED(CONFIG_NVME_KEYRING)
+			p = match_strdup(args);
+			if (!p) {
+				ret = -ENOMEM;
 				goto out;
 			}
-			key = nvmf_parse_key(key_id);
+			key = request_key(&key_type_keyring, p, NULL);
+			kfree(p);
 			if (IS_ERR(key)) {
-				ret = PTR_ERR(key);
-				goto out;
+				if (match_int(args, &key_id) || key_id <= 0) {
+					ret = -EINVAL;
+					goto out;
+				}
+				key = nvmf_parse_keyring(key_id);
+				if (IS_ERR(key)) {
+					ret = PTR_ERR(key);
+					goto out;
+				}
 			}
 			key_put(opts->keyring);
 			opts->keyring = key;
+#endif
 			break;
 		case NVMF_OPT_TLS_KEY:
 			if (match_int(args, &key_id) || key_id <= 0) {
diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
index caf652af13e693e20fee254ec5151806ce43098b..6d13a171c40740284c8d735a50fe32e7d6ab33ad 100644
--- a/include/linux/nvme-keyring.h
+++ b/include/linux/nvme-keyring.h
@@ -54,6 +54,7 @@ key_serial_t nvme_tls_psk_default(struct key *keyring,
 key_serial_t nvme_keyring_id(void);
 
 struct key *nvme_dhchap_psk_create(const char *data, size_t data_len);
+int nvme_validate_keyring(struct key *key);
 
 #else
 static inline struct key *nvme_tls_psk_refresh(struct key *keyring,
@@ -76,5 +77,9 @@ static inline struct key *nvme_dhchap_psk_create(const char *data,
 {
 	return ERR_PTR(-EOPNOTSUPP);
 }
+static inline int nvme_validate_keyring(struct key *key)
+{
+	return -EOPNOTSUPP;
+}
 #endif /* !CONFIG_NVME_KEYRING */
 #endif /* _NVME_KEYRING_H */

-- 
2.51.0


