Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50780606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 17:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MxEx+JmQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJbBVutz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YMhXvqogl6dFRcTEy/SIUswERnMnWVlN77GLGoo8gz8=; b=MxEx+JmQ2xuzF/ROTcE2r8wOWA
	J8VATi1wlTQxm36j4pF5PCf0ioRAO/gWAISOuDCykN4wrySKkdacCPmEgbFCA8oPjXNeN5mBEqZMs
	RER0XXWjwB/gHlxbAdi4y6rYIVQLLIAn7Lcnkp9RzkVBDs7bpL+LR03B/eddrXinmy+pLQsEfFhVm
	v1B+Rs/wFBPuRhGKprnBXI8sCfeE5E1Smu+KAT9jwa+UD7LIbiko5vqZw9+9boA7kXXGT1P0L/XV5
	ql95MJ9C3HFgBrra4quLV3+OWBF9wz+P34YGskPtFbh4UTldU/ngMLjh/oaGAlAHCwChzl6Gw4/Fs
	qdBkAOmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV90-000000001Nw-1YU3;
	Sat, 26 Dec 2026 17:01:22 +0000
Received: from mail-qv1-xf30.google.com ([2607:f8b0:4864:20::f30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV8v-000000001NT-2oAj
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 17:01:19 +0000
Received: by mail-qv1-xf30.google.com with SMTP id 6a1803df08f44-92485961ff3so44949556d6.2
        for <linux-nvme@lists.infradead.org>; Sat, 26 Dec 2026 09:01:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798304476; cv=none;
        d=google.com; s=arc-20260327;
        b=YOLAeRpzke7BKnShFw+YB9GV3znI6FIyA6eAYQ2zd5HEJopUMbGZxD4OyXksVCagPG
         i7sQV147VS09rv5v/ju7OmSEqYAD7Pg4IbUMfTqcywAjyYki3MIGTJ/NUDZANKhY5v+q
         d6xmAT0lEqpC55hUpMEYeezFpaqLt7ScewPi85oQcAlCTi83rZaPva4C/Su6fyyuSsJ5
         XhDqOggM1lB8OXycgugm3M0zqO01V+hp9Om7sCCMCs6N1S3bNs+c74FGmt5JdANA3dz6
         Ij7l94cPnkl7hLBGjbzjJIVffxkMMyagwDAqtTPCks3zbDUwPRaq61AoRMtSt6UwJHLv
         jsOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YMhXvqogl6dFRcTEy/SIUswERnMnWVlN77GLGoo8gz8=;
        fh=p8TwpXMsONyHZKK2EUD8ZOklcRY6csEZx4evoCh7ipo=;
        b=HZmO4pwJPt0gMa65K3cYhyYvXAhdRlF+qvsoI0+hNwnp7SWNIC8bObvZWChYMU14Bw
         DscT73JJg2BVs+rSi4XWs8fPBOmHtAERkJbnAjGcdZRY038LxB9NNuD80msfxRiJIfic
         MQ+r7I8IrOWmq9vLnaEOCtDVJTd0KKqyhnbffhyy4njgu6GN+x8LU2EZ5637iyijSeDG
         rqNbPd2rTZ5yyEvc7usqtFVQUc768RYTV+ZomjMTBQmll2oIc3EsbEg9NrTpLXG/+rxp
         MES6GYmFrmf1a/MMHAQwv/IDCexJVNbwRJvedgZtlxi/31+uvQeI9kuDBtRPKKDjWQ0c
         yJ6Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304476; x=1798909276; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YMhXvqogl6dFRcTEy/SIUswERnMnWVlN77GLGoo8gz8=;
        b=zJbBVutzPw4u1Cf3JUtVh+B2+ilPQ/b3wnF0sG+KN2ab972r/uW9gRqyYgCP+qzf+C
         fROHUEXwdLWbIkZ5EQUzfAfUCS0GxKXBeQL+qTIMrGAu3mwI9F6LcTnz/lDWY0DwlJYF
         SVfYBx99/EEbGZe1/G58QVeGNlN/wOE15EtK48tfxh3T5d6xrZwnwW5TV3HJlg8fWJAm
         cPO/J3OI6plFYkxuOPcy9qRyzpKM0A6z+f7kBYx2Gy0DrhlCaz0ucnQHtfZ/yff9Voi0
         8ng6IvY5hAfeoPrQVFp/P6Ze3hbUvTtsK7UJx89oQaBuy0eTUU6O0B3hM08Rb0hO/zOZ
         IsKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304476; x=1798909276;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YMhXvqogl6dFRcTEy/SIUswERnMnWVlN77GLGoo8gz8=;
        b=cZdJAXmon5XTu+BFzHYtuR3tZj3GIWK4r4NnM9kqdGPwjEXaAc/i7nl7SLuJv2lNgE
         DplC5aDaNujsH16vMeBFFOxbW6GgfGGgqxdqtIvU4nQJ+0AKLKru6SMeKm5z1kgLgPLj
         qb9AShwKF8Nu6KxW5/8dANgAFftmJdPvWlWrlPWTG2UregHmcFudvPhT3P3OQdz4YL83
         kiwONTwM0/3f/e/H74dHb8JBaBF2z9NgcxWs957sjZBx4I1jVSB2I0eOCrZ80X4uIqS2
         1KYuwreGPvxuxTh6M3PSl4o+K/nQg8NW+j6doHgZl2hClQ8GQfAtaE+wILZZ+evFlOHT
         ZeNg==
X-Forwarded-Encrypted: i=1; AL+hErG1Hco/jsY5nRNh5yL5QMHeKtfukIVAu9jQdoVUsId4jJdvEr0tUWaA/3e7vLUFAik+oO5ZVCX0H0EN@lists.infradead.org
X-Gm-Message-State: AB4q+uF7fTYj62dGPpIP8jw9ysdG3sinWfTdksTCHslwsJJdBRlrAPSV
	0bzA40cceVZxT3+eDr9CovoZ1ktF5ZzhiMlHvzJ6Cu7s6+7257q5Tq71ZXzaiwCQsukv72+IZZH
	4XaVvMcVNZxUI2fmUu9ROEXPEXteNdBc=
X-Gm-Gg: AZFdTZfjLE91vTrCDmUotoQah3Z43TivP7/6vmRHzn+k5bPf7doRRbq2mw0Tzwf5N0y
	R2E8uvvimSmtn2tsaOzlcEWdD+ZsfzpsV69lG8xUTGvjWOfhEG/7uQL2yX+ayaL3tCj82XV7uvj
	jilYFVP63/0RAyLK+yykL5III18ftH9WjZ/vUnLuiL1+6lYXuxdJR2PajFRechAVG/zzQm2fW1l
	18npqkEzeXYF1cCfg4FJxaa4jJFG1Mas6rPOvDBrvAFPNmbGAeBydWRyX/9+RVLZP8w07iYl8jt
	ShZdSP5gAFuZOV9+57lq4RkETQOaPtIw/J2WAgulXfMWWBBye6uXBw/O2vKySheU/X2zk4x7Y5W
	Spfjg/i98gkj5VtZ48cSKlwUf9NoxGUKC45nh5mqDo5NH0vPBc+In9Odg3004FAZqjrgQ4TX0IY
	6rYQ4kP2Zr/Otw4wgnmsXoSY24Rtbs1Dbn5DhXJ0i2TJE+DpYq40L9JS+F6G7mpRbd3u5A3kI3m
	OQFAACyaZJae15UZbB/R7Q=
X-Received: by 2002:a05:6214:8306:20b0:924:ae4b:d8 with SMTP id
 6a1803df08f44-924ae4b02d5mr181708816d6.4.1798304476200; Sat, 26 Dec 2026
 09:01:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226082542.2088952-1-zhangjiayi1014@gmail.com>
In-Reply-To: <20261226082542.2088952-1-zhangjiayi1014@gmail.com>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Sat, 26 Dec 2026 22:30:54 +0530
X-Gm-Features: Aa3M54qF3I82JmIxD7dIx--rG8bqORyuuoXrAjuOhZ_fBLRz82F6usYygEF8Pdc
Message-ID: <CAF+NdqEbeeHSp+eZg3Xg3i6D6CSLdB4ih003Fv8iNht+pJ+3mg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] nvmet: protect readers of the discovery NQN
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, 
	Kaixuan Li <kaixuan.li@ntu.edu.sg>, Nilay Shroff <nilay@linux.ibm.com>, 
	Rahul Priolkar <rahul.priolkar@asu.edu>, linux-nvme@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_090117_776347_7287EE7E 
X-CRM114-Status: UNSURE (   8.95  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiayi,

Thanks for v2. My change and the tags look right to me.

I tested v2 on nvme-7.5 (aa83af9da4f6), together with my patches for the
model and firmware show callbacks [1] and for the AER hang [2], in an
x86_64 virtme-ng guest with KASAN and lockdep. All four patches apply
without conflicts.

The test is the same as for v1. For 60 seconds, one loop rewrote
discovery_nqn while three others read it, created and removed a
subsystem, and ran "nvme discover -t loop":

  194 discovery connects, 204001 writes, 1297 reads, 650 subsystems
  created and removed, no KASAN report, no lockdep warning and no hang

I still have not tested the PCI endpoint change, so the Tested-by in v2
is correct as it is.

[1] https://lore.kernel.org/linux-nvme/20261226042702.6583-1-soumyadipsaha1990@gmail.com/
[2] https://lore.kernel.org/linux-nvme/20261226055119.18189-1-soumyadipsaha1990@gmail.com/

Thanks,
Soumyadip

