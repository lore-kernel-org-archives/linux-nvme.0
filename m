Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AEE7606A33A
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 17:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0fK7GUg4;
	dkim=pass (2048-bit key) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=google header.b=Ghf6QTH5;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=kBl8FmyI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h/KnnhhOCgeT6RC7FeBnAu9tf+y3ymXg9/JTR4+o4cc=; b=0fK7GUg4e0fyeBFFaSS3l9/rH3
	W/b6UPrL5h9UxTCeeMZyhpm/MED0vMfd38tXKRTKbWJTsKhRfN7E6tZV/aRz1BCamPJacKtK1WyGe
	DufhhJYyVk/L0u7yhlylx+nlf8tfCochEIIvZouEnLl1npbIvdTTAE0b7iUMX2yIsRokMcArzsZir
	caerQKFzyNrbkf/RrvrAeGphQyD2zvkwVIjRc59dyXqWyZP58VEZLPWveRMDMvyj/3g2N9I3ENbid
	u8e+KAjglgzLse5rZ/Qs4RtQHwpMXx8Hnf2opqOryGerSGTsnN9EahY1vS0iy7gFacToyy68Ix8Jw
	pSmR2VgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAKZ-0000000FO5g-31Xw;
	Thu, 03 Dec 2026 17:10:51 +0000
Received: from cluster-r.mailcontrol.com ([116.50.60.190])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAKS-0000000FO4b-0MML
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 17:10:49 +0000
Received: (from mailcontrol@localhost)
	by rly05r.srv.mailcontrol.com (MailControl) with ESMTP id 6B3HAeBw1612002
	for linux-nvme@lists.infradead.org; Thu, 3 Dec 2026 17:10:40 GMT
Received: from rly05r.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B3HAXWQ1611774
	(TLS bits=256 verify=OK)
	for linux-nvme@lists.infradead.org; Thu, 03 Dec 2026 17:10:40 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly05r.srv.mailcontrol.com (MailControl) id 6B3HAXms1611771
	for linux-nvme@lists.infradead.org; Thu, 3 Dec 2026 17:10:33 GMT
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by [10.82.0.115] (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B3HAVEq1611724
	(TLS bits=256 verify=OK)
	for linux-nvme@lists.infradead.org; Thu, 03 Dec 2026 17:10:33 +0000 (UTC)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04053e460so807245ad.2
        for <linux-nvme@lists.infradead.org>; Thu, 03 Dec 2026 09:10:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796317831; cv=none;
        d=google.com; s=arc-20260327;
        b=fGeMR35sBnyvxpqXS97zjTlprE2uNypKptDm2/q1iZfVNyCyVgpPCdMKXqkeDLtjEk
         krvhz8SKfsv3UpyVjwVDmfunursN1iHUiSLLaxeu9A9jopunssNN2JsK+V3tv25zRM8j
         0qyUiAHfg6WlJ0R6tBam9gWaQCsxMEjVLiYjqwl1m52A8Uh4UWtrK0/mxHnmrrCY7BQu
         VRL1KlvqXxkX87v9XsFL7ne5XbLaZYXBm04RP0HdnOG+M+ZYqwNl/Ee4ExyiJzjwv6D1
         eCrenkFYVv54ZfebJtG5Hr7qtNHyiONo9AVz647KfQ1/CUlcjMm3HFYeElk13BuWzn8y
         TmaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=h/KnnhhOCgeT6RC7FeBnAu9tf+y3ymXg9/JTR4+o4cc=;
        fh=1vrvugcitgtl6QxsQKlVjfVaLi1LHViFuAdrBl+JDGY=;
        b=U8DimKMKZA5mAwyPd46NJpbWJURXfVvaNM2UPRYpLO+jCGw4NzA+ZjYkwK+Hxs+1Oa
         utvlr3rbZLZvnSjaxGqeFTUIEMcM4WYcnekg69AhR51OnVFmOnj4/4PUUyzDBKrM1PfA
         iU2euDPhGEzASODgvCPb1KRDIXOIUk/mGO79Tc/dAu9FBdCMUHWg530jxBxbKS56/GTI
         yw9y4vMGbh3zupTzhC975EczI6yzKID4dz9eaEVegYWxPgCGJh5DM9g0ZXoNWU1uE6Bz
         ZdV3/Qkd3B7zKLMg43WSdOb3NKhKgw7v3XI5/Nr/8A69t7qgD8JpEtgeToqiQt1pgBWj
         n4yw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lycorp.co.jp; s=google; t=1796317831; x=1796922631; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h/KnnhhOCgeT6RC7FeBnAu9tf+y3ymXg9/JTR4+o4cc=;
        b=Ghf6QTH5JSVu5pJ5UGPTy/lm+QpnKxIRfzrapaZSHcAFJuVc7rNesuX+KUk9/ngSb4
         iotJ1369O7EKn1JPihvOQnVR05Gq1t6r4ju0JCdSBMwrGL3MTXGc7hSznX4IldEsR1ey
         z/B2+jQhaF92zGimGorjYY3XVxMNuSiVvBHvfDN3Fr7H8l8BxKVAQkX9aHgCOWKgiKMy
         WIO+GhBJG7+INjHst5J7I1hskZvVE/fiFfVXo1v7fLGtLcfVuMEEfk6nuwz7EF4ryYFc
         vFE/TgQ1Ti3ig6arN+mGl4pHw8b5Xj3PTW9VIVKNgMMh2sFfN81VM2f2Zp9x8TX16qpQ
         iuKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317831; x=1796922631;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h/KnnhhOCgeT6RC7FeBnAu9tf+y3ymXg9/JTR4+o4cc=;
        b=0y7EmUbATuXTuaP29rC6plOOzZJ0a8R1NAdc1cwXdV6twZpbOAGsnkERCFWE9Mf5BE
         T3zOAJbnmz+y4DjBjMymIALvcKtO4+ZtkxngI5C4cK4lcLcjwpYGnB+sBerqfzJHCvxu
         dAfIeoiGTvtKb/HpDzfU3ZOr6Lg0OHuXMBzeglT6sg66DLlhDBt/OAdgMRCeeDaeZItQ
         l+UiEitOMEk3sDSNqs0DLB99TP/tnkPZlwHPUVOAz14qtBc9bf6SPSVnTZ0MRUI7OqfW
         YMIUCpt+SI3uNvQzdxaaB8jPc0L7OmzKLaC2+OinxGC6d7DvUL686OoKRTSQeiQ7WIiI
         mlzA==
X-Gm-Message-State: APuU4Z+RtKvFwaC7hDFrlD6JrfuH8B5GDmd5jjQcsMGZbjCNbe35g//C
	mGskrOGKeW9XjjYSTdr9oFVKK6n1ozeXQWWVS84RrV4ssgYTjR5LK4h+IrL4aseS5DBKEiWSwqX
	yqPqDSeuJNbaxvIlIlGAynUr+hxsBJA6oPJ0mLrMQZF+wM4lqvzEngo/V/FI82mJ2HaP5En4QaC
	HNhs/qOUZqi3MERU9S2z7vF8Mk5L0Ka6OEpppBNPLF4vgKwsgTfnM2+YAuVo+xE6/sUE4FnA==
X-Gm-Gg: AZFdTZdVdnF2vfVN8EQNUb1cd2gFfbwBoNdL18/BAZYE2gM533phEa01ToHt62XTSCo
	LfqOCYWiK8FOn7qb9xgONhpqEv8b0PDaxWQT7i9SqgcSBUKPCbMNc+/TYB7LzuHQYInUS23Jlf8
	0pD5pIxJhI6OE0O42JsZFgawhFA5gd4sIsUz1wnZgQGl3ZTN3beU3y4qJy3Nc=
X-Received: by 2002:a17:902:cf08:b0:2f0:59dd:4d07 with SMTP id d9443c01a7336-2f059dd50f7mr440920375ad.38.1796317830859;
        Thu, 03 Dec 2026 09:10:30 -0800 (PST)
X-Received: by 2002:a17:902:cf08:b0:2f0:59dd:4d07 with SMTP id
 d9443c01a7336-2f059dd50f7mr440920185ad.38.1796317830519; Thu, 03 Dec 2026
 09:10:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>
 <CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com>
In-Reply-To: <CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com>
From: Kenta Akagi <kenta.akagi@lycorp.co.jp>
Date: Fri, 4 Dec 2026 02:10:19 +0900
X-Gm-Features: Aa3M54oYHviw13guLzhjMpWWJyNWTV5kS0oT3jh0HmkWTOZHRS0l10W8XLGcWBs
Message-ID: <CAHAfc0eq5=YXpUKr5aQ-5aAUR1g+UGqfwTFn730ai33w=qKi8A@mail.gmail.com>
Subject: Re: [PATCH 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
        gerencia@idkmanager.com, mlombard@arkamax.eu, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-MailControlDKIMCheck: cGFzcyBseWNvcnAuY28uanAgW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjMxNzg0MDpGUEtleTEucHJpdjpDMrodLqPbT8nWiC4iop7eDtO5SYntkZ1FgniqJoqXYfVHbbR0gHQcuvbP7bb5WzsNYW8lNtPXAMJdZ1+AEl7OlYptmCfz23liw2GtjFpvr7ey2WCYDY0HUM67UQu6iJGH1nPXLUtnFv4qCTSrs61jbylYogd7akcBQF76eRy/9cJyzDusKELiz+vI4+S9enkHVMCe/GLEV/sRt+k7GLXNxpbwZ3BAC2/2pZTQJ+t/4ca2H5ddfa/7kNIlmudrTXeco3DFmPgyv1SY+42OW6YA7X839sxIy2y4XZM14mJ6+nS+SErLd2uS/VbDVB3OiZb7lUird/7GOY9GuOqY9zn3
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 209.85.214.197
X-Mailcontrol-Refers-To: 6B3HAXWQ1611774
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=mime-version:references:in-reply-to:from:date:message-id:subject:to:cc:content-type; s=fpkey82084-1; bh=h/KnnhhOCgeT6RC7FeBnAu9tf+y3ymXg9/JTR4+o4cc=; b=kBl8FmyIsHezqQZBCiKC1eDHOCtyc6HG24c92FVpe1hBUctz0hNBTRfkiAKuioLmQmJHRJ+W+YApbe9vCgPUwOJohDW+tDbys9UxxqzxnshnCq84qoAY6NYDlu+AdPZVcOzcAXunaeDSCmSuCpF/cQK6CtvHnAGU9wsfyEi8dWJcxElPLCukHqVGVnc9xGYzRPO38W5A8e+ecNExyZJVPVAwkHfMG3CuhRXzLOM5bWysPGwuOSZXxq40kleUnJamksv2adMksVcJXxs6aRABeGsmgcWeysbtZVjUsS2/U7se937UHLk63iQ98OScrz8RHulPejyl9dCNeZP8SBCtRA==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_091047_518936_51D6DD18 
X-CRM114-Status: UNSURE (   8.98  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I'll resend this series as v2 to correct a malformed Fixes tag.
I'll also add a Cc: stable tag to patch 1 to avoid context mismatches
when backporting patch 2.

Thanks,
akagi

