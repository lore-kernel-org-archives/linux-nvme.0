Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F08560A262B
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x7/qTo5c;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=DHNz/oAU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J+jQZ7T+NgUwKlknq+mU0xQy2bO7dQPc7cowdOnSswM=; b=x7/qTo5cHwAhZU
	JAwyFfl69JYK2PBuEYdj0yBlnkxaHWKP8DJ8/kfe65apxUY9BhgRILy24pscikM4eG6YA7xk0ouM/
	1FC5gyfqzrSj/NulXVdbJNRUPM6FK7TSQtOsrElOiTMbaZYwV4K7o2zndnawMoD/onff/palZrE2T
	Wjs1eaKqSb4VPNvOiblYAMqKgb5JAIQUiw5VImjdVkJeuOGem+AMyMmsXMqpLUwCM8Nr1b9faHClc
	QG3JO0I1zeiMNYE0LWqX0TuX97SkVJzW48mJOfIkwryEgMBGL9NTkFIk5T+lEGKdPf1MTsQ1V1C3j
	0lsARvmRS7cJmS1tfBlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDp-0000000EPj8-1qMm;
	Thu, 24 Dec 2026 04:14:33 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDe-0000000EPVR-1jGW
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:14:24 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38a2a394335so3439254eec.1
        for <linux-nvme@lists.infradead.org>; Wed, 23 Dec 2026 20:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085662; x=1798690462; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J+jQZ7T+NgUwKlknq+mU0xQy2bO7dQPc7cowdOnSswM=;
        b=DHNz/oAUIHUnUaRAMey3f1Jf9rw5bPKqTvDJKWGIO4P1rYiAjcSnsfufRagkvWl+4l
         v0xSJrbCwFrCWexlXBWh7OHbDJcw9r/6Bv3eKz9ScrAAyv3F7ytw0bx1uIEj4O0YYuCS
         h6wc3KQGxnFnr4AY0BQzOM0eRwApPz24gLlVXcNGjub6qn0dhVEAcamm//Tyf9TEOSrS
         e9W6w0wy5ny06Q4m5aeNfBSRDqlqsgV/ZJwL3VSedwmncPhwAEobFi5nvrIw2TqhUPfc
         gFTHmNPOXImv1oyYTsgtieiVlWTAPEQxnG37W2kCOA883LOjEk9IFYvNMLFTbK8/qj1B
         /IWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085662; x=1798690462;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J+jQZ7T+NgUwKlknq+mU0xQy2bO7dQPc7cowdOnSswM=;
        b=aLj8IzcJ8UXH1260m/bcnkQYbAn10PKj6jpKLvpkbFXN6EzXgVOT+ArEL5LoGxx0ek
         UxzmGdz4dDmRI0hqU0wninJtbyZbEYygZ0/l6XtLnDUpJOmALpW5F/8WVRAX2ylEnssx
         XAB9aacJ9VVNqk+raZnV21tbl6gJ1qbi+arr7tARth0PWKUZ4hy7Jzd6+pVBTSpISqrR
         /9URb0v4w0GnVbYeuOBNCh04CijL7UhUpyVfj97ofRNQalw0e5tzYuFlt414cIn8a8wE
         8FZMJh7csUXHLCuBbh2EISUBbv48IvvO+olv38FAbMBwMLO30KbmJuJN1OVzSu/RC9/B
         /yVQ==
X-Forwarded-Encrypted: i=1; AL+hErEzV91vONVfrE6LeICwq5JGYH2d+OBlbJNnF0Kdn4vYv6cOPOh88T8WWupUU4HhXzIGuuLdWKdh3sXt@lists.infradead.org
X-Gm-Message-State: AB4q+uFLfasWb9XROAYtATaucfR6wmXqX9Z1+RB6g4o6MS5kKj/D97Mc
	k4OE6BMpLBwN2v0GcJ1yIz1UlCewXSjibCq+F3nGsLm4RoXHXUhFeHSqtbAwSsS8EzQ=
X-Gm-Gg: AZFdTZfQn4Yjzmpa92N9wECVrryQDzvjZ2LLRVKXj4t+vn2CkLWynwGEBwOsC2vwta1
	6lYyS6ORf02yGgXxRLLprkLsuR/iLU0BVD5AKDuzvX1PQBLgYizudbIEnyVbAeIFwft1T0XRhBD
	x40DtRtwHUz21o207CbWow0JEs+L3bi9GHebuTnK9OV+lDJfg8iBbAQr/GD06Oc/AkfsQGVP+Ap
	ZF9CdqWmnY16XY1tM5Bi3eyn6k04+b1mpktXbBJt4B+rdA/EHNhsZyu75lidYNk/lINfKysrD0Z
	eKgAzSvL6yyqK3jgzEggc9Q1dxFIMrw4ZR4UcBh7miXKr7mQLVSX2/l/x+atpxZA1mH/d6xIZ8+
	1rV8+D7T5SFv6rBOmH1QlF7m4XxnaeW8rTqEO0eY71kmOO7cLHh/DFRacjAwGZmCkcLKxSVnhwZ
	CHd00trJ9j8A12aYLgAGFEBLiU1upwkN8b7Pb9FJiAuDCgxD22o5hhdEDRDfD3wc1ZASAVGkuVe
	dvn96z4HMTyFN8pSniR1Eye4MSdRg//25oWVXBaQpbhw5WiLBHv91R3DhEk8JnEf3JN/UHpX0NZ
	QslNSunmX0F1jHJwvvpoJhGZeLytWPyaCqELI1IqcFMIB3IRvpHvemmfKCedHnvQGbAAYKE0+b9
	ygwjQy5XTvcLnR9U+9JcFTXAM
X-Received: by 2002:a05:7301:4195:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38b148103e0mr11533999eec.4.1798085661541;
        Wed, 23 Dec 2026 20:14:21 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:20 -0800 (PST)
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Dhaval Giani <dgiani@purestorage.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Mohamed Khalfella <mkhalfella@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 07/17] nvme: Introduce FENCING and FENCED controller states
Date: Wed, 23 Dec 2026 21:12:54 -0700
Message-ID: <20261224041350.4091690-8-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224041350.4091690-1-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_201423_213230_4992A116 
X-CRM114-Status: GOOD (  24.19  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce two new controller states, FENCING and FENCED, and the state
machine transitions needed to support them. Transports will move a LIVE
controller into these states when an error is encountered; this patch
only adds the states themselves.

FENCING is entered from LIVE. While in FENCING the queues remain alive
but new requests are not allowed to be sent, and the controller cannot
be reset, since a reset cancels inflight IOs that must be held until
either CCR succeeds or time-based recovery completes. A new request
issued to a controller in FENCING or FENCED is not sent. A multipath
request, or one that must not be retried, fails with a host path error,
so a multipath request is retried on another path. Any other request is
requeued until the controller is LIVE again, the fast I/O fail timer
expires or the controller is deleted.

FENCED is a short-lived state entered from FENCING once fencing is
over. It is the only state from which RESETTING is reachable, so a
manual reset cannot take effect while the controller is in FENCING.

Deletion is allowed from both states. Callers of nvme_delete_ctrl()
assume deleting a live controller cannot fail, and they cannot wait for
the fence either. RDMA device removal and the TCP/RDMA module exit
paths hold the transport's controller list mutex, which ->free_ctrl
needs when the fence drops the last reference on another controller.
Instead the transport's ->stop_ctrl flushes the fencing works, so the
delete path waits the fence out without holding any lock.

A controller deleted while fencing does not keep the fence's hold on
its inflight requests. Once the state leaves FENCING they complete as
in any other delete and may be retried on another path before the
fence would have ended. This is a known limitation, to be addressed
separately.

Start the fast I/O fail timer when the controller enters FENCING rather
than when it reaches CONNECTING, and let it expire in FENCING, FENCED
and RESETTING as well. The time spent fencing then counts towards
fast_io_fail_tmo, just as the teardown did when the controller went
straight to RESETTING.

Update nvme_available_path() to treat a controller in FENCING/FENCED
as an available path, both states are non-terminal, add the state
names to the sysfs state attribute and document them in
Documentation/ABI/stable/sysfs-nvme.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
---
 Documentation/ABI/stable/sysfs-nvme |  5 ++--
 drivers/nvme/host/core.c            | 41 +++++++++++++++++++++++++----
 drivers/nvme/host/multipath.c       |  2 ++
 drivers/nvme/host/nvme.h            |  4 +++
 drivers/nvme/host/sysfs.c           |  2 ++
 5 files changed, 47 insertions(+), 7 deletions(-)

diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stable/sysfs-nvme
index 00073fe2f522..176000b6397d 100644
--- a/Documentation/ABI/stable/sysfs-nvme
+++ b/Documentation/ABI/stable/sysfs-nvme
@@ -156,8 +156,9 @@ KernelVersion:	4.11
 Contact:	Sagi Grimberg <sagi@grimberg.me>
 Description:
 		Shows the current state of the controller. Possible values:
-		"new", "live", "resetting", "connecting", "deleting",
-		"deleting (no IO)", "dead".
+		"new", "live", "fencing", "fenced", "resetting", "connecting",
+		"deleting", "deleting (no IO)", "dead". "fencing" and "fenced"
+		were added in 7.5.
 
 What:		/sys/class/nvme/nvmeX/numa_node
 Date:		November 2018
diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 01f11d2ff142..b613a8e1689d 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -190,8 +190,15 @@ static void nvme_failfast_work(struct work_struct *work)
 	struct nvme_ctrl *ctrl = container_of(to_delayed_work(work),
 			struct nvme_ctrl, failfast_work);
 
-	if (nvme_ctrl_state(ctrl) != NVME_CTRL_CONNECTING)
+	switch (nvme_ctrl_state(ctrl)) {
+	case NVME_CTRL_FENCING:
+	case NVME_CTRL_FENCED:
+	case NVME_CTRL_RESETTING:
+	case NVME_CTRL_CONNECTING:
+		break;
+	default:
 		return;
+	}
 
 	set_bit(NVME_CTRL_FAILFAST_EXPIRED, &ctrl->flags);
 	dev_info(ctrl->device, "failfast expired\n");
@@ -596,10 +603,29 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
 			break;
 		}
 		break;
+	case NVME_CTRL_FENCING:
+		switch (old_state) {
+		case NVME_CTRL_LIVE:
+			changed = true;
+			fallthrough;
+		default:
+			break;
+		}
+		break;
+	case NVME_CTRL_FENCED:
+		switch (old_state) {
+		case NVME_CTRL_FENCING:
+			changed = true;
+			fallthrough;
+		default:
+			break;
+		}
+		break;
 	case NVME_CTRL_RESETTING:
 		switch (old_state) {
 		case NVME_CTRL_NEW:
 		case NVME_CTRL_LIVE:
+		case NVME_CTRL_FENCED:
 			changed = true;
 			atomic_long_inc(&ctrl->nr_reset);
 			fallthrough;
@@ -622,6 +648,8 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
 		case NVME_CTRL_LIVE:
 		case NVME_CTRL_RESETTING:
 		case NVME_CTRL_CONNECTING:
+		case NVME_CTRL_FENCING:
+		case NVME_CTRL_FENCED:
 			changed = true;
 			fallthrough;
 		default:
@@ -664,8 +692,9 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
 		if (old_state == NVME_CTRL_CONNECTING)
 			nvme_stop_failfast_work(ctrl);
 		nvme_kick_requeue_lists(ctrl);
-	} else if (new_state == NVME_CTRL_CONNECTING &&
-		old_state == NVME_CTRL_RESETTING) {
+	} else if (new_state == NVME_CTRL_FENCING ||
+		   (new_state == NVME_CTRL_CONNECTING &&
+		    old_state == NVME_CTRL_RESETTING)) {
 		nvme_start_failfast_work(ctrl);
 	}
 	return changed;
@@ -828,10 +857,12 @@ bool __nvme_check_ready(struct nvme_ctrl *ctrl, struct request *rq,
 			     req->cmd->fabrics.fctype == nvme_fabrics_type_auth_receive))
 				return true;
 			break;
-		default:
-			break;
+		case NVME_CTRL_FENCING:
+		case NVME_CTRL_FENCED:
 		case NVME_CTRL_DEAD:
 			return false;
+		default:
+			break;
 		}
 	}
 
diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index ae8059366b57..a987e2413acb 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -538,6 +538,8 @@ static bool nvme_available_path(struct nvme_ns_head *head)
 				continue;
 			return true;
 		case NVME_CTRL_RESETTING:
+		case NVME_CTRL_FENCING:
+		case NVME_CTRL_FENCED:
 			return true;
 		case NVME_CTRL_CONNECTING:
 			if (!fail_on_ctrl_loss)
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 96d1762af41d..e1619d41da28 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -320,6 +320,8 @@ static inline u16 nvme_req_qid(struct request *req)
 enum nvme_ctrl_state {
 	NVME_CTRL_NEW,
 	NVME_CTRL_LIVE,
+	NVME_CTRL_FENCING,
+	NVME_CTRL_FENCED,
 	NVME_CTRL_RESETTING,
 	NVME_CTRL_CONNECTING,
 	NVME_CTRL_DELETING,
@@ -909,6 +911,8 @@ static inline bool nvme_state_terminal(struct nvme_ctrl *ctrl)
 	switch (nvme_ctrl_state(ctrl)) {
 	case NVME_CTRL_NEW:
 	case NVME_CTRL_LIVE:
+	case NVME_CTRL_FENCING:
+	case NVME_CTRL_FENCED:
 	case NVME_CTRL_RESETTING:
 	case NVME_CTRL_CONNECTING:
 		return false;
diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index bf2ed0b82baf..74c9933c5830 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -545,6 +545,8 @@ static ssize_t nvme_sysfs_show_state(struct device *dev,
 	static const char *const state_name[] = {
 		[NVME_CTRL_NEW]		= "new",
 		[NVME_CTRL_LIVE]	= "live",
+		[NVME_CTRL_FENCING]	= "fencing",
+		[NVME_CTRL_FENCED]	= "fenced",
 		[NVME_CTRL_RESETTING]	= "resetting",
 		[NVME_CTRL_CONNECTING]	= "connecting",
 		[NVME_CTRL_DELETING]	= "deleting",
-- 
2.56.1


