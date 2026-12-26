Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976ED606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 04:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xQX10ZDO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ErkeV85e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6DcvwbVzx9Qs7BPwT4Kd+eH+5WTKNNndlpvwDPf5yB4=; b=xQX10ZDOnC/wx7oOZC88gk9hI8
	hWY2+AXhQxUzAJt0MAo5iKSO0/iJZRKrVU5Bc9N+fBd/ILkYdWlBjuinxK3F7CxFA1YtIMteDWsKz
	3+4M+bJVHlEDJ955PEbZ4PCQN2FSZlP1CcXXHbIpi+/poHiAzOjkd+EjdBJT4M5b6Qgg4darTdh2T
	4jrnYXzYpQXYpAVd29bG+gcRnPHJ5FPx5Tueia1P/J85j+vyTbcYwGcIfrmPH7lyCKKZohvI55zWF
	4SEEr0FiqOuFnK8RdeqttO/T2Jg3RDhN+gQzD25I55fJQsU7S1Gf1hjBV62WdIJapamGyOMY72Y1E
	RDy6Jz5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJas-0000000GzQ6-02Jw;
	Sat, 26 Dec 2026 04:41:22 +0000
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJap-0000000GzPa-0gwg
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 04:41:20 +0000
Received: by mail-qk1-x72b.google.com with SMTP id af79cd13be357-93a40a9a01aso531790785a.0
        for <linux-nvme@lists.infradead.org>; Fri, 25 Dec 2026 20:41:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798260078; cv=none;
        d=google.com; s=arc-20260327;
        b=TU9fRgFdNU7a0DCReB5slWY6CCLexyZNVb8TMmf0vKOB1aghsPdjgm1/jYh6Dy9BfB
         H9Dv5QqMMxAUScY/mNF1CkgZsH0b2Kr2pn4MEj5dywj5eM/GhkJM0hB6KrD7kPiUS51V
         urh1nXgBmarFLfEn58/4P3LNUAW0nCE2psOVYWXcIBhHdN/3+YFYJNn5s8hPrCzToK4G
         uwIhuUsx7X+fV+gaqb12dXTtW2NID8ZMBCF/Q06vlZYSB0gQYg1aB1wlTCEc2syODrrs
         Iy26pbybxjvIiSI0Vv2YRoWFfwCxB8u/YrDnfWOKhPouITykE+Lq7mywD1p8P+bjdFcl
         8EZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6DcvwbVzx9Qs7BPwT4Kd+eH+5WTKNNndlpvwDPf5yB4=;
        fh=t2EuMc57N7yBiRyv5O0JpxvJHk6fiEY5eQsxAFDNaVA=;
        b=Cv+x7P5drp8HWLxcj8m+MP94u/Jjw4jOLlyvMPSEPRaKL3kOjlo2/y4QndEjusIS/y
         v56V9AfkWKaA/Fo4SG6uyrhq3NL3ZXuJx2MUKNidMfmTkko9nc/zj40zgdJaH5wor5Zk
         VNBPZza1HGqiFhDp64nF6v3sBRRrMr7zPJrPbNmkUhGDE/tgf1eUOqRXca8k4MDOeh+d
         BdhSv8qF2s4oV+2UJiJWCwq69JYDekhhqtveOCSPcItZZgJV3jiV1Ahq2jbDWlOvn5MU
         CznIRDyKTnnIxwmFIIUmxUkiIiO/Wm6JaW3yt82iQTOastyh7g4ztXhBrlRy9UIT7Qmn
         nTGQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798260078; x=1798864878; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6DcvwbVzx9Qs7BPwT4Kd+eH+5WTKNNndlpvwDPf5yB4=;
        b=ErkeV85eKmSTon5DOJdopg4Si4eO4r5wyhhX/1DCHiOmjYBWoo3ql9z0+g12HFFQGD
         +w4z5rEksK7KNaNfOOpl1IrE3xbZPi+BYlaysWG7PNA9DI6c0bXjURrxaGncYX900ryj
         1bWZtQnl90ZFtgS3r42xh5q869TdAgG+T046v2OydCZTLf4iAchRb/JyhJogFIZ5KEXO
         TOunc7azzkEU/LxApcPUsnrRFYwPsOUkDkRD5+/wPkHpdwMOBaMv2tlaS2pC1qt5QQDo
         MPlsKPJwaBdTWOv2vneJj7sObYf9tNSjNbVA4pPN6kxPRmzxNk8MNHnYnuWQGG4YeWF2
         /WBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798260078; x=1798864878;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6DcvwbVzx9Qs7BPwT4Kd+eH+5WTKNNndlpvwDPf5yB4=;
        b=BYTL0XmFm9rmj2rMbSPOozi1C9TKX2Kub47ME3g6LHbaOb7MxAXH41LuQ50hgB/RnZ
         DE8UqewhrT4vuix/QqyD5Pa1OkJZgyTWAKJRZtO/OY9Sodgv4FjReYuBjWgtfXIj0mIE
         dvh/0iUoMFdLfFfcAWRGIyigcHGKB9yj/z00baN0pv94mFNOv6jrTDH8+VPUvKT+M6be
         73kUE+d1sla/33GfVWL4AKcfOO5X3M7LpKiijq6aMsqWyia2182lUGIeKzBdJxZNYsiP
         bHrnx5A837Pq+GzvEus1A/YtNqNduIG61JrAAnKMSNoJjuzyD4BIpJEyC8ORSy+cjmw2
         dauA==
X-Forwarded-Encrypted: i=1; AL+hErHHB4PepySL/qxpvCx4nbS6PChFj4JSi4XaVTgvp/aIz0K8bLc/JjzFgFx1Nd6XT6ayZeBwuaQ3UlUM@lists.infradead.org
X-Gm-Message-State: AB4q+uFRV4ypt3280Rr7L5EsMUJu5zOn3urFLUhQBkNTyJw/14TY9pma
	t1mwiM/dBZPSxeVyg32rlUUxOH/VVhpatjHKjjLtpGhG8pVN6G3gCXf3Q8CHHxBE01YNtOwrbsH
	WwRQ5dbqEqdoKkSfW6nIPbpWLrnWX02U=
X-Gm-Gg: AZFdTZeEFeggMzuzQYUxZVwXAF/UfDwrykU5ym+/ozmpmfOXab2ayp/ZIyG6YipaMHE
	kaZby2c3sMYbhBIZ6SkAVaT1+9OcOZ5sWVES6E7KgArn5ERp6pxMrKN5dq57dKcb7oxRXPz6F3m
	kqUZkUwgytifs9RCsCpejd+MS336fbgZglCJH04+p7NvFNh4MW6fcoTsBHUNL22lvYhaLnRi0BU
	Bh+AVQDU+H0d2Tjc9lkNuCIS1Rhlp90WKob27ugdYATJLTISi3RHNK4KpE5v4rFyOuHl94siwlz
	vj+uoyOvV4LV+E8YN2tSrJJrTHWwgOI3sNb8+pPpIrt14tqUBOjlaoXDjyuWZ9ZP9V/91TQed4b
	MF1tFTZ8MmVAAnPW2qhN8SpZCUisdRzmlbZEmvil+pbqBek9OaQJBZB8iXdLeOskNF/Hfu3DPGG
	lW1lPayf9Ac4rioeKabsFLSqzBznLbD0Ls5NjGcw==
X-Received: by 2002:a05:620a:472b:b0:94a:b381:d4ac with SMTP id
 af79cd13be357-9562c4dabecmr2321791385a.34.1798260077877; Fri, 25 Dec 2026
 20:41:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222163222.277985-1-zhangjiayi1014@gmail.com>
 <CAF+NdqGn8C2JMjHLCzy49U8y_Bn2pnQ84COkKhwZK2KiwsGfwQ@mail.gmail.com> <CAF+NdqFG-QzJePqfj5GM_MX_Tfj5Osm6UeF0DbqVqa-eK0co=A@mail.gmail.com>
In-Reply-To: <CAF+NdqFG-QzJePqfj5GM_MX_Tfj5Osm6UeF0DbqVqa-eK0co=A@mail.gmail.com>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Sat, 26 Dec 2026 10:10:54 +0530
X-Gm-Features: Aa3M54oLFprEhOBwy5ZVe74VEFY-B2SaZ-8c1n7Jhi3L0FgqWXBEFo_fM4X6UZU
Message-ID: <CAF+NdqHLmGWs_361koTh3CjzQaAQk7X+8Z0StM6s5w2qCWtQeA@mail.gmail.com>
Subject: Re: [PATCH 1/2] nvmet: protect readers of the discovery NQN
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, 
	Kaixuan Li <kaixuan.li@ntu.edu.sg>, Rahul Priolkar <rahul.priolkar@asu.edu>, 
	linux-nvme@lists.infradead.org, nilay@linux.ibm.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_204119_219053_FFAC06E3 
X-CRM114-Status: GOOD (  24.23  )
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

One more question. In patch 1/2 you mention a separate hang, where an
Async Event Request that runs after nvmet_async_events_failall() stays
pending and nvmet_sq_destroy() waits for it.

Are you working on a fix for that? If not, I would like to look into it.

Thanks,
Soumyadip

On Sat, 26 Dec 2026 at 10:00, Soumyadip Saha
<soumyadipsaha1990@gmail.com> wrote:
>
> Hi Jiayi,
>
> Nilay suggested [1] that all the discovery NQN changes go through your
> series, so I dropped that part from my patch and sent a v2 with only the
> model and firmware fixes.
>
> Could you add the nvmet_root_discovery_nqn_show() change from my v1 [2]
> to your patch 1/2? It takes nvmet_config_sem for reading around the
> snprintf(). If you take it, please add:
>
> Co-developed-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
> Signed-off-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
>
> If you prefer a separate patch on top of your series, I can send one.
> I am happy to test your next version.
>
> [1] https://lore.kernel.org/linux-nvme/20261222113709.243813-1-soumyadipsaha1990@gmail.com/T/
> [2] https://lore.kernel.org/linux-nvme/20261222113709.243813-1-soumyadipsaha1990@gmail.com/
>
> Thanks,
> Soumyadip
>
> On Fri, 25 Dec 2026 at 09:16, Soumyadip Saha
> <soumyadipsaha1990@gmail.com> wrote:
> >
> > Hi Jiayi,
> >
> > I tested this series on nvme-7.5 (aa83af9da4f6), on top of my patch for
> > the show callbacks [1], in an x86_64 virtme-ng guest with KASAN and
> > lockdep.
> >
> > For 60 seconds, one loop rewrote discovery_nqn while three others read
> > discovery_nqn, created and removed a subsystem, and ran
> > "nvme discover -t loop".
> >
> > Without this series (only [1] applied):
> >   106 discovery connects, 39 KASAN reports from nvmet_alloc_ctrl(), and
> >   a general protection fault in the task writing discovery_nqn.
> >
> > With this series:
> >   214 discovery connects, 255437 writes, no KASAN report, no crash and
> >   no lockdep warning.
> >
> > nvmet_subsys_make() and the discovery Identify ran in both tests, but
> > KASAN did not report them without the series either. I did not test the
> > PCI endpoint change.
> >
> > The test script was written with the help of an AI assistant (Claude).
> >
> > For both patches, except the pci-epf.c change:
> >
> > Tested-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
> >
> > [1] https://lore.kernel.org/linux-nvme/20261222113709.243813-1-soumyadipsaha1990@gmail.com/
> >
> > Thanks,
> > Soumyadip
>
>
>
> --
> Regards,
> Soumyadip Saha



-- 
Regards,
Soumyadip Saha

