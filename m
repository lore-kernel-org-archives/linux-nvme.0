Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4750A606A31F
	for <linux-nvme@archiver.kernel.org>; Fri,  1 Jan 2027 22:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ta1Zfoou;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Le8qgylP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=y13rdCnnC6tFPzn2BZR2jMNpQF9i2wuu+/dt/IPiN3M=; b=ta1ZfoouQFFTN4SyT0Uq5z0CHM
	Is7B8nt++5pe7tgMjr7Lak8ER3qAjcwWn5ocLmi56w+MRCxrdtbKUf56WHPWMMXKfLtKnZoCs2TLR
	P50q+tBmdh3YpTLVxdKEmliTtUl0Shn5mHu/haBsZsg7GE6VG+/pOqc7krsAK7SP2HFqgnlbELWds
	jlNB/WEqErHJ2dBbvRAmHmvRzy9xTGXULyeBFAkX9mvnlt/02ammjLqLJ1JC7CX44rqCaMu21C11S
	kkwJrKtiyq3BjzJw2/qn21emw0H5t3KOUQs0hiDQEir54fAn/aa0l04s2eclGhCYopIgCRq19bNK/
	svBb/kqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjkoh-00000001vc8-2JvO;
	Fri, 01 Jan 2027 22:09:43 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjkoc-00000001vbh-1qu0
	for linux-nvme@lists.infradead.org;
	Fri, 01 Jan 2027 22:09:42 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38d03109f4cso442586eec.0
        for <linux-nvme@lists.infradead.org>; Fri, 01 Jan 2027 14:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798841377; x=1799446177; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y13rdCnnC6tFPzn2BZR2jMNpQF9i2wuu+/dt/IPiN3M=;
        b=Le8qgylP6mTai2SQzHIMFcU7dG2EaEfm7NmFMeOtUPpuaL8e4o29NEy43Qj4tyF3Y+
         IUkff3epHfbZTJXjahYSuDoSZO280aFqVk29bs6MWHxOSqDgwNknxTvsTiAzZi85Se0H
         i8h2vrnd7bz67eWJm4s+riBJHxYsSeWdn3s6iI0P0Qb0UD8H9PXqZxH0z2FKnb/BNBl1
         h0RvynjZoRZT4Cff4CFNVYmkb7T3z+J5AmpTJgQRCHHwz+u4aHEw2Bhrqs5Y6hdxVY0m
         ORdFEri9iosF5CP3gA6zIZHhsFkODFC36N2LjKkTYCsai6mQbahM76cY1EAHMiJoPBWJ
         xYTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798841377; x=1799446177;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y13rdCnnC6tFPzn2BZR2jMNpQF9i2wuu+/dt/IPiN3M=;
        b=t+NuGC/i+uumqclt2NfQBXbrXyJGWkNZQwMVWrDg5aSmOiAgJaG4BT+CSzyYKRLb1a
         2/3UGXHPEZf3LOukdQo6zefgiqljQewIgC7KLBzO3GXoK0ywr17gGa0qyQT+FNlOjdsz
         3ntss2nzQweeiyP+E3Xi7Jqn8WkU+NR4kMjLEuBjz+CKh7cjYN/6yZAh/l19hgE9J/0K
         4F2lT7W1h5/mLcA865t4bnWmWpXNEv1JcPi/3VagIlT3t5rodqBKqqiLB7XP0tsWakP0
         yMqFr/vyiM1gJbyAlZZ7GzdgLJ7+Tgzq5HlMuC4ubWRHwm3Ko4jvRoXlzhR7kCoibwGL
         SLpg==
X-Forwarded-Encrypted: i=1; AL+hErFcCNjfVFvrJRJaj13kr25szRXIT/HHsCT1y8YrZED8TzfE+mZch4J2m+QUR8GS8rIMqrAje9hI0Jao@lists.infradead.org
X-Gm-Message-State: AB4q+uE9K8cgI2jIKBOhosNNcszunAxPj7s9uxhdi9cjd57A9omGu+TL
	6nRGORdyeKmDnN51IZwBzk02hAFYGBAZhfPdhr4STCsXv/MD8dfgz425IO6cWUAD1Qr6Miu/GRB
	dwxcg
X-Gm-Gg: AZFdTZdpATAUYWWoIz9oPKpeCVWdDF68G88PIzAtXRiWIZ00f0kXOTkllhXBuYgBSo9
	23pL3EL8MO9K6llYLmkSAhdYo2tWLUEhYaOADcMh7bZpMFuX+KpYHZyxkfOGBwKyfSyknGuALU2
	n/Gw2TKQ+TAjmQ8TfkJI9Re+xpqwU2QAUn/9XO8ZmEO7u8Jkc4FKh560I1mqW1ZTZtAYBUq5JOJ
	XM0mstqi5jqTGRVfnNiTEDmjqtXTYBfRS1sH5sd+pOhq3g2sMGztAHGRNmIFNFNRRetQGtDPy5A
	I7UG4gA9pCkz/DFFxdy9KJDpVZP+yjKff3mcmc8B51DBX6FqaATHPteM9ecfC3Jqd6XYBnL03+S
	wGOoh9pyYwQLLVz7CKKbbblm0qXEu7Wuj8NwRvnm5hcMffDbTd7Ql3/o1RArAdXFHjxKFCia4vC
	sB9Sws3cKJQSBG9OWfkhttJSO5JswyLimDttgqT1ehiLfldUUUyK0X06KaqX9mklkhujofe3lTY
	5BapTQoAWS8Rwplkmu512t1bCOXdvkHfWsrzI4KXSdJH78CLWaz4QIzUn/6+K0Y2sxc2zbQOBrH
	1FomCCwGwTDq8P9q2gXbzQ75obj/bos5zyU=
X-Received: by 2002:a05:7301:5f07:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38b2783ca19mr47445717eec.30.1798841376845;
        Fri, 01 Jan 2027 14:09:36 -0800 (PST)
Received: from ceto ([2607:fb92:581:19cd::b968])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm106276837eec.16.2027.01.01.14.09.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:09:36 -0800 (PST)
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
Subject: [PATCH] nvme-auth: do not retry commands when re-authenticating
Date: Fri,  1 Jan 2027 14:08:59 -0800
Message-ID: <20270101220859.1203119-1-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_140938_661942_8488B22A 
X-CRM114-Status: GOOD (  22.52  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Fix it by setting NVME_SUBMIT_RETRY only if the controller is CONNECTING.
This keeps the retries during connect, which the flag was added for.
Error recovery does not wait for the authentication in nvme_auth_stop()
in this case. When a live controller is being re-authenticated the
command now fails, error recovery finishes, and the reconnect
authenticates the controller again.

Fixes: 48dae46676d1 ("nvme: enable retries for authentication commands")
Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
---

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

With this change a re-authentication command is no longer retried if the
controller fails it without setting DNR. The re-authentication fails, a
warning is logged and the controller stays LIVE. This is fine because the
request that triggered the re-authentication, by failing with
NVME_SC_AUTH_REQUIRED, is itself retried. If it fails with the same
status it triggers re-authentication again. This is bound by
nvme_max_retries, after which the request is completed with an error.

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

 drivers/nvme/host/auth.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
index 418c327c3471..feaf94ab96c3 100644
--- a/drivers/nvme/host/auth.c
+++ b/drivers/nvme/host/auth.c
@@ -59,10 +59,13 @@ static int nvme_auth_submit(struct nvme_ctrl *ctrl, int qid,
 			    void *data, size_t data_len, bool auth_send)
 {
 	struct nvme_command cmd = {};
-	nvme_submit_flags_t flags = NVME_SUBMIT_RETRY;
+	nvme_submit_flags_t flags = 0;
 	struct request_queue *q = ctrl->fabrics_q;
 	int ret;
 
+	if (nvme_ctrl_state(ctrl) == NVME_CTRL_CONNECTING)
+		flags |= NVME_SUBMIT_RETRY;
+
 	if (qid != 0) {
 		flags |= NVME_SUBMIT_NOWAIT | NVME_SUBMIT_RESERVED;
 		q = ctrl->connect_q;

base-commit: 64e4446f19f661322bbf332b8f656e564fda1b18
-- 
2.47.3


