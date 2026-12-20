Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60463606A31A
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 14:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ET/LHisw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=p+nO80ju;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z7vwx2yv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yY2I7ZK6j/lnz1kzFTdUbz0/UT6efIrx5ej3/czhGow=; b=ET/LHisw4jdIHwZmeRsIjg3HI/
	qzmx/9qLWctkjZ81YpzE6vphKXymbjr6wuyxm0F2M7XAGv9QxhyL8WaJNj5sX20uCfFc1RkGpoJnD
	5yoZzUT6BDQuPODknbD2ibnLOXAg8jpjEJunJrhQ9i3M8K82+T8WvtMOorQCuG/C7vE6cgT9MTV0M
	48bzr0n8ewtgq2fqYTtWtiIOXDezzMigodYCgex0N4cRsbIKDvWbsujNz32luOUmto7oGUcOyHvKF
	r+pndaycwIL+MU4yXFb25dWnHouHup8lggBbLTrT41qoD+KRdHUIn+QZqoCroxiNF5HGnjs6qmkaj
	jySQy1zQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHnr-00000006JYz-0BrX;
	Sun, 20 Dec 2026 14:22:23 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHnp-00000006JX9-3Gat
	for linux-nvme@bombadil.infradead.org;
	Sun, 20 Dec 2026 14:22:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=yY2I7ZK6j/lnz1kzFTdUbz0/UT6efIrx5ej3/czhGow=; b=p+nO80juyqLWzNvQf+4i2MwV10
	JDdJFd+zA9nbCxBJy4p3lFDnpPZR4PejZwVqmymKqvTeQePh80pzWbbRPwmiLfpolSg756DADAEKs
	8FNPXzfIM5ja4vOox+kp3qObfgwkyb2lRawX6g6Dx+VkaoYA6lbKEqz3ops6hBtjM8eWRMz5PjbtK
	nGaKieHMeG+jwypNTensR0T7lpAJ1webK58XdT457Wip89bAsi9sl5c9UBp/o7V9lAqear2/vSUTa
	To9kDklCk8XYhln2QAjcmgbIY0hV0y/CiCtF7ihbwxKElUvH5SHh1subFqq577/avxWFSWeqbF19G
	uM7vQTFg==;
Received: from mail-qv1-xf29.google.com ([2607:f8b0:4864:20::f29])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHnl-00000009sO9-14HU
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 14:22:19 +0000
Received: by mail-qv1-xf29.google.com with SMTP id 6a1803df08f44-9243be03094so28482276d6.1
        for <linux-nvme@lists.infradead.org>; Sun, 20 Dec 2026 06:22:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797776534; x=1798381334; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yY2I7ZK6j/lnz1kzFTdUbz0/UT6efIrx5ej3/czhGow=;
        b=Z7vwx2yvCL0ZxJoaRqC11R4IFSNz9gKDwBKt4T8Rt2/4RxcZ95m72kjVYUlJ7d/24m
         S8lx2eygLfjZyUA6/Y0nGNGAQvrutvUDwxedWiMKESir2KdJ/3PW3lhk4g/LJa7YY/wK
         fU+OEdWr6fFXHh9Df48e7JZ6km09EC0Qx4rGmbbiDVPDBqRuscMAFSoKPhPpL3l7Lwsn
         YIeKdKthHfM12LtSyTWdI/lV+zUn1ikMORzwa00u3nX2bJZgpRFZsdUwIs/KOJiJAPmM
         jkLMybU51RuzyB/6khmMgi1LOHvB+NDWafQg9IimuV8kzamwUKN1YBT8xIcCUaU5XA5m
         kMKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776534; x=1798381334;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yY2I7ZK6j/lnz1kzFTdUbz0/UT6efIrx5ej3/czhGow=;
        b=XFMS7rWQmppin60UHj8dAQz2y9deby+IGeKWvQmpa02UxMkx/rBSdQknjAJvoxM9MZ
         Jbki5ZrfnIrdrk/+l7Lhp3iZHfNGIMZG+lam1K9JrVaRYVFVxpX3Nmyx+Q5OrVgxFswM
         b/RziKssDcj22tfAm38qy0LfMjs9GaOz/52BVSnpv4HCHMOccGv0hXC5DouMwiiZ6xBP
         mGQabtgZWeul7cNrtMKVjqzN2A4GVANFfQkdLYjBYUudQl12KeG6LueLsuUFFl6n762g
         5TG3Z2vuyYJeN5amFPi7KLBcZNQFHdRLTxsrHdFGG5yrvQkpVFT36pu0G6lMyIVAdqox
         NDHA==
X-Forwarded-Encrypted: i=1; AL+hErEdkbMU/f0uTp6EsaXcUWToPk02QkLoPNDjKd6dKRl5TaPG1E6s+mFuQ5hBHxyZv4RUXp/9YJg1Eg5Z@lists.infradead.org
X-Gm-Message-State: AB4q+uHso5u1ZU/TtpC1NaMEFbjRDdRL/4RIcacb5pOT/eUqSPDxtNYJ
	1c/cmouIiPmdypqSPp4Cj8zF7A0Ip58LqGQp4HxF/JIyBPlF9LOzfgFgmiQAJ5SvZhE=
X-Gm-Gg: AZFdTZdfd7GW5N5G9FjTUC5XX/r7K3/0zKojBxUJmca4Jqz9ahTQkZ5M93vppbP6hFm
	HHbPA7JoNHleakK9mjo8aCjwQnKocKCvPjYAHeTVJexkdGxP0TpXJklAxsTmWPY3RjDKMfkDPwa
	YEe6KAsIDDfsBQ4PyioObRNtbpJXcf/7rcFlOOrFTo2/HjVtXmNv1itCyWiLtYC+tzev5VhrPU/
	jbfPxJsWiGGjaRw1bGu5IH7rjPQSgcZ71CY4B/w4GuzP1Ket7RELXg+HPdYtRwldRbFk/MUJGhw
	mD2jY0JDEZ2D62QgJ1Xv9vHhIwR7CZ+vLtJK3W1JA1yZVPJ3QIOsQ8QOzBmlIc83nf6HMcFDJto
	l42br9ephMg4Vqmi54buLW6KzJa+QZ/+VPj6Aafq+0r53pJrJ6sEXuf/kKn8ALI9WkZF+QwB1tq
	Nf9cu4y51v0RQKhsnvpx0cOn4Cw9pi092qJTjyXHOlvYZGGl3kLJygTF53mKKZXnRREfqjZsJ6T
	2+OPzzrrdufGNmEOOdcPGwtYJ1JOtqb2JFEcSKqXHGrfeDPQrd9TeVFb8pfh/E6p9II6+ipYJd9
	yYU0tbWIeA5s19ALGD9SWtKuXQteLNpHI/PSwP91x8eCH/4HIq4cqgQ08yDmRogrbiCPI2W/wWZ
	FFSPjuR09qNfSCctUmHZIFmSo1lZXlN6NckRvGk7787adSw==
X-Received: by 2002:a05:6214:1254:b0:923:be93:1905 with SMTP id 6a1803df08f44-9246eb98d5cmr83741006d6.18.1797776534127;
        Sun, 20 Dec 2026 06:22:14 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:ec24:7c0c:7828:2fe9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef40781sm33582236d6.38.2026.12.20.06.22.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 06:22:13 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Hannes Reinecke <hare@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme-keyring: anchor the TLS PSK identity match
Date: Sun, 20 Dec 2026 09:22:13 -0500
Message-ID: <20261220142213.17729-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_142217_462532_0E7926D8 
X-CRM114-Status: GOOD (  14.15  )
X-Spam-Score: 0.0 (/)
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrew Stellman <astellman@stellman-greene.com>

nvme_tls_psk_match() compares only the first strlen(match_id) bytes of
the key description. This allows nvme_tls_psk_default() to return a key
for subsystem NQN "X-two" when looking for "X". Require the match to be
followed by either the end of the description or a space.

The issue was found by Claude Opus 5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with Claude Sonnet 5.5; I wrote this changelog.

Fixes: 79559c753324 ("nvme-keyring: restrict match length for version '1' identifiers")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline f9a8dc781b30 in arm64 QEMU with KASAN, as root: with
keys for "subsys" and "subsys-two", a test module's lookup for "subsys"
returned the "subsys-two" key before the patch and the "subsys" key after.
A reproducer is available on request.

 drivers/nvme/common/keyring.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
index 87cb51e1f5a7..ee9c5d5e1ad4 100644
--- a/drivers/nvme/common/keyring.c
+++ b/drivers/nvme/common/keyring.c
@@ -66,7 +66,14 @@ static bool nvme_tls_psk_match(const struct key *key,
 	match_len = strlen(match_id);
 	pr_debug("%s: match '%s' '%s' len %zd\n",
 		 __func__, match_id, key->description, match_len);
-	return !memcmp(key->description, match_id, match_len);
+	if (memcmp(key->description, match_id, match_len))
+		return false;
+	/*
+	 * A version 1 identity continues with " <digest>"; anything else
+	 * after the match is a different NQN that merely starts the same way.
+	 */
+	return key->description[match_len] == '\0' ||
+	       key->description[match_len] == ' ';
 }
 
 static int nvme_tls_psk_match_preparse(struct key_match_data *match_data)
-- 
2.53.0


