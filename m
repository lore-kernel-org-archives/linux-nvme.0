Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23122606A31F
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 02:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3hBrG8I6;
	dkim=pass (2048-bit key) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=google header.b=WC1h05m+;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=kWV5e0uq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6HHzLJaChLX34gp2Ifxa1Un8KZsbWGbyw2A9Zw0utL4=; b=3hBrG8I6uwZtfH
	+ZEVy3yIOagfZWIKxDRqMtK7NGaEKNzmlCoGZO7Q4iWEZzglxaVuvifG595JDnaNRSa329rprSQzw
	T75VFSNmtl7EW5VuCXFojyU6BnWy7K505DZzvwAg5b09ufBkfq5/stCE8hGzTc0IZ0IYw2uLYVrdC
	qaptoYZzZ+CMLumQMAXnunuAb7mabEkv58iIOKo76cmS1WaLPq9oY/cRSvdP47WviIMhm9jr/WwcQ
	RBBykBB9fGOOlyYl/V4GsAg+yz9aLuSLOCugo4qYMqad7CTbfxr7q7L1ilEui7bnNaETECQ73cFSm
	GtG7XB4fw+ouzdIi5apg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOQY-00000004PgZ-0JBF;
	Mon, 07 Dec 2026 02:26:06 +0000
Received: from cluster-r.mailcontrol.com ([116.50.60.190])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOQL-00000004Pcj-3h0n
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 02:26:04 +0000
Received: (from mailcontrol@localhost)
	by rly07r.srv.mailcontrol.com (MailControl) with ESMTP id 6B72PmSu330593
	for linux-nvme@lists.infradead.org; Mon, 7 Dec 2026 02:25:48 GMT
Received: from rly07r.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B72Pfu9330196
	(TLS bits=256 verify=OK)
	for linux-nvme@lists.infradead.org; Mon, 07 Dec 2026 02:25:48 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly07r.srv.mailcontrol.com (MailControl) id 6B72PfLT330193
	for linux-nvme@lists.infradead.org; Mon, 7 Dec 2026 02:25:41 GMT
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by [10.82.0.117] (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B72Pd4q330057
	(TLS bits=256 verify=OK)
	for linux-nvme@lists.infradead.org; Mon, 07 Dec 2026 02:25:41 +0000 (UTC)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so24152465ad.0
        for <linux-nvme@lists.infradead.org>; Sun, 06 Dec 2026 18:25:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796610339; cv=none;
        d=google.com; s=arc-20260327;
        b=hwtZqebFau9vYIxrU3CCppg7N88Okji9byJ+0J+6+FzcFXpnfLFpBzFxIqbhqKhxc4
         hbYv9qcOTZ4Ht7dcdutb4yE2CCvUJuFAg4Sc8sHneNV6nFTbHMRjNXcLi3O9FGePAJ5O
         ++Yp2cotb4pw8bIpN2Cs6G01SXo3rps9tWzAOUKUqE5q2UUVmGnvlbyKP8npBH1Yrh6x
         lTDdjQeAsMLMe8dI6qSsU7bAVAPRaOJWTyPms8kPRoz/JRuHJrbj75OR7WgRsQcdPZRq
         NVGumkCvslvBRTHBmwt3UYcikl/sJnfpzrSm9d0XcAb/06GIATIec2jQFcEJ1/TN6IHT
         6tyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6HHzLJaChLX34gp2Ifxa1Un8KZsbWGbyw2A9Zw0utL4=;
        fh=sQ2BNE9eeEhJAZdYW8FZgxroW2jVJszZK4tNAXxzIU0=;
        b=TM/5bUsHwFtKitsTw8lOXPQvNUxS02amAG1dHNH16ZuYLYNyDd84GPrrx1bMfpICgH
         tWiFrvt9/HwzmmheNJKkZJl7d82zkHZ4rDSx89SPHAioQp2bTWu9kUskBXa+s4o1Sfn0
         oLNXrmNN65EC0KLerHuO/cqBqXO+D8b5j2iDozTpYtVzKoy7dAgJqNi9l/GojlbLdov0
         UhhfEX1Lvw14rcqIsZT+oMCgXqsMiwuF+otfyslmaPbU7Y7XnRpIE61OncSR30pqGZm+
         eqU/nM6DAyxVgvJLhG2glS1AWa9ZSdImy/qhNCHkDxHQHEqVv3YMWyM9cHZzU3iGaGID
         5TTw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lycorp.co.jp; s=google; t=1796610339; x=1797215139; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6HHzLJaChLX34gp2Ifxa1Un8KZsbWGbyw2A9Zw0utL4=;
        b=WC1h05m+E13QVOareDKXNAVoD0GlJ+ckibNMQZBVN/mZNK0Jiy8o+w48JIODohCR/L
         maYOyczUmaUVmNl+AlmEjcoVPIyf2/CbgWqZVjw7474vqEd0sEBGARudydVpF4UlBtAc
         +ZDimaToYcHJtga3d/qqa3Ji8IjK/XetZmu56bNHNFsNUMQA8XxJwx05jHx8orbKvs6c
         ygCXT5PeyM32ZMMWjPtqh+VSdkWTac+Ze4MLBswn4gclo3GFX88ckPk+lduudeSqibXW
         2ADvVtsMEsFXDI1pC+Bql1bNBjrZ75UIgzBfzASb6LgVMawwP7QOZE+ije9oEHqYjrQI
         TINw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610339; x=1797215139;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6HHzLJaChLX34gp2Ifxa1Un8KZsbWGbyw2A9Zw0utL4=;
        b=MJPYmOMwaEw/pV20qNQcGgGYcYVshS0sfm+DvjEvwtgmy7Yutn8BFedvTQPQoi0AIu
         duCO6+tdy3iZVGyTrMDQsl8kOJplbyO5zTPyXzIGY2OyWdQyhkmgYua+kcu8RUvUnd2B
         W9S3UAvwtUownDeMkOlZ1iR3HYEOhKwZs0/FU0DuETqvXukjLAoeoZwyFBx4HyMoGjHb
         u19evWyt5Jldi/zUWtDwPC1uqxz8RRI7vOOghwp7NouCEJLEhAVLOThHNeEG9KRjBd1I
         G5aHpSTcZvJYKZCECjkP53nrXSB0RWiji3iY4mFP4W+9tDbe+UmJ+F/Ifi2A9QwLRdqN
         IEUg==
X-Forwarded-Encrypted: i=1; AL+hErEB8VgHOusBgbifPKWreIgkVJ1+HvZcKxH3hqlU5jQcBHep2Iqy9gpYCrGSi4C+VNk5QNy0PTrC+iR9@lists.infradead.org
X-Gm-Message-State: AB4q+uGwG9MzDHJQkKqlxGIAcVZObnw9ET8nEv7hNCq0ZTis2Iacg/XR
	/+eTsDJ/qCNJecru15nRtpM2wTkXBzxHXlh03AJ8/fm+BUMWmfB2tf8RMfBEBTV0fQHF9hTiKOl
	2srq+xRrNKmkwYjDFz1dVE/y9PztBfYIJyt5clC1+Y9uuTFPfnAEi30hia3yUVU6851LeCIvCaE
	LCX5gSsmRWuiKVHmzjNsVAz8maCVO5nwzU7odNoIlD6yMnXz4QjU8FvCyG7Cmvz/gao3vGZg==
X-Gm-Gg: AZFdTZeV6Ck5FP2Mt0aiuLvk6L7yhrp7lqG5RRJqVyfDHBc6V7JpshWumeez1PrbvQx
	f3iiPLlO4821vsKCMBTlsoQRGtAAxNZOBaxzOZ+VUfKJ1neL0t0sDPnj9LoWRRz4byAMcFivf7p
	J09rXET6nmyEg5mKpANymwb5ipoW3hj5GIzgJYHW+AjhBENdO7XD15lbolKVc=
X-Received: by 2002:a17:903:22c5:b0:2f1:2fce:ff4f with SMTP id d9443c01a7336-2f1ba12cf29mr94907505ad.16.1796610339020;
        Sun, 06 Dec 2026 18:25:39 -0800 (PST)
X-Received: by 2002:a17:903:22c5:b0:2f1:2fce:ff4f with SMTP id
 d9443c01a7336-2f1ba12cf29mr94907385ad.16.1796610338671; Sun, 06 Dec 2026
 18:25:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>
 <DNCPTT3GRE9L.ZGSPTLDU3EQX@arkamax.eu>
In-Reply-To: <DNCPTT3GRE9L.ZGSPTLDU3EQX@arkamax.eu>
From: Kenta Akagi <kenta.akagi@lycorp.co.jp>
Date: Mon, 7 Dec 2026 11:25:27 +0900
X-Gm-Features: Aa3M54ogqxYPdVpOgf_V2aj7sz9gVYCMiKcGTgluo3hXJMVwe7RH42hxfQM2ihU
Message-ID: <CAHAfc0fDhutoShdoou3hkVaew_q8Xt9wrXsm8a3Q+AW3GiRKqA@mail.gmail.com>
Subject: Re: [PATCH 1/2] nvmet-tcp: match the MAXH2CDATA comment to its byte value
To: Maurizio Lombardi <mlombard@arkamax.eu>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
        linux-kernel@vger.kernel.org, gerencia@idkmanager.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MailControlDKIMCheck: cGFzcyBseWNvcnAuY28uanAgW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjYxMDM0ODpGUEtleTEucHJpdjrM3dWG8HrICUKvyhE7LStq2WPkz3JMXLLvam1Vy5RL//kqjAsIAAVkG20oMtC/Xpyu8Y+zY4n8hCLlfuJrFnbnpl+feaeb2DVBSnzFzlulGoL0a+Az7iRu07/ldkrGcalBVHm/MCBz8BY0y5VWIPCHmAnzpL9peeqt5Dtybnp5LlZ9k8mTM3ezee+3YOxhG8tb4xLe2gK0989ADukjJ9b8vKJFUoJIry/XWM2Zq4wwWdPyk3818THIdL2r4mn/FTpFIuS+LFiU1QCNRUPJh+WpNDZA3yqDBQLhE6lhKsyX87o38ktYu9MqWeIeNu4J+oRGgfGTVBPu2jlSPYLIoUfa
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 209.85.214.199
X-Mailcontrol-Refers-To: 6B72Pfu9330196
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=mime-version:references:in-reply-to:from:date:message-id:subject:to:cc:content-type:content-transfer-encoding; s=fpkey82084-1; bh=6HHzLJaChLX34gp2Ifxa1Un8KZsbWGbyw2A9Zw0utL4=; b=kWV5e0uq6uzXStfbNXSswmYkmva6u/gBVGZpS2ZaI7o35YOIxbuUeZiRlnjK7GRtjYUhMo0vYZ9JB3V9Dy6yv9hGY7O1f9FYAHAueRf3itki7B8fMqoOV6KljQ160j/Q+0Tthep0mfhPCWyEqGncJnWII44eFx59NDm8RQ7rP3K9ZPDGAiZdb4ZwDKs5I+LFonXahINKfJTuI0xlFZGPt6sRI1hPQkMXfOWlmWU3VzLi4x9lLkmhLZ2isAPYZoKEkevthQgnX+WkkxCoYjrdYvsF/Vntv3QWgG49APcOAKaa9OvNGwaL6IjWmrxZ5+s/U0AZcxQ7eutZRmYvJ8FYxA==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_182557_680556_4EC3F392 
X-CRM114-Status: GOOD (  20.47  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

2026=E5=B9=B412=E6=9C=885=E6=97=A5(=E5=9C=9F) 19:09 Maurizio Lombardi :
>
> On Thu Dec 3, 2026 at 11:32 AM CET, Kenta Akagi wrote:
> > NVMET_TCP_MAXH2CDATA is 0x400000, or 4 MiB. Update its comment to match
> > the existing value. The constant and its users are unchanged.
> >
> > Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
> > ---
> >  drivers/nvme/target/tcp.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
> > index 8a2e0e056131..c70804efb853 100644
> > --- a/drivers/nvme/target/tcp.c
> > +++ b/drivers/nvme/target/tcp.c
> > @@ -24,7 +24,7 @@
> >  #include "nvmet.h"
> >
> >  #define NVMET_TCP_DEF_INLINE_DATA_SIZE       (4 * PAGE_SIZE)
> > -#define NVMET_TCP_MAXH2CDATA         0x400000 /* 16M arbitrary limit *=
/
> > +#define NVMET_TCP_MAXH2CDATA         0x400000 /* 4 MiB arbitrary limit=
 */
> >  #define NVMET_TCP_BACKLOG 128
> >
> >  static int param_store_val(const char *str, int *val, int min, int max=
)
>
> Thanks for the patch,
>
> I would suggest to use SZ_4M:

Makes sense. Will send v2 with this included.


thanks,
akagi

