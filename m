Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55DFD606A32F
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 13:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WiycN8Nr;
	dkim=pass (2048-bit key) header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=WH2OcXQh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jjgH3RGP8M6wHLR7lxQJ2NxgP6hOkZJdd6JvaKEznuY=; b=WiycN8NrKv41gB
	HSFXYdPHXMzlyunVrg9qybMbOEL7UXgPKj9vUD2EFp/7vsCD3oFyw+iIiI7f153zY8ZcKnkbIp9BG
	A1oqxJSfffDysjTyEGJ1iF3VW0crC/wWO5GuqcV/86SCx9hPCM8CRSfuTh2b14O95un4cKDfn/4il
	XWNy2cebRcnGAJUCru+KGYyvKsdGWhiGJfVbE7sP347dos2FU1yQUmLaW8hRvSfFlaBqbXRPsctDm
	0xYOK4ZW8FS/QBuyq5L6raFXdvaWBG4sZAs+s76rGA0ZYaXz5E/P8Ky6lB5q5alAwD3DDINfSfXga
	g+ftmDiAfrXQfn+MNX8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGll-00000006DLr-0sP5;
	Sun, 20 Dec 2026 13:16:09 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGli-00000006DLU-26Ce
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 13:16:08 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4efb90d8790so152018f8f.0
        for <linux-nvme@lists.infradead.org>; Sun, 20 Dec 2026 05:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=meshstor.io; s=google; t=1797772564; x=1798377364; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jjgH3RGP8M6wHLR7lxQJ2NxgP6hOkZJdd6JvaKEznuY=;
        b=WH2OcXQhW8D8wtPjilvACSY/ZC5exTojm6Hro1Iao01lLBqHjAn6OI61F0gOktdiEe
         rAd30Xib8pGRLIoI4h15BRuROsp0RcgeorB3pI8tJR8zwiahtkVxfilw/OMFjKNfKkdr
         mFpxCGm2bEZRpDroc1XV8X4sucnKa0jdYk/JEhSvcPwqAit8FJRjPnTDDROB5FQfdkIj
         o3PckP4Y+3eYgr/VsJFSY1YRsOzJ8NmoM8Tp43kINdJYFEDsFnLMkFAvS44OFCNpoIfQ
         JpUliWmJ/A/QGpd7q/cSIEk+KChj5l0TdOaQbF1szE2nVbzWNUwsvnI6O5jNfu2frZnV
         peYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797772564; x=1798377364;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jjgH3RGP8M6wHLR7lxQJ2NxgP6hOkZJdd6JvaKEznuY=;
        b=2mpa7bvqvUf9pL8zJaZ8RAp0JeemWwf+4Os9IDidcfRON4cUwnW1BF/t1VCm5kPckO
         pvZCAXtFEem0lzdeiruUg0MPcooPoHOazdbTVbzURVCkSb5sXg+U9rFRxHRn5As3mWaQ
         dWU7dA1WD2L3zcpMAjlxYab6988V5OerhYSZroc/sZXXcI7cS7Vyw6XTXcAFzrlPw8qZ
         q3h/Fx7+qNm1VOEkXGx0O5uJg2u6hXAiE7skpEnTowHyDa+bZ0MTrf6F8EFnNZwkZExc
         +IbGxB7FMJcr3A16zZh/2HIMLNdU7ougwz1vY3vhJnxeyF6l6ldrXnDFMYy/w0FntySQ
         zHnA==
X-Forwarded-Encrypted: i=1; AL+hErGFKLU96r0p5axk4st6lf95KyggGl2ZErcwyQlmoqzs8kwdFQGw1Il7+zncHVuuzYwiUY2dKmmUOwGI@lists.infradead.org
X-Gm-Message-State: AB4q+uEERMVa9+JirDLbGuIaSauNAUaE4AcesUo0FtX5+Pim2cFqB0JU
	WYZ9hVKW1jodcU21ulLf1XzXbyG2PJbty5zhE4aJH/VI/53JWaPjSdYHvVbO8FcQ/g==
X-Gm-Gg: AZFdTZcPHPx73ifbbEhanmrsJ0Ce0pWBQiY2a633W1Hg4dMsvIWPqzFfp2ZCZQcGGIT
	HxKjaf19fmGFIguAQukHEiB8W1Luy3C1xZ363nlEqG51K++cpiGVEMKrNnf3X+JIbdq7lrD+e7t
	/cm3/61p8ODYu0ssasLw/UaTqorptBhbt79Yr/Ka6CEvGkBAWNarSIP5AGPrbm11Z5iR81dD3MU
	2BOmpKZIAOuQwQAxs58AWnhjA9rplkY2NwAEIUPyPK4WCQhgChLUqyYur4lSJ+2RNGE1nprD9oG
	R+pbM+JYYYum0PzOR8uNugYMMDvW8aMm7EyMjk8QgwK989V7+4GCEqPMmQy+gF8Ro6adT4Y5LQc
	JrOTk3dUjF9S7zYqBc8nuCirH35x7qULa3SiZDInV8IQf8ZG+kZ+j/Jvb08gMrMl2IpBsg4r3oH
	fodZlh8yZiicZNriG2jlQucqwUCl/j8RaffWJPUZKkaufzgWEdvZlPuutr9xXbRsEBZKQI5bQeD
	089TlicMnqEsXfWvWT65I/n/auB1+1jSayESz4G05W14vIJ3jlmokFGXBoHjIv6Y5qH4Sy5H2Qn
	KzveNrY/sutzrE2fWINvSVKuJD2GovgFk/qnPsZ8407Lt/YvJYjFngUENOML
X-Received: by 2002:a05:6000:455a:b0:4ec:d913:46ee with SMTP id ffacd0b85a97d-4eede7b7b30mr5417192f8f.2.1797772564147;
        Sun, 20 Dec 2026 05:16:04 -0800 (PST)
Received: from ai-pc ([85.94.190.204])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm10620412f8f.56.2026.12.20.05.16.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:16:03 -0800 (PST)
From: Mykola Marzhan <mykola@meshstor.io>
To: Sihyeon Park <me@7xz.dev>
Cc: Hannes Reinecke <hare@suse.de>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	Josef Bacik <josef@toxicpanda.com>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] nvmet: tie I/O queues to the admin queue's authentication
Date: Sun, 20 Dec 2026 14:15:57 +0100
Message-ID: <20261220131557.297574-1-mykola@meshstor.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219-nvmet-io-connect-fix-v2-1-bb5736bd1105@7xz.dev>
References: <20261219-nvmet-io-connect-fix-v2-1-bb5736bd1105@7xz.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_051606_578985_BDB2BFB8 
X-CRM114-Status: GOOD (  12.60  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 09:13:22PM -0800, Sihyeon Park wrote:
> Record the admin queue's TLS PSK in the controller and accept an I/O
> queue Connect only over a connection using the same PSK, or using no TLS
> when the admin queue did not use TLS.

I tested v2 on nvme-7.5 (c39d0347ad6e) with KASAN and lockdep, NVMe/TCP,
host and target in one VM. A Linux host connects with 16 I/O queues. A
second client that does not have the host's DH-HMAC-CHAP key then sends
the Connect of I/O queue 20 for the host's controller and tries one
read and one write:

                                    unpatched  this patch
  plain TCP, in-band auth             R/W        refused
  plain TCP, TLS controller           R/W        refused
  TLS, another host's PSK,
    in-band auth controller           R/W        refused
  TLS, another host's PSK,
    TLS controller                    R/W        refused

This is more correct than Josef's patch [1], which makes the same auth
change but leaves the TLS cases open.

The last row matters without DH-HMAC-CHAP too: today any peer with a
PSK the port accepts can attach queues to another host's TLS
controller. Your check closes that as well; it may be worth a line in
the changelog.

Hosts work as before under fio, with DH-HMAC-CHAP, configured-PSK TLS
and secure concatenation, including re-authentication and PSK
replacement, without I/O errors. blktests gives the same results as the
unpatched target, test by test. No KASAN or lockdep report.

Tested-by: Mykola Marzhan <mykola@meshstor.io>

Please don't hold v3 for Lee Seong Hyeon's series. Since v6.16,
DH-HMAC-CHAP without TLS no longer protects the data: any peer that can
reach the port can read and write an authenticated host's namespaces.
Every release since v6.16 has this, stable trees included. Lee's races
are not new, as you wrote, so his series can go on top.

Cost: only connect and re-authentication get slower, since every
queue runs DH-HMAC-CHAP again. Reads and writes cost the same: per
command the target only checks a per-queue flag, no crypto. With 16
I/O queues and ffdhe3072, connect goes from 41 to 57 ms on nvme-7.5
(parallel queue setup) and from 41 to 151 ms on Ubuntu's 7.0 kernel
(sequential).

The tests were scripted and run with an AI coding assistant (Claude
Code).

[1] https://lore.kernel.org/linux-block/20261028164415.1262013-62-axboe@kernel.dk/

Thanks,
Mykola

