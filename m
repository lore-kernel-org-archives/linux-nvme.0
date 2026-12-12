Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C0A606A31D
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 03:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i04rADP3;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jMLX0bN5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rUTMp2VPyXZcC4HsHcL3idf76GVwr1ERpCx4OKIEbAk=; b=i04rADP3w1czjghJ9ylqd2Eohu
	8/+FuGMUjQzVx5iPv5o2TdXwv5VOIx/kpWWW4fURz1rFH4lSWehO0n5S3wdLsGWQnHjN4GBHYiyF4
	6daUcqQGZOYsfb6q9weJg1/EnRTRlmgITydUuhYRsb8vcXG394bOExSndTRD3WCDn5uTYGV0A4uaE
	NwrxrSa5qFhZGmtG4LwCe7M1Ji4vwBQbIRlTg8tEXRtFnh4aPp5oUmK7NIPqh0SDLpvxB47R+s/9w
	ht1lxpRrRTy5EWOmk9KSg7/r0Qy4ceHTpY3lHmPHO63RoRIa++REoulO5FRkdNfFEdfZtbwyTOPnv
	ERhtQ2pQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDiy-00000002ORO-0YtR;
	Sat, 12 Dec 2026 03:24:40 +0000
Received: from mail-qt1-x834.google.com ([2607:f8b0:4864:20::834])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDiu-00000002ONR-0iCB
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 03:24:38 +0000
Received: by mail-qt1-x834.google.com with SMTP id d75a77b69052e-5364042eecfso21050401cf.2
        for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 19:24:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797045875; x=1797650675; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rUTMp2VPyXZcC4HsHcL3idf76GVwr1ERpCx4OKIEbAk=;
        b=jMLX0bN5cBc4OioFdx12juZWEaVpfs+Kukf2ECu2oTbxT9OTSrD/eEJiPzr9aKgivN
         I6wsfv8Wqqv7T780dOLMTnEp4am0LO2cwNJPnkt2DCAMI7fVBUNhDdvHJe3EC0SDPGvb
         7Et6giJkrXRevanMIhsxozZerXk+DJCABgO3HaztLmAma7zBpf3JIoVTzZCz4LVWVIpx
         Ir5VCowsKsdXsIbGi1jd1TK8/Cf7T0ZTy1vFe5clerTYvZoAXYdd3/numuveWpJdQW7W
         x7fbxqbV0fgg0f/lVkW3C0pcALxycwa3bZTghxHmkRUJeTSpAK+WLtYUlrFspNg2Uz2B
         dD5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797045875; x=1797650675;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rUTMp2VPyXZcC4HsHcL3idf76GVwr1ERpCx4OKIEbAk=;
        b=oEXOZpBOPBv0zFwe2Qlx1LVhvWQ0K5x9zCRRE/xlVdnWBOtFKOZdXsDAJQniyqKXYN
         ZmQIZn6csem+LJK6Z8as0Bns5ScmmXbwYEYP31Y0Foqz+augY9OjDICe4Qq0xa6kQc0q
         3ZQjY7b8It0t6MlbATO+wiN8RzgsvO+Lpzx4x3J6W78Ls4KGoIcyWjHZcHsd0HfoSB4X
         Qt7F+W92+vDzi9i72SAAp3kJBG6GTq0feGeppVusntC9JliWQcOfeCWgFlWsY4VDO9Y5
         3kT84knY3bjFixQBbf8Up1RNobsMgFNw+NAfAsawOjsFjZD/ETDYsrDTdSN2/pryU/FE
         fVIA==
X-Forwarded-Encrypted: i=1; AL+hErGTtDbDGd33ArTG045C6hzC/SHXshIrsFfE4o6k9rkhX7BsI9Cm/oSa4ufpaZ2CyE4z9jbqIOpWKQ0s@lists.infradead.org
X-Gm-Message-State: APuU4Z9h+xa8JUkYTgh9sZrvCOEMf5K8WZeAar9hwAC5/Jh7KYvurwEk
	ojIFo6uTwvUoyaJa32QPXtX1WpzNGEDT378R5uNFCA43KrdiG3ifS4kp1C8cBK5ZY6U=
X-Gm-Gg: AZFdTZcr03c9i3JdmlePb9aapa+pPMGc2N6VwGupaNiR4QlAWmzxOB0+AUe8Tkc+2qC
	ZZ7LSVPe8x9T/iyx7o5IR1+K+rM+BUQOqyDfD+pOHAdeIHHt3WOgDGX30A8rQgy33AB27jjyl07
	u9lwuIW2NyF84A3IC5utOk4SciWc2TNL+ybcFB+Hvqf40IlL9lmfKogRxQG5bTXfA3dvB/atqpw
	Y8u8jIdPHPNK7NpBafES/w6cF9X49GCneIHsIANZTmBgWYjfodx5W2WTM82SteVGwLU+jjmcW4O
	0zfFzLoiMITv7TQo8mfwnXleyBbyc1OZkQwkjQPRnLgxtMOnC7zp7x945cK6U5e17ZVXlqDjS1V
	79bXof/M6auRIGNLfCwnhFNrg61y8ndZAarv0anki63i0rxcizm2y8Qg1A5zax1Qr9HZnYYUsAI
	TIsbMWfhzf7+2vvypSccC4LsOoDRVpEdeD1mb+hASMynj4RcnS0EIeSqMwGdnXLNfM01Lbo3aTB
	CLY84pZXqUEMCAHGIcL2MC5t6O3rh5B7ZJoxN9pX5ULJz9q6GJt12u/SyW88J4O66jhhNqNpUOc
	l5lrYZhx5/xbShRc4PY9VQ1RE27juLF1QmmjwlWxXkC7X25Sl85O3RGz3Nz8t3BnX9tTE5fP6A3
	98w==
X-Received: by 2002:ac8:598d:0:b0:55e:2a9b:1f3c with SMTP id d75a77b69052e-55ea9d722a3mr4305561cf.23.1797045874924;
        Fri, 11 Dec 2026 19:24:34 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:dd5e:58b9:ee7a:d349])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a776d2esm29725191cf.20.2026.12.11.19.24.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 19:24:34 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Hannes Reinecke <hare@suse.de>,
	Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: reject TCP ports with TREQ required and no TLS
Date: Fri, 11 Dec 2026 22:24:33 -0500
Message-ID: <20261212032433.8960-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_192436_242726_154DFA02 
X-CRM114-Status: GOOD (  10.95  )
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
Tested on mainline 03b7d7c0643b in arm64 QEMU with KASAN: the port
answered plaintext before the fix; linking failed with EINVAL after.

A reproducer is available on request.

 Documentation/ABI/stable/configfs-nvmet | 3 ++-
 drivers/nvme/target/core.c              | 6 ++++++
 2 files changed, 8 insertions(+), 1 deletion(-)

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
index e31d65228c11..88c032f85248 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -322,6 +322,12 @@ int nvmet_enable_port(struct nvmet_port *port)
 
 	if (port->disc_addr.trtype == NVMF_TRTYPE_MAX)
 		return -EINVAL;
+	if (port->disc_addr.trtype == NVMF_TRTYPE_TCP &&
+	    nvmet_port_secure_channel_required(port) &&
+	    port->disc_addr.tsas.tcp.sectype != NVMF_TCP_SECTYPE_TLS13) {
+		pr_err("TCP port with treq 'required' needs TLS 1.3\n");
+		return -EINVAL;
+	}
 
 	ops = nvmet_transports[port->disc_addr.trtype];
 	if (!ops) {
-- 
2.53.0


