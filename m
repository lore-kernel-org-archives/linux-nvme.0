Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD3F606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 18:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4bdkGewp;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HOewy4qA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yMQ2FnPytoMNzFwPuV6ar5oTgSn8uG4mFLpMMvJ0Akw=; b=4bdkGewpAWBFZ8ISSm1brXyS1P
	PlJZW6DTzIRRLoTg209fA4FBhkSS8OBJOXTeH2eZGXM2pn9JM0ppeRmoO19JrTyfgF5P0WwynZmzA
	kufsygYP+S/W2fV6uz1e6LlM8Z0G9LrV0m3aRZgXENrXW1Cy2Wm52LYHmN7CUeuBh4HFTIuAGoRa5
	fsC/ZwEHwFxxo47z1EMepo8staEiXLanEbws4qvZPVCbGwzBEyXRzBQJKBmcn3p1sA+mGkjwRygfD
	ksVhV3dbapfHmJfliRc6W9SUrD1G8xZWDcZ3UtqRnam+3yG/hGZ1gO5uQxRyFKgQhiR0sfCGsnnjP
	e4eYAqbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5c3-00000001iUn-1g7L;
	Fri, 11 Dec 2026 18:44:59 +0000
Received: from mail-qk1-x730.google.com ([2607:f8b0:4864:20::730])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5c0-00000001iU1-38cP
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 18:44:58 +0000
Received: by mail-qk1-x730.google.com with SMTP id af79cd13be357-93f20c3aaa5so117032685a.2
        for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 10:44:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797014695; x=1797619495; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMQ2FnPytoMNzFwPuV6ar5oTgSn8uG4mFLpMMvJ0Akw=;
        b=HOewy4qAHShksb5uf6PCJ2IjcRmgxJgz72/ioLJdrh97zVV/szm2e6UaB657VOv/6y
         prtHmlWQyUKjZDfAI7Fi7+E+8EzYB5dA23aSccXnAfBzKLQdHECAovjqRicZmIWGNHI9
         xcjnECeQ1G6e5BwwiwmCvimoRSAB+csRg+QVVwfboxELgq047vRveNhqLJ3VIdW7fCoZ
         u138+bsXZ0k5PGQZubCTpGkLihdkjYpy9zHxNTWws+XqoYkuaD2yLUr7Df/QtXSYZXd7
         OJ2Hl9+lnrGc2MQLzIPphSYOx6GCx2oCmPp3C0nEzRj1BMpjGdZaRHhUOYnFU/H6hJpJ
         cMtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014695; x=1797619495;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMQ2FnPytoMNzFwPuV6ar5oTgSn8uG4mFLpMMvJ0Akw=;
        b=i12LnLqS4/6rUaeWPY7A0gVmLNgz3wnFLxe0XL81BZRkjKGRAhm2dwHjwvFvDfqWry
         hmQiM9z+ZucHTD7Uq4NVacSzE3bXRyAhEWg8FztbAUDJaHuSorMz2vMfFA2foZKknEe3
         DznGKeaMu8yQySUI/jpRP187NK4uWTQtd6AxmovZkf9YtbCSCwdPNLOjlbKQrj2rGMvd
         H7YPQovVKo0D19i1dOKjrwFn3V6qlsoFNnKkuVcqMNGuLoi2ihSkIqQdLb+8HMKV7vKQ
         mUzddZv/Kjg7yFazKl2ukfWfiNecTfCb0Wkj6mF6Jmpg9LEAc+b3WP1vpfpbN6Nj5tWF
         vHeQ==
X-Forwarded-Encrypted: i=1; AL+hErFK6VXrZTVynh5CSPD3fosZpOc069jRqXdpUa8NQn6kdCFnAO0Q8i0xUCKMhaq39N2uV1uzRasaKQDf@lists.infradead.org
X-Gm-Message-State: APuU4Z/ZANDLzhiZhxXXPy9sQotwSP8Pxl8KTR0I6z+3Y7AdDBap1BOR
	bGjP66JbGRSHVAQ86JXPUoBuC6Pw7Ajmqb666si6b2gcs5kJ/AzKN5O43DRdUaEPKWs=
X-Gm-Gg: AZFdTZf62AKknnh6uJZWltMLxFN+KNE4WgbupYI+XCdxlMvTnWfjViRy3KWU9iEVwPz
	Tt1ohZ4vZqW94w2Zu51Y4ulDX6w+AtMDtfuNiwfIkoFdbo7brn88aqSwC40f+RDY+btZeIRoyNK
	AHEFrMf6f1F2DNI6nd9pj+CKFvv0Le/SgmOsXrPggYfdResbhcsd2Jupsn8Kww3IW4as9I0SYVL
	Q9Lsb2WjOX633KxLEHSBx2CkqlbtCFL17a6ZI2NPqJRlgiZh5c8tHZpBYSeK6SZbmUkoqM0gY81
	e+wVmgGxPhJL8eg+H0KC1m2XBthu1knRin6fa0JOiSJfvuxs7tIzTQCaMDubp6aWkPJeEK5QOQB
	ODLAB9T/1XdZBVcgezsXGcxbp+sbf/Eva+lXuD/X2FnxY45nQMXaUOhKg90JUjivXSPoW7JQKbs
	4jWC/HaVEWvmzkJjQKwEugo9LLXRnlI+7wh8TwvYHqJBj9MQzNHbaQaBxcNR4oWnHDiMVhEyzlY
	IF7DjbklaufLHN9WIzQl0k2D1JE/h1KN12AD4dGko7Zr05Dqk65AaalR/DAbmaUQUUSrLOf+g0v
	j4OySyf6qAhQBxQI24KItBooYPk9dVR3JsGcTisPDW3Yg2imoo41VbKqYWiTAWdEeMS+k0BbNfn
	KeugjA5GvE6eOFDewGeDIzJri
X-Received: by 2002:a05:620a:4624:b0:949:e399:dc04 with SMTP id af79cd13be357-94ae6cc19a5mr572011885a.27.1797014695458;
        Fri, 11 Dec 2026 10:44:55 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:dd5e:58b9:ee7a:d349])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c16b13sm293796185a.29.2026.12.11.10.44.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 10:44:55 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: pci-epf: cap queue IDs to the allocated queues
Date: Fri, 11 Dec 2026 13:44:54 -0500
Message-ID: <20261211184454.74089-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_104456_792822_67F0D003 
X-CRM114-Status: GOOD (  10.51  )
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

nvmet_pci_epf_create_ctrl() allocates min(max_qid + 1, max_nr_queues)
queues, but nvmet_check_sqid() and nvmet_check_io_cqid() accept IDs up
to max_qid. A host can then send a Create I/O SQ or CQ command that
indexes past ctrl->sq or ctrl->cq. Set max_qid to nr_queues - 1, which
also lowers the Number of Queues reported to the host to the number of
I/O queues allocated.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; I reviewed both of them.

Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested in a userspace build of pci-epf.c (no hardware): creating CQ 4 on
a 4-queue controller overflowed under ASan before the fix, not after.

A reproducer is available on request.

 drivers/nvme/target/pci-epf.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 4199fead04ff..9a834ada9b32 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -2084,6 +2084,7 @@ static int nvmet_pci_epf_create_ctrl(struct nvmet_pci_epf *nvme_epf,
 
 	/* Allocate our queues, up to the maximum number. */
 	ctrl->nr_queues = min(ctrl->tctrl->max_qid + 1, max_nr_queues);
+	ctrl->tctrl->max_qid = ctrl->nr_queues - 1;
 	ret = nvmet_pci_epf_alloc_queues(ctrl);
 	if (ret)
 		goto out_put_ctrl;
-- 
2.53.0

