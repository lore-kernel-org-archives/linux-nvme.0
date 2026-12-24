Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FA0606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 12:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ya7ojOAK;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=NmBacFmm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:Subject:References:Cc:To:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7p0i7komGzAxB5gUKmoV3mEgfW5YMTEwPDOTtQHVv6g=; b=Ya7ojOAKhLtBKy
	RAUTl0QSI6T45DzLngGO7k84AuzTMD0CGRIGZNkJ0nOpUAjzTGiBwaUxlTJvkpobp5eXuL77yyKYi
	LAfWcJnz3I2oOLbKb3DP3NyUyA5ArtGBrX/WP7q7VMKAEisu5j8vAKOfLBDliPOsHYN/KfUy0Y9E7
	75Xq3FZMCYAueNSojAKCsXNOdXCnmtvBNwCthMwBCigBoe0MkArKSSPuOhjXxdl9DqIkgb+HuoXSi
	Kf8/Vx/4KKsSLEOo3KXghQ3xbJXJa6/A5t2qNKWYy+oZ4tyg1G6sLnHvoVQuqX2c2S5fL8RSAV4Ma
	cmfsXcKjG/Q+eTGeajZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghVF-0000000F1RW-2wQI;
	Thu, 24 Dec 2026 12:01:01 +0000
Received: from mout.web.de ([212.227.15.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghVC-0000000F1Qf-1rGY
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 12:01:00 +0000
DKIM2-Signature: i=1; m=1; t=1798113655;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LW52bWVAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:LfJkr+VdbvHZ1ob3iH6cCJ8WHwNy
   bolFSdgXN/c7ystZ3OGTjlNCqO0QKvadWRNreKAo04N1csxXxhbIuhMU3xXogYbSnQWorU5RtHb
   mYdL3QXImrgNcR8e6/lXojew//NZCrlcwmMQImR/wouF90BlsopskbcOdga0hlBiLQhuutPccS5
   5B/uk8kOTYEPA6QfgPzapyV1zd0+F6jjLzyTt+76JWQPkUtIsqrKby6vAj1sasuqWgk4IXUH76T
   e22x/jJGF4trVzjxdAAj6gEjUtoAsXxERqpNaysd2WhFUvi4aWBoHzBypeMTFLmALnO0sxiwZ/5
   Dt9IoBCpX1kwpg==;
Message-Instance: m=1;
 h=sha256:
   IzZtpBRIVcHecyoQaioYcN5+8y+knAX4XxTIE1mdONE=:
   rAnqDsKDiGdXIMmrxqmzXOSitzFmzxiGQUF5DOTwtlU=,
  sha512:
   nISWWhnRbV2GJ389lDfbOv4/y5I1Y1tCiLsVojpn5mTS1VUno0sMVUYovtrFnWJY6XBHLvO1PxeJUGCQFdcj0Q==:
   3HhXS2yAKj7IVSYpTh5CG4LvjwDAQz2iNH+38Y1cmLcigVWlM5Vmw/iPdLUJYshiGa0xsfLf25QqqYTvLEX6kA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798113635; x=1798718435; i=markus.elfring@web.de;
	bh=7p0i7komGzAxB5gUKmoV3mEgfW5YMTEwPDOTtQHVv6g=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=NmBacFmmUea7GIE/u58ekgxbRHMTBcUgKWU3frcLZMQIk6pkoQz2tQNMsn5fu0cO
	 PdfqLX5UMfz1Fn6IZpVoS9eOt7C+lgTr3qObJEZpDQPc0LyMPbX9SUnUwCdN8temL
	 i/XeyPn5vfRcjvXPooTMK2pEtI1jeqdzQVuT1zysU5sPViXIC0DO4t5/nLjxdAZoD
	 t3yR7GQpC3KSCcyI8QHNOUCbUIR3CZl6vRQyN4n5Y1XueUwxmXW9Xy7eq+kTrEwFZ
	 7J02Lkm4SJRl6njmyok1qomQOFeiYMrOrHpVuw5hyxojZVBUz8SPJnPeHoJMBXcAE
	 bQTeTo2kLuh6OKTWzw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MkVwo-1y4WFg3MtS-00m8Ra; Thu, 24
 Dec 2026 13:00:34 +0100
Message-ID: <dea7dcd2-7bc6-4529-8c7c-f4f236cca51d@web.de>
Date: Thu, 24 Dec 2026 13:00:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Guixin Liu <kanie@linux.alibaba.com>, linux-nvme@lists.infradead.org,
 Christoph Hellwig <hch@lst.de>, Daniel Wagner <dwagner@suse.de>,
 Hannes Reinecke <hare@suse.de>, Jens Axboe <axboe@kernel.dk>,
 Keith Busch <kbusch@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>,
 Sagi Grimberg <sagi@grimberg.me>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261224094732.2312887-3-kanie@linux.alibaba.com>
Subject: Re: [PATCH 2/2] nvme: handle sanitize asynchronous events
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261224094732.2312887-3-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Fq4jkgkRVR6jwapWmCPFoFdC3/kpIbFdyzwV8isxn+k86R6kD+W
 0YrkzQYyGiS2CR43VJ69OR6CUHsiRWSoRQffHdVqcWNiVHEjdFKN2ziATz/R8YtY2ZOZXRy
 LVGNbz3Oi6sw797zT8Hfrm5IuBDNEtj0j/f5Z0I6LOMtl0mYVPwNYPYj6aPw/UdkXBkkKJn
 W8GH/cpEnzkKGPKmAQyvQ==
UI-OutboundReport: notjunk:1;M01:P0:YxorxBFCOm4=;ZDmFKISn9NO+If8fSUJsSt7Hr/m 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
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_040058_775845_4E5D18C9 
X-CRM114-Status: UNSURE (   6.62  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E2=80=A6
> +++ b/drivers/nvme/host/core.c
> @@ -4865,6 +4865,84 @@ static void nvme_aen_uevent(struct nvme_ctrl *ctr=
l)
>  	kfree(envp[0]);
>  }
> =20
> +static void nvme_get_sanitize_log(struct nvme_ctrl *ctrl, u32 nsid)
> +{
> +	struct nvme_sanitize_log_page *log;
> +	u16 sstat;
> +	u8 ssi;
> +
> +	log =3D kzalloc_obj(*log);

Under which circumstances would you become interested to apply the attribu=
te =E2=80=9C__free(kfree)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/slab.h#L599


=E2=80=A6
> +out_free_log:
> +	kfree(log);
>  }
=E2=80=A6


Regards,
Markus

