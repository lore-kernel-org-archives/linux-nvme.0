Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53A5606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 13:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XmIFxGVF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U8tDZp+m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bzicv7TqfxlTjUcx7y8jTvR2BSX3yUHrLn2Gdn0KUJA=; b=XmIFxGVFWVfjnB
	XZ/0t+ZNU83nt59dd3mRFCmMM/9CptjQSklHxPnfHpv+BU2SREFjLbK4DwpAtUmbrQL94nCQgl9/i
	LRT6ftTLORWJPBS/k7liK+Z7+vgc6qW6xHwJNrD70RhCbEi9l+IvDRt5SLiC1ssgtWIXZmBc9RfNs
	UMEfevZ7hbMpziOyNrVCAw3JjmHevoaTLtDlw9VpdgQtbnRcwS+PKuASNK1ymJPvMbmbtVoO1KOSq
	GzA20GVkNVMNrjFvzDnVxBJ6SQZqiveljVNlSDP+0tPva6zhSzV06DXNO6lcOCSezMimpmWC8PGqi
	N+V3I4K8BbhXcrsxzslQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzdx-00000002a2r-2EYq;
	Sat, 02 Jan 2027 13:59:37 +0000
Received: from mail-pi2-x02.google.com ([2607:f8b0:4864:3a::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzdu-00000002a11-0lhM
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 13:59:35 +0000
Received: by mail-pi2-x02.google.com with SMTP id 41be03b00d2f7-ce465f05a2aso1920334a12.0
        for <linux-nvme@lists.infradead.org>; Sat, 02 Jan 2027 05:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898373; x=1799503173; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bzicv7TqfxlTjUcx7y8jTvR2BSX3yUHrLn2Gdn0KUJA=;
        b=U8tDZp+m/p4KiJmPejxXnGloNz69J+qgTefdsl0HI6/GOq2czz+3zaizhAjquiVU85
         sCeYjb/rQIW6RftafOZA4yQ7DsLOUe9gjFMUvUDrhs1B8wAAUAqsFrZKoOxtJ3+3F+Mx
         rXnwS0iOmtonwCnSWqnAwYQxWvvFhz5M7VOvYro/O+QT56FmRHdx0Kaj5fGuEtuuPUam
         ZCgvDrz0zQju26iB6wOJYsBRrdHxMppE01EXMnbq+F/86tNxIzmwfEPtRHWI4LY8FiNA
         8WBclXWfL691R8KEDHDFPYogNufbMLMNDK6Hdh+y6N43bPg2bnMGPaynuY99kAdbiVBE
         CudQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898373; x=1799503173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bzicv7TqfxlTjUcx7y8jTvR2BSX3yUHrLn2Gdn0KUJA=;
        b=gGAcaUVvmUuC/1HHLlo9DEOSr7sqOOyi1ZLOo1X+fUYZEAgJTYYLvv04Kb7C2KJDiZ
         wHSGwNCmuRD27j8SvsttpTUra47lQKefsMNiHjDSjiv+WgoAZth0qID3OGguIw3usH+H
         q8pN7kd24QJTd6LFeEIwPEX0eQ7tlpoi9DvlYTj4lNn+QKp7Fx6DUmd769/Agx499RUp
         ubdkFtA/cdfg7K2eAk8oxs2hsurLn3xJFO1zqps656ei0xp9YH/V93byn3qIwbf8WsGz
         GJJU7bZpqBE5RyL81QZVs5Iz+P7lgAVoyflSQPR0dqHRiBRvnytnl8ib9wTt4sG0Le2M
         wGWg==
X-Forwarded-Encrypted: i=1; AL+hErF8YmiXqJw4Nzz9j7BKjf9Dm40wLVgiewNK9cVwTR7rIpulywJrwc7K1VHwJdrnk4ULI2BbIQ/gZewm@lists.infradead.org
X-Gm-Message-State: AB4q+uFu5+Lel6MsIXtCInqUZuE4r7AVs/ztarKp+zBUibHe6r435kK5
	8JJTv+cm7q/z1OQVE0A62pXy3CXzCf3D51DRlkbrGBoh0qmFmy6aN1q1
X-Gm-Gg: AZFdTZdoasHfUYmZkTwPlttRCSUF5EFidAgxt5r7uq2bJXIakTXaDXdsO/AL4yj5lDZ
	HAupnNodLiy/LTrSNF4ur5iC0GFMTjQZnneuC56SXqD5lG8Cd6f620mNimw0a3T8njTN3QLBfRI
	4tI6+F09Nn0evGeZV8UjLN9xOfrvRKgmCsiybCWfNn2UeEVRJlFpJNnLezPULn3HNyNWDjfAMEe
	K3qWALwATzktL4RDCy1pDoURGuHzHVgdgJa5QTL8jPWO1SNRRycRtEWsx4sUnYq5nK+FDkN7Mg1
	MBjqveRNTCBy56RfX8EWB5PKN9nNL2Tw0LKol9FMUhX9uDTYcVvP0q8gLx2fqo5FX6tmEyRurXM
	SuYPUXdqDTvleSXYs8huLS4xLtcJSkPQpz6QVoauMumFef5meyKibnnKtVVGOni8MFIDQIj3XcS
	z8KlCn0+SJ9Zdbn4yfqz/6OKyh3TZco87HsM9hJjkAOioIRgx94DdWwdlDO12viOInLDTMaw1X0
	076tJQksvew3cRW8tR98ErYPtCPJE6VKaVdlGp9ap13umgCvAYnSrJvamWmMCI9cFsZVnQsFPSR
	MNQFW4CmvCp3KnSLj4Ln4AGrkxjXJhXvL6fZnOoc+7u7LqT1pe4XBnP/8GQH+zhjPFskVLpWmXt
	oKKQN1EgbCTaUqqqsBgwE0rCIRfB8/qP8zjCDkp4wpVCPSwPbGuiGtWJKkOa7qGpsLfaowuWWLp
	AG/6Gn9EOZEG9YRq5y/02t+SMvX82K6XNt4EV+9Ky70tnSQZTMCIv4gLlhmafHeGE=
X-Received: by 2002:a05:6a00:2e13:b0:8f2:40d8:aff8 with SMTP id d2e1a72fcca58-8f274dafdf9mr29475955b3a.12.1798898373293;
        Sat, 02 Jan 2027 05:59:33 -0800 (PST)
Received: from localhost.localdomain (111-242-183-85.dynamic-ip.hinet.net. [111.242.183.85])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm30779691b3a.21.2027.01.02.05.59.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:59:33 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Logan Gunthorpe <logang@deltatee.com>,
	linux-nvme@lists.infradead.org,
	dennylin0707@gmail.com
Subject: [PATCH 1/5] nvmet: don't send the host's data pointers to the passthru controller
Date: Sat,  2 Jan 2027 13:59:16 +0000
Message-ID: <20270102135921.307144-2-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102135921.307144-1-dennylin0707@gmail.com>
References: <20270102135921.307144-1-dennylin0707@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_055934_233082_BF6EC053 
X-CRM114-Status: GOOD (  15.49  )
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

nvmet_passthru_execute_cmd() copies the command of the remote host into
the request for the local controller, including the data and metadata
pointers.  nvme-pci only overwrites the data pointer when the request
has a data buffer.  A command with an SGL length of 0 has none, so the
controller uses the 16 bytes sent by the host as PRP1 and PRP2.  The
metadata pointer is never overwritten.

A remote host can thus make the controller read or write memory of the
target at an address of its choice, unless an IOMMU blocks the access.

Clear both pointers in the copied command.  A command without a buffer
then uses address 0.

Fixes: c1fef73f793b ("nvmet: add passthru code to process commands")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 drivers/nvme/target/passthru.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
index eccb5c7bfd2f..973b61d2129e 100644
--- a/drivers/nvme/target/passthru.c
+++ b/drivers/nvme/target/passthru.c
@@ -325,6 +325,7 @@ static void nvmet_passthru_execute_cmd(struct nvmet_req *req)
 	struct request_queue *q = ctrl->admin_q;
 	struct nvme_ns *ns = NULL;
 	struct request *rq = NULL;
+	struct nvme_command *cmd;
 	unsigned int timeout;
 	u32 effects;
 	u16 status;
@@ -352,6 +353,10 @@ static void nvmet_passthru_execute_cmd(struct nvmet_req *req)
 		goto out_put_ns;
 	}
 	nvme_init_request(rq, req->cmd);
+	cmd = nvme_req(rq)->cmd;
+	cmd->common.metadata = 0;
+	cmd->common.dptr.prp1 = 0;
+	cmd->common.dptr.prp2 = 0;
 
 	if (timeout)
 		rq->timeout = timeout;
-- 
2.43.0


