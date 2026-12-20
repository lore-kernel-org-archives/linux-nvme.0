Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED769606A332
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 14:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T9q28IyW;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oIO9B80U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qpQ6Es0GE+Xw4oOkWcxODZNZdk2+Ovu6SNKBWy5kdrI=; b=T9q28IyW6njEDZlhL5LeBZ5EBI
	YOSgQMyXmKpHcp1fRiYILkxXtyPMZnjOpyn6RnTwjaCc0r3UgOdLoxey0ozi15WA4FFdIi+SE8L75
	IAmjfuP9PvPcJ8CHTrDSoag/WiDUtQ7AcBLWGXgTySUaXiIl5IVYNmbFQ10fufjgMgh23Ye2fMxFl
	F16x1NeNiL2elIer5814ReylTay/dR6C2WRF99wSNje2QhWzIxVDI0EUv15RceJwN9ALPPYucbSpX
	53jaCsQr4NRPPaq4IlhgvEjMyBsycmb9yKm+dnZA9S4Aoezw0DjfEit7XwWA92f2TZw4o62gFR5dR
	6X3e2f8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHnp-00000006JXU-2jhA;
	Sun, 20 Dec 2026 14:22:21 +0000
Received: from mail-qv1-xf2c.google.com ([2607:f8b0:4864:20::f2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHnm-00000006JVj-3EsE
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 14:22:20 +0000
Received: by mail-qv1-xf2c.google.com with SMTP id 6a1803df08f44-921d2f3d65dso34890876d6.2
        for <linux-nvme@lists.infradead.org>; Sun, 20 Dec 2026 06:22:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797776537; x=1798381337; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qpQ6Es0GE+Xw4oOkWcxODZNZdk2+Ovu6SNKBWy5kdrI=;
        b=oIO9B80UKNoQ4ZsR2y0EdnQdl65drvgasvb7CPjrocegZvF2Ix8nn+PAj/9EephSfs
         JQ6g9hhoGLRmJNfmcAgHE/b0KQTIQQDNkI3KrPfRxw3F1eyRPn1xCmGUH/pOIozF2uDx
         r/s48xTjuEY4waxlIVzzaKL7uckwzk3sdWounxyJ4RfhyFzvpHl2q8duaZRhyCW9MHDa
         HmgwOAmUfNSZerjYx4+qCsUlHs5VeWq65i4jn1ZduzJSTVISyzqVrpZbgJ5QshL7XhQu
         dNOgqnrnCsbDInGnrKIuCjWJ+AJS2OJyXsHVxyrjZpFTgzGADFs+u4okFT9fu+uz3rwZ
         sI/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776537; x=1798381337;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qpQ6Es0GE+Xw4oOkWcxODZNZdk2+Ovu6SNKBWy5kdrI=;
        b=OuQc23ccOGZCza9nVmUVzkWblhXDcQwOJPXI51N9e3kaiAf9SJ1gq1rdeuaaZ1spUs
         F9UhiKztAhya/0GrPTbXF50caoQHwuh6Quf8DCwgc+oW1IRFtLDHVIjrs3J/5h3km/NH
         CuntL31fUg/BSe3cd0DE/KLpyvt/zdsaSsE1YE3vABlTyPA39pADppU+SKhXjHnyISFW
         SMhQRAkaTrkg0Vs0eN2+Ju2shUIazi50st15vrUqnm3pe1WOx/aVClS4ijKJ9AF9mGyU
         vTphwEn8IgXMYEJZz/NBsAyU6Xn2OtFHERCn5Mn5ypRlFUJKxHoCDNY9qkywcM3CZqa4
         gZRA==
X-Forwarded-Encrypted: i=1; AL+hErGoPGcwzkA0XEdLpJ6tSDsF6v73MK/ixlQB39n1LOj+76Pu6Fn860wBy3AaNszotHQfdYqncsfCEOhV@lists.infradead.org
X-Gm-Message-State: AB4q+uFgzh9iIpfA4yu0/C1/eJQsPBuTXE0EddXfrbRLsdAO13aYYspP
	QmxJmB47LNwQrKBAQV7NFz/ehRkRN4zXb7DH6AEeUxX80IvxuYVhnXekG0cY0FHUxds=
X-Gm-Gg: AZFdTZeeabOy2KwYLfgs6Qi8ppDG5d4ATYEh6UDNUSNn1fF+d0hDb+3HEz5JScb/KA9
	wJZ7sC7t3XnHV8XW8eqYGNgAumtRODAkGcTSSPg5KWDXmfp6o4FdccjfflhAj2PqZVmV4xFxzF+
	d/LaT5ZIPz13htnb3wZ4nJWDW2Nuj958lSebuvtW2hfsstRJQKT8dDBTZ/48gj1u6SWgbHKE/ge
	e18GIoylaUK/L6Yr9aYDZ0y794lTjnHbbCqCQrEK0TPsK1L3IW/96V1skMm8eMoIvx1PTvwRs3I
	mHTybxdl9vaiznBDL60MvcjpOQPuqZlzrAKBEOHoCbxwzt1aV791wSv3jhhlQ5m7YZtmMyQXiht
	ysvK6tjOHYUSjSm6UD+uhzpDQXS5QCGS0zx/6mOu1gee5cQebCe08WQwnD6JyKfOtHBKapMVOXy
	UqJY5CBrWQqcN9WrDvVGD0F95qBbae2s5YGaB8bu6/mcK8s1giuKP1OPrfuN74a7u7rNDWdBooE
	SNLTj51WsgGEw5Qr8EDG+yiXHvIHN488HtIoUbsmZuEkiSuRRkwk9JVy5F9odjPBI2YVrFgCbs8
	a2sl0CzTC/WPDTdgmBv5iwHyTKKThUcftAUAH+V9twAhNriwsvkbTOH5Rx/UGo45UjYg28oS0tZ
	2hNdWHiAOYGZHuV/gkaI/MpRh5kKKTrDFjE2Rt9y8WaDn
X-Received: by 2002:a05:6214:20e6:b0:924:89b6:4025 with SMTP id 6a1803df08f44-92489b64187mr17036976d6.48.1797776537496;
        Sun, 20 Dec 2026 06:22:17 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:ec24:7c0c:7828:2fe9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247821802fsm28315366d6.9.2026.12.20.06.22.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 06:22:17 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme-tcp: reject C2HData with an unexpected data offset
Date: Sun, 20 Dec 2026 09:22:14 -0500
Message-ID: <20261220142214.17754-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_062218_846655_0F84877C 
X-CRM114-Status: GOOD (  12.45  )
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

nvme_tcp_handle_c2h_data() doesn't check data_offset, so data received
out of order can end up in the wrong part of the buffer without causing
the read to fail. Return -EPROTO if data_offset doesn't match
data_recvd. This triggers controller error recovery instead of returning
incorrect data to the caller.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with Claude Sonnet 5.5; I wrote this changelog.

Fixes: 3f2304f8c6d6 ("nvme-tcp: add NVMe over TCP host driver")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on nvme-7.5 aa83af9da4f6 in arm64 QEMU with KASAN, with a proxy
swapping the halves of one 8 KiB C2HData: wrong data before; reconnect
and right data after.
A reproducer is available on request.

 drivers/nvme/host/tcp.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 66adac880817..9f9b1a89d5fa 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -760,6 +760,14 @@ static int nvme_tcp_handle_c2h_data(struct nvme_tcp_queue *queue,
 		return -EIO;
 	}
 
+	if (unlikely(le32_to_cpu(pdu->data_offset) != req->data_recvd)) {
+		dev_err(queue->ctrl->ctrl.device,
+			"queue %d tag %#x unexpected data offset %u, expected %u\n",
+			nvme_tcp_queue_id(queue), rq->tag,
+			le32_to_cpu(pdu->data_offset), req->data_recvd);
+		return -EPROTO;
+	}
+
 	queue->data_remaining = le32_to_cpu(pdu->data_length);
 
 	if (pdu->hdr.flags & NVME_TCP_F_DATA_SUCCESS &&
-- 
2.53.0


