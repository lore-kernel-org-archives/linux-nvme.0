Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A8E606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 03:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wn32lsYJ;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=QWg0VcaI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=H+VaAp2hL6uAs0mjD8SZ9j+rpIYpzZSZOUn6zbfYH9U=; b=Wn32lsYJWmb9uvSXmpN+gGej0B
	Z722PldZ7Tfkt3MpXWHbDXeRBnZ/jRXVMcNfDQIW88CL5bT7uOSixLwwcqwf1HtABEwITlFnNoVDM
	GgK13Dx51kdDxZUzLonIoCWjQaMokBqto5JZE0fPXAD7yEqu3/r0QmuEh3OL+bOhXQG0NlbM3spgl
	4e1wUHUB396NMA/MAEiS+fm+x/3rmmDxCQ2LbxqGfgYy7csa9Uc/tz1RzbpS4nrlpcTXFRWPwBLAA
	V8og/L0yWIxAOBdp7dUfpSQoPPmdYDF4u8YvCG5fEbSwd0GRzlWy5cVczb+nqNf4m9NtA2qcpz6N3
	WWl8E/hA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjph9-000000025yX-1CV0;
	Sat, 02 Jan 2027 03:22:15 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjph6-000000025yA-0TFW
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 03:22:13 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38ab327ff1bso5717229eec.0
        for <linux-nvme@lists.infradead.org>; Fri, 01 Jan 2027 19:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798860131; x=1799464931; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H+VaAp2hL6uAs0mjD8SZ9j+rpIYpzZSZOUn6zbfYH9U=;
        b=QWg0VcaIE+UgWYP3mP0sB56W7IFAkVRBFVHEu5lRmJ1J1fjfTB5p2PUsn/1vFuoebu
         GZFp67/lRzcJ//x3EWs2OM9/4QYlyocRpvY/OwLawFBIBCQcr4kp67QN+4BfKo2mrx6H
         BuLzGdT4Ce68G6L38K87qzArkGHnSJhsO6K/gZj9JwCpU1s0Cl1l6/Jo68gBOIIYKW4U
         G9fpzb4X8O6mGiEKtlB3sxkvY9M70H8BfS4wmY3UOvxUdpVGbORVhll+FJBcEL72NWY2
         ZW83/aUF2ZsPHCBRkiHKplfT1fIoaVPHzU5oOLYbh9/L9+1anNE8xcXB8uRjejt5lbDA
         tLPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798860131; x=1799464931;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H+VaAp2hL6uAs0mjD8SZ9j+rpIYpzZSZOUn6zbfYH9U=;
        b=a8yFMM20RwQ1pKYG27HuFN8ffIsg9ZBaCyJPATWD8cYHM6xevc8dWm1YyPY98NI1hB
         31otVmAUCJh3Wcu3aZVAsbOakxM5ohO8erZnJ9qLDs5q5xexN108tXNZgELUhf2v6jsU
         0XADQTem6qvRA24vCQx5u/RCKEPl0e3kMEC/5xzv0FL4VESq9iMUwGXds9hIxNQyzF0i
         ouEHaZZoeFwA4eHWyBpcDR//8DLiQiLptwwtJrPeyaqKBJ5o1NZVtKt5LBLTnjpQnwGv
         ozwcLy8EROZlE6tmar49YJXSPBQYqyIKes7tCpb56TX+amECmifIQvtFt9GZUmYg7Gkr
         goeA==
X-Forwarded-Encrypted: i=1; AL+hErFL00mvOPqjPNXtF74dGhnb9F2Y5Xrvw612ZkzxP0uwNG36HC6uNpd0Ja3F0wR/AXK9NT9wb3GWk6B4@lists.infradead.org
X-Gm-Message-State: AB4q+uG6kLeaq1UlkX5/IKk+Kc7utOnT4/zD70S8evi065QK3xt4k7yZ
	QOiblDYxD/ibyEaLZ5tfRM5ngfVFIyRvv0IMeipyUt4uE3IoqYRMmKfrDITPnaA5Pkg=
X-Gm-Gg: AZFdTZeX7Z5tIuxZNJnqp6HADm7sTq6W+okDaIMuyLwxk1h0Mc8rkVJATxaH0pvWe5L
	2NmXAAUe1sxf2NkelUNKRF8tVLiyVa4PM979223b6+uXBVx1tNVOG8NCohaFc3iEd8TR1erfuE/
	CGo+Ubm05lqiwL0cT45whMUXTJFm/nS+dAI00yoaZJuuFNutWF7jCcgAgFhhGV1mXZ7MBEXN/0Q
	p25IAnlDZUKgKntMy0e6uOR1ee7kR8A3bQVEzt/ockuBh5zGBYVdeBcxiC5t6gc75LgyXXXz06S
	Zw05rDvIYYVQxAhznyniyZyz3nwAI7H+TJDC3ieCoPMDetKGOrnJKm21vu/r6dbvTrqLc7h5A1a
	uf9ukYpagBcbPqY5UY2AgUtrsTF8/Wbpdo1AVCQ/Mr6AODomZlkXkmYDfogXXI37HuAACLseoJs
	RN11dttHcOSguB/cr4AtZmV3ZR0XaDBgZSfpEQUIza3/N9+gRvHS06+RUQmdtbv70JSj+8nMVQt
	Mq2cgz8rWN1nF8maFrK4VXaKQ2DDNgsfwMQmmZk2GgvNN5nJ7rapJmERx5QRTELrbPe8458F7LA
	xsjOTso7I53jIqYohQaJkfghcl/cooDkRsk=
X-Received: by 2002:a05:693c:41cb:20b0:38d:2bad:2267 with SMTP id 5a478bee46e88-38d2bad262bmr26950034eec.9.1798860130475;
        Fri, 01 Jan 2027 19:22:10 -0800 (PST)
Received: from ceto ([2607:fb92:581:19cd::b968])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38da5a22b2csm12259345eec.24.2027.01.01.19.22.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 19:22:09 -0800 (PST)
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Hannes Reinecke <hare@suse.de>,
	Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Jens Axboe <axboe@kernel.dk>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Martin George <marting@netapp.com>,
	Mohamed Khalfella <mkhalfella@purestorage.com>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] nvme: do not requeue authentication commands if queue is not ready
Date: Fri,  1 Jan 2027 19:21:40 -0800
Message-ID: <20270102032140.1294763-1-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_192212_156892_E839305E 
X-CRM114-Status: GOOD (  20.99  )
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

If a controller hits an error while it is being re-authenticated, error
recovery can deadlock:

  INFO: task kworker/u32:1:66 blocked for more than 122 seconds.
  Workqueue: nvme-reset-wq nvme_tcp_error_recovery_work [nvme_tcp]
  Call Trace:
   __flush_work+0x6e4/0x750
   __cancel_work_sync+0x93/0xc0
   cancel_work_sync+0x10/0x20
   nvme_auth_stop+0x15/0x20 [nvme_core]
   nvme_tcp_error_recovery_work+0xbe/0x140 [nvme_tcp]

nvme-tcp and nvme-rdma tear down the queues and then call
nvme_auth_stop(), which waits for the re-authentication to finish.
Authentication commands are submitted with NVME_SUBMIT_RETRY, so they do
not fail when the queues are torn down. nvme_fail_nonready_command()
keeps requeueing them while the controller is RESETTING, and it stays
RESETTING because error recovery is waiting for them. The only way out
is to delete the controller.

Fix it by failing authentication commands in nvme_fail_nonready_command()
instead of requeueing them. They are still retried, but each attempt now
counts as a retry. This is bound by nvme_max_retries, after which the
command fails, error recovery finishes, and the reconnect authenticates
the controller again. Authentication commands sent during connect are not
affected, as __nvme_check_ready() allows them while the controller is
CONNECTING.

Fixes: 48dae46676d1 ("nvme: enable retries for authentication commands")
Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
---

Changes since v1 ("nvme-auth: do not retry commands when
re-authenticating"):
 - Keep NVME_SUBMIT_RETRY when re-authenticating, so that a command is
   still retried if the controller fails it without setting DNR. Fail
   authentication commands in nvme_fail_nonready_command() instead.

v1: https://lore.kernel.org/all/20270101220859.1203119-1-mkhalfella@purestorage.com/

The re-authentication work is blocked too, waiting for the authentication
work of the admin queue:

  INFO: task kworker/u32:2:68 blocked for more than 122 seconds.
  Workqueue: nvme-wq nvme_ctrl_auth_work [nvme_core]
  Call Trace:
   __flush_work+0x6e4/0x750
   flush_work+0x28/0x30
   nvme_auth_wait+0x4b/0x90 [nvme_core]
   nvme_ctrl_auth_work+0xb5/0x3b0 [nvme_core]

The authentication work of the admin queue is waiting for its command,
from /proc/<pid>/stack:

  Workqueue: nvme-auth-wq nvme_queue_auth_work [nvme_core]
   nvme_execute_rq+0x18/0xb0 [nvme_core]
   __nvme_submit_sync_cmd+0x187/0x200 [nvme_core]
   nvme_auth_submit+0x12e/0x220 [nvme_core]
   nvme_queue_auth_work+0x2a14/0x4290 [nvme_core]

The only way out is to delete the controller. This changes its state to
DELETING, in which nvme_fail_nonready_command() fails the command instead
of requeueing it. The re-authentication then ends with an error,
nvme_auth_stop() returns, and error recovery finishes without
reconnecting.

Steps to reproduce with nvmet, run as root in bash:

1. On both the target and the host:

   HOSTNQN=nqn.2014-08.org.nvmexpress:uuid:11111111-2222-3333-4444-555555555555
   KEY=DHHC-1:01:52+ueHmxs8FXuYnSou//Uo4gSPPDx5CgqFGzeM4snyxSxRHG:

2. On the target, require authentication and select a large DH group to
   make it slow:

   modprobe -a null_blk nvmet-tcp
   mount -t configfs none /sys/kernel/config
   mount -t debugfs none /sys/kernel/debug
   mkdir /sys/kernel/config/nvmet/hosts/$HOSTNQN
   echo "$KEY" > /sys/kernel/config/nvmet/hosts/$HOSTNQN/dhchap_key
   echo ffdhe8192 > /sys/kernel/config/nvmet/hosts/$HOSTNQN/dhchap_dhgroup
   mkdir /sys/kernel/config/nvmet/subsystems/testnqn
   echo 0 > /sys/kernel/config/nvmet/subsystems/testnqn/attr_allow_any_host
   ln -s /sys/kernel/config/nvmet/hosts/$HOSTNQN /sys/kernel/config/nvmet/subsystems/testnqn/allowed_hosts/
   mkdir /sys/kernel/config/nvmet/subsystems/testnqn/namespaces/1
   echo /dev/nullb0 > /sys/kernel/config/nvmet/subsystems/testnqn/namespaces/1/device_path
   echo 1 > /sys/kernel/config/nvmet/subsystems/testnqn/namespaces/1/enable
   mkdir /sys/kernel/config/nvmet/ports/1
   echo tcp > /sys/kernel/config/nvmet/ports/1/addr_trtype
   echo ipv4 > /sys/kernel/config/nvmet/ports/1/addr_adrfam
   echo 192.168.11.22 > /sys/kernel/config/nvmet/ports/1/addr_traddr
   echo 4420 > /sys/kernel/config/nvmet/ports/1/addr_trsvcid
   ln -s /sys/kernel/config/nvmet/subsystems/testnqn /sys/kernel/config/nvmet/ports/1/subsystems/

3. On the host, connect and keep re-authenticating:

   modprobe nvme-tcp
   nvme connect -t tcp -a 192.168.11.22 -s 4420 -n testnqn \
           --hostnqn=$HOSTNQN --dhchap-secret="$KEY"
   while :; do
           echo "$KEY" > /sys/class/nvme/nvme0/dhchap_secret
           sleep 0.1
   done

4. On the target, fail the controller:

   echo fatal > /sys/kernel/debug/nvmet/testnqn/ctrl1/state

The controller stays in RESETTING. This was reproduced on a kernel with
KASAN, PROVE_LOCKING and DEBUG_KMEMLEAK enabled. They slow down the
authentication, which makes the problem easier to hit. It may take more
attempts without them, as the error has to hit during a
re-authentication.

 drivers/nvme/host/core.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index cb2773773398..9cd1956dd9c0 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -770,6 +770,15 @@ void nvme_init_request(struct request *req, struct nvme_command *cmd)
 }
 EXPORT_SYMBOL_GPL(nvme_init_request);
 
+static bool nvme_is_auth_request(struct request *rq)
+{
+	struct nvme_command *cmd = nvme_req(rq)->cmd;
+
+	return blk_rq_is_passthrough(rq) && nvme_is_fabrics(cmd) &&
+		(cmd->fabrics.fctype == nvme_fabrics_type_auth_send ||
+		 cmd->fabrics.fctype == nvme_fabrics_type_auth_receive);
+}
+
 /*
  * For something we're not in a state to send to the device the default action
  * is to busy it and retry it after the controller state is recovered.  However,
@@ -788,7 +797,8 @@ blk_status_t nvme_fail_nonready_command(struct nvme_ctrl *ctrl,
 	    state != NVME_CTRL_DELETING &&
 	    state != NVME_CTRL_DEAD &&
 	    !test_bit(NVME_CTRL_FAILFAST_EXPIRED, &ctrl->flags) &&
-	    !blk_noretry_request(rq) && !(rq->cmd_flags & REQ_NVME_MPATH))
+	    !blk_noretry_request(rq) && !(rq->cmd_flags & REQ_NVME_MPATH) &&
+	    !nvme_is_auth_request(rq))
 		return BLK_STS_RESOURCE;
 
 	if (!(rq->rq_flags & RQF_DONTPREP))

base-commit: 64e4446f19f661322bbf332b8f656e564fda1b18
-- 
2.47.3


