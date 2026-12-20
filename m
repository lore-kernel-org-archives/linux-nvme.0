Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D60606A31A
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 13:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JmWhNBQf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ujswnqtGF3T/m3lZkFIFPu0+hxm3cVhpcSSwcaApQlE=; b=JmWhNBQfl63XQLmYoDcyYprkMX
	rcOvEK6SY/AN8ZO55xJO8P+VBep0pIy9sdsXnlnvTiOMHd8NOsiyjZMx7d40cYjm01IxGmAXH8YpM
	oifP3Rhb6YfpNleeLtFFI4vw71NPdEIpfc6YfYr4y6Z4NvODfWjGUg2Q/qPRdq4eaHkYHBJT+3m/F
	kmXG9hlYxzG03SHY1yBAHyhx6JNZQ6KGS4PdcuLpI7KGJwwztznjclMRHwWS6JbFvrJX8UGAz3hiP
	QROoY7MULzfVQSvmgLKMT4RptAvJbLcvGEwz12l29weW81t2bnE5X3j6XyJpZZegIAb7N/rQqk8a9
	Ad2sBYHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGuf-00000006EeC-2Lw7;
	Sun, 20 Dec 2026 13:25:21 +0000
Received: from mail-yw1-f172.google.com ([209.85.128.172])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGuc-00000006Edp-1Mu7
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 13:25:19 +0000
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b8ef564b45so5207907b3.3
        for <linux-nvme@lists.infradead.org>; Sun, 20 Dec 2026 05:25:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773117; x=1798377917;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ujswnqtGF3T/m3lZkFIFPu0+hxm3cVhpcSSwcaApQlE=;
        b=i6FSHDrUb1vE6vGTHalxYBO8nFbeTyqqG/mgsUsiTfCfhNVP76xKbMwoliP1XS1yl6
         HQn81fj7TJVSUhCvHF5MpPdV/7z2cpQmFN0S/ZBjDCa5e9+hhAHCXU87zBgSFvzMPPya
         sphAjnaSQPyADhphEY5NLlK7rRDl8Mf7lVjhQW3HpvqbbhmA2ihlR2/u/0lk0AXxncwX
         XI4TRx27atvFbGr4f8mIj39PTyvAcmEAVG4Yi/POr/M80LSsnIfOblZW2ZRd8KoBAOnW
         tJPXdqpQVfZ9Wi0zAr4ZYlWgpMu+xfGFP09IXSRz+GDH9b+orjbWnKGUV1EEgrjtVYmL
         7wsg==
X-Forwarded-Encrypted: i=1; AL+hErEX/2ixv+/z6kJVDv3uq1e9Dz8Yj0gCEWmbxEOXNdNzztDpuUhymHu2FeM/0E4lblJnR9o+6mS/+rOs@lists.infradead.org
X-Gm-Message-State: AB4q+uGfMD1bmo5QHuVwJQud8U9jXvipYPBhnLzab2w3ZOrc+PnTen+s
	1SefsEfyxnsoyB4ekONbrEzlDLjQ6W6jk/DveviF6EMxTnHh9Yb1rWQTIliOQAMdGKc=
X-Gm-Gg: AZFdTZf1fi7LWsF1BBBHdYH0loQOI/frdmzs3TYSvDhBo6sAUxDHxwPAj+xPPQgyANj
	Xq/GLLWxJk9JyaFuUnY7zW3GFLVsmvrqLXh90ldnDOL9dx/YkQ6fO5wDv3sBilJckZGXcCHza3L
	HacDqDax/kGLhJWJnGqy4QTawSqgRtPMsa+GbzzSgEkyWEd6b3ncQbJd92+bzNthFZjmn+VndJZ
	MRI+cZtC2elqQFG69Um5YLd5O2egDP4S6giRwXq2CiZr1jxZP6gQ8cEPkI1uBxp45o1jU6nXYaF
	mI2r92rkywOqHpmrgG33psHLsPRTYBvpiBmaUnXiXadjdt1rzUWMHK5fOfkXWwyrhccMqpAPAim
	5ZM5ObYWN5s25bqU4kupBDJJNpm9ijG66DH2D9sxnXNWksaY33+z5K3OAnubz8U3XZzM0WVfMQ2
	NkJweY2Jb8VO7ZlvN4Wtt/A33iiI7UalgHt/YqFk66EBIb6Uy6XjGzwvLagbDhv5k9nzHcwnCRH
	dDe4Xsbr0yjd8RHWGvestS8MpNQ+Yro/4NImpUhixSmrAyhYD+guNEnLXecTWxNCN03KDAo09Uy
	B9X+ejDy96blx3wx2MnoO1IdPAat7IDCtdrqj1Dsa5vq+iuhl2OQmlWuqmTCpVPISbWIQuf6A6Y
	IslVDtTDmpNYQYKJvT9dHeBDIk9eXD9Q=
X-Received: by 2002:a05:690c:7107:b0:8b4:d554:3244 with SMTP id 00721157ae682-8b8e2efc885mr12914397b3.8.1797773116573;
        Sun, 20 Dec 2026 05:25:16 -0800 (PST)
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com. [74.125.224.52])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8ebf518e4sm15093457b3.9.2026.12.20.05.25.16
        for <linux-nvme@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 05:25:16 -0800 (PST)
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-680b0717952so3276905d50.0
        for <linux-nvme@lists.infradead.org>; Sun, 20 Dec 2026 05:25:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGpZ3gIcjOTe6pqrYAfa5jr06roHsGtd2WrqseFnJzLYGghCfgyJTcZ7UYElP2/Sil6QHYLt0hcn/fq@lists.infradead.org
X-Received: by 2002:a05:690e:1509:b0:680:b907:9e38 with SMTP id
 956f58d0204a3-681d9ee4cd7mr817164d50.99.1797773115871; Sun, 20 Dec 2026
 05:25:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-nvmet-io-connect-fix-v2-1-bb5736bd1105@7xz.dev> <20261220131557.297574-1-mykola@meshstor.io>
In-Reply-To: <20261220131557.297574-1-mykola@meshstor.io>
From: Sihyeon Park <me@7xz.dev>
Date: Sun, 20 Dec 2026 22:25:03 +0900
X-Gmail-Original-Message-ID: <CAD6jxUeHE1LwTz1U_t=pwo_8xENTCF-3DAGAm=pwxmMf88A7BA@mail.gmail.com>
X-Gm-Features: Aa3M54rI0exMUeur-dr8R0Cut5Cd7-dbVV3_aTAuqX1yf30OKzIjpC6TpL_cYmc
Message-ID: <CAD6jxUeHE1LwTz1U_t=pwo_8xENTCF-3DAGAm=pwxmMf88A7BA@mail.gmail.com>
Subject: Re: [PATCH v2] nvmet: tie I/O queues to the admin queue's authentication
To: Mykola Marzhan <mykola@meshstor.io>
Cc: Hannes Reinecke <hare@suse.de>, Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, 
	Chaitanya Kulkarni <kch@nvidia.com>, Keith Busch <kbusch@kernel.org>, Lee Seong Hyeon <ihopenre@gmail.com>, 
	Josef Bacik <josef@toxicpanda.com>, linux-nvme@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_052518_431293_B60A71A4 
X-CRM114-Status: GOOD (  11.17  )
X-Spam-Score: -1.7 (-)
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 Mykola Marzhan wrote:
> Tested-by: Mykola Marzhan <mykola@meshstor.io>

Thanks a lot for testing all of these.

> This is more correct than Josef's patch [1], which makes the same auth
> change but leaves the TLS cases open.

I had missed that one, thanks for the pointer.

> The last row matters without DH-HMAC-CHAP too: today any peer with a
> PSK the port accepts can attach queues to another host's TLS
> controller. Your check closes that as well; it may be worth a line in
> the changelog.

Agreed, I will add that.

> Please don't hold v3 for Lee Seong Hyeon's series.

Fair point. Unless Hannes or Keith prefer otherwise, I will send v3
with the nvmet_setup_auth() change Sashiko asked for, without waiting
for that series. Since v3 changes nvmet_alloc_ctrl(), I will leave
your Tested-by off unless you retest it.

