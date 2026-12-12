Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC54606A336
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 17:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LKFzinyO;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rQPmAoqZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=186m6j07GEgo2qCxn+upgFX0TI0pkRJayDZSGsyP7M8=; b=LKFzinyOtK/X4tOgGdpPik5343
	vTzJop3hC+4yyHVcdW2myra++ZchTzVlh/Aqaz2+ZASPcWXiSY+RfmYzfN7MzdmKr+Yy30DEiZ9Y1
	hV8tWICdD85xL2tXFCsegs8vUlQLW4hgXdZqJMqhUizTMEgs77kJ54Q4f/zvYdZ8RUQ+St1lr7Z4h
	/9M3YXZpOMnjO4Eqv4eYN3A0z6E3Zrlp2aGsJ+oNuR6vk7f/7JSM6CZlid80Tbhcp4kFfEjY5C+7G
	3GYxQG1A3dSWCcK7Lbdvj/IQ3DP4jxvSxmzxnopCKONn1IjJSlWsrbl7JJulXCrSBMvoVHM8pr/Aw
	yuFzxL9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRN6-00000003Nek-3ITV;
	Sat, 12 Dec 2026 17:59:00 +0000
Received: from mail-qv1-xf2a.google.com ([2607:f8b0:4864:20::f2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRN3-00000003NdL-1g5f
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 17:58:59 +0000
Received: by mail-qv1-xf2a.google.com with SMTP id 6a1803df08f44-920fed989b2so16062386d6.2
        for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 09:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797098336; x=1797703136; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=186m6j07GEgo2qCxn+upgFX0TI0pkRJayDZSGsyP7M8=;
        b=rQPmAoqZ5gdpI3uPsKki7P8+SA3oB+7wveWJTLT6bFiUOr1g9CPZTBqdHN7IW17/jf
         NuHvcTplVRfn7DUFfvaEtiM4hZ9mwNiaR90L4WAS3mQw8D5RIP9SpQPtRn6jRPja54lP
         LdGP/vUykg6KAtt5CzXQPnMGTGb/UD67ZZUCQ+6POlokvQI9T3QaACSxibTpRu+00o5E
         UKSLoFODWd+GbRaNWKcEy4Gp9ZvNsVcYeFhQ3RFCQFApE6UVXQadsXRARcAHNdMN7ZpL
         sH7T1H2hxxmzyxUM66DYgBNdTmb2l/w74vUVAlankbaiRKdcqoPPUfYRaC65e0O5CSKK
         0WGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098336; x=1797703136;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=186m6j07GEgo2qCxn+upgFX0TI0pkRJayDZSGsyP7M8=;
        b=w5z0JoNkgAhCxVnf+XPyH+T4w4yAPTNbQVWqY4jkoQL2oNcvejK+3vgfr/7F26lvTE
         EiEeDm67oGDiRKtEVh5FODO+tnqnJE2EgTIEsPwpfbfxVNhkcPN6Bqp78OfQ9y8ANGl7
         Q3Gi3JR12kHsIqFkd/kB3K8IsLOV/2rZy11IsGYLsKk4PM3jPFqJhdeqpfs953JZ4c4g
         Lhku0/R2F+cO1tL7++FAexJ61tRG9nogaeLPXbj6lxNTUS8B90EqhNnGzTj6Oj35Rqi9
         pwU3+Qswm7kf2G5W/+0QgagV2rR1EbhYeCYF2BMXXtZ3dX6ikGZ/68x2XkBcLOEpJ2AK
         xMxw==
X-Forwarded-Encrypted: i=1; AL+hErFlFoKNdN4z5NfQMcJa9veyNPwnKqxinC3jn+atL4M3MTbNb5DDlI0l1Jn2Th00oG8cyf3EW2XQ50TM@lists.infradead.org
X-Gm-Message-State: AB4q+uFeEGGzn71FqejPGCJAxg7WuKWPgkWtCvMQjg+/hAeccnSDhrTC
	hs0izk9s5isWDBX8HKGTPymcVm1f0GBCPib50Vl125rcq1mfdzczctWDTED0Aywjg9o=
X-Gm-Gg: AZFdTZfqXEQiTtLrzhl9o3m5qbQ885s3jtv3hyEPvlkxrWOsNri9wRXNIXWtOFeeoQ2
	zBURo/KaGH3Z06qW77ZnnP7o4+gK/lhire8UzqG/ohqhip3vrex+G2mLvM64zt56dLD4m+jizfF
	KycunkgCpvBJ+I84Jq7xV/X4PYv1FRZXjQEagG4ltcb8ML1jSD1fg+cScr7nXJBtHgSaXBA5dK+
	eOU7dJSz9WYl3fnmwo3ocIgOfhlqHVhCdLzhXGC5RkzfKl9GEy8uqRVNOnZpaMTWTZScsjdBsGR
	oLyxIvjR6lBilLHMMj5anmswawR+DrXJw1CILyUhQlToReSLN2jVQdGuWn1Lwhn1UxBg0skcLUE
	9OyzO5sf8xD1ClH9YDfCxJAnbjA54Ycw4/OQn2MzhLwZfVhDhjh5Qcr0j0Uk868666lpw/YIksf
	Rv+S/s2Rkjfu0OpOQX+HACqQeefKbvx102o7ycNziOWe1nEqoYC0R+XTOi4oIBK0viHgIHO+5id
	dqmhyhgIHbsTnHIYSlgRcrZDzF5XMoF5iiqR+5D//TXZN+mk1DLLGS4mBMfhTCX1DeC8JX3A+pQ
	JiIsDgMUcZ1+Q62ndWx/DdpCEsLDJGLuv46AbTBBPNjRPm1iwwzFxlJK8pcalhlRmGpiHSaEGzg
	wF7g=
X-Received: by 2002:a05:6214:4012:b0:921:d088:1380 with SMTP id 6a1803df08f44-923f5e051b0mr37361696d6.17.1797098336006;
        Sat, 12 Dec 2026 09:58:56 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3ee27d6sm48943346d6.31.2026.12.12.09.58.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 09:58:55 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Hannes Reinecke <hare@suse.de>,
	Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] nvmet: reject TCP ports with TREQ required and no TLS
Date: Sat, 12 Dec 2026 12:58:54 -0500
Message-ID: <20261212175854.36801-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_095857_613840_45084231 
X-CRM114-Status: GOOD (  12.02  )
X-Spam-Score: -1.9 (-)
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

It's possible for a TCP port's configuration to have TREQ set to
required and SECTYPE set to none. nvmet_enable_port() accepts this
configuration, leaving the port accepting plaintext connections even
though discovery tells hosts that they need to use TLS. Have
nvmet_enable_port() return -EINVAL if a TCP port requires TLS but
doesn't have TLS 1.3 configured.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: eb398812bd04 ("nvmet: Set 'TREQ' to 'required' when TLS is enabled")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: Move the check after the request_module() block so a concurrent
addr_trtype write can't get past it (reported by Sashiko AI review).
v1: https://lore.kernel.org/all/20261212032433.8960-1-bugs@stellman-greene.com/

Tested on nvme-7.5 23d20e47c809: with a private 3-second delay, a
concurrent addr_trtype write got past v1's check; v2 refused the link.

A reproducer is available on request.

 Documentation/ABI/stable/configfs-nvmet | 3 ++-
 drivers/nvme/target/core.c              | 7 +++++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/stable/configfs-nvmet b/Documentation/ABI/stable/configfs-nvmet
index 36b587404ee7..6c2aeebbb9c3 100644
--- a/Documentation/ABI/stable/configfs-nvmet
+++ b/Documentation/ABI/stable/configfs-nvmet
@@ -26,7 +26,8 @@ Description:
 		addr_treq: Shows or sets the transport security requirements.
 		Accepted values: "not specified", "required",
 		"not required". For TCP with TLS1.3, "not specified" is
-		rejected.
+		rejected. A TCP port with "required" needs TLS1.3 to be
+		enabled.
 
 		All attributes require the port to be disabled before
 		modification.
diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index 4a8c1b989f5b..69f9037adea0 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -336,6 +336,13 @@ int nvmet_enable_port(struct nvmet_port *port)
 		}
 	}
 
+	if (port->disc_addr.trtype == NVMF_TRTYPE_TCP &&
+	    nvmet_port_secure_channel_required(port) &&
+	    port->disc_addr.tsas.tcp.sectype != NVMF_TCP_SECTYPE_TLS13) {
+		pr_err("TCP port with treq 'required' needs TLS 1.3\n");
+		return -EINVAL;
+	}
+
 	if (!try_module_get(ops->owner))
 		return -EINVAL;
 
-- 
2.53.0


