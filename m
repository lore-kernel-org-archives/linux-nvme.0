Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F3C3606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 13:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s1x5suUN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKG+CL3k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mpVEjrBRYIlf/Sc3EAhkXmg3qXEPMhh9+3B6I6bKozI=; b=s1x5suUNdFSJKL
	GmRtAiuiawyDEyWsxviVxwSvXJCHb1GhaaWLqlIvXTPw4LQRfbd0UzJM3MfMVKsLNLmmscPaN5ARJ
	HNVjsV09nPd2Iz+TJtsC4+1JpmPNlDewE7yEhE5V25Bnlt4XIFWaJC2uzdEL+MQFfS1z0qu6BsEpv
	IxjJvzjtZvcYPnT+c1WpvO0ApE6a8XBVHUG5fmxP1sOYAw0b+MWznwA8gKr++PcAteoEMQBlAkAFb
	Sc5rr3pneq4i8XVoqXFSnrxoTj2kAvTcb3fIU8U8Sf2BoDrcMX4JOov6SAy1BC/PI4HhsiavpjrcP
	7MIP6H2DXs46NoevQ56w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjze0-00000002a5Y-0I2b;
	Sat, 02 Jan 2027 13:59:40 +0000
Received: from mail-pi2-x08.google.com ([2607:f8b0:4864:3a::8])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzdx-00000002a2m-2xG0
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 13:59:39 +0000
Received: by mail-pi2-x08.google.com with SMTP id 41be03b00d2f7-ce46f943539so831510a12.0
        for <linux-nvme@lists.infradead.org>; Sat, 02 Jan 2027 05:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898377; x=1799503177; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mpVEjrBRYIlf/Sc3EAhkXmg3qXEPMhh9+3B6I6bKozI=;
        b=KKG+CL3kDrLyPRvh3WiYIN5pMrnyMXm2o/2LFdRcZSabwxRyPuntVJOdA5pafUyP0k
         R56idkt5kB8j8ryNk1xpNRRRVYDkOSbYkYeO2TBZSbQdfKXjBCYOt6SYHIgmKXkIJjcq
         kocR1RH18+eRSxB37Mr95ZJh+NdWIlfkf0ERgrkkhfsbzi5XbmYVAavuccauJinqAM6B
         i57KwxTsiMXR966WWb9HMk8pF+toYe+p6V4Rf1qYRafLkxU3px/G/v/U2Xy6zlOGSpgW
         9KXMR2BGY4KhLurR35JRt1fFchM2FVsr9UmiHoZmc5gjCcly4IcWHGdMyN+ZwGtXskvf
         SJRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898377; x=1799503177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mpVEjrBRYIlf/Sc3EAhkXmg3qXEPMhh9+3B6I6bKozI=;
        b=kE63F/dcXYrI9WoxHG5Tp22ZEIXw7IUEOv8+jjFbOsqka1TX9rQ3Q48F7dJnInq7lh
         1oAjSoBETTg7ZVv+vVVJ2Nj4Cl3YKHAl0LcTP8Hoht9RVkv+T/i1wKFSjaBoceV6QOYv
         GL6J4VkhMjSddtjp98RYY4+7XNkarVSq+lCHw0GhuNbON/8GbQ7yZBhaeGNizR2Lgh2K
         lwPRT2FGj9LTU6c0vZcdKL1Ip707rdEOFnYWc2/z/z0OYC0kLbcNo4TWFUzNOA+DDOUi
         D7Pf9/vcutplgz6JbwOS+LWaBJ5Hp+76GEX29G3nn/9BwI+167MRmwoswj/bGqfQQ1cW
         Bnog==
X-Forwarded-Encrypted: i=1; AL+hErF+7tNet+WxqPuRRmnC7rA9OI1du8JNxDAobidbJ8Wn6oHOydml29AtUBcucI6VYT/KzEzCEhW9UpTa@lists.infradead.org
X-Gm-Message-State: AB4q+uEMs2ukBkAfUAqTngBLnPsdL+6VsCG3NV16QIed8yVNTHui5xdP
	O196zNOyAQfTF20QEg1iL4bZsgPdfbQc0DF2z2ZXpzorZVkYasUv6LEb
X-Gm-Gg: AZFdTZctt48jJpQq5wpo5tQ8Tjf99zrldn9N6Q1RxTyL48OXOglSod2XZ63pzv+rNVW
	QaOJPrDieaUF6gzAMpLkDFox+0BvCxG0dNvGTVdXQwRBEn+G+0bNqOW6whw8/VnkInG8k5P/vyp
	OwGrqDf+fI6O3ALDVpqPAUZ7TRkbWZIURF0fuw/dg9xo4jGogzT9crkFgwSIVaaQk32Y5e9afVf
	bj6ng91hyPXptsb1uO1RrN2SOGuaKqPiTW+nzL7P6i6t1ier3vd9L6dfMzKm2fhrkhlnV2sBM9A
	e0savyThP/CngpWTk6W+fOR51rLxoXlUVC45Lwfn9oZqghvp8UDQc4Diax3coP5vI+5qyzi6i0B
	hU3Fg74Zajc4DBq51mBfUs3aH3hhXhOIGXoPXyduU6N3nAUqVdX+OOGizOxYoMsU60oVI4ZE1hw
	12PkdRQfJzKSgxCalExNlutduD7Rv9wRzkNYGDpwrETWs81PrTDkbckeGsA2DRFQfQ1apxwkYHU
	I70PhzKaMVSy63pbgF9Khb8ptKF2J6r0HOcywXYXVRceJY8v029wGmmfZ1/fN5SoKBe6f+TGKdp
	70hXRefkr8g1H2NfuTflnGMyTAlyd4NKPpurr6g3HrrLcjBKLEitbMUnWz8uaungKvZ6QG4J1jP
	CO9WWLw5fuHPFgNCTLNEsdfQKaqdN/TqiOG68TWdUlcSTHkgXMEdV53gsdVqdXVD5I2/j8XscPr
	t/x2F1TSzNHGUt9hDPVVHMmhKiUzwr2RPl7NyhpPCiUa9jrPbFiveLHMaFV6p5OiE7MhowJU97H
	FsetUigQUI=
X-Received: by 2002:a05:6a00:21d3:b0:8f2:2d39:683b with SMTP id d2e1a72fcca58-8f274dfc872mr19818680b3a.22.1798898376801;
        Sat, 02 Jan 2027 05:59:36 -0800 (PST)
Received: from localhost.localdomain (111-242-183-85.dynamic-ip.hinet.net. [111.242.183.85])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm30779691b3a.21.2027.01.02.05.59.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:59:36 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Logan Gunthorpe <logang@deltatee.com>,
	linux-nvme@lists.infradead.org,
	dennylin0707@gmail.com
Subject: [PATCH 3/5] nvmet: reject passthru I/O that needs a separate metadata buffer
Date: Sat,  2 Jan 2027 13:59:18 +0000
Message-ID: <20270102135921.307144-4-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102135921.307144-1-dennylin0707@gmail.com>
References: <20270102135921.307144-1-dennylin0707@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_055937_749380_DFE06450 
X-CRM114-Status: GOOD (  12.88  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvmet_passthru_override_id_ns() tells the host that metadata is not
supported.  But a host can still send a Read, Write, Compare or Zone
Append command to a namespace that keeps the metadata in a separate
buffer.  No such buffer is mapped, so the controller uses address 0 for
the metadata.

Reject these commands.  Still allow them if the controller inserts and
strips the metadata itself, as no buffer is needed then.

Fixes: c1fef73f793b ("nvmet: add passthru code to process commands")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 drivers/nvme/target/passthru.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
index 74ff904a7725..37dd14ee0986 100644
--- a/drivers/nvme/target/passthru.c
+++ b/drivers/nvme/target/passthru.c
@@ -346,6 +346,11 @@ static u16 nvmet_passthru_check_rw(struct nvmet_req *req, struct nvme_ns *ns)
 	if (head->features & NVME_NS_EXT_LBAS)
 		return nvmet_passthru_check_len(req, len + nlb * head->ms);
 
+	if (head->features & NVME_NS_METADATA_SUPPORTED) {
+		req->error_loc = offsetof(struct nvme_rw_command, control);
+		return NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
+	}
+
 	return nvmet_passthru_check_len(req, len);
 }
 
-- 
2.43.0


