Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E62606A31F
	for <linux-nvme@archiver.kernel.org>; Fri, 25 Dec 2026 23:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cJ0YNmzP;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=c8xreCs7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jvLW93WAVItV0sNhFGNjMNy6Kz7l51Kgc12D9NNXvQ8=; b=cJ0YNmzPpd8biksSiwFZp9NiBz
	+meM/OfKRozWZAyW3NJIIcTi7xZcACJuZ8ZHy7vigpgDrKzahj+nUh/CJ18W7xZfdzYWLTxAkdVYr
	JaF5BDhELrTL0oi7uFQP5nEG3COkCX+//nZfnKREEjSyFp9RYxStPzc8dSpwCIofa8kjyolUjak3H
	J7BgtvM2o9AaHvhZ78m83WkOA0ae23WBU8i1H6cww4ytFfVmH+6M3+fYUNXn3Qv8Y0RcmvTcJnNTy
	7BHG7m5656enEDI2tx33yEQZT/zs6jtnb7vgkghy5Sk7HGOjr2OgKLGhqHoMYVQj5OYWd0kIyMKKU
	YPOAxrsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhEvL-0000000GoWs-22NK;
	Fri, 25 Dec 2026 23:42:11 +0000
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhEv3-0000000GoUn-1Nlc
	for linux-nvme@lists.infradead.org;
	Fri, 25 Dec 2026 23:42:10 +0000
Received: by mail-qk1-x731.google.com with SMTP id af79cd13be357-9525216ba0bso504842785a.1
        for <linux-nvme@lists.infradead.org>; Fri, 25 Dec 2026 15:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798242111; x=1798846911; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jvLW93WAVItV0sNhFGNjMNy6Kz7l51Kgc12D9NNXvQ8=;
        b=c8xreCs7CsG/UbXwfXs7Fq0C8ducjJDDmdC8gCIHZPPfq+C1YrqFkhehRANDeRSK1E
         kYvwF2estb5P1DiSNPPUdBg5BapNbNzrbCXfP8i1Fim4HBobzBScTYQ3r/yepYU+oLxk
         oPRo0jK7kvjjWMh3deXZ9cW+mStB2j0QzFw/lV8k27K1tdtJOzRmFrl72EXBAA0iw95s
         /rs8PlQxdKHlTo/abtK9w6gwfpY7cGnYuqOzHFGu7aH6NkjOldFn8YBGl5gnF2yfHk3o
         tdAYdFF9yzSq+8pKbv7JqRNlww5GH7yjpQEzUwO8dKUIYV2xjaQIqw+lemkfTgepE52k
         0zIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798242111; x=1798846911;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvLW93WAVItV0sNhFGNjMNy6Kz7l51Kgc12D9NNXvQ8=;
        b=uRrWXESl4QwEddeUDzOk32jXumhG14BZXh08XEZmxZNgrbVPgAtGDPMVGqUaPK8i/t
         hOXFJlBOd3TOxidLBgqTntIkNusj3oME9KYSuATSk1DRsP4OyJQAu73Rd/s5qSqH2HLC
         l7PHxwlpQrImMr+I3z8LWplvb3h0eOpkuITWzskD1kpJqggIwJGpBreJn8Fd6MRZ1l7Y
         juoBZcmkd/g3HtuuVO2H6+hjw2/FkatmDZsSYGq58dMzQFoEcgAsmHY1LfAG/D6frkIn
         RNdJw4TbN987vL3YjBX5M37FgI2OKKLBYAAHQCSR1jfXA1KsbF4eLQd51Gn5z6O22zvR
         CD1Q==
X-Forwarded-Encrypted: i=1; AL+hErGHqpgbl6sKXP/dqOSWf3qJAOogK/ow4VuLPuQmqG2D8RS7bW9dBfGQzF6EbX1RUs/4PSCB2a0YvdFp@lists.infradead.org
X-Gm-Message-State: AB4q+uHxdLEI0u1GMprbr+j1+4jeNqhWZxN+YDtBk4qI2sJtAAhvMpjI
	f5wp3TLeNpsmw0ACWDTPU0hAZDxq9REmda23wzE/SUOBlZU+NDCyCzCntU0D+bpMyYfyEI2ZQbv
	yXbtAqQ0=
X-Gm-Gg: AZFdTZf/tsCU1G71GEWbQlkHiCJYxGQVLaDUslwlNXFjqQW95e5ujAr4XstmpTY69uL
	lTwJJJzte0+ZoQLUG3hf6J6hdiX4nunNTfYtmH0EOvuO/rNB4n24ApDPrGPuO2RFIhz8uQZcWhD
	eV4KfgSd0c+tMEWVMQYA2yEMnbro004kdF6wy7a2TDAMdaueW7VV81I7D/YT3VwE5uF5sRQdAkq
	j0LGnZlyL4S5TeQiXkUPYqX4aLrl6ooQ+k7aWfYRvmzy1DmlKLHxu8ZKGeJZvZXBBWmnmsLtNqz
	WcMPPsJ8g+NI0OhCfhE/FPz7ySxRJ0PCwJ3Kj8PJl1wMVGngJ3jfhU6I1Ug5jdbG9hXZhFhfE8N
	DZlNKZrNSPKDm54vIWjnPw4gNHplTfDogOnnzjhJGr3qA/t8wnuOg2vF8tld0OxdmRNKpL3YfC/
	4MIX5U8AD3gtnAk49MOSG9wwZPooa9hFULUphDdnXyeqKNhgduiCaN8PEUcEW7ulwrOFKTt13O5
	jtMVJoCK1N7lZiaqo/ZzDBWHPdH59wpOakgjV4/xbk2uYVahTghlCORzX59Qtf8ED4FAbMDoD60
	DiT4Z2lYwh/kHMbYfHfkp4uw6iZhVBapR0d/KCW2sj+ALfXLMAAV95GU8pzeYixlrSnEN2as6sp
	JOpPDswPG4AVeUMsqrWTUfFE=
X-Received: by 2002:a05:620a:3707:b0:954:9c09:1c56 with SMTP id af79cd13be357-955a225819amr2486109685a.24.1798242111495;
        Fri, 25 Dec 2026 15:41:51 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:6ccf:d817:a75d:c8ae])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42b27csm1595326585a.20.2026.12.25.15.41.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 15:41:51 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] nvmet: support offsets in controller log pages
Date: Fri, 25 Dec 2026 18:41:47 -0500
Message-ID: <20261225234150.77636-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_154153_442579_2097A9A3 
X-CRM114-Status: UNSURE (   9.87  )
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrew Stellman <astellman@stellman-greene.com>

nvmet advertises log page offset support by setting LPA bit 2, but the
controller log page handlers ignore the offset supplied by the host. Add
offset support to the controller log page handlers.

v2: support the offsets instead of rejecting them, as Christoph asked.
v1: https://lore.kernel.org/r/20261216154339.96508-1-bugs@stellman-greene.com

Tested on nvme-7.5-staging 51eeae9c13d6 in arm64 QEMU with KASAN: offset
reads and short SMART/RMI/Changed NS reads failed before, passed after.
A reproducer is available on request.

Andrew Stellman (3):
  nvmet: support offsets in fixed-size controller log pages
  nvmet: support offsets in Error and ANA log pages
  nvmet: support offsets in the Changed NS log page

 drivers/nvme/target/admin-cmd.c | 157 ++++++++++++++++++--------------
 drivers/nvme/target/nvmet.h     |   2 +
 drivers/nvme/target/pr.c        |   8 +-
 3 files changed, 100 insertions(+), 67 deletions(-)

-- 
2.53.0


