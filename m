Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B780B606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 25 Dec 2026 03:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aw9KWR+O;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0SgzZCdT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UBgvtCJCaqCqgwcefri0mDlBiwP+cConbu6aY367xv0=; b=aw9KWR+OrnhA94N4eJat5RDsRi
	YEab53X3cf02A3A1ydEooHYWHFZxbg+Sh2jMGPMTmPNSQCLAk+Tya5F/hK43jorlOsvB8Qc5omwE6
	h4uX3mun3srdpfAxxspLRPccVtURmQmW4dKdw/HPyqgp3Gs+a6P4VeG+eFW7SuT3pLtl7PLeEACwO
	YR6PP5B5jzCPjeCcWLBquQE11VoduZATa/R0XP0FQSSQ3yhakajsfx2H8JdTvsvstYvFcPYQ/cavY
	B5AeHcwrHcsqi3Mow7+QIPfsHPJv591LrRuWfiwEfo0VjKwbvQKvstqc5kpy+jubjLgSjXnD7CNdl
	QprcT05g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgwGf-0000000FxNm-0Od4;
	Fri, 25 Dec 2026 03:46:57 +0000
Received: from mail-qk1-x736.google.com ([2607:f8b0:4864:20::736])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgwGc-0000000FxNU-1gj3
	for linux-nvme@lists.infradead.org;
	Fri, 25 Dec 2026 03:46:55 +0000
Received: by mail-qk1-x736.google.com with SMTP id af79cd13be357-94b0803169eso310510585a.3
        for <linux-nvme@lists.infradead.org>; Thu, 24 Dec 2026 19:46:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798170413; cv=none;
        d=google.com; s=arc-20260327;
        b=j4JJva8P/n9Ln80boZU2pCvb9KFNn6Cvdw7vKU5W2tsXUQf/nCk2lPdHG/LwoJ1Qrj
         /5+gHSA42jRIKvYwgDcY+pSL3h7CoMF25ZXDb8zoNXTAi64Dc2T1/eabd+U3q/lxg7yP
         wdX2vW3/ZsTEi1D3QCVWLlEeQFVaKB73frjieiBx6J57Pfbfwsd7Ppx3CT39cDr9C7eT
         kd/fZf+Rb2pj/uQq0VG8TClIzO3Hyl7V/Fss/Cbn37MI3Af57IFHxFzHBkmtivTCyzVq
         QTpy3LTYPfEBN2f0hUPkUs0nX07n5/E1ijg3ADKv0ZA10u8M/H9goK8nA9Xxz1mGiBR0
         vyug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UBgvtCJCaqCqgwcefri0mDlBiwP+cConbu6aY367xv0=;
        fh=9ogMS/eH/WMLK5cIqQ8WqctttITtCCgVTmwZCUeh67o=;
        b=FFJkbvLkNM4ituk9BcGdEnCBtB9VSWhTGcbf/AFEvp0u5t9/AGnLWLOS7L3amY8Ztf
         phIgeJeJnpAWhxPBgwqKeQeyTKJbZvVRsXnRfYC6PIgoFItps5aMFH2qMX9Tkx1KCS6Q
         gDZe8gIKqchTrR0mVCJ1m4HMfSoMLpRX+TBk/v9lCuLy21zGJEW7Mm9extNPQhDPBFOH
         fgAr2wKW3oYyHPhHWpVdXB6qLOpGk0RadY/nY3QhEPsVLwKY1atpDWZ/0b1Dn/8wTHR0
         4plLA+eFglhOX6urWhrgHQ1ROuvDjVvJFuuN74r2/DaIgBzVPqmlmJvjysEYMB8CWSF6
         2j9w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798170413; x=1798775213; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UBgvtCJCaqCqgwcefri0mDlBiwP+cConbu6aY367xv0=;
        b=0SgzZCdTKxIiVFaD7acrx72XNuHGWCQIaPBou9EkAv8DTvJGE11Wj9z/YYbtSPWOew
         5R/5ytePvY5JT7tDz1IDV8DndMWzulWIUw8999d5CyzOue/pYOcbBhBRFdPlqr+G9KI5
         KfNGt9Fk8AgkEGohGih1WwOhH0k+7UzIywd3jo9q0cadd1vyRPbgTUuptKCnaKKeq2bh
         ff9E4uaG+jwAF6raGzQTQTwhdeKYXRUS5CGXw0SVTQfA1wT9pIEoomOTIiEYBmihMxwu
         YpTcGc/2uDM+VQKsQYnd8rwKwCUZr0nLbgqLvjL9u53nYKKVHj2T3TYCCU3DZo8fgyQg
         WF1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798170413; x=1798775213;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UBgvtCJCaqCqgwcefri0mDlBiwP+cConbu6aY367xv0=;
        b=FOsD5fRqi4GB8q/bk71Y1fuF60OCxeKo5VlC4aXKcrh5EXF3OjG6uRaq10q7ViTyI1
         eWSHv7oe+mhB3Iu4z8TfFNTKIJ6S3ksFkEsLFCX6I387RwCHnx2znEc7t1Bg1xYMKLId
         ipmDseskoPxgVmyy5R5q3uXuml9QqNyHbuITZRXmtWjF2cG/DDzCBa668F7mJOpNW7pj
         ww8hFJZWzlgxSzUNe40j5vGzGGC4SwpBFnSmuSWk+R44RjjwEdbTu2asK1lupGflF2vx
         m92PhDtlqoKGyiUA+R5qIGGWC0+NbS3ankGl9NN3sBxrFrqLPBBTpYnAo7P5l8SxiIy2
         Hc/A==
X-Forwarded-Encrypted: i=1; AL+hErH8QUF3bh+1KnBgOXy/iyUQiTdWhda+AMRQ4/9Ju8j1GhbtctZWrvvNxwP7cY85VOY76btdKT8KWjOZ@lists.infradead.org
X-Gm-Message-State: AB4q+uG69U4TbeNI9dcrHV+dvPJ7p0lXg2OMyrdTy/HpPFzG1YhnjQAW
	yIImHTiDQWCsdRbNlFU2NrA+YHAqwlRiZx7VarlnouRRWjihBs99LLcHZm5Nc/cgVIMgdnbp1r4
	ohxUTA0E7zsJoo/53vLAQDCMKYev/LpCm74PIbb8=
X-Gm-Gg: AZFdTZcfZ16DBfGLz6XSbe3iEPac6SLdoHl0RqUpRxUMIWYxOoEBh3YgYSvGVkB3/6Y
	kg/cZDkYQ/jQfM7PXChUy4jduJkHzvnr7/djvn9ZEmsNma0Yb4fC55UBPMol36BQTHBN8YSTnkc
	7G6IknnpHCYkxTavQU/SaQaQt2NHyuRw9uhWcrleJl6xfqlj5SLXy6fh12NLck5Srb3JCVnlNNC
	3N/RvFaqe1c5hVb/AJFYp+SZhbNa6Y3MnSPni+cJl1UURkouP+RgF8I4Bw3ApbVRuO5Dfb8NSlW
	5sa96ImgwKsdEB7k94XqswTb2EFOYzlTWnPZRqX/6cPsCbCLE17xxLWiE9MIFIHIiUSGwVRvwQm
	9+AfnozvgLXfDu+E7LZ06NT+g00TQSnVMKbfXzpSblEftz7BOcoupS0vZNMlKlfBw0Dep4wqjZs
	yIuPWPhHozUqUVdRpS9dPC1wxpFZisbi8AVgnSWz4=
X-Received: by 2002:a05:620a:4556:b0:93c:c2d5:1ae5 with SMTP id
 af79cd13be357-956278422e5mr1891333485a.7.1798170412917; Thu, 24 Dec 2026
 19:46:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222163222.277985-1-zhangjiayi1014@gmail.com>
In-Reply-To: <20261222163222.277985-1-zhangjiayi1014@gmail.com>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Fri, 25 Dec 2026 09:16:31 +0530
X-Gm-Features: Aa3M54qzsov1PN0l7Ca41pvtteL9SBeY07yGMx8J_4pGxnv-zpJEH2e6g1bMqKU
Message-ID: <CAF+NdqGn8C2JMjHLCzy49U8y_Bn2pnQ84COkKhwZK2KiwsGfwQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] nvmet: protect readers of the discovery NQN
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, 
	Kaixuan Li <kaixuan.li@ntu.edu.sg>, Rahul Priolkar <rahul.priolkar@asu.edu>, 
	linux-nvme@lists.infradead.org, nilay@linux.ibm.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_194654_500663_03C42751 
X-CRM114-Status: UNSURE (   8.11  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiayi,

I tested this series on nvme-7.5 (aa83af9da4f6), on top of my patch for
the show callbacks [1], in an x86_64 virtme-ng guest with KASAN and
lockdep.

For 60 seconds, one loop rewrote discovery_nqn while three others read
discovery_nqn, created and removed a subsystem, and ran
"nvme discover -t loop".

Without this series (only [1] applied):
  106 discovery connects, 39 KASAN reports from nvmet_alloc_ctrl(), and
  a general protection fault in the task writing discovery_nqn.

With this series:
  214 discovery connects, 255437 writes, no KASAN report, no crash and
  no lockdep warning.

nvmet_subsys_make() and the discovery Identify ran in both tests, but
KASAN did not report them without the series either. I did not test the
PCI endpoint change.

The test script was written with the help of an AI assistant (Claude).

For both patches, except the pci-epf.c change:

Tested-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>

[1] https://lore.kernel.org/linux-nvme/20261222113709.243813-1-soumyadipsaha1990@gmail.com/

Thanks,
Soumyadip

