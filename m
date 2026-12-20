Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8CB606A334
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 14:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xXaueyLN;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k4u9snyr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pWWELzgmUO5TFCnTRydeBKDgi/sWaAtoQ9A1yJOTGL0=; b=xXaueyLNuMp5uG/GnDeMmVurM4
	ApQhmt7niCTbHmWdxP73FDHG+GUZ24EZuiTG23CXLUmA8UE0HUoCwlGoDrogv3TKGeRnSTEhXXDUn
	eCWjT+BVKENGEcRkgnu1NohEC78wPfE4EVfxmBUD4ljlfGjiWuoTrzrDZHkjqoRSQTvJfiCa6DXkA
	/GQU4AFZYTVtK06JEruhol4vBrgW1+Aadovatl0M7IsooIPCad0gwyaSjRa+HY0snOMTj1TE9WiOc
	eCpirMU/li3BwetrV2tGd+lgQ94tz7booG3cy7Yx6WEOawyi5UjBSgeaY/9mWvWkJF8BqkzwZRhk5
	Xc9yJ+fA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHnl-00000006JVb-2HgE;
	Sun, 20 Dec 2026 14:22:17 +0000
Received: from mail-qv1-xf2a.google.com ([2607:f8b0:4864:20::f2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHni-00000006JV8-0Uev
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 14:22:15 +0000
Received: by mail-qv1-xf2a.google.com with SMTP id 6a1803df08f44-9215934a14cso41409646d6.0
        for <linux-nvme@lists.infradead.org>; Sun, 20 Dec 2026 06:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797776532; x=1798381332; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pWWELzgmUO5TFCnTRydeBKDgi/sWaAtoQ9A1yJOTGL0=;
        b=k4u9snyr8U+qrmjZ3lTPe6VSdq3NmV974EeVz9v6VIlIvdJyfu1QVxmTQ4XF5stb+y
         yQrcmrENAVQgc1lvqhKcWxRkg82eL3AHuOrojZsCSdEOFAZEH/d/YZws5OxnvFkon9W4
         IOTCM4CvPrD0cKpAO8SwHi6iaFL2pfDVUR2RyYKIFagubLWZw7nllieVRNsHm7VVSJEL
         Bdf17+gjaZ7ACtJy1H5w92/83ymW/cu+AyNZr1H/mTlXwYktUWGCxnmArSubcgMgz3oR
         LlKLibh59Zif7f3DdXysmMzXtTCAP/+8cEVEe1cpyzBqVs8/z+XeqoViyV8ln7DQvbHz
         b43A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776532; x=1798381332;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pWWELzgmUO5TFCnTRydeBKDgi/sWaAtoQ9A1yJOTGL0=;
        b=Qj9ZzxQJP5QG/9j9GGD9D7itjEQY060i6ErCZofZzlw0lhwRS8IaRMg0zeW5wZh0Vu
         6pvlRJLL1dIzNNXTt8dh8AED7AlYCfTJzD3kqqOTF5aY6BNhYLC2WLw8N3yHcpNXkCLj
         saGwxx0gl9kYmwx4bRtgj80wDqMiodEVpkRxiilbjjT2jJOfOn0koooUvYVB5uDX3BFv
         N1lVFXLVs7zz0WnL7F4wIH11Y0OWjjWw2gIXuXhvotrN198NwJ1Y7PWH82iyBNnnT1GT
         TcVtvADLYIJzWAAlaPJKv4seVjmRJny3K25z53/BBjEi0u815b6uJU6A9a8pXhr+dEzF
         ccag==
X-Forwarded-Encrypted: i=1; AL+hErGWtEUsEW+ME1Q2VI0R2awYHcafOSMc+mkQCq/W554sllgUm1MeDUjtWVBfODawJeOTE87Hl3vxr+nc@lists.infradead.org
X-Gm-Message-State: AB4q+uHAwaTk08iLQ9lTaM/5geP5OxBNA1ibJ5fvjUERUue1iZ6J8r1f
	PaG2nVNFyLWyQFjA97Oi0xlWzj2XP778kqYmDTJbD0b11Tnqqf07Gr8XZPZ1ssy+WU8=
X-Gm-Gg: AZFdTZc1EJnGSzRwptVEIcWRREN8sWnJjdE6QQx5OnG1BGGQGY5YB5zgZCTT0Y+9i2O
	5jq6m8YS1snNyusW+pY0wXkbXiXaDsHIt0+nn0BIreLG3/XNK0irwAuKarcaTtxaGmg5m3ZcDW8
	Q20g0eDkKgFE64EXYOCzgmMFuhXm0XUFzXvTExeOqG9gh3B7cUmSCYTVBK5E6woXuZz/eMIaEAJ
	AyuzkDYPeciRDSixMMbF15hW7wxpBm9etiyovmKZn5rxApJ4iv7VRDbdIjrFydrc5fYkrHxG33E
	IudB/1/zZLvXnJK7lAQ1ZrdphjSzO2eXR7eVlKBAx1K73S0HD42HK8fip9/SzkbmUc5rDXCFrsZ
	KSbnXGXOt2QYebIOseo7QoV8l5iYhQIssOsJk2eg8yl6+0NzSk15pX9BEDx0acv2zW6pWDfanDY
	+jEYO4tmpwyaiaGsUDIT1EAv1SmNLhON4eO2x+Ua9CxM1wOsjmeic59xCYfU78ydQDi76KINedM
	yeMvuNCE4tVrxInJmeJvkiN21oCeFLNI7bh3IvLFFHJ7mPPEjs8M4Od5Sp+mXAl7oIPB8ngHMLu
	KCsMWPm6UOZTDkr5SahCj2hpTRrir/kABk1vQaKJ66T5+bRKVtWbJHGdUmKl1h/S/FdLbTccZRl
	ISRbPNabbpgbEzZ4ZZKPMqsU=
X-Received: by 2002:a05:6214:3284:b0:924:12ac:d9af with SMTP id 6a1803df08f44-9246eb18f1dmr71026906d6.2.1797776532545;
        Sun, 20 Dec 2026 06:22:12 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:ec24:7c0c:7828:2fe9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92478e771dbsm27853186d6.14.2026.12.20.06.22.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 06:22:12 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Hou Pu <houpu.main@gmail.com>,
	Guixin Liu <kanie@linux.alibaba.com>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: trace the Set Features Save bit from the right position
Date: Sun, 20 Dec 2026 09:22:11 -0500
Message-ID: <20261220142211.17706-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_062214_217931_D03EFC4A 
X-CRM114-Status: GOOD (  12.05  )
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

nvmet_trace_admin_set_features() masks byte 3 of CDW10 with 0x8, which
checks bit 27 instead of bit 31. As a result, the nvmet_req_init trace
event reports sv=0x0 when the Save bit is set. Use 0x80 to check the
Save bit.

The issue was found by Claude Opus 5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with Claude Sonnet 5.5; I wrote this changelog.

Fixes: 8d84f9de69ca ("nvmet: add set feature tracing support")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 21eda3ea57c5 in arm64 QEMU with KASAN: CDW10
0x80000007 traced sv=0x0 before and sv=0x80 after.
A reproducer is available on request.

 drivers/nvme/target/trace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/target/trace.c b/drivers/nvme/target/trace.c
index 6dbc7036f..5f83825be 100644
--- a/drivers/nvme/target/trace.c
+++ b/drivers/nvme/target/trace.c
@@ -54,7 +54,7 @@ static const char *nvmet_trace_admin_set_features(struct trace_seq *p,
 {
 	const char *ret = trace_seq_buffer_ptr(p);
 	u8 fid = cdw10[0];
-	u8 sv = cdw10[3] & 0x8;
+	u8 sv = cdw10[3] & 0x80;
 	u32 cdw11 = get_unaligned_le32(cdw10 + 4);
 
 	trace_seq_printf(p, "fid=0x%x, sv=0x%x, cdw11=0x%x", fid, sv, cdw11);
-- 
2.53.0


