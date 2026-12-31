Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0AD606A689
	for <linux-nvme@archiver.kernel.org>; Thu, 31 Dec 2026 05:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g7Mny/DY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yqp459lO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3dblkerOBJyVJ9zHeZ7MEkf4bXXI/cn3Hzgo0uD2fCs=; b=g7Mny/DYn5QdHh
	36t7PiTkMsMdTU9iLXhDCUyYlp/RsnpqRPAu4QxdlQnoUwVrPCkjfMr/8B2t9OPHhomckZePo2ZK8
	hmr4rwtFfaI4wrDuikDRo/Od2ZFnt79Ei1zXChnYlzx74j21zJtWgIROoFfe2cdtUh9ztfD8VdUXb
	UmUTULomALydWExnoMyRYhZDnTXJn38sfxk/gjSE5Lau+HI++LlzhC7PxQls9iWgHa9c0Yu15Oydd
	K0mqcKNHyIhoJoSk90yrAHF5rJHb3NmPP0QmKakOlmuuUkenTncRA0GMRaH47P8bnK5JRtGYo8Fc0
	OzQ+bmkihyf4oZBqwj/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj8KA-00000006tOx-3xWu;
	Thu, 31 Dec 2026 05:03:38 +0000
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj8K8-00000006tNn-17BK
	for linux-nvme@lists.infradead.org;
	Thu, 31 Dec 2026 05:03:37 +0000
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so3165402a12.1
        for <linux-nvme@lists.infradead.org>; Wed, 30 Dec 2026 21:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798693415; x=1799298215; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3dblkerOBJyVJ9zHeZ7MEkf4bXXI/cn3Hzgo0uD2fCs=;
        b=yqp459lOt59D0nB6VgaCLYk9eriwZ00eA7nTv99A+V+7y+ueFiQAd6nacAnTbl8BUb
         psSHQuxPBLk3uEPaZ43rniD7VE13DNXpSgLozTY00AGU4bX+E8jvIphlvmNARUScQxhm
         iKPucXXwffHOQTkocRa4g1jL2p+zMwA4kaEjD0MSNKPYN/yM+Tiaj6RJ7BY+n8jPd5qr
         YRPXOTUn5oc+kQocM5k24AQ7dt4XtB5xvA25oMpJOcBKqIf/iaio9qDE5zSa5QedeeeO
         d9N3xh9Mw2U+y4Z68P0LT0oDzKKf3xKnvapFAwVKnc9VmtGH8AmMJMOPYpac3ey3Bnb7
         0VEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693415; x=1799298215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3dblkerOBJyVJ9zHeZ7MEkf4bXXI/cn3Hzgo0uD2fCs=;
        b=d3xh7bBpZij9Lr3ai244cHSzDOZ/2wUZCGWPJP3AO/+KmUg9fLEux27Buws/pfq+ig
         YvrlvpJ8aqHG25YYzr2gtA2LJ4uDo/gH0OA22X8haF3x1/2NHQ1rBAx6/aGWhWiIoYz1
         y6GukdAavxQvl9mQ9d571DIaYR6pm4dpms57/FxRXN0VYaQCWJSlxngJpdr6gDBBNt99
         Q1xQlBy70Zr/NF4WM243tRDP+H4rmgaK1v6URoSM72D8Bwgs6xGeSoYAoEeGhF5oOOXJ
         DoDEW9vlGY8dz5rMsbWds0FK69fCak2yYVzY2Akk2OkaXh1tW5PTbItLJUJ0re51S+x2
         qp+g==
X-Forwarded-Encrypted: i=1; AL+hErEAxmBe5yJAlXwkHWV8aNtym4mbXfuq6zBEEJVxZdpwAKZss01xaQx/9pnGo3UcP8Nct9i0OhoxsClN@lists.infradead.org
X-Gm-Message-State: AB4q+uGVAGjA1ftrK18P8I80Ycwj+PWyQ680ar/+ipmbk2G/V/pyzFYh
	sAG2CltIN6dYXYasMAzmSrgcBuoRZJ/24TflPufoEj8Dn89gspg10bQs
X-Gm-Gg: AZFdTZda0J1UoSYZ1aOOlNhA/Io1hl4ujwj2rWob1RThAOIfJVe13RDaI/YOHQNY6oU
	4Bm/n1wBiadxz3sNWwu2H6rtDzn+wGYJE+dvScZQQAvfxL8MZLG1bGcbDZHi3E3DpQup67ax7yb
	0QQQAW+LopLUnRIMSbknsCC2EXOST1sOaPIIx6p7apEEongFCTYHftIsTfnUzbd7NQkzz7dQ9rU
	TIxZWUCt5u5QjBo+Tdu7nxK9/OcV3UnUz7M4RMDgDXwWECLTJPuhmFJmaZfLm5BgzRpxVdxmFvb
	SsGyIKnIQIu9pb08QMaBdC17Rz2z7FP3/AUqeO+rShAx0kBXTPMAdFtuT2NK88rNhQRxrfaEcyD
	wiG4GQyReMx5GdPfDW7j28tqm3V/nhl2TeLpnaTRGEgvd7ZD0M3f+yAXefHHHMa63boFryupTd2
	F+lyy6VQK348IyGQLbVRPTQEf4rAIe24Xx8ybO0I7GAiac0R385JGaENko8C8AIeN2H0ghmucVk
	/dzhsrGcNQB58yNy48sKrPRB5JBbKOn0Tb/x9+DOSp6lOo3SUFRGclqD9N4BntfYuDLa3YeqtHQ
	YTkldzEfOeZctsO4iLKE+EP62APb7EoJNQPRCj3Rqvr8ZeAdc5zYhM8bGfEm/TJo1nAN0n/lLt+
	heyZ8VyQcWIXiL+NFcVuQNhy40t8df+ktEVOSoAB9qV7jvBquuMsIgthoMjvc+Nu19kNzmYYLEC
	TKhqe1jZqM9KClu2q7WxfGpKmphC9QdzPtOm+jrZ8sw8eRnh75h0m95SN6XX7C9fpt/mWf0znoo
	B3TlvzfgzNQ/vbbPPaEkJlirdKVf9o7uw==
X-Received: by 2002:a17:90b:2d87:b0:3bb:c80a:b76f with SMTP id 98e67ed59e1d1-3bbc80ab94fmr22314069a91.45.1798693415191;
        Wed, 30 Dec 2026 21:03:35 -0800 (PST)
Received: from desktop-ukjw9at.dns (ec2-18-136-141-157.ap-southeast-1.compute.amazonaws.com. [18.136.141.157])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm25463690a91.1.2026.12.30.21.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:03:34 -0800 (PST)
From: Bin Luo <luob87709@gmail.com>
To: hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	cel@kernel.org,
	kbusch@kernel.org,
	hare@suse.de
Cc: john.fastabend@gmail.com,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	corbet@lwn.net,
	linux-nvme@lists.infradead.org,
	kernel-tls-handshake@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] net/handshake: pin consumer module across TLS handshake callbacks
Date: Thu, 31 Dec 2026 13:03:16 +0800
Message-ID: <20261231050317.452-2-luob87709@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231050317.452-1-luob87709@gmail.com>
References: <20261231050317.452-1-luob87709@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_210336_339578_0D2DAF51 
X-CRM114-Status: GOOD (  18.42  )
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

TLS handshake completion callbacks (args->ta_done) run in tlshd's
preemptible netlink syscall context.  When a consumer is a loadable
module (such as nvmet_tcp, nvme_tcp, or sunrpc), unloading the module
after completing or draining handshakes can race with tlshd returning
out of the completion callback and unmap module text while it is still
executing.

Capture THIS_MODULE automatically via macro wrappers around the
tls_*_hello_*() submission entry points and add an hp_cancel hook to
struct handshake_proto.  When the caller is a loadable module, take a
module reference on submission (returning -ENODEV if the module is
already unloading) and release it from built-in net/handshake code only
after ta_done() returns, on successful cancellation, or on
error/destruction.  Update the handshake documentation and KUnit tests
to cover the new hp_cancel and early-error hp_destroy paths.

Fixes: 2fd5532044a8 ("net/handshake: Add a kernel API for requesting a TLSv1.3 handshake")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 Documentation/networking/tls-handshake.rst |  7 +-
 include/net/handshake.h                    | 29 +++++--
 net/handshake/handshake-test.c             | 55 ++++++++-----
 net/handshake/handshake.h                  |  1 +
 net/handshake/request.c                    |  6 ++
 net/handshake/tlshd.c                      | 93 +++++++++++++++++-----
 6 files changed, 145 insertions(+), 46 deletions(-)

diff --git a/Documentation/networking/tls-handshake.rst b/Documentation/networking/tls-handshake.rst
index 4f7bc10..2deda6d 100644
--- a/Documentation/networking/tls-handshake.rst
+++ b/Documentation/networking/tls-handshake.rst
@@ -100,8 +100,11 @@ certificate. Then, it invokes this function:
 The function returns zero when the handshake request is under way. A
 zero return guarantees the callback function @ta_done will be invoked
 for this socket. The function returns a negative errno if the handshake
-could not be started. A negative errno guarantees the callback function
-@ta_done will not be invoked on this socket.
+could not be started (including -ENODEV if the calling module is being
+unloaded). A negative errno guarantees the callback function @ta_done
+will not be invoked on this socket. For modular consumers, the
+tls_*_hello_*() helpers automatically pin THIS_MODULE until @ta_done
+returns, cancellation succeeds, or socket teardown destroys the request.
 
 
 To initiate a client-side TLS handshake with a pre-shared key, use:
diff --git a/include/net/handshake.h b/include/net/handshake.h
index 8ebd4f9..d7758b1 100644
--- a/include/net/handshake.h
+++ b/include/net/handshake.h
@@ -20,6 +20,8 @@ enum {
 typedef void	(*tls_done_func_t)(void *data, int status,
 				   key_serial_t peerid);
 
+struct module;
+
 struct tls_handshake_args {
 	struct socket		*ta_sock;
 	tls_done_func_t		ta_done;
@@ -33,11 +35,28 @@ struct tls_handshake_args {
 	key_serial_t		ta_my_peerids[5];
 };
 
-int tls_client_hello_anon(const struct tls_handshake_args *args, gfp_t flags);
-int tls_client_hello_x509(const struct tls_handshake_args *args, gfp_t flags);
-int tls_client_hello_psk(const struct tls_handshake_args *args, gfp_t flags);
-int tls_server_hello_x509(const struct tls_handshake_args *args, gfp_t flags);
-int tls_server_hello_psk(const struct tls_handshake_args *args, gfp_t flags);
+int __tls_client_hello_anon(const struct tls_handshake_args *args, gfp_t flags,
+			    struct module *owner);
+int __tls_client_hello_x509(const struct tls_handshake_args *args, gfp_t flags,
+			    struct module *owner);
+int __tls_client_hello_psk(const struct tls_handshake_args *args, gfp_t flags,
+			   struct module *owner);
+int __tls_server_hello_x509(const struct tls_handshake_args *args, gfp_t flags,
+			    struct module *owner);
+int __tls_server_hello_psk(const struct tls_handshake_args *args, gfp_t flags,
+			   struct module *owner);
+
+/* Use macros to avoid include chaining to get THIS_MODULE */
+#define tls_client_hello_anon(args, flags) \
+	__tls_client_hello_anon(args, flags, THIS_MODULE)
+#define tls_client_hello_x509(args, flags) \
+	__tls_client_hello_x509(args, flags, THIS_MODULE)
+#define tls_client_hello_psk(args, flags) \
+	__tls_client_hello_psk(args, flags, THIS_MODULE)
+#define tls_server_hello_x509(args, flags) \
+	__tls_server_hello_x509(args, flags, THIS_MODULE)
+#define tls_server_hello_psk(args, flags) \
+	__tls_server_hello_psk(args, flags, THIS_MODULE)
 
 bool tls_handshake_cancel(struct sock *sk);
 void tls_handshake_close(struct socket *sock);
diff --git a/net/handshake/handshake-test.c b/net/handshake/handshake-test.c
index 4b99acd..a9ebb2e 100644
--- a/net/handshake/handshake-test.c
+++ b/net/handshake/handshake-test.c
@@ -143,6 +143,27 @@ static void handshake_req_alloc_case(struct kunit *test)
 	kfree(result);
 }
 
+static struct handshake_req *handshake_req_cancel_test;
+static struct handshake_req *handshake_req_destroy_test;
+
+static void test_cancel_func(struct handshake_req *req)
+{
+	handshake_req_cancel_test = req;
+}
+
+static void test_destroy_func(struct handshake_req *req)
+{
+	handshake_req_destroy_test = req;
+}
+
+static struct handshake_proto handshake_req_alloc_proto_destroy = {
+	.hp_handler_class	= HANDSHAKE_HANDLER_CLASS_TLSHD,
+	.hp_accept		= test_accept_func,
+	.hp_done		= test_done_func,
+	.hp_cancel		= test_cancel_func,
+	.hp_destroy		= test_destroy_func,
+};
+
 static void handshake_req_submit_test1(struct kunit *test)
 {
 	struct socket *sock;
@@ -168,7 +189,8 @@ static void handshake_req_submit_test2(struct kunit *test)
 	int result;
 
 	/* Arrange */
-	req = handshake_req_alloc(&handshake_req_alloc_proto_good, GFP_KERNEL);
+	handshake_req_destroy_test = NULL;
+	req = handshake_req_alloc(&handshake_req_alloc_proto_destroy, GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, req);
 
 	/* Act */
@@ -176,6 +198,7 @@ static void handshake_req_submit_test2(struct kunit *test)
 
 	/* Assert */
 	KUNIT_EXPECT_EQ(test, result, -EINVAL);
+	KUNIT_EXPECT_PTR_EQ(test, handshake_req_destroy_test, req);
 
 	/* handshake_req_submit() destroys @req on error */
 }
@@ -187,7 +210,8 @@ static void handshake_req_submit_test3(struct kunit *test)
 	int err, result;
 
 	/* Arrange */
-	req = handshake_req_alloc(&handshake_req_alloc_proto_good, GFP_KERNEL);
+	handshake_req_destroy_test = NULL;
+	req = handshake_req_alloc(&handshake_req_alloc_proto_destroy, GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, req);
 
 	err = __sock_create(&init_net, PF_INET, SOCK_STREAM, IPPROTO_TCP,
@@ -200,6 +224,7 @@ static void handshake_req_submit_test3(struct kunit *test)
 
 	/* Assert */
 	KUNIT_EXPECT_EQ(test, result, -EINVAL);
+	KUNIT_EXPECT_PTR_EQ(test, handshake_req_destroy_test, req);
 
 	/* handshake_req_submit() destroys @req on error */
 	sock_release(sock);
@@ -331,7 +356,8 @@ static void handshake_req_cancel_test1(struct kunit *test)
 	int err;
 
 	/* Arrange */
-	req = handshake_req_alloc(&handshake_req_alloc_proto_good, GFP_KERNEL);
+	handshake_req_cancel_test = NULL;
+	req = handshake_req_alloc(&handshake_req_alloc_proto_destroy, GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, req);
 
 	err = __sock_create(&init_net, PF_INET, SOCK_STREAM, IPPROTO_TCP,
@@ -354,6 +380,7 @@ static void handshake_req_cancel_test1(struct kunit *test)
 
 	/* Assert */
 	KUNIT_EXPECT_TRUE(test, result);
+	KUNIT_EXPECT_PTR_EQ(test, handshake_req_cancel_test, req);
 	KUNIT_EXPECT_EQ(test, file_count(filp), fcount_before);
 
 	fput(filp);
@@ -371,7 +398,8 @@ static void handshake_req_cancel_test2(struct kunit *test)
 	int err;
 
 	/* Arrange */
-	req = handshake_req_alloc(&handshake_req_alloc_proto_good, GFP_KERNEL);
+	handshake_req_cancel_test = NULL;
+	req = handshake_req_alloc(&handshake_req_alloc_proto_destroy, GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, req);
 
 	err = __sock_create(&init_net, PF_INET, SOCK_STREAM, IPPROTO_TCP,
@@ -404,6 +432,7 @@ static void handshake_req_cancel_test2(struct kunit *test)
 
 	/* Assert */
 	KUNIT_EXPECT_TRUE(test, result);
+	KUNIT_EXPECT_PTR_EQ(test, handshake_req_cancel_test, req);
 	KUNIT_EXPECT_EQ(test, file_count(filp), fcount_before);
 
 	fput(filp);
@@ -421,7 +450,8 @@ static void handshake_req_cancel_test3(struct kunit *test)
 	int err;
 
 	/* Arrange */
-	req = handshake_req_alloc(&handshake_req_alloc_proto_good, GFP_KERNEL);
+	handshake_req_cancel_test = NULL;
+	req = handshake_req_alloc(&handshake_req_alloc_proto_destroy, GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, req);
 
 	err = __sock_create(&init_net, PF_INET, SOCK_STREAM, IPPROTO_TCP,
@@ -458,25 +488,12 @@ static void handshake_req_cancel_test3(struct kunit *test)
 
 	/* Assert */
 	KUNIT_EXPECT_FALSE(test, result);
+	KUNIT_EXPECT_NULL(test, handshake_req_cancel_test);
 	KUNIT_EXPECT_EQ(test, file_count(filp), fcount_before);
 
 	fput(filp);
 }
 
-static struct handshake_req *handshake_req_destroy_test;
-
-static void test_destroy_func(struct handshake_req *req)
-{
-	handshake_req_destroy_test = req;
-}
-
-static struct handshake_proto handshake_req_alloc_proto_destroy = {
-	.hp_handler_class	= HANDSHAKE_HANDLER_CLASS_TLSHD,
-	.hp_accept		= test_accept_func,
-	.hp_done		= test_done_func,
-	.hp_destroy		= test_destroy_func,
-};
-
 static void handshake_req_destroy_test1(struct kunit *test)
 {
 	unsigned long fcount_before;
diff --git a/net/handshake/handshake.h b/net/handshake/handshake.h
index da61cad..1c6b16e 100644
--- a/net/handshake/handshake.h
+++ b/net/handshake/handshake.h
@@ -61,6 +61,7 @@ struct handshake_proto {
 	void			(*hp_done)(struct handshake_req *req,
 					   int status,
 					   struct genl_info *info);
+	void			(*hp_cancel)(struct handshake_req *req);
 	void			(*hp_destroy)(struct handshake_req *req);
 };
 
diff --git a/net/handshake/request.c b/net/handshake/request.c
index ff739ee..fc660ae 100644
--- a/net/handshake/request.c
+++ b/net/handshake/request.c
@@ -256,12 +256,16 @@ int handshake_req_submit(struct socket *sock, struct handshake_req *req,
 	int ret;
 
 	if (!sock || !req || !sock->file) {
+		if (req && req->hr_proto->hp_destroy)
+			req->hr_proto->hp_destroy(req);
 		kfree(req);
 		return -EINVAL;
 	}
 
 	req->hr_sk = sock->sk;
 	if (!req->hr_sk) {
+		if (req->hr_proto->hp_destroy)
+			req->hr_proto->hp_destroy(req);
 		kfree(req);
 		return -EINVAL;
 	}
@@ -380,6 +384,8 @@ bool handshake_req_cancel(struct sock *sk)
 out_true:
 	trace_handshake_cancel(net, req, sk);
 
+	if (req->hr_proto->hp_cancel)
+		req->hr_proto->hp_cancel(req);
 	fput(req->hr_file);
 	return true;
 }
diff --git a/net/handshake/tlshd.c b/net/handshake/tlshd.c
index 7567150..733acf5 100644
--- a/net/handshake/tlshd.c
+++ b/net/handshake/tlshd.c
@@ -28,6 +28,7 @@ struct tls_handshake_req {
 	void			(*th_consumer_done)(void *data, int status,
 						    key_serial_t peerid);
 	void			*th_consumer_data;
+	struct module		*th_owner;
 
 	int			th_type;
 	unsigned int		th_timeout_ms;
@@ -85,6 +86,40 @@ static void tls_handshake_remote_peerids(struct tls_handshake_req *treq,
 	}
 }
 
+static void tls_handshake_put_owner(struct tls_handshake_req *treq)
+{
+	struct module *owner = xchg(&treq->th_owner, NULL);
+
+	module_put(owner);
+}
+
+static void tls_handshake_cancel_req(struct handshake_req *req)
+{
+	tls_handshake_put_owner(handshake_req_private(req));
+}
+
+static void tls_handshake_destroy(struct handshake_req *req)
+{
+	tls_handshake_put_owner(handshake_req_private(req));
+}
+
+static int tls_handshake_submit(const struct tls_handshake_args *args,
+				struct handshake_req *req, gfp_t flags,
+				struct module *owner)
+{
+	struct tls_handshake_req *treq = handshake_req_private(req);
+
+	if (owner) {
+		if (!try_module_get(owner)) {
+			kfree(req);
+			return -ENODEV;
+		}
+		treq->th_owner = owner;
+	}
+
+	return handshake_req_submit(args->ta_sock, req, flags);
+}
+
 /**
  * tls_handshake_done - callback to handle a CMD_DONE request
  * @req: socket on which the handshake was performed
@@ -106,6 +141,7 @@ static void tls_handshake_done(struct handshake_req *req,
 
 	treq->th_consumer_done(treq->th_consumer_data, status,
 			       treq->th_peerid[0]);
+	tls_handshake_put_owner(treq);
 }
 
 #if IS_ENABLED(CONFIG_KEYS)
@@ -271,19 +307,24 @@ static const struct handshake_proto tls_handshake_proto = {
 
 	.hp_accept		= tls_handshake_accept,
 	.hp_done		= tls_handshake_done,
+	.hp_cancel		= tls_handshake_cancel_req,
+	.hp_destroy		= tls_handshake_destroy,
 };
 
 /**
- * tls_client_hello_anon - request an anonymous TLS handshake on a socket
+ * __tls_client_hello_anon - request an anonymous TLS handshake on a socket
  * @args: socket and handshake parameters for this request
  * @flags: memory allocation control flags
+ * @owner: calling module to pin across the handshake callback
  *
  * Return values:
  *   %0: Handshake request enqueue; ->done will be called when complete
+ *   %-ENODEV: Calling module is being unloaded
  *   %-ESRCH: No user agent is available
  *   %-ENOMEM: Memory allocation failed
  */
-int tls_client_hello_anon(const struct tls_handshake_args *args, gfp_t flags)
+int __tls_client_hello_anon(const struct tls_handshake_args *args, gfp_t flags,
+			    struct module *owner)
 {
 	struct tls_handshake_req *treq;
 	struct handshake_req *req;
@@ -295,21 +336,24 @@ int tls_client_hello_anon(const struct tls_handshake_args *args, gfp_t flags)
 	treq->th_type = HANDSHAKE_MSG_TYPE_CLIENTHELLO;
 	treq->th_auth_mode = HANDSHAKE_AUTH_UNAUTH;
 
-	return handshake_req_submit(args->ta_sock, req, flags);
+	return tls_handshake_submit(args, req, flags, owner);
 }
-EXPORT_SYMBOL(tls_client_hello_anon);
+EXPORT_SYMBOL(__tls_client_hello_anon);
 
 /**
- * tls_client_hello_x509 - request an x.509-based TLS handshake on a socket
+ * __tls_client_hello_x509 - request an x.509-based TLS handshake on a socket
  * @args: socket and handshake parameters for this request
  * @flags: memory allocation control flags
+ * @owner: calling module to pin across the handshake callback
  *
  * Return values:
  *   %0: Handshake request enqueue; ->done will be called when complete
+ *   %-ENODEV: Calling module is being unloaded
  *   %-ESRCH: No user agent is available
  *   %-ENOMEM: Memory allocation failed
  */
-int tls_client_hello_x509(const struct tls_handshake_args *args, gfp_t flags)
+int __tls_client_hello_x509(const struct tls_handshake_args *args, gfp_t flags,
+			    struct module *owner)
 {
 	struct tls_handshake_req *treq;
 	struct handshake_req *req;
@@ -323,22 +367,25 @@ int tls_client_hello_x509(const struct tls_handshake_args *args, gfp_t flags)
 	treq->th_certificate = args->ta_my_cert;
 	treq->th_privkey = args->ta_my_privkey;
 
-	return handshake_req_submit(args->ta_sock, req, flags);
+	return tls_handshake_submit(args, req, flags, owner);
 }
-EXPORT_SYMBOL(tls_client_hello_x509);
+EXPORT_SYMBOL(__tls_client_hello_x509);
 
 /**
- * tls_client_hello_psk - request a PSK-based TLS handshake on a socket
+ * __tls_client_hello_psk - request a PSK-based TLS handshake on a socket
  * @args: socket and handshake parameters for this request
  * @flags: memory allocation control flags
+ * @owner: calling module to pin across the handshake callback
  *
  * Return values:
  *   %0: Handshake request enqueue; ->done will be called when complete
  *   %-EINVAL: Wrong number of local peer IDs
+ *   %-ENODEV: Calling module is being unloaded
  *   %-ESRCH: No user agent is available
  *   %-ENOMEM: Memory allocation failed
  */
-int tls_client_hello_psk(const struct tls_handshake_args *args, gfp_t flags)
+int __tls_client_hello_psk(const struct tls_handshake_args *args, gfp_t flags,
+			   struct module *owner)
 {
 	struct tls_handshake_req *treq;
 	struct handshake_req *req;
@@ -358,21 +405,24 @@ int tls_client_hello_psk(const struct tls_handshake_args *args, gfp_t flags)
 	for (i = 0; i < args->ta_num_peerids; i++)
 		treq->th_peerid[i] = args->ta_my_peerids[i];
 
-	return handshake_req_submit(args->ta_sock, req, flags);
+	return tls_handshake_submit(args, req, flags, owner);
 }
-EXPORT_SYMBOL(tls_client_hello_psk);
+EXPORT_SYMBOL(__tls_client_hello_psk);
 
 /**
- * tls_server_hello_x509 - request a server TLS handshake on a socket
+ * __tls_server_hello_x509 - request a server TLS handshake on a socket
  * @args: socket and handshake parameters for this request
  * @flags: memory allocation control flags
+ * @owner: calling module to pin across the handshake callback
  *
  * Return values:
  *   %0: Handshake request enqueue; ->done will be called when complete
+ *   %-ENODEV: Calling module is being unloaded
  *   %-ESRCH: No user agent is available
  *   %-ENOMEM: Memory allocation failed
  */
-int tls_server_hello_x509(const struct tls_handshake_args *args, gfp_t flags)
+int __tls_server_hello_x509(const struct tls_handshake_args *args, gfp_t flags,
+			    struct module *owner)
 {
 	struct tls_handshake_req *treq;
 	struct handshake_req *req;
@@ -386,21 +436,24 @@ int tls_server_hello_x509(const struct tls_handshake_args *args, gfp_t flags)
 	treq->th_certificate = args->ta_my_cert;
 	treq->th_privkey = args->ta_my_privkey;
 
-	return handshake_req_submit(args->ta_sock, req, flags);
+	return tls_handshake_submit(args, req, flags, owner);
 }
-EXPORT_SYMBOL(tls_server_hello_x509);
+EXPORT_SYMBOL(__tls_server_hello_x509);
 
 /**
- * tls_server_hello_psk - request a server TLS handshake on a socket
+ * __tls_server_hello_psk - request a server TLS handshake on a socket
  * @args: socket and handshake parameters for this request
  * @flags: memory allocation control flags
+ * @owner: calling module to pin across the handshake callback
  *
  * Return values:
  *   %0: Handshake request enqueue; ->done will be called when complete
+ *   %-ENODEV: Calling module is being unloaded
  *   %-ESRCH: No user agent is available
  *   %-ENOMEM: Memory allocation failed
  */
-int tls_server_hello_psk(const struct tls_handshake_args *args, gfp_t flags)
+int __tls_server_hello_psk(const struct tls_handshake_args *args, gfp_t flags,
+			   struct module *owner)
 {
 	struct tls_handshake_req *treq;
 	struct handshake_req *req;
@@ -414,9 +467,9 @@ int tls_server_hello_psk(const struct tls_handshake_args *args, gfp_t flags)
 	treq->th_num_peerids = 1;
 	treq->th_peerid[0] = args->ta_my_peerids[0];
 
-	return handshake_req_submit(args->ta_sock, req, flags);
+	return tls_handshake_submit(args, req, flags, owner);
 }
-EXPORT_SYMBOL(tls_server_hello_psk);
+EXPORT_SYMBOL(__tls_server_hello_psk);
 
 /**
  * tls_handshake_cancel - cancel a pending handshake
-- 
2.43.0


