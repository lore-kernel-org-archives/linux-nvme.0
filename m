Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE3E606A335
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 10:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vkSWsisy;
	dkim=pass (1024-bit key) header.d=linecorp.com header.i=@linecorp.com header.a=rsa-sha256 header.s=google header.b=enwDyMn9;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=awXTfU6S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5V2Yf1HxuDB+IXmIlOg/Q0+q3N7HNKb7AMlijAr0ks8=; b=vkSWsisyV9lcc/
	n7H4NU1fkB4AtvAYGp/Tc2aR35alzOQ2sITO0J/l9EGdUttJXMifpbcWgen2MPdP8wlV1MawRATNd
	DElFUVQxq3E39bs2nuzNuRd0l+yr5zNXHocB2znTGNHxhnSKw+mre9Bcye/wlne5TYFR1BT+Fah/A
	mim6p95QvF7X2t2L8n04Cy2mebeLBMsdA28aWlo6E+PkxB7Otr5T1PQBC2/gb5kr2qilkwPagIITy
	ZW7Y/AU849L86FVlVf3zqLK1D27ChWfD3FCSuKtprAjluL3RUBi33GG3Xnqhm31Q4fTt3mshMbKW/
	ZUwmTMek2zLJMLj9269Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVr4-00000005ECI-16Tj;
	Mon, 07 Dec 2026 10:21:58 +0000
Received: from cluster-r.mailcontrol.com ([116.50.60.190])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVr1-00000005EAH-0XpB
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 10:21:56 +0000
Received: (from mailcontrol@localhost)
	by rly04r.srv.mailcontrol.com (MailControl) with ESMTP id 6B7ALrOa923239
	for linux-nvme@lists.infradead.org; Mon, 7 Dec 2026 10:21:53 GMT
Received: from rly04r.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B7ALjjZ922123
	(TLS bits=256 verify=OK)
	for linux-nvme@lists.infradead.org; Mon, 07 Dec 2026 10:21:53 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly04r.srv.mailcontrol.com (MailControl) id 6B7ALjIC922118
	for linux-nvme@lists.infradead.org; Mon, 7 Dec 2026 10:21:45 GMT
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by [10.82.0.114] (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B7ALhOa921960
	(TLS bits=256 verify=OK)
	for linux-nvme@lists.infradead.org; Mon, 07 Dec 2026 10:21:45 +0000 (UTC)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b588e4bd7fso3999494c88.0
        for <linux-nvme@lists.infradead.org>; Mon, 07 Dec 2026 02:21:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linecorp.com; s=google; t=1796638903; x=1797243703; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5V2Yf1HxuDB+IXmIlOg/Q0+q3N7HNKb7AMlijAr0ks8=;
        b=enwDyMn99Qvs6e//c3tcgsAXWmiaUegydYfyDN+M/6gdAKDapdrDZnRwweOIM3k+d4
         NgPZJgKuEUHn/wNiblBnjTxs9GujMSdRfRQzd16ynU5RloL0KfuCqnF0RoRQIWRRXIya
         E3Z8IxKN95d+I3NWmACpNRt6QJgFad+/GV/hE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638903; x=1797243703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5V2Yf1HxuDB+IXmIlOg/Q0+q3N7HNKb7AMlijAr0ks8=;
        b=GPUwz/ktQS7siQhVPZ/YMalQbXI+zd0ZvRw4df7jwmjDC01FtsvlvzHSe6l5o6RQ5H
         Lo2qPvWDphBxKyozOxec4utZTcJdIRz2CxuSMCfOCeS3jD6qDo2Fsw1OoLsU/pn4duSL
         eYlyP0dZbdXbGU7CZH4ldAH6HlgpUXJobOqO+j9+Pu51PHRBeRG/YDiRCzbkoULjnRgP
         W5Il5VrRCrXSk971isyy1ZgRXpH3p8W0IlbZ7SYqJkO9xpJOXSeZQAAM4XB4kj/0hZpl
         VZYFLFmV3neia+Sfp10XI6CH58ozO6+VRpMdUQGYrKuO/wwmihrEJTrRpuYLVzxYWHbp
         463w==
X-Gm-Message-State: APuU4Z9AriPO/4OlMQsvbXYbXibeCutQKajRLogoorpbXSbzxTjtrezO
	5VXyy/KEbY0v74EysYd9rHyJJtebDVHvlbCJSZcXaj/hJ/1D1x5UvVMPNmtxqmsjCxSsQEOEsJu
	XVefESeOoE0ZMxVMEbZzZaZulspUPyuQSHrF62dM8T8U9D3CNV22vTYZEdPeB0d4/xp7fJ+g9In
	7/PHyV2E1EnA5tfyf0t6A=
X-Gm-Gg: AZFdTZfO1tUjO7ANG3RLDDRH9z1hP8sPyXFWrqRI7ayyLoTlJ63P5Y31gzn5EcLWFOt
	7CFBHQnI/szUg+aJKDV29x84Wx9CRTSk/Ic9LHplYmY3R1Ws6tQVj6jQPwQ+QfZ+OYTcV5vmRmG
	5ET3gBuBzX8QAt9xqIrwvr0IsHmHbiQE8dSzw/4qkjRxcimRoMaHTYUkaizYB2aZRRUq/psgGL1
	U/EjS6FY/VofNWhVHIHN/yyULiXyJt9J5ZQOB54aq5ocAy3UXiskWjnZqfitePJUGf1jCugv1hT
	8UF9QEiUKN8Vhp8auFpCqhX2Ghcjw6SVfseSHhiezcsqgcFZUk21g54nx9V02iOMMnTjflkCx36
	f+cUXGK+FspZgGWmzVmuRv16sUw4rZlQmNBfC8qZVZ+YCcCwAkUCJhUU3wVASMaI=
X-Received: by 2002:a05:701b:4591:10b0:1b3:ad63:b9c2 with SMTP id a92af1059eb24-1b5d7127a23mr9200145c88.22.1796638902992;
        Mon, 07 Dec 2026 02:21:42 -0800 (PST)
X-Received: by 2002:a05:701b:4591:10b0:1b3:ad63:b9c2 with SMTP id a92af1059eb24-1b5d7127a23mr9200130c88.22.1796638902392;
        Mon, 07 Dec 2026 02:21:42 -0800 (PST)
Received: from [127.0.0.1] ([103.2.246.228])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm33712217c88.2.2026.12.07.02.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:21:42 -0800 (PST)
From: Kenta Akagi <kenta.akagi@linecorp.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
        gerencia@idkmanager.com, mlombard@arkamax.eu,
        Kenta Akagi <kenta.akagi@linecorp.com>, stable@vger.kernel.org
Subject: [PATCH v2 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
Date: Mon,  7 Dec 2026 19:21:16 +0900
Message-ID: <20261207102116.70518-2-kenta.akagi@linecorp.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261207102116.70518-1-kenta.akagi@linecorp.com>
References: <20261207102116.70518-1-kenta.akagi@linecorp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MailControlDKIMCheck: cGFzcyBsaW5lY29ycC5jb20gW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjYzODkxMzpGUEtleTEucHJpdjoFFErdcrOAQDfhd5E8YHFI/MJR1UlK0pzm6DFijOYsboU/Uj9C4rTZvDZLOVfT0IwXh/k7Yvi+hcQFbip2V04brTsrjOFof1GMlpZO1GcuDMrBT8a2ef5iFKh102Xy8hZTKXkosBIo5Sl8haoR8pIixREVjbWIPDRcvs1+UiegO0+zp4IOZJhiMRL/X+MACNTkfNUy5Ej0cM0klp4EjMnDwSNfg+kHH0iVs2R/tWcR8UglV9VE9U7WeWPPC46TEvZNywryg6wkNu9AxQ7Fe8zGYIGVfK1CCAr1YKPOK1oRv1E52JH67JXMtLvf6LZ2S5TkC3vNnVcOOx+dN0RODBT6
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 74.125.82.72
X-Mailcontrol-Refers-To: 6B7ALjjZ922123
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=from:to:cc:subject:date:message-id:in-reply-to:references:mime-version:content-transfer-encoding; s=fpkey82084-1; bh=5V2Yf1HxuDB+IXmIlOg/Q0+q3N7HNKb7AMlijAr0ks8=; b=awXTfU6SiMDvPR8M5qRKptMwp3bUZDfcWAboYjoXu9D6APx33Bs/9bi/srwCRrWL4fDqJI0Xp2tix6/fghycb2afxyqpiS9ZFzbSPQpbpYbBxVBj5vl/0dxM7dsgMXwnfDXGGUoktApmqIvCXlgpf6fSuGOB4ZxSPb3QsBb7rPdNt4P8L2dSI0pvP3HckEXH2HbmdgxuDibkfu0nvzd7k4mjo0GEy+gR/hpcURd8FwkWpn9HudxXCV1/QCZn7QlrG9Yk9rvjsFYXmpQYHh5rrWWhc00kTcvQnofYuE7kAjTHHWhWR8GEoWN1V9f/PbXgQ1y8zMqNzogaqR4D4oZCfA==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_022155_531332_73CE0EC7 
X-CRM114-Status: GOOD (  15.46  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
v1: https://lore.kernel.org/linux-nvme/CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com/
No changes from v1, except for the trailers.
---
 drivers/nvme/target/tcp.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index b649eb61cb7b..d2c1a91a3352 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -25,6 +25,7 @@
 #include "nvmet.h"
 
 #define NVMET_TCP_DEF_INLINE_DATA_SIZE	(4 * PAGE_SIZE)
+#define NVMET_TCP_MAX_MDTS		10 /* 4 MiB with CAP.MPSMIN == 0 */
 #define NVMET_TCP_MAXH2CDATA		SZ_4M
 #define NVMET_TCP_BACKLOG 128
 
@@ -2302,6 +2303,11 @@ static ssize_t nvmet_tcp_host_port_addr(struct nvmet_ctrl *ctrl,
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
@@ -2313,6 +2319,7 @@ static const struct nvmet_fabrics_ops nvmet_tcp_ops = {
 	.install_queue		= nvmet_tcp_install_queue,
 	.disc_traddr		= nvmet_tcp_disc_port_addr,
 	.host_traddr		= nvmet_tcp_host_port_addr,
+	.get_mdts		= nvmet_tcp_get_mdts,
 };
 
 static int __init nvmet_tcp_init(void)
-- 
2.51.2



