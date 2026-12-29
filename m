Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041E1606A31F
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 03:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T9SOnjzE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTeuFAr6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=AlgWbHzwoMYjluLpL+Q/J3B2v27YFrwytosYu3V6gf0=; b=T9SOnjzEldaEx98XZYt3G1j7wb
	anSU1QNeYYVZLQXwCB433UKZpnerugHnWhv87CjZRDf+igHdXrz6dXhZgpco9DfVcgPTorvwZ7oB8
	BQX7VF2OqCf3vMaab1qakFoW3lu0fSlDeEcnKicVjWt/KngYG7DkVtqZHxSjdOdCf6S6IF5Nv9YB6
	y9uT86mf1lEjWk0/t00RwlhKRquCnQiYuwb3vsnB8ICZBEKD5MySLp/yzNQqGkwwDqXKzrhOMTQ91
	P9Gp0VWM3R2kbzqt/OP+qXhtnKV9BksvVYUTvBkie9Iyjjiw+2uhWgXJpmQj5V4js0EA2CEiqEHnk
	bAxS6SNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOIl-00000003N92-1xOv;
	Tue, 29 Dec 2026 03:55:07 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOIi-00000003N8h-2Yrt
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 03:55:05 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38ab327ff1bso3839396eec.0
        for <linux-nvme@lists.infradead.org>; Mon, 28 Dec 2026 19:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516504; x=1799121304; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AlgWbHzwoMYjluLpL+Q/J3B2v27YFrwytosYu3V6gf0=;
        b=NTeuFAr6D9CKANECrjpmS7GOcDk0b3AU8VvtbfSoSBp594xAHYNV3CFTzYCL2vRSJr
         2cdKL/5jRPCK5IAdBAekjCinwYYBxjs5V5VPhIifBWbnYuUb1c0TRc48pIJnFNuprITl
         iyUaxfSc/wbT7BnzhYvYqIT8ZreelQbpq8cBQFS5BCq78vkfY5GQ3ACs7gASzVbyafXG
         Z2RBWdZMbnzClOpqbpe/p23oMvaOD5opCsZ40Xj9b3vQWgbV9f1fvl1YCPY5GJD7VEb+
         9HwQ/jmNjVfOkqzgJmiJEOByC+Eqcl4jyng+F4/QSKHtlUJ6XBJ4tz4lBQ6b+AsBIW4v
         RRqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516504; x=1799121304;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AlgWbHzwoMYjluLpL+Q/J3B2v27YFrwytosYu3V6gf0=;
        b=QLdL/v+3XHiIiPkvjRXvIpN5+kUkfjz8hz4vJDeecWO4dGhJqeGhUsPOut4Xs2MjEd
         TUFJ8N07PSU5Hra2H8b0bFjS1LyxeXDjejEoRQx/8C5dMxCo5tWBo8TSndWyxQL8gj96
         dbQmw9DKXAuyUBrznS95NrSPFAtwXrFVDspWCD69/YMz75OJrt8DltImmCq3lfxdxAMz
         P9sEIQHfxTQeZAN58w44JJaRptTDdHikViaCEhqL9pWWWd4KgOeT51aoe3Evk6WKtgkG
         HK7U2KlJzMszGSoevGN9BYt1rQN3Dbb+S042R6e5DlQZHytW6kpQkO9ghOynmnXIJkL1
         TbiA==
X-Forwarded-Encrypted: i=1; AL+hErEws5Epb9il9HlTuK2nX3YbfrLP1WFd/43Vg02bE7pEm8Q7mVaYPc4oliCnwzgTY73njGWYmUTsPaDk@lists.infradead.org
X-Gm-Message-State: AB4q+uEz72HnxLHyA3sGhD0QPMNcOqRzaICXqn/pZjdB1xmpl3S9mJaT
	AAe0E+ei706ifU00nLOXvzPE/5MX9RR1O5P6dCRwMc5cC0DycEFLRgle
X-Gm-Gg: AZFdTZctzirwDTmfhDtjVy/CkNNnxhCCwDeIZlRhAup4pSbU+iSiDo029XlGhUeO8IE
	3eOMR9SJX1pWLZQs2We5JXlcrPatkLze+FXsjTrHi4tukKOaO5iFEB4c9nCawah8gwkaP/cVG7t
	mPPTzGb0JmwGN11LliaSlAsr0zRIQLfLjNsCN0nxsdznBgMe5ERwXb377WErCBOea6jIpyG8qkA
	04TqDADpZo+FvT6UZrrAfHydKBzimEkJujnj3jKAy3yylgJT05PD59/pC+v1ol7Y6SIkuvEFaNN
	L7RCfPXDA8CjiC8D3umc5/NWC8hH5MRu95SiY95j0mGyQfstIbTc5KCw5tDx2blz7DXCCNA49na
	Xv5KU2kic9j+Te9yjE5cWhHBtxrjB/lkFUpIEBzd2XODIj6lvk3BCH8aH8Z6fFlH5W7OFL0T35n
	mnlM4x2OztAfKp7YVnF+YMH+YL5JvE7pFtrUbdqp4+bwyTn10/kPydA09PY7wjBsyR5djnOg9Wx
	XLU5KzS1rJypHqwxKfB7Ngt5oDRaO7s8CgOPz3+7fXH2NKcIvBqQWcxsT+HDPIkQt+deDifokEO
	zsmMn7/lg+uJtI58I+pnM/DliLkLchSfhTUx30FiHjrYHIhMeTGv4aGhkgWGoHmXcO9/UaJwXnN
	+u/SEX2jCDk12RvXXCwr+4AXan5axs/pypaQZaJC1vAFLl7zqcFPtu7s9+zM+2clyf5Np+8C3bE
	7H8ZPRBu3w/A4ykMbfX70MCsFhs7oPVmXFP0eGHT0=
X-Received: by 2002:a05:7300:b597:b0:38a:adc5:4053 with SMTP id 5a478bee46e88-38b27a7cd2dmr35698429eec.12.1798516503521;
        Mon, 28 Dec 2026 19:55:03 -0800 (PST)
Received: from greatness.localdomain ([117.196.253.187])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm71312786eec.3.2026.12.28.19.54.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:55:03 -0800 (PST)
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
To: hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com
Cc: kbusch@kernel.org,
	nilay@linux.ibm.com,
	zhangjiayi1014@gmail.com,
	linux-nvme@lists.infradead.org,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>
Subject: [PATCH v2] nvmet: fix hang when an AER runs during admin queue teardown
Date: Tue, 29 Dec 2026 03:54:43 +0000
Message-ID: <20261229035443.3361-1-soumyadipsaha1990@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_195504_657016_5F651D19 
X-CRM114-Status: GOOD (  18.45  )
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

nvmet_sq_kill() completes the pending Async Event Requests of the
controller with nvmet_async_events_failall() and then kills the queue
reference. An AER that already holds a queue reference, but is executed
after nvmet_async_events_failall(), is still added to
ctrl->async_event_cmds. Nothing completes it anymore, so its queue
reference is never dropped and nvmet_sq_destroy_killed() waits for
free_done forever:

  nvmet_sq_destroy_killed
  nvmet_sq_destroy
  nvme_loop_delete_ctrl_host

nvme-loop can hit this because nvme_loop_submit_async_event() takes the
queue reference and then leaves the execution to nvmet_wq.

Add a flag to struct nvmet_ctrl that nvmet_async_events_failall() sets
before it completes the pending AERs, and fail new AERs in
nvmet_execute_async_event() once it is set. Both run under ctrl->lock,
so an AER is either added before the pending ones are completed, or it
sees the flag and is completed directly.

The PCI endpoint driver creates the admin queue again on the same
controller when the host re-enables it, so clear the flag in
nvmet_sq_create().

Fixes: a07b4970f464 ("nvmet: add a generic NVMe target")
Reported-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
Closes: https://lore.kernel.org/linux-nvme/20261222163222.277985-1-zhangjiayi1014@gmail.com/
Signed-off-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
---
Changes in v2:
- Use a flag in struct nvmet_ctrl instead of percpu_ref_is_dying(), as
  suggested by Nilay. nvmet_sq_kill() is no longer changed.
- Clear the flag when the admin queue is created again.
- Drop the Tested-by from Jiayi, as the code has changed.

v1: https://lore.kernel.org/linux-nvme/20261226055119.18189-1-soumyadipsaha1990@gmail.com/

Tested on nvme-7.5 (aa83af9da4f6) in an x86_64 virtme-ng guest with KASAN
and lockdep. Four threads connected to the discovery controller through
nvme-loop and deleted it again for 60 seconds. To make the race likely,
nvmet-wq was limited to one busy CPU at nice 19 through sysfs.

  without this patch: all 4 threads hung, after 185 connects in total
  with this patch: no hang in 821 connects in five runs, no KASAN or
                   lockdep report

Only nvme-loop was tested. The PCI endpoint case was not tested.

An AI assistant (Claude) helped with the analysis, the code, the test
script and the changelog. I ran the tests myself.
---
 drivers/nvme/target/admin-cmd.c | 5 +++++
 drivers/nvme/target/core.c      | 9 +++++++++
 drivers/nvme/target/nvmet.h     | 1 +
 3 files changed, 15 insertions(+)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index f12d8309864..095bad46b8b 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -1593,6 +1593,11 @@ void nvmet_execute_async_event(struct nvmet_req *req)
 		return;
 
 	mutex_lock(&ctrl->lock);
+	if (ctrl->async_event_stopped) {
+		mutex_unlock(&ctrl->lock);
+		nvmet_req_complete(req, NVME_SC_INTERNAL | NVME_STATUS_DNR);
+		return;
+	}
 	if (ctrl->nr_async_event_cmds >= NVMET_ASYNC_EVENTS) {
 		mutex_unlock(&ctrl->lock);
 		nvmet_req_complete(req, NVME_SC_ASYNC_LIMIT | NVME_STATUS_DNR);
diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index adbdc6f51a4..fc4b2903ab4 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -142,6 +142,8 @@ static void nvmet_async_events_failall(struct nvmet_ctrl *ctrl)
 	struct nvmet_req *req;
 
 	mutex_lock(&ctrl->lock);
+	/* From now on, nvmet_execute_async_event() fails new AERs itself. */
+	ctrl->async_event_stopped = true;
 	while (ctrl->nr_async_event_cmds) {
 		req = ctrl->async_event_cmds[--ctrl->nr_async_event_cmds];
 		mutex_unlock(&ctrl->lock);
@@ -1134,6 +1136,13 @@ u16 nvmet_sq_create(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq,
 		goto ctrl_put;
 	}
 
+	/* The admin queue can be created again on the same controller. */
+	if (!sqid) {
+		mutex_lock(&ctrl->lock);
+		ctrl->async_event_stopped = false;
+		mutex_unlock(&ctrl->lock);
+	}
+
 	nvmet_sq_setup(ctrl, sq, sqid, size);
 	sq->ctrl = ctrl;
 
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index 9a7350cb145..39e12cad578 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -299,6 +299,7 @@ struct nvmet_ctrl {
 	unsigned long		aen_masked;
 	struct nvmet_req	*async_event_cmds[NVMET_ASYNC_EVENTS];
 	unsigned int		nr_async_event_cmds;
+	bool			async_event_stopped;
 	struct list_head	async_events;
 	struct work_struct	async_event_work;
 
-- 
2.53.0


