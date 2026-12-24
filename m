Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93766606A31F
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 10:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GbgiOA51;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wHhPA2PQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tidLurwYFK48ItQKSLdNlsJ/JFztZn8AySlqzlx9GTY=; b=GbgiOA51HI+9Pn
	xwk2UPqq5ARTtvDWMEfB+d4021Pr6NznIWqJ2SIYotlEBmUFUHx1LOxsxN1k78Z44yz0nt0rdrm2d
	wbXTy0t3qZIufYlEQ7GAWTZvi+dp/I14huj7hhE+OQI3F7LsZ22SIHWfdFmp/mSETscjl6/iLgN3t
	kxTj3I85bDsJpgNLvpS7/pzZ5rbcp+cuE2tkhRLhuofIg2UwLFztEpYwSOCCmUG4SurwRXa7k3I+q
	zgheTnMnwc67zCFkmzaJ0/xPUCesu3uuCZFFeFHlJYFhpnfQphDfNCMIGXL4zFq3yuDT02Q7at/Vh
	uaKXqINZ0ZcNLKo9B24Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgflo-0000000ErBw-0ygK;
	Thu, 24 Dec 2026 10:10:00 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgflm-0000000ErBR-0TsY
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 10:09:59 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f59b2ae0f8so2496565ad.2
        for <linux-nvme@lists.infradead.org>; Thu, 24 Dec 2026 02:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106996; x=1798711796; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tidLurwYFK48ItQKSLdNlsJ/JFztZn8AySlqzlx9GTY=;
        b=wHhPA2PQqVy6qr0I1plSnb+3dLAXSfmWshe6078Ujzm+4QNeOotKgz9E58/+cvHRuB
         ifC4/2BwnlS1ZxtJMvefPZU8FVTu97PULMZphgjqxLx69ztJ3eRE/KwlgueT1nbZ706z
         X1Ltp/QLhDfRFQdQ4wFufCScBRm6HLBnHsDeTKFCC4E1YjXu7QtPY+e3ZGsz2HNAXT1y
         dVF4knW34NCs7fuTG/QL+RwgqfGmo5Ppl0jmcRyT8KqDp7I8vAlogyzUzCBLfFskXp+2
         64CphJ6EoZXxRecbTvaRYheEbXiFLZ5G1MmYHzHNgBUYNO5JMaLGO68YmgC6L/XeXRQa
         mRYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106996; x=1798711796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tidLurwYFK48ItQKSLdNlsJ/JFztZn8AySlqzlx9GTY=;
        b=Zm1AjipyKU4LXfX2xOh/RZw5sVIS0p1JKw8Hq+GH5j7ehk/f3fLBLVuEgGHTAPA4RN
         LLyOjVlauEBNMzlgjO2R1p/PDu8BJMTWp2m/22tTITr8Fm+iPvJilEPU0knqPcMFvDuJ
         uBwHukLiuow2ZsfaLZm+rBBGPKWlbvcYaFW0SGxb3qrPoYqlH5v8qPW8LASN+FMqUcT3
         SA9AFFTaxNU8xDVnJDJD9COBFb8eGBspA+DimT8GkvmspA9WgmwAWgyKjS/imh6iKhhj
         KADH0ai8gU0YzC3ySRe3oYF/znPvdhOvHP1MapI1kWIerP17sTXKbv+eBZG8HUn7r644
         T5kQ==
X-Forwarded-Encrypted: i=1; AL+hErH+W9mLL3FnfH+vLOPyHFQJ1+0n3PeoifldVl70pkZbP1r2Unb8/CJkcNlOWp3kIdlVi1hphhN8JdV3@lists.infradead.org
X-Gm-Message-State: AB4q+uEe8oid4qY8LYRtGsfCUTSGyoUFAXtYhGFF1zAMKwkO+yiYiwu3
	E/btGCLinkpcIOEWZzEqJWawZqD12zlzE8/3Hf3j3M4IXgAQT8RYmMNpCKLZKA==
X-Gm-Gg: AZFdTZcHbkYI4gQf7OynAHg2wu/D+pfTUd0Dt+3GkK1QxXHMpLsm4g21X2Y6Pa94AYw
	Xok2DoZmKPmLE0x3sCBY07K6UP94OG3Wa6OFCs7bYoQsrzCnht1T0EV4rOxCPHd+bR91EhxF1U0
	bMB2dD/JY87yXoIO5O7Vfi2V8SFUVn/rg8bvHIEAKtm04kh5FxQeq7GRD2us9bGEzGd7h1OnGv8
	OKp8F2y6wnHF4Jx4HzXbVxFnLzQOF992LMpNlNrFKJsa1/45D6XBUnJjrFS7fk919nqW0u+2jnf
	sA96oqleEyAhEjcJBbKVqRwutPdzRlk1YYBAzken4izymtvcR8j7eXgDYfNXaB1BGo3FLejEPSe
	Bsl4A9UCj0bkmy9bVpB9Vj7iWiAKscxb6Qp51/CjoDRJBbzOgtLhVPeiqYkZpmZ1JL7QcuYpRos
	5KrJCuab57i9NSU1XKtO9ZQmKq8YHy2mRdL64LQLYLSWg/BBX8k3ROUnFCqJdwiGyIZiuT4OAxD
	a/fqegNP2Rg0IbrAoWQGLRrGgTrdpJyu0cfEdhY/xYt5q+z/0fVmQIRP1B3foP1KFJsORWCx05L
	HW1ASTfBZhh8hDQjPzLoS3pFKezviRHC96vBpUTfGeT0SJCuHNwHzrqujVC6LaqJGFyd4xWvOSh
	+reN/jlbCSUDcufVYp/EDky7FxiXNabGOMkLk2l7kEnj4U976yCxuhDtg8wVq
X-Received: by 2002:a17:902:e746:b0:2f7:395c:56f6 with SMTP id d9443c01a7336-2f772300127mr125090365ad.2.1798106996477;
        Thu, 24 Dec 2026 02:09:56 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52a056sm113106375ad.69.2026.12.24.02.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:09:55 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Cc: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	linux-nvme@lists.infradead.org,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sagi Grimberg <sagi@grimberg.me>,
	Al Viro <viro@zeniv.linux.org.uk>
Subject: Re: [PATCH v3] nvmet: use vfs_getattr_nosec() for the size and block size of file-ns
Date: Thu, 24 Dec 2026 18:09:44 +0800
Message-ID: <20261224100944.7585-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222052724.119127-1-soumyadipsaha1990@gmail.com>
References: <20261221-nvmet-file-blksize-v3-1-zwwe1f@gmail.com> <20261222052724.119127-1-soumyadipsaha1990@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_020958_164098_282A9B77 
X-CRM114-Status: GOOD (  12.74  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 05:27:24AM +0000, Soumyadip Saha wrote:
> One concern: as the table in the changelog shows, this also changes the
> LBA data size of namespaces that work today (vfat and exfat 9 -> 12,
> XFS with 1k blocks 10 -> 12, loop with buffered_io 12 -> 9). A host
> that already has data on such a namespace, e.g. a GPT at LBA 1, would
> see a different block size after a target kernel upgrade and no longer
> find it. Would it be safer to keep i_blkbits when it is non-zero and
> only fall back to the getattr block size when it is 0, so existing
> namespaces keep their format?

Thanks for testing.

You're right, the LBA size of those namespaces changes, and a host no
longer finds a GPT it wrote before. The loop case is smaller on Linus'
master: since e7efca27aa9d, only a device whose size is not a multiple
of 4k can change.

v1 did what you suggest: it used getattr only when i_blkbits was below
9. Christoph asked to always use getattr [1], so v2 and v3 do.

Christoph, Sagi, Chaitanya, Keith: is it OK that existing namespaces
change their LBA size, or should v4 keep i_blkbits when it is set?

[1] https://lore.kernel.org/r/20261218085248.GA12953@lst.de

Chung-Wei

