Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A0D606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 11:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dJVok8My;
	dkim=pass (2048-bit key) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=google header.b=iMZ1gjyY;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=EqpfECff
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P9pxuHigW5UFWzaHm8hFdTlLpeEmndmT/Jbr9/X1hyw=; b=dJVok8MyVx5UV6
	PsoMOgPUiEI82ifYICXkkKtvnJjCNH8UTBN0c21uz03eV6i4nON958dx55jJi+Kzm1LXKms5UsdZp
	nYmUtRVHPxDBAwtm3R8Vx9kcY7asN9tQAfYZi0wb0wxnVSyoED0RQ+YcZJrZspFOK2Vk9EGc5ImlJ
	vD3ZB4CeAdNxy51CZQL6oI5SAjKwQ+5jeG/AD3eisEznwmLvXDH3ffxcNpT7CvCqqSvKOlPV1nBnu
	zdOFOxgRFSsBJKu+aQ32GfpPYxXBPc+AcRWtF4RfAauRRRqhA0CNBqcWR3bKaFMcwwqZfG6jB4Ehd
	jGq4UzxLRhyMlC987L4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasw1-00000008pYj-1uZt;
	Tue, 08 Dec 2026 11:00:37 +0000
Received: from cluster-m.mailcontrol.com ([116.50.58.190])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasvq-00000008pXg-1MIp
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 11:00:35 +0000
Received: (from mailcontrol@localhost)
	by rly13m.srv.mailcontrol.com (MailControl) with ESMTP id 6B8B0N9L2909529
	for linux-nvme@lists.infradead.org; Tue, 8 Dec 2026 11:00:23 GMT
Received: from rly13m.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8B0GST2908917
	(TLS bits=256 verify=OK)
	for linux-nvme@lists.infradead.org; Tue, 08 Dec 2026 11:00:23 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly13m.srv.mailcontrol.com (MailControl) id 6B8B0G0d2908914
	for linux-nvme@lists.infradead.org; Tue, 8 Dec 2026 11:00:16 GMT
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by rly13m-eth0.srv.mailcontrol.com (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8B0DUg2908882
	(TLS bits=256 verify=OK)
	for linux-nvme@lists.infradead.org; Tue, 08 Dec 2026 11:00:16 +0000 (UTC)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f08491d837so28294035ad.0
        for <linux-nvme@lists.infradead.org>; Tue, 08 Dec 2026 03:00:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796727613; cv=none;
        d=google.com; s=arc-20260327;
        b=b1c7Gp/aZacGpWOZLstB+zOWMTdrY6hIXtHNy+I4INceiaWdfvMg8sovqVCHKZG3M6
         XC8qwdntpZLgcZk4YgbW9vJIskBiIQu4ePNJVIYpm+LdXbbLi109Rt7sGmigKQLiKJp7
         MUg89WhDEpcy3C6RsyJTxRclB76EM9BpGvnUx0Cd/4cvkKMCANk0gkmCjYrwAsSytrc/
         45TmiN4zgJEXasoN7Lza6NH/sKqNN4+a9RBfRbmu6+AFbbfkOmw9bhJjhEM1IrhhizlM
         N0cdd24x9CT38I6pAa+Lw4XvIbIKrLoQ7BZ7qytrVcHy2bNEh6RkWpu8mw9j6NGe3YXP
         Nx+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P9pxuHigW5UFWzaHm8hFdTlLpeEmndmT/Jbr9/X1hyw=;
        fh=+YQ2t26FAHjBVJARHJ0BiwCd7GO1hw+Yn4LVHOHtN4c=;
        b=DFy3pswyMoeZCv57F2SjvIoQmA6KXSjfGkGPUpGhaBXtS5X7W/bDxp3rQqY92AQc1Z
         utuj4MpLw0AVlpJ2/o57KcGcw6clLi5QtF3/+jdzlx32qHZbLwPuH6hRMdTI1YEjPx9U
         gXsj1T33isawVlz5Sub8B+lUSB/BPmkohqU4p7NgELwGWYPrw9y7KoXxNZ5F4kyczyap
         Ak2/KgBh15RnzpGolp/YQjb+Ds2pKlK0C6sA4DCjdI0rBgXmt2FdtHzbBGxZgXWAfCyg
         QWKdtAAPYCmTcZ4Y4RAnzXvssm8wfB5DWVFFuRVX9UJVff3bvPOEAIJyhg8vuI/HrQbY
         pzCg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lycorp.co.jp; s=google; t=1796727613; x=1797332413; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P9pxuHigW5UFWzaHm8hFdTlLpeEmndmT/Jbr9/X1hyw=;
        b=iMZ1gjyYa4/uck7mOiwfO6AYwxfFIQkPky6G+KBNglv5akY/uwpheOUPCpxnH83zCr
         82edV2YZZbW+Jvtej8ns6PBR5QXZBmjuU9it0HYxjM+6H+/wwKWMoSXKrnDT/m5pbYdF
         5RqS5IhE6ur562UgKlXS0W13psS3zPGyu6cwfDjrhp6aIgvdKH0XgL4UPGeaesfDQoKD
         L55FSbD7o75sruBWXf2Ui0o0a/p2KTQNw3PPLg9avV2FubEVoTYvH9zvA8886clvvqpI
         MbeIV+Wwgas/yTPs+kMdtdGaUhUKNGfLu4HDt+34prbctume8fMaEMXxMow4gmmvqoa1
         N4Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727613; x=1797332413;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P9pxuHigW5UFWzaHm8hFdTlLpeEmndmT/Jbr9/X1hyw=;
        b=VMoy2LRnLrw7xL7cKoSb4bVFmHHb0jmYqrowTrvwKxd/RWuAuTWIrYcuQq9M0/lWI3
         LACHiPge5ewFfsfX4SvQa10iWWjAw3XJTJDk9baHVVm3MX0w2EhMSVHn6xNyiVIOyTNx
         vF6ahLH2ZWiEQNAuJ4UyReqFYM5rGwH5fg8w/I3yKyge0htahKqGZEST1lcTatuUVc48
         gIoIVQy9bnw1k1upd60fISczrVnpMWIeNIcUMXGSdUb6OM1QtAWkyvZBb3oCjd9H1k8Z
         tGdR1+smANmx6kblCAU5sg6oI03FimJaV4JUh+sw3MGwl595b0CyfwRueKun+EyJR1+M
         asjA==
X-Forwarded-Encrypted: i=1; AL+hErGX3FNpVjAxnp02O51WxIecUKZ0m6XcydD7nKn+anNH3xMd//JQDvF+QplowXmkLQlrTvu+orXaeAfI@lists.infradead.org
X-Gm-Message-State: AB4q+uFAVd8WlhLVhrGcojdOvFZ++S8pP0bp9fB0f9sa8zR43JFkEzNT
	G6qW4zvyYOGCfceItizNcv8mzvsm+H7z8Y6uAzQ7J5eZZ99QPA9PsAl1iLNgsbkzzgQwakzlkpw
	Soh08AXZmIHhzIUD1cAAOXTmgaaXvF3yYkm8HUTIV1MwN31flRjGt8+FhvHTWjj93VLE87UtiNj
	974blJjAt0H4Qs6u7Tc8m8zL0cx0tklMsiA/E8K1TnK5xVYzlbLD3DUrNu2JRKoc9AMWZZWg==
X-Gm-Gg: AZFdTZdPnItw8nIkkfkCm210RwiQNaryJMDwu7kpTn6AzY6gk5MMfVOP65Ut/ZEbnMX
	FhpIVxYlPHCfK4aY5r+7lmx1ugpFmWIqjNSVBh99F1V30hkQklJsgVEu2t9RHjZA+vdez2fdAXk
	MbDIAVSSg8h0mAawFfMx+RgE1gd9KJZraQpoMnBpxxZkcInFb1ntgvUaTwY0E=
X-Received: by 2002:a17:903:4586:b0:2e8:422e:19c5 with SMTP id d9443c01a7336-2f1ba173430mr126349945ad.55.1796727613276;
        Tue, 08 Dec 2026 03:00:13 -0800 (PST)
X-Received: by 2002:a17:903:4586:b0:2e8:422e:19c5 with SMTP id
 d9443c01a7336-2f1ba173430mr126348705ad.55.1796727611656; Tue, 08 Dec 2026
 03:00:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207102116.70518-1-kenta.akagi@linecorp.com>
 <20261207102116.70518-2-kenta.akagi@linecorp.com> <20261208091643.GC1483@lst.de>
 <CAHAfc0dHo6JmatDrVRJcaDX4H8HAvFQvy=GO4a36XyuGO76jtw@mail.gmail.com> <20261208102506.GA3525@lst.de>
In-Reply-To: <20261208102506.GA3525@lst.de>
From: Kenta Akagi <kenta.akagi@lycorp.co.jp>
Date: Tue, 8 Dec 2026 19:59:59 +0900
X-Gm-Features: Aa3M54o6HO1Ina_a1ZYCYFtKZap6nBvNPqeLAVnhDMgrFEjQtWQXOXOSJb8vOZs
Message-ID: <CAHAfc0fPBTTb=ysRQn77CKWh2u84QtMz=h2rMJQ4KotQCj=hEQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
To: Christoph Hellwig <hch@lst.de>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
        linux-kernel@vger.kernel.org, gerencia@idkmanager.com,
        mlombard@arkamax.eu, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MailControlDKIMCheck: cGFzcyBseWNvcnAuY28uanAgW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjcyNzYyMzpGUEtleTEucHJpdjqMPzpB+V86i4QVwQtR/htPqfebE/OP+Ut/e/+arJXUmJ/1noFXM91xnGa5OmND9NRLnrgQoBaE2vDycCTE6OToyBzhcXZN7tcOMF85LXkmUvDHcmTERMmGBb1ljvBjngPZD0/wNtxw2ByxCZShN3cnLNI11IxLiESIW47yj3cv8ZXx4GprI09iaOomebtqDl8QQsouaMMsI6FzLp+P1OnlzFnST3tPQyrO7cK4vcH2tpXPuaPx7X7/4NwI5juEeudHKYJaLggEGbIyD29j97VL4rNyuNxvVko80lLl4Nr4r1KPxv9D/G4BL2+NYBuNKun+9AkgeyiQH3JOBDih3+bo
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 209.85.214.199
X-Mailcontrol-Refers-To: 6B8B0GST2908917
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=mime-version:references:in-reply-to:from:date:message-id:subject:to:cc:content-type:content-transfer-encoding; s=fpkey82084-1; bh=P9pxuHigW5UFWzaHm8hFdTlLpeEmndmT/Jbr9/X1hyw=; b=EqpfECffEgx2NP2mYdJdcMEyPJXkEPhxqaEXFHMmfWOBV/owcse/AuJQVuRZu29MSeRO0FsN+y5VudV2yvZFBmd5vVM4kqYdQKhF/tsaUg2Mm9PM6rLA98ncfDGOmnZqHwW/PebGlGRv53M/7j1xN3eYqrpGqVKJ92WlB8PD3OEYcU/SO9S5RJT5y3d6WwTmmTVLk1d4BAcn1lKGUBMqA7nSaIKp5jRK9yJOpfuO5vcGfnWhzVZVTMLCt0zOlKGS4NRSiMhWM1Al8SdMo1IrLCZyQ8eFnO7/SglJE4in5FZAJJf0d76b2bGouxqVsYDuDCpmcW00J4tQd6jmcTAEMw==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_030034_251195_747AE4F5 
X-CRM114-Status: GOOD (  20.73  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

2026=E5=B9=B412=E6=9C=888=E6=97=A5(=E7=81=AB) 19:25 Christoph Hellwig <hch@=
lst.de>:
>
> On Tue, Dec 08, 2026 at 07:09:42PM +0900, Kenta Akagi wrote:
> > 2026=E5=B9=B412=E6=9C=888=E6=97=A5(=E7=81=AB) 18:16 Christoph Hellwig <=
hch@lst.de>:
> > ...
> > > Can we please calculate the NVMET_TCP_MAX_MDTS based off
> > > NVMET_TCP_MAXH2CDATA?  And also add comment on why they are set to
> > > the same value based on your commit message?
> > >
> >
> > Got it, so you mean something like this:
> > +static u8 nvmet_tcp_get_mdts(const struct nvmet_ctrl *ctrl)
> > +{
> > + int page_shift =3D NVME_CAP_MPSMIN(ctrl->cap) + 12;
> > + return ilog2(NVMET_TCP_MAXH2CDATA) - page_shift;
> > +}
> >
> > Or would something like this be preferable?
> > +#define NVMET_TCP_MAX_MDTS     (const_ilog2(NVMET_TCP_MAXH2CDATA) -
> > 12)  /* 4 MiB with CAP.MPSMIN =3D=3D 0 */
>
> Yes.

Thanks, understood that the latter is preferred. I'll update 1/2 and
this one and send v3.

>
> > I'll also add a comment.
>
> Thanks!

