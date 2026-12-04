Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE709606A322
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 21:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XJ049NQS;
	dkim=pass (2048-bit key, unprotected) header.d=hudson-trading.com header.i=@hudson-trading.com header.a=rsa-sha256 header.s=google-20201111 header.b=NhXXe1Vm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+feYT04Hr60AIDeLRLtlXMKUTi6ycAROt3gBeffYJUo=; b=XJ049NQSs4T/T6
	0TlVbjkhcu+5MXL3frFKkNvtpk2re73r2rtqxoZFVakdnyBQw0SA9z7lj6cs2Js853uqwIee70WU8
	5IfPBChUTIwMGulOBKT4zye45387DoIn9HJTNDm3qMsFIAFKFWDUxi6xl+u6DfAEFPKkU71ejg8Aa
	WkXXN3yTUGa50UYDByAqSU0LlBMCVbFidJDaH3Bc1+iJccJ6R5EX8VyB+4QS+Cl55/QkXOORvD58e
	g8guCLeAIihKAcTyQ8ovO/L8HQ4Lto+JmWAIe+YYL9CLv7OKOQWpuHRRzuI+Pf2HdZHTZm9tK8hHg
	NGrWa6e1qJ30mq/1aLFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZb0B-00000001ZXw-01Cz;
	Fri, 04 Dec 2026 21:39:37 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZb06-00000001ZXS-1bxX
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 21:39:32 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso629907a12.3
        for <linux-nvme@lists.infradead.org>; Fri, 04 Dec 2026 13:39:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796420369; cv=none;
        d=google.com; s=arc-20260327;
        b=YjT4iAbDVQ9bG7noKji/lk3I1QUm+LsCmjNC+SKiPkb6pOEcoU+0V8FGq61OpDOM1/
         ft2rg2L8qd1Q7D/KuJzLOVok7kMboc5065NMuycxbVlhxoY0R0rxVIAFbTRdkSAos4LY
         9nlNS/11qxRA56lISN1XMKaADcN2ou55D2b+s0ok9cw21XPcAItT8r6uUJELtNodLclw
         kZecb8UBGt9JYgmvOPuzq4ywANbzVQ49BjMmG2O+WawAyCUc20lzvl8NOR7yOoOvaCX2
         CvtoeZWZpTbdcnEVlzNS0SaYVbjon0DExJ1OoXtmP87aEPFpiONeGwgdabsAp5wDw7c8
         92AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+feYT04Hr60AIDeLRLtlXMKUTi6ycAROt3gBeffYJUo=;
        fh=Y7mxnwS4HlBH/Zi2+naJNpbLG5w0hUxiXNj03/Fp4kg=;
        b=RHdnahioKZw4587nSzj9TQuWkCugVnEMpgYnpjdWU5dO9pSAOf5vrMFX9Z/mLK3ft7
         acwQJzhAelc27I0HHXG5P9e17wlNK9c7QvrWjgKojrY/tJHqEci6Gs9r8iNBGq+zqvS/
         kXaYKzLAgm+p2b5QVv/1PCpxNHr9CeM7Rj0MEpt69qX88ZbwZlZg6IL18DapVUuAtIDn
         mV4SOy5RVsC2grZXBqXzaO3MBSUm+4uQOtLBWiR4K58G0S2YxNR+ZCTauACx2DK+EvWc
         xTe7ZMgONb9IEric3Lhs3a90WAxomeyn/50afnERko68LhwuzxiOWcctbSSJaT+oZTNO
         nUgw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hudson-trading.com; s=google-20201111; t=1796420369; x=1797025169; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+feYT04Hr60AIDeLRLtlXMKUTi6ycAROt3gBeffYJUo=;
        b=NhXXe1VmbOFPqOraL58g16HLainvjNVcMsDTUQ7neVaTnMT4a22s/3LJvYFrBKhRSq
         07diW9MzPgJ3fcVvXpU35COJrxpCDCPEk9Mm/p18p1AWPhJxpTsrD9WX+UpwintP9+gy
         BwfiJ7W0pxolRJtaWbe+D2ZuOP3pRTdMdiGUVJe/ct/qMjyiTQpvTgGuSO52zF/s14OF
         cN6QOJiCJxaObnPs7szV//YyV6xUsxGaOBSnypeQyNMJKnpnmzJc6J+A9EuB/ioa9Q3P
         uMD4U53qwgfntdXJROQk6BL3Z4QJ4p1mnzh17pCEH2fnY33phesbBhKtqV4CQa35z+xn
         mcRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796420369; x=1797025169;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+feYT04Hr60AIDeLRLtlXMKUTi6ycAROt3gBeffYJUo=;
        b=UoftlERMDyVgpriBC/v4//uCKul8JlrbLCYdO0NzkPfPuBH3ptJrVSP3EGTvPe4Vmp
         mycqlOK0iZUkIAI22of2dNs+pb94DkPymW5S2tPRyTZRMxTM1Ia+9MDPeZCaSytR/VE1
         AhMsVaFJ7mysp04jKIMvP/qfVeEjFDKXQidRAHBYG5KVfvFCX7A7fhxitLlGKfWsxC0G
         EThdoOWF22dM6pSMOQEXwBLkDcYdQI9p2yE16gFFtBo3RClhXF/nog5jGJOsmfyjyXzC
         CXLIC8qoh7tn8/w4fTdmyYg+TlTsQojN5aGkRuRUGm8Tin2cbRYcSt75s9MC5SodZIHD
         j8Rw==
X-Forwarded-Encrypted: i=1; AL+hErGfTN1BZvwY/HDrH8D4gNpXYnQLrJz2L6wnTag9grgUa+qg0lczZrKygCL4hN1pzSQ6rO8ojEt1gc8D@lists.infradead.org
X-Gm-Message-State: AB4q+uHIb0yk20ZgrFtptzFmoEK7XmUEYMRXRJoFO+ZZ0TBd166OKodF
	O88rAq6RfPdONX8a8ZltIrOT3Jd1zVrTxk8eI0DCxFk4vA/BHnIjdMdP3gFvPcwGCld8E8prnqq
	amX0bK4Apq8RwfP+Uu72WwcbOpjnavSAaNRhEUVHj
X-Gm-Gg: AZFdTZeYwffgrLtEAyOw9y/bPmmFm+egbNwMVuS7UGoFQal5NkQ1eHWn/ng3bXHkWwA
	bwfwMLVbLQvflpU4759UwQwI9AvJcvlPVYSrrj1I4U2x5YX4UE8kfG71r42Gobact3goNPsMLJZ
	ooCZ3czEbXJo6u3LWcWgpnyt9YiFrZeRp9/Jf0kOrNPJATYD+ZsUxFvS2OGHeiQ3KA9AoWiYXTV
	B6kZ8Z2/JYTpi1YBaZNUpf/EI88/6kpvcqEXUrlz72Dyhp6XBDHJ/d/Moffsxb4DySNdtpcqteL
	gBcXlJl08QhOYzJ1zVbCMq7VIeFHfm/1wAhAfOFqvj03BgVkbZwaPQG/uS7762ELh0jq/FQATt4
	e7eORvj1GBccFpbh5zqRRtaJ0DSxdcZ/f0+tHhMQ=
X-Received: by 2002:a17:90b:1650:b0:3ac:c98e:345e with SMTP id
 98e67ed59e1d1-3b5e064624amr2201069a91.45.1796420369472; Fri, 04 Dec 2026
 13:39:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112210105.992764-1-sthiell@hudson-trading.com>
 <63f323c5-53bf-475f-808a-b6819b187bb0@nvidia.com> <20261120175832.GA1726@lst.de>
In-Reply-To: <20261120175832.GA1726@lst.de>
From: =?UTF-8?Q?St=C3=A9phane_Thiell?= <sthiell@hudson-trading.com>
Date: Fri, 4 Dec 2026 16:39:18 -0500
X-Gm-Features: Aa3M54rYKcMisoemI72-jD46ETR25R5qFoXk2bkxLDDXo5MwB4VHgdP_vX5pNKU
Message-ID: <CADtAQO6NPNN5o3B4Z4GZtz895AnJhBCio6Vuv-WLObkeZqbYdg@mail.gmail.com>
Subject: Re: [PATCH v2] nvme-rdma: add a module parameter to disable T10-PI offload
To: Christoph Hellwig <hch@lst.de>
Cc: Max Gurtovoy <mgurtovoy@nvidia.com>, linux-nvme@lists.infradead.org, kbusch@kernel.org, 
	sagi@grimberg.me, axboe@kernel.dk
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_133930_464346_4E7D0CB3 
X-CRM114-Status: GOOD (  13.00  )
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 12:58=E2=80=AFPM Christoph Hellwig <hch@lst.de> wro=
te:
>
>
> > Later (Jan 2024) I proposed a per-connect option, nvme connect
> > --disallow_pi, together with uniform metadata settings for the ns head.
> > Some of the code for NS settings was merged in a separate patcheset tha=
t
> > didn't include the connect param.
> > I believe we can also merge the connect cmdline param (better call it
> > enable_pi and set default to 1 as suggested by the community).
> >
> > I'll check the status of the old patches internally and update.
>
> Yeah, let's get the rest of this merged.

A per-connect enable_pi option works for us. Max, I'm happy to test
your series on mlx5 with many controllers and report connect times.
If you'd rather I picked it up, I can rework this patch as a connect
option instead? Let me know.

St=C3=A9phane

