Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB0E606A32D
	for <linux-nvme@archiver.kernel.org>; Sat, 19 Dec 2026 03:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DbMT7RXu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wM10y2Yb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dAy0zAR91CJUCOCHRv5Ps5emh2Zu47M6vThEsq8EUTE=; b=DbMT7RXu4c7NYgQo2WKeChz4VG
	Da4d52lMFduDySdGnPAYNmLW+LcKuEBcOxwz9CjVFA4gTW21z3g4QA3JPbhzDbsnJ8dmUouE3CYbj
	iycTDnnoSIKEsLHjRKzfr11vPa9oupOVleAN9dFIvQHJjZB5AgoPVfNl0wdHxBmnyJtkG+z6MZ6Ey
	kbcXxjyMfRA3vGp/AFvn+1eF1+if1ABc+cYEEl2DDchHz05T66Oa1kdf/1tOpFamP+5Qdqck9Eu4a
	n6nG0rQPl8ZgIDTlSb4C/YB52uNG1w8n/aR1kW8d4OqVnLPbJB6Pja8O87zb0I2Xe6dFMlI1pc3dz
	sN/0DR+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xekm1-00000003yZp-3uTS;
	Sat, 19 Dec 2026 03:06:17 +0000
Received: from mail-pj2-x0a.google.com ([2607:f8b0:4864:39::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeklm-00000003yYy-2e4o
	for linux-nvme@lists.infradead.org;
	Sat, 19 Dec 2026 03:06:14 +0000
Received: by mail-pj2-x0a.google.com with SMTP id 98e67ed59e1d1-3b965bdaf18so676549a91.0
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 19:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797649561; x=1798254361; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dAy0zAR91CJUCOCHRv5Ps5emh2Zu47M6vThEsq8EUTE=;
        b=wM10y2Ybum4oRhut6oRvU4EJazgCbGRiTfgetTVQ8cr+tEfMFad5t699UN8rwizFuD
         qqEpwF5tjI7Imq4A1YQo0YwYnmFUYe1lKZCDO0jaBwj6Isl57DtSdnb2CGzaFExNj4KJ
         0dJe5SHYsYBlM33KzNipdh43Zr9b0Qu5vMv75rDbgFrHpgcWT11Oujw7+QIF8vZbBf7B
         rFEM1GJ9vfSlsArjMxcGRKpn6nFQWBrW+F2A81SOPOod2iArcg4OwpWGTIkz/euOCkbx
         bjy56m0ceI/RMMK89seILZi1QCzzqCsntK+Hp6CSZ/zdvFVs2c5wOtBtPehXKJfm1XE9
         X1rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797649561; x=1798254361;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dAy0zAR91CJUCOCHRv5Ps5emh2Zu47M6vThEsq8EUTE=;
        b=KrCYEdXAEm4QdAxntgyc0Zk+eA6Gw+5J2kg3BZaBOOuFDykilbpCUKNxG0AJg/bRqN
         fh4jgUUVyhF28dMh3kmaM1mOT5JrFgQd0VHIuIMquYy+UbeeIhf02Ty+WLmj/VvVHtei
         X33HcZ/kUbaOaqJl1h1qPm2TcVqHaD+KDx7IVgvrf9FmV1j6o0Gmc1VrWbzgjwlzSubr
         +0d+smijT2eixCNKHGXiVFb5Izj2whak0vCpHCIuNi3Sh02fyWAl0kC3CycBhNl06tyy
         FWKplIalrfv8RMKnLSR3zjtEBqx8xIOkIP8rnTbwJcWHgw15UoU+/t3OYEi0urMlQwAt
         PJCg==
X-Forwarded-Encrypted: i=1; AL+hErHsx13ABGZPtxqqxrPH/ry88q8zk5CuCb36nDeUOnbK5jKrz1RbB+DkA+0F0ysVD/M2Wb8uXrpIb/6F@lists.infradead.org
X-Gm-Message-State: AB4q+uGJsGRMFVpHM1bs+BGcRqXiVwJ4XD+hRYDrurmh7Ia6uDWprT1S
	hktJIriUvLH1tXQ5EEVOOXAhNVGM3k3R6IR67gAWa+ABUTVF2PkeYEQv
X-Gm-Gg: AZFdTZcfVl5xAaXxdG0NvRt2Z9l46tHutbse+A++yGCmJWlsWjXhnOK8xgj8nJfZUFU
	PeM7j5/KuVw8mS2WdFvbcSnpybYLIIuKxPsAg3Ob3lZExNyjTMzajyLxDbRjwHVBmgk3mYKWBER
	HhB0pos+a9aW2KSk+fL/VxgzSMAG7TxJitMSYsJPDZTpKIlQWUTXJE/oZPiLbq7Lq0kbqTNGPa5
	FNXl43ggV6JThW0zfojNTERqbgkFI14L/cakVxyrSedNQAxb8s6Gy8MYJ2iDv6uMKFqaqoXRBHg
	EBkujKlECpnJytf7QBekPr5HqmVhTTqiZ4gn+SC2crvN1wNj/z3ZQ6SO7bnyzJYRmh6lQtCZCK7
	Yu9VG+dftQEAc98f/i1rcSotmkZhShH+lj7uUvHbQD6zANMdsw3dmq9m8/HYYsLBtnICgNH5lmZ
	FAVklbyDdhSR1Zotvoz2Ayagu55G6foU8JHO3b/8ZQU45AstE5d+VXXGRHS8NnUmAonLra6xz6H
	KYNyAoaPwSEie82J+8VDGLV6fja/NxzWFfM1XZYT80itapJTHW6hnmSeXdmztE8l20gwERBPL6v
	jxcTBUSGLu7Xhd9aE7E+PfDZ0cOwz9hSUWn1nPQ329APLIZG9tWyDiabPqc=
X-Received: by 2002:a17:90b:1d4e:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3b9b3a8baa8mr372531a91.20.1797649561357;
        Fri, 18 Dec 2026 19:06:01 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm725157a91.16.2026.12.18.19.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:06:01 -0800 (PST)
From: l1za0.sec@gmail.com
To: kbusch@kernel.org,
	axboe@kernel.dk,
	hch@lst.de,
	sagi@grimberg.me
Cc: hare@suse.de,
	dwagner@suse.de,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] nvme: hold transport module during sysfs controller deletion
Date: Sat, 19 Dec 2026 11:05:47 +0800
Message-Id: <20261219030547.3439736-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_190602_704699_F9D517E8 
X-CRM114-Status: UNSURE (   8.86  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haocheng Yu <l1za0.sec@gmail.com>

The sysfs delete_controller operation deletes a controller synchronously
outside nvme_delete_wq. A transport module exit that flushes the deletion
workqueue can therefore finish while the sysfs thread is still executing
transport teardown callbacks.

Pin the controller transport before removing the sysfs attribute and
release it after synchronous deletion completes. If the transport is
already going away, leave the attribute in place and return an error.
Save the module pointer before deleting the controller, which may release
the controller object.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 70fbfc47a392 ("nvme-fc: do not wait in vain when unloading module")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---

diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 77469214829d..c0b957d1c30b 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -496,12 +496,16 @@
 				size_t count)
 {
 	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
+	struct module *module = ctrl->ops->module;
 
 	if (!test_bit(NVME_CTRL_STARTED_ONCE, &ctrl->flags))
 		return -EBUSY;
+	if (!try_module_get(module))
+		return -EBUSY;
 
 	if (device_remove_file_self(dev, attr))
 		nvme_delete_ctrl_sync(ctrl);
+	module_put(module);
 	return count;
 }
 static DEVICE_ATTR(delete_controller, S_IWUSR, NULL, nvme_sysfs_delete);
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0

