Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53DF606A31C
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 04:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WahZETuA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdOlU7Fy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=486jormQRuFJVH/mwtC8Ln3TDZmtvTkn1ySUt/eVMpE=; b=WahZETuAj3DKKbF5Etia0o4jC5
	9jK/kL1tt5al+2lqcKvfel2q2BQZoUfN1jEmLyzze4COzmIlypcQfry7+KObLGf+0tWuU7lYxLDCj
	1jWDjOLS3h9/XrPpb/sXsMSpIlvXFTJJoQLa6z8M0VvBp01xiZ/lhwj3QRnt/r5h0202izljpQuIw
	9tAJGWQlR9Eq+trHCY3YWttpZLo4eZFtlFlwq1Mi3diWkSI4v6uyKtU0hxKeLTChLv48g6Ml1uIxX
	rDizG5Wx+BI8mt+chMyNbGe8PcCHbqyHA3RPkxzFRTQDxSN6wf54dpF4HoCXNWhxvK53h/bgEznqi
	jR2ruoQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsqe-00000003Bdu-1l9r;
	Mon, 30 Nov 2026 04:18:40 +0000
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsqb-00000003BdQ-15I4
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 04:18:38 +0000
Received: by mail-ed1-x532.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so15130064a12.1
        for <linux-nvme@lists.infradead.org>; Sun, 29 Nov 2026 20:18:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796012315; cv=none;
        d=google.com; s=arc-20260327;
        b=cwPi2xuLejgKXofYJ6jXZXwyF1mjMZEn04c373vgpZveQ9KDPQNIsqYsT8kwXkf7Ig
         tseJNxI0TYZuBZaPXI7OsOs33h0Z18db2JZ3yt4rJ3DmW3q2BQR6OwyRbPSVmro7OhYE
         oj8YjRTps8AG3tRKgKiaYdsru516FtNAytPmxc4v0zPDO12r9JNwwkNXXQvVVBuNaUsD
         yxnhZ5PYU2xk+BJIEZ0Z5S6ZBNJxR70wcPsJlFfwWHbRBlpGcAM7AlNv69DJVTcnC4V8
         NPB0exSEBOSdeR8kWq+5MyIzIIjU1IBlyxo9leQVQrp53rnZLHJQnWJ0MCZxnOfeBdcl
         wQZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=486jormQRuFJVH/mwtC8Ln3TDZmtvTkn1ySUt/eVMpE=;
        fh=/fXPW9cIOJ1/c2SCkCIqtPO3USZ43xCw2RCZXuNm+j4=;
        b=rzXumzljhwuh1QzHbvCfwS7VeVPmHGlWTAx6v2PhJrmgppcIi++JiQqUxdTu9H9k5V
         Uxb4vs61MvZUd2bfM0x2qBuCJmMHkSUglQf7iWzvsR/9LnjfyNAjXoW3A6WBL6UYbB++
         j/SptuJ6HHMXVasGZD2WvJ93WazLQxcF6dak+VRZI1OEBj11HzkKJ0IDajE7XA2DlN/4
         75K+/lLRP9jKIy9aNVynUZ65j8do1hzCaB2lxrXIpUOqmqafbP9q3I2Od0Cbtr3ql88N
         b99olizrCATFkIr73zj7zsikTxyAG4P6vOq8GOLroNUna7TI/HTnLt5xFWkgteAGxeyn
         4Vcg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796012315; x=1796617115; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=486jormQRuFJVH/mwtC8Ln3TDZmtvTkn1ySUt/eVMpE=;
        b=IdOlU7FyL6bjjAGjPMU1mrOsMEuGjgIKscY1I4QrHA/N/GJZeAm6aOaqYXT5dJThjI
         FfpNao1rpTecBdAjMZk16hqBbbYz2K7z+2dkJNr8NcD/DEndQrGjgccnxksAOSBo2dFT
         JCkft/bbapEj8vX3iKiquCXthg3nDnlKx6KoDwOzIm5Kuowa89OHKzyylGUi41NbFY0l
         SBZkDXIGXcceR8F43e7TyZ3TrocLjNb/OqTy3Y4gXEdI56wQgP0hfoZcJKx2geGfAC+L
         WCcrAteNIZ9WJthmZ015FAN6YDSEdApVqkLnDP9JcihTCSjwDX7sbqDbkmXiRYvJllxd
         m17g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012315; x=1796617115;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=486jormQRuFJVH/mwtC8Ln3TDZmtvTkn1ySUt/eVMpE=;
        b=1v8cv/98O1UQ8j9IQ/qZrP0icfeaZ1php2KJfoujxmlOH2DpYoJgWxh36fPBo2vVyx
         SgZl9adf+KXF5hGgF60V4cDcrZ/AZct90JmPbC+1F8ILWbmod0gCia4MHB8+6U0G0I0m
         riiNh3IaM7UP9bMYT1L6qwlvzyZIophrCK1LqQMm66WCBpCVIlTC8MT1HMYtoW6YsvwH
         6GcR1g8qHkynwVq8Vrq7kfORS5C7Y8hLdmUe4Px8kA676W1XZxBgfSG9A2jQ/cBkapjw
         jfCFl/Y8VI6fGSrOvwBZhZeWNITEaxvvFVshl8qm89oyBfdLQzLY/CmMxwLFDNEglhtu
         jRfg==
X-Forwarded-Encrypted: i=1; AL+hErEzw5xLDPAsUDyGH6xl8ByTkRNj8m8gkf7a8l5bidRATH7br+mBaDJaTV3bRTIhRW8VobuGofVQeZRh@lists.infradead.org
X-Gm-Message-State: APuU4Z+ZjIN9CrQ6IJ+noUJaU2qXiV/8S/hAD/aRrlW1q1PkcCTPurmn
	5aOeArVCg6C4cX7fI7+9RXkLiEq+aWlt38LcpZ1n9KUtQz4KCeU8M+McZDDKb/DyOin/64fQ2xw
	K73SE00QITfQFizwPbWeV8zTyXxB40Q==
X-Gm-Gg: AZFdTZfCKDiJWyNd4Ne6teQZziVyp+7FgIiQ1KJ0yiet3ru3/6E5/85URApAPVSzPOs
	Z+vtUvQLvNacanykocZ0lTRH92M/ypbvCq7BATxzlzsiiCw0sZ22laNBn/ENX3YE4hxXYR6nMDJ
	z40BBiR+/oZZb+6e2ksUEQ1b4cKooWwLX9kH0ca9VpPQb/idB++PhLBUrAykhdjZyk9OvfqTnJ0
	vHjxV8zVbM2vl3kKy5QEhc5t+EbU3loT7s+1UT7f84V3VZiHO4pPezQWNGhdoaL95+V/YWEWX91
	Giv9bMEB8pyKuS31mYaikXrBY9z0EzBPMW9QzXGr0TyRYxzjqTslXc+tx+/R1Oukadf1dYUOgvu
	dAAQoLOvICOPSTmfixq6s7LYUcpxingY3shN84hGpjBXI/4WqTC7edm79Gc7YSmZ419z9wxyysO
	0gNYC94/EzoqYjQmB2T/bIbziZFGl+m2N1eD5Pj7DGhCqAAJaV4vrkAmvRvVqH5d9Vdg76
X-Received: by 2002:a05:6402:c88e:20b0:6bb:20b8:3c4d with SMTP id
 4fb4d7f45d1cf-6bb20b842c4mr8674367a12.5.1796012314542; Sun, 29 Nov 2026
 20:18:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CGME20261125105614epcas5p4386cb5bb9966904c9ac38382eb6c753c@epcas5p4.samsung.com>
 <20261125105516.2160670-1-anuj20.g@samsung.com>
In-Reply-To: <20261125105516.2160670-1-anuj20.g@samsung.com>
From: Anuj gupta <anuj1072538@gmail.com>
Date: Mon, 30 Nov 2026 09:47:57 +0530
X-Gm-Features: Aa3M54r5nqdgBg54YVIfrF2TakjI8gV7VDikd5hYi2sGXDT3JlecKKyglnXmQBY
Message-ID: <CACzX3AvhUYZ_QbrCsP94HnZikSCZ0Tyh82WB_DZ+tnOSNLipzw@mail.gmail.com>
Subject: Re: [LSF/MM/BPF TOPIC] io_uring dmabuf storage I/O: next steps
To: lsf-pc@lists.linux-foundation.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
	linux-nvme@lists.infradead.org, io-uring@vger.kernel.org
Cc: anuj20.g@samsung.com, axboe@kernel.dk, joshi.k@samsung.com, mkp@kernel.org, 
	brauner@kernel.org, jack@suse.cz, viro@zeniv.linux.org.uk, hch@infradead.org, 
	nj.shetty@samsung.com, asml.silence@gmail.com, tushar.gohad@intel.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_201837_322175_9CEEC3A9 
X-CRM114-Status: UNSURE (   4.72  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

+Cc Tushar Gohad

