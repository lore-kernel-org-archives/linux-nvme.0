Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DC2606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 16:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WV/NLZZ/;
	dkim=pass (1024-bit key) header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=vIHP92tp;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=adNbmE0X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=q9robpJSNJ+WSDFpWcL7f/t17AXulOJsO6DZu3D8ipo=; b=WV/NLZZ/FAF/UY
	h0+MXBxFAayD/6k42vvzCnF2iQ+S9esw2VECZhy/jsF4eHOez/ZzEQZkphbyHsgWMM14V74vwvcJO
	saThPX2m5hh+z8cWZmukBLExkKtTvW9xjXcwoCmVr75QNa7e3AVd3/6ZM3MKj7N0YivpDJiqNrYvV
	nN/xCv9rKrKCZpl96fF/rCXkNRtJ4PwiQI0jz61FTL979CgXXjlOswnJt5gGNBQwv5ysf9fPnxNdv
	fdyBeZXwOKKazEjUDImeak/+QSlwuM8JrNoUdNz7yauoKJ2Hu9NKPatl066554XKo56y60JvgPAcs
	pwNRgB778MqSEtVRP5NA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayM4-00000009hCy-0P8h;
	Tue, 08 Dec 2026 16:47:52 +0000
Received: from cluster-r.mailcontrol.com ([116.50.60.190])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayM1-00000009hBc-00Lo
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 16:47:50 +0000
Received: (from mailcontrol@localhost)
	by rly06r.srv.mailcontrol.com (MailControl) with ESMTP id 6B8Glkj6891125
	for linux-nvme@lists.infradead.org; Tue, 8 Dec 2026 16:47:46 GMT
Received: from rly06r.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8GlcOm890910
	(TLS bits=256 verify=OK)
	for linux-nvme@lists.infradead.org; Tue, 08 Dec 2026 16:47:46 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly06r.srv.mailcontrol.com (MailControl) id 6B8Glcim890906
	for linux-nvme@lists.infradead.org; Tue, 8 Dec 2026 16:47:38 GMT
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by [10.82.0.116] (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8Glb22890829
	(TLS bits=256 verify=OK)
	for linux-nvme@lists.infradead.org; Tue, 08 Dec 2026 16:47:38 +0000 (UTC)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-375bac6bd21so34901eec.0
        for <linux-nvme@lists.infradead.org>; Tue, 08 Dec 2026 08:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linecorp.com; s=google; t=1796748456; x=1797353256; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q9robpJSNJ+WSDFpWcL7f/t17AXulOJsO6DZu3D8ipo=;
        b=vIHP92tpvgjUvSjSImo7XU2SuKe17FlOymoT1vywvr0Kcp+4Ca4VYWqv1hTDPXa9uN
         v4319HaLnhgnrCnkn+khQoN1vpzGt3Q208VzVtA6qJDXxF53GG5rPwuIs6JgNQDgPo50
         OwIcmIRNmvPgKpQxz2LnMNGYyN60r33C023x4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748456; x=1797353256;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q9robpJSNJ+WSDFpWcL7f/t17AXulOJsO6DZu3D8ipo=;
        b=ysMjuVEBZR0MC02cNxhh+26fYKiHYC/SSsZ/wtENNrkDbGQ8aIrUQ9BlEHXJlUHh0K
         5TmW/SHKwQMhB4OL3OzOm+CmbluQ5YN8Of5gJsFFAaqDGSWdVtkhBqKmun6g1HPTEmmb
         ZPaZY/6wiBsGHIe0FAd94ixhszAie8v5MjhvRdF8GxHy42ge1XWpoAPRJ29QrM5Oyl59
         AhZaA74ESf1k+h9btS68YtUAjM0UrWRqjPaGBAtVrhDGSLbdgLJPNPOcldDgLvrQG0Lk
         j8X45Oglixn8H6N28X+I2oZGryJ6gqxqRf1xBXxkmA1wh+E+dS1ckYYL/suI1mpqTYqV
         76ug==
X-Gm-Message-State: AB4q+uGdmuR7A7O2w6rEhrgDRSxy/1Ez7Pjw9H9BverGf74FDOc4fzYq
	/I03QMDFF38+qzDkSI5vhiW8yOixv2TEc2HqBEdmnBoplOzkGlXE8nv5v04Nit6Mt4q0E7oiRW3
	et4K+2utYQyetQXrQF7SHgSx/Lb402LoaCBj8AFJ/1d3Q+2tOgleerkKPZ+LyATjOz358r8s+xk
	GYT23Q/TzPnB2ea/PQu58=
X-Gm-Gg: AZFdTZeM6a+ytMDlIeCop/lBMfqDOKHhFnGaAu/VBSTTKRHFnYb+TCvaY2NwkbtZA8U
	NnqS1w33y2ZRssqTZoi43eNFY2OqE+PGuwstfUIbDHdON/mZENAOh28DvSlHcZGQuFPQqq4PQG5
	qj8EfEiBlgP27fsLaUS9J6MU+87q9QkXDceofuJKmrEFbJVT7kK6q0fewtT6YDG5Mj1Rlf4WJ/J
	+A9QO2W9QH8NKPca+1icIKTs3ziK4OONCGpfZB7XrI6g/1F3/AnuGQBqWQEP4AnbCWZ+Qn8IaI7
	JG37kno1S9MAiT7vvxc3m1+VYj79NKojrIHJ+d6THvK/8tcrjyVLM5BPq0NI14/mbOScV2eS3FM
	SlR0xcWtjoIB7RkR1Pkw6rLx63LbeVX1Hu3hAgwhUl7PS2/yuNhM1fsFNgGre2U4=
X-Received: by 2002:a05:7300:b214:b0:387:632e:ab64 with SMTP id 5a478bee46e88-389bc3aa883mr124691eec.13.1796748456356;
        Tue, 08 Dec 2026 08:47:36 -0800 (PST)
X-Received: by 2002:a05:7300:b214:b0:387:632e:ab64 with SMTP id 5a478bee46e88-389bc3aa883mr124658eec.13.1796748455766;
        Tue, 08 Dec 2026 08:47:35 -0800 (PST)
Received: from [127.0.0.1] ([103.2.246.231])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm53978717eec.20.2026.12.08.08.47.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:47:35 -0800 (PST)
From: Kenta Akagi <kenta.akagi@linecorp.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
        gerencia@idkmanager.com, mlombard@arkamax.eu,
        Kenta Akagi <kenta.akagi@linecorp.com>, stable@vger.kernel.org
Subject: [PATCH v3 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
Date: Wed,  9 Dec 2026 01:47:13 +0900
Message-ID: <20261208164713.9536-2-kenta.akagi@linecorp.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208164713.9536-1-kenta.akagi@linecorp.com>
References: <20261208164713.9536-1-kenta.akagi@linecorp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailControlDKIMCheck: cGFzcyBsaW5lY29ycC5jb20gW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5Njc0ODQ2NjpGUEtleTEucHJpdjrEqRsq3jqxpLwW1lfGULd499WdZ+0HL797hxPCN7yM7fx/a9h0LQggKiNLjYeyhcd378UC6WaNCIEwQGD3lpg/kdLpoASqQ51dwnqLVwJQlqvLN4HrlP/c0/tyRjymfVv1fD5FE2vviMIXfnRp6bibUPpvFoMGZXI3GcQ6v/Atz6CVBWwIDY7aIl445ptA2VIvjzQpIcNcAnk56rJ4Q8lXoUArZKBYCW1hNWrId57PZGznP2BPihUltyZVG4hDjGZ5iOfUPFVnLcQtrntXqG4KbCaZDH4DiP2HrHXQ4T/oqAKf3n0KxDVJM1jVYUzuJFp68uHdAiC83El9ArQIJZaY
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 74.125.82.198
X-Mailcontrol-Refers-To: 6B8GlcOm890910
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=from:to:cc:subject:date:message-id:in-reply-to:references:mime-version:content-transfer-encoding; s=fpkey82084-1; bh=q9robpJSNJ+WSDFpWcL7f/t17AXulOJsO6DZu3D8ipo=; b=adNbmE0XeFCUyPPyUrjKHzuRU1zZ6y8OIsFZYHTY3h2zlTN2zTUJeB8uVlbMJYxS1GS0oI6kBRyRkaNG0k511oeNVwyPSxgpl91W1wCXJMLZJhiZQsoqMbRxZSUgauz61pqyb0UR3nF8flttIWZqwSGkTdIeNRFnMC2rosLxA6h7cxO0Owj7PTcIbSWRv6sL58h8FMraStghNQUnmxvFZ0Z0ey7hveOOWjXpcRjVpyixJwX+inmB4NC7E3xOq9X1UbgzAyE+9uD88Em435PttfpTzNWOkiLGjvKHp1//PM+w5fDZL6MD3cbCZRsYDJ4leL8rNQwL9+E9zHV2I9Tz3w==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_084749_462669_60739E8D 
X-CRM114-Status: GOOD (  18.16  )
X-Spam-Score: -2.8 (--)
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

Commit 4a3f00262a04 ("nvmet-tcp: bound SGL data length before allocating
command buffers") added a command-wide SGL length check before buffer
allocation. The check rejects lengths above NVMET_TCP_MAXH2CDATA,
currently 4 MiB. ICResp MAXH2CDATA only limits the data in each H2CData
PDU; it does not advertise a maximum command transfer size.

However, nvmet-tcp does not provide get_mdts, so Identify Controller
reports MDTS=0 (no maximum transfer size) by default. An initiator can
therefore submit commands transferring more than 4 MiB, which the target
rejects with NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR.

Provide an nvmet-tcp get_mdts callback returning NVMET_TCP_MAX_MDTS,
set to 10. With the current CAP.MPSMIN of zero, this advertises 4 MiB.
The existing allocation protection and per-PDU limits are unchanged.

MDTS and MAXH2CDATA describe different limits, but nvmet_tcp_map_data()
also uses NVMET_TCP_MAXH2CDATA as a command-wide allocation limit.
Match the advertised MDTS to this existing limit so initiators avoid
submitting commands that the target rejects.

MDTS enforcement remains a follow-up. Passthrough is unchanged:
nvmet_passthru_override_id_ctrl() may report MDTS > 10, but no failure
has been reproduced.

Fixes: 4a3f00262a04 ("nvmet-tcp: bound SGL data length before allocating command buffers")
Reported-by: Alfonso Kuen <gerencia@idkmanager.com>
Link: https://patch.msgid.link/20260829013900.10392-1-gerencia@idkmanager.com/
Cc: stable@vger.kernel.org
Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>
---
Changes from v2: https://lore.kernel.org/linux-nvme/20261207102116.70518-2-kenta.akagi@linecorp.com/
- Calculate NVMET_TCP_MAX_MDTS based on NVMET_TCP_MAXH2CDATA instead of hardcoding it.
- Add a comment explaining why MDTS is derived from NVMET_TCP_MAXH2CDATA.

v1: https://lore.kernel.org/linux-nvme/CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com/
No changes from v1, except for the trailers.
---
 drivers/nvme/target/tcp.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index 3a6ac459c583..07e514180248 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -5,6 +5,7 @@
  */
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 #include <linux/module.h>
+#include <linux/log2.h>
 #include <linux/sizes.h>
 #include <linux/init.h>
 #include <linux/jiffies.h>
@@ -28,6 +29,15 @@
 #define NVMET_TCP_MAXH2CDATA		SZ_4M /* arbitrary limit */
 #define NVMET_TCP_BACKLOG 128
 
+/*
+ * NVMe/TCP defines MAXH2CDATA as the maximum data length of an H2CData PDU.
+ * nvmet_tcp_map_data() also uses it to cap the whole command.
+ * For now, advertise this per-command limit in MDTS.
+ * This formula works as long as NVMET_TCP_MAXH2CDATA is a power of two
+ * above 4 KiB and CAP.MPSMIN stays 0.
+ */
+#define NVMET_TCP_MAX_MDTS		(const_ilog2(NVMET_TCP_MAXH2CDATA) - 12)
+
 static int param_store_val(const char *str, int *val, int min, int max)
 {
 	int ret, new_val;
@@ -2302,6 +2312,11 @@ static ssize_t nvmet_tcp_host_port_addr(struct nvmet_ctrl *ctrl,
 			(struct sockaddr *)&queue->sockaddr_peer);
 }
 
+static u8 nvmet_tcp_get_mdts(const struct nvmet_ctrl *ctrl)
+{
+	return NVMET_TCP_MAX_MDTS;
+}
+
 static const struct nvmet_fabrics_ops nvmet_tcp_ops = {
 	.owner			= THIS_MODULE,
 	.type			= NVMF_TRTYPE_TCP,
@@ -2313,6 +2328,7 @@ static const struct nvmet_fabrics_ops nvmet_tcp_ops = {
 	.install_queue		= nvmet_tcp_install_queue,
 	.disc_traddr		= nvmet_tcp_disc_port_addr,
 	.host_traddr		= nvmet_tcp_host_port_addr,
+	.get_mdts		= nvmet_tcp_get_mdts,
 };
 
 static int __init nvmet_tcp_init(void)
-- 
2.56.1



