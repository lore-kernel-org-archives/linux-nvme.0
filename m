Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23AB606A330
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 14:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fk/NZV9T;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=MPSsnv1k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:To:From
	:Mime-Version:Date:References:In-Reply-To:Message-ID:Reply-To:Cc:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=n60zhPMY3I1kCWKVu+PTHXs4qiQT0c9VZXRiS06ih1c=; b=fk/NZV9TfrmUmxfCXZxXVUu6AA
	pfzAPnrAwEQmg39zXEPAuNq1vC2Kd9w23PuudBU4ZDuj957QuRK9z5eKSaCvqQrvkMxOv76c+qGvf
	JTJwgeJ9naeWNM+OxXIJaA2U/YEIW0uJHdPOW+QEod7vSXGIQpznyjKtjsK5b0Pr4Sdzu0p+yipHU
	RHiwtWjfuOFcr+39GvY8j0m71Yrw5BL5al9FkuPB587AaUwMgDotJOLffFtvq66k4etHFyNi6uUjG
	c3ADz4eSTFo4EpBUsz3A+l74hqLj4F52cx+yW8sWhPaNF9pZ9MW8ie0q0JndWQcZ7P1qgCaJ+Vsg1
	/4H8R4og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIXq-0000000CFOG-23Cq;
	Wed, 09 Dec 2026 14:21:22 +0000
Received: from mxct.zte.com.cn ([183.62.165.209])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFFF-0000000BehU-0nhL
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 10:49:58 +0000
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jkszb6xybz5B7RS;
	Wed, 09 Dec 2026 18:49:47 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796813388;
	bh=p0NqjsAPExeUFnqF98y3KUqV/h3zez0CQmFR56wZn4c=;
	h=In-Reply-To:References:Date:From:To:Subject;
	b=MPSsnv1kw8DOv0BqeWm1cRU8wckQSv2OBu+B4rURQIFij+HlkVdywypRuTmO5ksym
	 l1rix9gm45xI83U+jYjoPgpPdzQ4Q+zFU30LDXCbaNEwUJNhTJRZWkcXdWFT4B7/JA
	 Dqwse4hlCmK3J2yeNk6Yu68FPh6v8mu8xrrTok/zqlCcjNjtWjxF1iTvwzEajnQUaI
	 E/CfglzXXH1mzZSLphOKjMBiqdP+Sokx8+uE9zAwXz8BmD2Q3q+GCD+sM3SdOI6BP3
	 w+6iZfwBcb31Pplmk7tsIJcAnK3LCS0V1D7yTYP32ABM5/GuUkLHN5Jpc4BGdZHeu0
	 jsx/Rvvm1Ciqg==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6B9AniGi019746;
	Wed, 9 Dec 2026 18:49:44 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 9 Dec 2026 18:49:46 +0800 (CST)
X-Zmail-TransId: 2afc6b19324a066-bd6c0
X-Mailer: Zmail v1.0
Message-ID: <20261209184946831XtQl-4q12LWP2Hkv2fS-H@zte.com.cn>
In-Reply-To: <sashiko-outbox-258525@kernel.org>
References: 20261209182622332_Wn2AQ2xdI76otVWY4ieY@zte.com.cn,20261209182623878bdgDtznfPAdyJ8C2MUHQt@zte.com.cn,sashiko-outbox-258525@kernel.org
Date: Wed, 9 Dec 2026 18:49:46 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <sashiko-reviews@lists.linux.dev>, <linux-nvme@lists.infradead.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCAxLzJdIG52bWV0OiByZWplY3QgYSBzaG9ydCBQUiBsb2cgcGFnZSByZWFkIHdpdGhvdXQgY29uc3VtaW5nIHRoZSBlbnRyeQ==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl1.zte.com.cn 6B9AniGi019746
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Wed, 09 Dec 2026 18:49:48 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B19324B.000/4jkszb6xybz5B7RS
X-Bad-Reply: References and In-Reply-To but no 'Re:' in Subject.
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_024957_566273_627E8346 
X-CRM114-Status: UNSURE (   3.62  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
X-Mailman-Approved-At: Wed, 09 Dec 2026 06:21:20 -0800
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Can this reuse nvmet_check_data_len_lte(req, sizeof(log)) instead of
> open-coding the length check?
>
> Should this check run before nvmet_zero_sgl(req, 0,
> req->transfer_len)?

Both are valid.  I'll use nvmet_check_data_len_lte(req, sizeof(log))
before nvmet_zero_sgl() in v2.

Thanks,
Shao

