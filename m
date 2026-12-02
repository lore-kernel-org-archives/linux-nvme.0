Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93AF9606A69C
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 16:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gb5EGshg;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ED84Rtm9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iJVwsFZWs/BUEy23OWUPJCNbnR/unUSCZXmv3qS7a+E=; b=Gb5EGshgA5o7WsGlAIUL2iokBQ
	KW9uz63dEKltOFasGqTjkLHzfMzwFEGFv+42SQN2JrAhUMo/cHy4o3peoRsvKivOijZPzoueEhCzk
	c/FXnSK14paba4vRt3Rvlg4ofVn6meY57TX48PPVjtUt/mFdn8IY6hgJrMXmL3Z98l2yTXG22LmqY
	39gxWyyxiLkJMewZIyaHI/0i2NZh8Elu+gO2/ZovzYbzWzOob3wma8Hv7rYMblFAKkkwTiN1WbSZp
	G93UgeoU2YmWIcHlZA/Un8WzGs1ovrRX0+vnD+YIF7shjj4KDQgSSfDq1RoI8Dr7Mg++Ydlxm7bB/
	iUFC+OFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnWt-0000000CH9F-0vkK;
	Wed, 02 Dec 2026 16:50:03 +0000
Received: from mail-qt1-x833.google.com ([2607:f8b0:4864:20::833])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnWp-0000000CH7X-1TER
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 16:50:02 +0000
Received: by mail-qt1-x833.google.com with SMTP id d75a77b69052e-536c8f958d7so100864641cf.1
        for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 08:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796230198; x=1796834998; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iJVwsFZWs/BUEy23OWUPJCNbnR/unUSCZXmv3qS7a+E=;
        b=ED84Rtm9yP6pky6a2rmjx6nrqw/QltMnOKt0CxGbY+wpMr8qzj4RlHsTEaSiRtvs1h
         2BQbVn3DmZXZNTPXBmLHgBXuVvIZ++t2ebXfm5Kh1a0eJCts115/T/fxes6WWe+uvZih
         5LfjX60TAMnycx7acYWRuWS/RErzEwswdiwGBJ5Lc+vMt6hAkKNaRT6bM2G0x2YBlHjp
         ZNBp3t8sU0TNLMGaY6Q7C88ytpPR9LQcjExCdsMiK8AMvrSn6G3YByXbfx3FfjZXBzav
         kFyuiQEyzm5ecYEHWmYYPInstRV6M+FXiVGmNhjYClMFhpdTwTs4mc3utx16o5jttAAT
         xlAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230198; x=1796834998;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iJVwsFZWs/BUEy23OWUPJCNbnR/unUSCZXmv3qS7a+E=;
        b=ac8SjLegJQehpotKEZgQQOWZYwfaDr0Lag5DT1mkBjSlBIaUogoq5L1lhLNVHcezJx
         DylWQugOa930X1eCbImc8YYb80BE4UOheQ9VtLXRP32MLo7uZGTw1+3ytk5dmaYWch6P
         1wJRN2p3E7JhX6UU6n5kXv1NFPBWJvio27nawyUxyT1ruDePFKq49rUxwUKTwukHSMvo
         Sqf4zXm1txn7XKMRfIXNYdYUef2g191JYoNSN7d+00InMaJSlwEkrhpLWMMjwiyKXZvd
         B4peHy8ft09QM304qoJR6oSjLx/1i+6Apg6gpNOXT3dmYEjbg1AO1IHei/qlhnT1Q9TY
         g7RA==
X-Forwarded-Encrypted: i=1; AL+hErHC9wg4NLUQLvWUTwZw9pr3NS0QdvJHpuniXmHU3QQ+BgqbC1vng3iwb2xG36MH7wHPt/loRbMFaLTU@lists.infradead.org
X-Gm-Message-State: APuU4Z9yD7XXKgZdX5aUo1vi8OCYNyorjHOIse+D6K46KP8h+wt1b7Qy
	veIstuBffZvMK/XS1AmGeZAbVDFkviW9+NdQ6nhUvTutM5Ctlcrvqsx+Z1ifT+lz2tw=
X-Gm-Gg: AZFdTZfv7i4nCQyHHhH2m/5WXizQoBIGn/Ans4/Nsy5Jk8vBVOAYBg60/gYN+wXB+e6
	ddlSTRkLN12l2DrAGJblueP9tOPktN/SMI93z/3RiDYYe9pE/X0sUHUFZc8uoertEMYdIAhSsAQ
	DCXv9MHyWD9JxDn6FRtwMf468kAZJvUTlvJLQ7HtPk2otxgL8R8T+8m8PFmge7xu1AsMn+rKl4u
	0xUaJFGsVW3/BMteaCQafG+cphEld0dcfHxRLjwSfdmpfp/4ta0nVuYaBmlTapQ+J+QrirjOPs1
	1O0o9nxhQPrXI3Ddk8O2X1A8lCuJw7vShqFJhWMkAJ73C1KeM7SRR97A9tT/BUYT9d798/0vo8E
	oDyhGcGHTnZk4xIIpQlR6EhUMU4nRjZuo5ZIwFrmWU6lkJCYl+fPpgs0YJrUMwvpr97+d/c0Yrv
	0Lq4EcDr3z+0KnkkPWSDvapUH5d8ekaBORpiOCw2ao+B8se44zRd2tlzJO4TsT+/YjNUrtsAf+V
	ABbNo4lEHEgrkjgHh3HSKLmqg0K3geExxBUGxn73VG5dY1m2WEejqlake0oMEJsWmxckY3q4TQl
	uKnvTmYeuXtdUSaK7+VrWUvSg2AXQ+r8Ml2ZRWLr5Kgk26t4KRVOolofPdyE5e8OMJcKSsIUk26
	B
X-Received: by 2002:a05:622a:4891:b0:55d:25a1:72ae with SMTP id d75a77b69052e-55de6f3c3e9mr233453001cf.13.1796230197891;
        Wed, 02 Dec 2026 08:49:57 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921cf3d306esm3160926d6.11.2026.12.02.08.49.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 08:49:57 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>
Cc: Jens Axboe <axboe@kernel.dk>,
	Sagi Grimberg <sagi@grimberg.me>,
	Akinobu Mita <akinobu.mita@gmail.com>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme-hwmon: clamp threshold input before Kelvin conversion
Date: Wed,  2 Dec 2026 11:49:56 -0500
Message-ID: <20261202164956.49925-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_084959_417026_7637543D 
X-CRM114-Status: GOOD (  12.54  )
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrew Stellman <astellman@stellman-greene.com>

nvme_set_temp_thresh() calls millicelsius_to_kelvin() before clamping
the value. From reading the code, an input close to LONG_MAX
overflows in that conversion, so the clamp then programs 0 K instead
of the maximum.

Clamp the millidegree input before converting it.

Fixes: 52deba0f02a9 ("nvme: hwmon: provide temperature min and max values for each sensor")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 19cc08c1a6a6 (7.4.0-rc5) in arm64 QEMU with KASAN:
writing 9223372036854775807 to temp1_max set 0 K without the patch and
65535 K with it.
Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude Opus
5.5; the fix was drafted with OpenAI GPT-6 (Codex).
A reproducer is available on request.

 drivers/nvme/host/hwmon.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/hwmon.c b/drivers/nvme/host/hwmon.c
index 406203d8b9ad..fd5aea5c5d9a 100644
--- a/drivers/nvme/host/hwmon.c
+++ b/drivers/nvme/host/hwmon.c
@@ -43,6 +43,8 @@ static int nvme_set_temp_thresh(struct nvme_ctrl *ctrl, int sensor, bool under,
 	unsigned int threshold = sensor << NVME_TEMP_THRESH_SELECT_SHIFT;
 	int ret;
 
+	temp = clamp_val(temp, ABSOLUTE_ZERO_MILLICELSIUS,
+			 kelvin_to_millicelsius(NVME_TEMP_THRESH_MASK));
 	temp = millicelsius_to_kelvin(temp);
 	threshold |= clamp_val(temp, 0, NVME_TEMP_THRESH_MASK);
 
-- 
2.53.0


