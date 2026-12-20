Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2461606A31A
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 09:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C/KtjpBa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHlW1Wbx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vMt0BMvRXeffuWdm0p51AnhFfk6gU9peyPvUC3vwYgM=; b=C/KtjpBaYsNvJp6sy1zAKDccUS
	XrOeH/WGooRF/8OgWZKfZrdhKPLJY9jHpuuYrbn4L9T2/ghVBWp/2mIdUPzuTfuy4EQnodONnEHsD
	vOc2lce3qY+/pd/IWzW/1Xr9ApPGsoIgl2LBqyM90pqA8yhU7AepoCpa8SpKXx5EiHR8HBiOXnGb5
	h7lQFUpor0L9yCsVIDO9GHlGjYBwZuV045/OcY78/AeVH0VR7erEJPcpToFWLX/I3clAyQ5Cmzz1Y
	eprs/0IkUuotYQkI/bsQVkECFOsneZE6EsR0JGJxxXdLieJyb5O0Xv9j50JQGiPeAfd7KQ9aUn+RX
	hhvxOg2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDM6-00000005wq9-2OlD;
	Sun, 20 Dec 2026 09:37:26 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDM3-00000005wpm-0bS0
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 09:37:24 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-ce420ef6a49so349982a12.0
        for <linux-nvme@lists.infradead.org>; Sun, 20 Dec 2026 01:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797759442; x=1798364242; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vMt0BMvRXeffuWdm0p51AnhFfk6gU9peyPvUC3vwYgM=;
        b=iHlW1Wbxr62TgMzLpJeVjwgeyxewmNRz3uW18mry42H3E9M1HvWC7c3iM+92/an0Cg
         8JAXYrtral5jHCj/IUsAEoJfv3kY13OiP0UZOL9DwlTkzMQYOZ/hmA1/AOO8i9gvSQ+Q
         yei24C4e33GZbvTJY6+obrgJ1FcoRIrxzGAmk1NMIXvzz7nPDrho3YmoCjYiTYAKfFty
         QkcP7EHHCskBCCxh0akAzVwPacrWT0ZMV1MzXzQkQ8PvwPvXxAlMfxiqQjUhdYNU0txW
         P57FV0SjtroN2nNbW1XcRG5QiUD+HCIP9F1IeHId0MDsfa2RlKTb3JhZLtS4aHQuNOMU
         Gngg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797759442; x=1798364242;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vMt0BMvRXeffuWdm0p51AnhFfk6gU9peyPvUC3vwYgM=;
        b=kb/Scl7WfMHKgBnjN04IrAimthno7ux21KhYwY61VzeYaMbIogqRaZst8ChZ0ggkC+
         KRjNn3W5bO8oDOLdYIvPRtTZhdf+SeYG8bABsbo76UDR5KQ8Cv43x5Ci3g+t3XwZRdT7
         F7/mL5ytd9pZJEE0I364LGHjKqLgN/RAki4KhM5qp+KX9Pkun4cEHG2jBgY4CShZA77T
         boFlYGuPoPh46erHlJ1YhMQAPYGAyx6PKnieJgZcOO3v7+qMWsKXU7TMjPk/Xvk+/zl6
         Kq58VR+TdgDwqQnwr/X/M7UvMMjBe36XsIfsDiR0SfsXpJTm97dZQHqEmUtw543/YZ1N
         CJ4Q==
X-Forwarded-Encrypted: i=1; AL+hErE/8KPxoCsGSBC3whShCHohSsp6+CMapjeGO4Fq2FOs0I8ukXyqlvqQVqzNnnEQTMIEBhzlKkCse1g0@lists.infradead.org
X-Gm-Message-State: AB4q+uHtHAspbR+V+epRCGNEedY2t6Sa57SMNvxO1Ws7reSDUnjH5SYz
	TbqPt2F5d3MUk6Ccoc2CAf9sK1iG2C9RGKurfyDz5kH32Hkmm4vSdvPm
X-Gm-Gg: AZFdTZe4RK6IcIr57K3VH2HM4ecoAd9Kwvtou1PVRLtOR1MWB7ivmQUnBgH9nQN80xc
	vuad2fEEvLSEpv/gHR3gQ/qDdxKl9pq4eP5KfRFY27RtW15RCGAbupgASyE5S5Dc1j1KIXM7RTM
	zRIui6V1OXXOLhy8dMoYk+vkBNZSXLmYEb57Nj7nvmrkq0dJZ6ed3jvyQQc+fKPPUAofD4+2MzS
	5jYcr5beCV8eWZNPdvL38sZnxNjn12mC/9yENVtzl//BYJw5Ig8lPQkGTTvdsIiVl/u3sB0jVDE
	fUHm+drSWC8n+0m95+bqKYgYmhOWDrtZgHps1HT8zuiBY4sNXQIKsZXjXmK+bR/0kFqJLjhWDf7
	5mkdkimafYExYJjcyxR5i6AKVhFtF+XN59twKMATtVKr4+InA2rgo6c3puHl/OnDmx9ee40wIKb
	GeZAE30VWctDLiErkiTIzDD+ukT5R8s3JkzCnwlGpu9wBnZzVC16PkqZecz3XVICEvTi2qq2lYU
	85O78ieRGHydkKyH54NmO/NOHZILQQ3PCmnAzUUk/1jGW3qgENesk52GPKlkQZgxlhacjwa5CS2
	U4nvPaxjMiamzWDLhOGsdaz15xDXFYY+WaF2IbcSbuwbD4PzSX+0zgoWm5iTfVYUwMLJ1gIBDzw
	GWSJnYMdYD45oOwDIAUM=
X-Received: by 2002:a05:6a20:7483:b0:424:f94b:5067 with SMTP id adf61e73a8af0-42cb6caf817mr2693278637.26.1797759441812;
        Sun, 20 Dec 2026 01:37:21 -0800 (PST)
Received: from localhost.localdomain ([2405:1202:e10d:a400:c9d5:6084:9df9:1183])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm3039293a12.24.2026.12.20.01.37.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 01:37:21 -0800 (PST)
From: Haruki Maekawa <mahaerukakiwa@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Hannes Reinecke <hare@suse.de>,
	linux-nvme@lists.infradead.org,
	Nathan Chancellor <nathan@kernel.org>,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	llvm@lists.linux.dev
Subject: [PATCH] nvme-auth: Mark the TLS PSK derivation label as nonstring
Date: Sun, 20 Dec 2026 18:32:30 +0900
Message-ID: <20261220093230.30342-1-mahaerukakiwa@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_013723_279723_2A787BF8 
X-CRM114-Status: GOOD (  11.85  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The HKDF-Expand-Label label in nvme_auth_derive_tls_psk() is copied
into the HMAC input with sizeof(label), so it is intentionally stored
without a terminating NUL. With -Wunterminated-string-initialization
enabled (GCC 15+, Clang 21+), GCC reports:

  drivers/nvme/common/auth.c:697:39: warning: initializer-string for array of 'char' truncates NUL terminator but destination lacks 'nonstring' attribute (19 chars into 18 available) [-Wunterminated-string-initialization]

Annotate the array with __nonstring to document this and silence the
warning. No functional change.

This addresses one of the remaining warnings tracked by KSPP #385 ahead
of enabling -Wunterminated-string-initialization kernel-wide.

The change and this changelog were drafted with an AI coding assistant
(Claude Opus 5.5) and reviewed by the submitter. Compiled the affected
object with GCC 16.2 using allmodconfig for arm64, x86_64 and arm; no
Clang kernel build was performed.

Link: https://github.com/KSPP/linux/issues/379
Link: https://github.com/KSPP/linux/issues/385
Signed-off-by: Haruki Maekawa <mahaerukakiwa@gmail.com>
---
 drivers/nvme/common/auth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
index 1fdc4e4ed..ff0385a7b 100644
--- a/drivers/nvme/common/auth.c
+++ b/drivers/nvme/common/auth.c
@@ -694,7 +694,7 @@ int nvme_auth_derive_tls_psk(int hmac_id, const u8 *psk, size_t psk_len,
 			     const char *psk_digest, u8 **ret_psk)
 {
 	static const u8 default_salt[NVME_AUTH_MAX_DIGEST_SIZE];
-	static const char label[18] = "tls13 nvme-tls-psk";
+	static const char label[18] __nonstring = "tls13 nvme-tls-psk";
 	u8 prk[NVME_AUTH_MAX_DIGEST_SIZE];
 	size_t hash_len, ctx_len;
 	u8 *hmac_data = NULL, *tls_key;
-- 
2.55.0


