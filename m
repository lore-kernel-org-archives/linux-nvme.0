Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A702606A31D
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 21:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EMsy/cBp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fk6tx7Es
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zk3E10SjTi+irYEn0D166o0TObWrqVRwU1s2EH3cQRo=; b=EMsy/cBpuFpI8E
	om2jIjZ/c+RUbTDrn6Nd++7TUyNIpi+0gOhQAxyqO99dF4JMnnfN72tjD4G2KzUUmxB6K3yWSYwns
	lHSZ+WfvJxMbSvQ1SPyEqbmm72qQb9X6sqE/cn7pjyIL5pT30an+vPjrPI/vsFFzw2GA8bmnj3Tgt
	lL3OEwOOYN+WgTmfeV4VGLG2/Vh/3nR4uddojhR7c85bO4KoRqQxBJNuyRmKxGBRQA9zoe7TbpUGt
	obOlE92zrDEUcjkIz+bm8uSmKlVDJ0ibd+dyxfJFD/aq++6D3M3tsKe31S7zXA+Vkr4FZdlLRxvac
	NipcStevNYboxKUMItng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcrIq-00000005loj-18Py;
	Sun, 13 Dec 2026 21:40:20 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcrIn-00000005loM-2XYF
	for linux-nvme@lists.infradead.org;
	Sun, 13 Dec 2026 21:40:19 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b5f0fe6f68so362335a91.2
        for <linux-nvme@lists.infradead.org>; Sun, 13 Dec 2026 13:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198016; x=1797802816; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zk3E10SjTi+irYEn0D166o0TObWrqVRwU1s2EH3cQRo=;
        b=Fk6tx7Esgxmw70768ihNWYDzMmbzLfcUAW6tQ98QuVTaLTTIwFZS5A+veMTK5jdg9K
         v11ToxO0xdP6pWKBvMb0MTn3ML90PKwjjCdRL91VzsmN8EZ/lzZrNs92+krPD5EHzqnx
         np2jH6yo4gvb7E7AWW82hIR1G46nO16tv/qHZzEkXfPfCvrFk93hF2s0TshgwpOZk49t
         soS9FCxoh2TOq5hzEOAtw/Yft7ALMOTe4tz90mMusC2X01zJgnd2hbUGIOT/C5zOpmmA
         Dgn6/igWIbxcPKyYtiS0lyHLEzLrPGoIkgu9BRY2HZEBv2r3dMGLwkUo0j0I5XV8/hqu
         vLqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198016; x=1797802816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zk3E10SjTi+irYEn0D166o0TObWrqVRwU1s2EH3cQRo=;
        b=exmIF0fSQOukcwMCRdkAM4I3UgT/QCptD/UflSLqU4vBUtFXxajJ0W19f0an8fCFwk
         i3An6jNrfsUKsVn9HbAE5Tw+urMWGi6BoDs9lCrT7bBbOhIAhtAzS0SKJCrxyhaPG0uj
         YZle4LByZmTuw1q7sqlxTS9+I+u4bhg9t0a0H1lAdsxfIpEB6SFe458vxnexIVQNYaII
         3YZLdEuzrrg2AU2bmRJ+MHwMeL6j8W3loesH5D60Mn8Qvt/J8UZ1NwSqvo9S4lhHVjsA
         gGDZkUb6dRSyqAAiV3+mM0uA/GvHAU2QSFTU9IrX4qt+Ddh9WmQx+GD7HdIz/k3ae29G
         xm8A==
X-Gm-Message-State: AB4q+uEdHi0Co3Lrf9i8+Pmz9RckHNJ02fdyQOIs1SkPYmqUsrwRXmQe
	51gHP9iOysgX4DX6xbp25Ui22krUalrAZVgyx5kcDBrXydVsNBCz0ypc
X-Gm-Gg: AZFdTZcXkN1tbHUxB3YQaFlnkLeSJurISSEV4xUnPumuEfC6p4S/x9If2fWJiZ1YCyq
	RTJh9ZcXg27zTRva5VpFkYq+vp5H00bEaUWEtsmqYdZrvSHexu8RPb3A0aTY6flRLQ/ec9P0aNV
	7vZqpVepKaWLYiVQUIt4jBpSSySbkVV8uXAGPvteC9wT9T1euaVJ4CCyvmBlx3WjB+FOvnQTzMg
	VFTjfbb5mr28QdgffdCAUO+5Mbxaf7ArpojkPk4D6XqP+ipG3worNtBPzelKGUlqAAIzbDKnYQ0
	XtPEC2nBBhdXrqXxA01teG/bkrIH8v8+bvQTejAYB8L7r0MMRFmJgGFveorL1wKfH0sftFt7cqd
	TJ3QuoTsdanRwB/F3hgeVVzPt/uzA68DmA2mSx6UsSAUXqY1p/ftRSiXObvFt6JFMhZCFeTT3bg
	knPBnGSxTiEhn7zBE7QUcDjpqfACUuhwmJ3nVNXQoUNNOCAHjvcxt4AIGwSHYNdJ7rMp5Lc1K0j
	w1dSk5q8IgVjVW0K2vGjEi0Y5EFjsEaSbVArSjPPuOf5M9kexdpNfIntUHDRhzgpRkZdU1BUbHw
	qt9qfCgOYSVXlwxFMid/CeMPaLinsYowC46mYAbPZ4BZ9u5lNDfAkMymm16c0mPhP+wDev8sJ2x
	m66LPDed42f4jcLA=
X-Received: by 2002:a17:90b:2d83:b0:3b4:e3e:642 with SMTP id 98e67ed59e1d1-3b8c8b2595amr10584044a91.0.1797198016583;
        Sun, 13 Dec 2026 13:40:16 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm7573859a91.2.2026.12.13.13.40.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:40:16 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: John Garry <john.garry@linux.dev>
Cc: linux-nvme@lists.infradead.org,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvme: log ignored AWUPF once per controller
Date: Mon, 14 Dec 2026 05:40:01 +0800
Message-ID: <20261213214001.50801-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <53e234c8-4d13-40d7-9552-d6b2690b4388@linux.dev>
References: <53e234c8-4d13-40d7-9552-d6b2690b4388@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_134017_650477_2B754311 
X-CRM114-Status: GOOD (  15.27  )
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

On Sun, Dec 13, 2026 at 04:42:57PM +0000, John Garry wrote:
> Sure, but I think that in this case the user now knows this restriction
> and so can manually check for other controllers.

Fair enough. Once the message shows up, the user knows what to look
for, and nvme id-ctrl on each controller tells the rest.

> Please note that you are not supposed to be telling a story in the
> commit message.

Understood, sorry about that. The v2 commit message only says what is
wrong and how it is fixed, and the test notes are below the --- line.

> It is convenient, but using one of these bits for just remembering that
> a message has been printed seems a bit overkill. I'd just use a new bool
> and use cmpxchg

Agreed, a flag bit is too much for this. v2 adds a bool to struct
nvme_ctrl and sets it with cmpxchg(), so each controller still prints
the message only once.

v2: https://lore.kernel.org/r/20261214-nvme-awupf-v2-1-cef9745f09f1@gmail.com

Thanks for the review,
Chung-Wei

