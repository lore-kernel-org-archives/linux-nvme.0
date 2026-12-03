Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C5F5606A322
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 08:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AsHc3AXk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOf8QmVE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y0RjZ+WCCyUT+4CKDOZKvz+ya5OXncQfA0ZQ6+Vo7X8=; b=AsHc3AXkJmL+fK
	Pmiy/jGMHDS3quvuvsLXS6Qui4CZ8wCfsbpStRb4s6hxJJHPBwIQ0vYFiCDroaoKLPKoF6VZlcOiH
	E8qk/oCPNDVS09rj/7S7Wvprtl3Ca0CwqCqQUNE/IjrPjfClS4BjCotqJu2DN6J2yo41ooOOP22rM
	TeeLx5Bz+/jR7Z3UCIiOo5ahpydesvgQWJUW1tsVX1ZS5v++71oOyQAhsPCKvMu5oQApUtj4l2gXc
	TckQInd6t/oOef4Bfjg2CnkASepLyNOwApHEsRmAqp042HEMXgUVZncY4gDEsC62ITTscVwfTAXel
	vRrCASU6ioBPQNjbm2Uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2YN-0000000DuQ1-3pgu;
	Thu, 03 Dec 2026 08:52:35 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2YK-0000000DuP1-40ad
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 08:52:34 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8a06cc097c7so8351094b3a.0
        for <linux-nvme@lists.infradead.org>; Thu, 03 Dec 2026 00:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287952; x=1796892752; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0RjZ+WCCyUT+4CKDOZKvz+ya5OXncQfA0ZQ6+Vo7X8=;
        b=vOf8QmVEQkn38zXKHvTAkD7ATxIyKSgrtTaIRfZiqRYiFkfvHAhE+QUGP3PcaIwvbG
         UJ6EWJb6dWJVGzSFMJXM66Kk0IhLsQCo4LNe4D7ZR3S0ObHUlZxOYem+OELY6W9K84gN
         5h41Usoa1Z84jUpmzULpdqlb8LGj1EB2d/P9cxc5doCZI5AvO475lWx0VJdIkD5yhway
         muenezRyEda+U8LLDtA18K/CSirW+T3zESbqX7MeHjK6U9ylVIdxRKHLPxAlAbF2mL2z
         lEl70c5YuVyPDR+QK1Ei1m0UcjJi3fwScx8oq5jzTEcmomWG4laTzzceLkk9ZgpzkZeq
         b6hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287952; x=1796892752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y0RjZ+WCCyUT+4CKDOZKvz+ya5OXncQfA0ZQ6+Vo7X8=;
        b=aTXOBTi6AXFGJALHZL/Y2R1W0Cey02h4jri5gjprepQW9gAOD0pbV9i0Z2TFjcYv7i
         2aFT+iw2eI5qIJ9ZVkLpVjRK859/38bIR26fPDZF6pO9GUegDMOwuiebSOm438MNKYWh
         7b5akt+t/2P5h2d9XC/oYoXiCXGd/Covmpu1f9y8k/XvsovxNVNizgTuZQcxwQtePxxL
         4nQ7fJeCnngjFrmIP02Kot/JZU1OpIAZ0+rekb1zSsXV8iqsIjhDmsV5vt4DMG/4LzOo
         54GXu2/ZD9hktbR8ZuIeDxyvxpBWzX7Dmg+IV9W5ZO0ZFgMrWWaSJ3EcoTNi2MepNto6
         OeCA==
X-Forwarded-Encrypted: i=1; AL+hErEPWI4hvysqQjPLjT/5aKgHEn2W33kjpyXKrom1BuK/JBt6LeULhjh/7rrrHkH1jlL7fPpCqGzkYlf8@lists.infradead.org
X-Gm-Message-State: APuU4Z9ojD/TYUDboKV23xPPwTIp8kDn0BcZJ6mziXCci5J3A0dxupEU
	2IcFVT6RUftp8V9ZOQtXVrMTxcNgzpPwQxmkEp1oJ6S/liQTGib+unr5
X-Gm-Gg: AZFdTZcLu0SHIk3gT4tl1zu7tmu6OWpMswq/OIEl68lN0bKURHFSCXYtyPCVUU+aBFU
	zCV4joQYUtgLCWjDQ2AXkv211u84NzXbI4jcTlva0QlVS43JqpAe6w6F3vPwvXvNBd+oNK9rEul
	USQelChu8N1pP4cOgS6m9zgjiBpDyC4Ntry6ciEAxrDwU04FdPfukm9vq3O2io64O2UQqK1sxCg
	cLW1ssAPCuYUA2aCON7c/CZB8xU0m1wrIm08g3qJpoJfYOiYcSs5ezWD95c0OJB06rxSI9q4h7w
	8fF3zlvdg5xV0ZxFjyC/u2YZZjBnOmBzg/wiSEtfQ1rfM0N5v24LySK3zPVPSxV1l7pUg01+du8
	R83eIfvSRwz5oqaqmnK9HZNh7EFZnqGsD0FZxm0htrRiUI9pe203ciZIdvXCX20BmZQUpX6sij0
	cgz53WdTpo2b0s2bhLACifTzjUnsdcB7/r95NGtyHeFS6T4nBvHBeSv3IVT4VhmytZaK4Y5081Q
	FImjNPxse3K2H+qZ6pmZZz3tfTZXlJqsu6iF9X58HuqbLcVW2FHIg7HxrIZvn+jVcqKrZq3iBEX
	dMUtyj8xk2eJLK/0urBWa1Q6b7wYWG9ujKiLD1zfZ8B/1KWyDtnG6RPG6f4jhrnmQTrXYYh+vJa
	/PehFCHAeX3csNToeZnqM15vZfJaPQSOvIlFRCCWWJhblmBP8RnEqk176FptS9q+zU87wG5A3v6
	2MCtdWFpEI0k/S4iX6eSstC3I=
X-Received: by 2002:a05:6a21:7113:b0:3e1:8890:8400 with SMTP id adf61e73a8af0-4014b65cce7mr51758665637.15.1796287951936;
        Thu, 03 Dec 2026 00:52:31 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net (ec2-52-12-158-62.us-west-2.compute.amazonaws.com. [52.12.158.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c228sm23220398b3a.10.2026.12.03.00.52.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:52:31 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org
Subject: [PATCH 6.1.y] nvme: stop asynchronous event work before ANA teardown
Date: Thu,  3 Dec 2026 16:52:26 +0800
Message-Id: <20261203085226.2391725-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2026120251-paramedic-gauntlet-fe36@gregkh>
References: <2026120251-paramedic-gauntlet-fe36@gregkh>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_005233_005373_75A84D28 
X-CRM114-Status: GOOD (  13.07  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

commit 9b657c565984f28976b1e471e3ce2f81cc269238 upstream.

NVMe ANA work has several producers, including ANA AER completion,
namespace scanning and failover processing.

An AER completion can queue ana_work for an ANA notice and can
separately queue async_event_work, which sends the AEN uevent and
submits the next asynchronous event request.  These work items access
controller-owned state during asynchronous processing.

This issue was investigated and the fix was developed with AI
assistance (ZCode/GLM-4).

Fixes: 0d0b660f214dc ("nvme: add ANA support")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
[Yaohan: resolved context conflict in nvme_uninit_ctrl() because commit
 a54a93d0e359 ("nvme: move stopping keep-alive into nvme_uninit_ctrl()")
 is not present in 6.1.y; nvme_stop_keep_alive() still runs earlier in
 nvme_stop_ctrl().]
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Hi Greg, Sasha,

Here is the manual backport for linux-6.1.y.  The only conflict was in
nvme_uninit_ctrl() because 6.1.y does not have commit a54a93d0e359
("nvme: move stopping keep-alive into nvme_uninit_ctrl()").

Build-tested and stress-tested on 6.1.193 (KASAN + PROVE_LOCKING) over
25 nvme-loop connect/disconnect rounds with concurrent ANA state
transitions (4,684 successful transitions, 0 KASAN/lockdep warnings).

 drivers/nvme/host/core.c      | 8 ++++++++
 drivers/nvme/host/multipath.c | 7 +++++++
 2 files changed, 15 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index d3f4fd67a..8d5d7ec10 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -5173,6 +5173,14 @@ EXPORT_SYMBOL_GPL(nvme_start_ctrl);
 
 void nvme_uninit_ctrl(struct nvme_ctrl *ctrl)
 {
+	/*
+	 * An AER completion can queue async_event_work; drain it before the
+	 * controller's final release.  Note that ana_work has additional
+	 * producers (namespace scanning via nvme_scan_work, and the failover
+	 * path in nvme_failover_req), which is why nvme_mpath_uninit()
+	 * separately cancels ana_work after this point.
+	 */
+	cancel_work_sync(&ctrl->async_event_work);
 	nvme_hwmon_exit(ctrl);
 	nvme_fault_inject_fini(&ctrl->fault_inject);
 	dev_pm_qos_hide_latency_tolerance(ctrl->device);
diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index 3ed604c8e..98d2aa5fb 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -965,6 +965,13 @@ int nvme_mpath_init_identify(struct nvme_ctrl *ctrl, struct nvme_id_ctrl *id)
 
 void nvme_mpath_uninit(struct nvme_ctrl *ctrl)
 {
+	/*
+	 * ANA work can be queued by nvme_handle_aen_notice, nvme_scan_work,
+	 * and nvme_failover_req. Drain remaining work before releasing the ANA
+	 * resources.
+	 */
+	cancel_work_sync(&ctrl->ana_work);
+
 	kvfree(ctrl->ana_log_buf);
 	ctrl->ana_log_buf = NULL;
 	ctrl->ana_log_size = 0;
-- 
2.34.1


