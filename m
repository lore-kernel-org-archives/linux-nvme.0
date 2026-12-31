Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A545606A31F
	for <linux-nvme@archiver.kernel.org>; Thu, 31 Dec 2026 10:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LtoCR1yv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nk8huYHr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8vgWtE/jxGfui03mmU4ZEzz5ZSmNrEbhysh7OXtp1VM=; b=LtoCR1yvnykag4
	hDX2Oqx2d81U3Iovj3KZwA1mee4lp93ksrzOBhoei2AK7iEh/khFuClsMHKaCU4Pm1/XGRhkS3m7i
	lZYQFfie3Odfm20Ad4t0/dnjqykDp9y0zUc492V3Yof3sI6eys0N2Ww51KYPQviNcCvRxeHjiOben
	nAQ0wXFDmOZ9mYttIKmiVoICovbRhdwi72DJ8KN+E1cpR349iMzYOvDU9xyAmivuK3T5vVQHPHIe1
	LjrG37793Rne4xwLYtpdt12rigLq4n5sMEHDGvPCPLCmec3NCIpp5REFPKRk7P1a38yFmgSiPxFQF
	0NUKNIAg1VGel24nB6Wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjDpT-000000000hV-0PaR;
	Thu, 31 Dec 2026 10:56:19 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjDpR-000000000gz-0RyL
	for linux-nvme@lists.infradead.org;
	Thu, 31 Dec 2026 10:56:18 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso6863588a12.3
        for <linux-nvme@lists.infradead.org>; Thu, 31 Dec 2026 02:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798714575; x=1799319375; darn=lists.infradead.org;
        h=references:in-reply-to:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8vgWtE/jxGfui03mmU4ZEzz5ZSmNrEbhysh7OXtp1VM=;
        b=Nk8huYHrLVYtIQ/mO3yofwcqBlvbRHKLiwMQpIbliClYigA14hujcFX0499Ukhn20W
         0LfS2y7nw35lzMVwFEJf2GiYB2t8w7j8RF7Bd/rQAHVZlatAidpo5wjQFX5lhCwsHef9
         icgfwYe6fWhwEarqhHZTasJwbW5el+1zb/f0vY2I+tMQc1wI9M3oiEmGfxbWsRaovqRm
         49bfp3oAv7YhjfzV8euhcx2ar1oydkVMkYmS3XMgBp1PMlhHiPkFERSvIF6ukmPAfLIy
         UhmLO4/oCN+04egMYztzVpTA8Wqe/+PXnJSGgHOoH4VDBehfPwKuLdTywzcoiaNRawS2
         oQNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798714575; x=1799319375;
        h=references:in-reply-to:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8vgWtE/jxGfui03mmU4ZEzz5ZSmNrEbhysh7OXtp1VM=;
        b=HFXMT1nuQ0Ql/1IlAmSZKCuPftnUO0uR7KOtK+YA2h28vPTaVAM1BPlSCFcy7mlKJc
         +xEMW0QbIDnomoEHhp61vSrEWD5lotfpksUg00EWj8d3rNYpIyGsvNYnfG2F3qPAFork
         UwiTLQcKtVRNH3Enr73ApcOX1AK8y498P+rmUH4vmnoKpjozUxd0bQiXjUic6v26pe1n
         h5XzLRBApZ6qByiAjQm0dwJRLICDeUZ5n6GYV/Dxkv1YmDdAnBxgpZCCrjxOMJwY038w
         cm2ANYARpqfStnppuDVq9XqX2423dGNcyrGAOakYf0RWy5KKRtmm49YYeNeqiXE37Yvg
         bDXg==
X-Forwarded-Encrypted: i=1; AL+hErEG0hISLpp0PZABbFaBf/XvqtbtuOq7AGEl/aJ7yH8BYCkWIJb/aRLhqrwlAvKkwCUS3/ovvU4rrUs1@lists.infradead.org
X-Gm-Message-State: AB4q+uFMmJl/CqrsM4j9vLquj41H9nY9/+PLsWeQCsYyd36ZX6Uv7KYk
	3FuBJS2nSTEXqCXLZIKFUiMRpXz315mxNS7ae8Mf5XBRWExvSHuvrJZw
X-Gm-Gg: AZFdTZc8r/kS5Grm4cgdEZqN9P9UCNtDsOaX6a1b3B7uT7X2gm7yULKNbaUX7sOdYby
	ZX+jw5fvhJbPFpGEDSpcA3/6BKte2sB4MIbagQmT/Ic3siS6upXvMf6sP1QeEjxsQec6Ow/3/mK
	4HAOlbguPzqEjUQbKQYc3NcDcKNWwO7r+qU+107H6Reqo1tsXzBZKhViNDx3cNJnmjQU33PcR+4
	UedjeVuRgk6XID7wJE4thxQntNBVF6FgH/KtqyCuu8ZMYphhwdu8X0SnA6+/Xt9YjqZozojOQJs
	P3IjDrY6x91q7zCAwCkWGicnzvN3SpsNemLRPqxIOmC8NjKErA1ovsPDW5vUYe4RogiqFnnhsoE
	RZ+pY0YzKiPcjh/KxCSyrvvg/nEwE3rtzgb5FMD/9CEN97NI74dVxrz0AFmet9XDpLJyvWjFIW3
	QyUXQwKWskR4JtqSHWyY7vjJIjBAvEJeE4cJePrcBfQPBGtvF6c/3iIxTF2eZfxRfqy6t4Qg8m2
	jJlSM55bG5fr9CJdhbjgw0or1EcKrIdiB2jPWnjLjn+gcuie9XKz3hFClsA890L1XnYZ1ALCsom
	mtGXiv1p10J5jgh/wycvb/7z+TlADo5qS5K4tJ7AtN1/ocQuQMF2WWdzmV6a7H//vmm3f//u9O7
	wBaWPJvZfR4sjvZOkQmXQgjFglYK+MJHJDcr8l5cEL+AbF1756oWoRJ/vopqYVmN0iVA+iHUBFa
	e/jLbUs0tfVMzJ3W36+hssLVbmWA==
X-Received: by 2002:a05:6402:c703:b0:6d6:b1e2:4b66 with SMTP id 4fb4d7f45d1cf-6d6b1e25c58mr7391909a12.12.1798714575025;
        Thu, 31 Dec 2026 02:56:15 -0800 (PST)
Received: from localhost (121-246-166-62.ftth.glasoperator.nl. [62.166.246.121])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm9804417a12.32.2026.12.31.02.56.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 02:56:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 31 Dec 2026 11:56:13 +0100
Message-Id: <DNYV3NL87SXP.QDWLJS67599U@gmail.com>
Cc: "Stanislav Kobolev" <anonaboba@gmail.com>,
 <linux-nvme@lists.infradead.org>
Subject: Re: [BUG] WD SN5000S (34230100): NVMe timeouts, resets and I/O
 errors
From: "Dennis de Vaal" <d.devaal@gmail.com>
To: "Keith Busch" <kbusch@kernel.org>
X-Mailer: aerc
In-Reply-To: <ax2QdcR6rDTQ5lrJ@kbusch-mbp>
References: <CAB96pQX2z7z9_LR8E0-hq1vX4juU_ZXe=O1Mj8wJHBgG1nF8yA@mail.gmail.com> <ax2QdcR6rDTQ5lrJ@kbusch-mbp>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_025617_163385_C96C6524 
X-CRM114-Status: UNSURE (   7.84  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I saw a similar timeout and reset sequence on a different 1 TB WD PC
SN5000S variant running NixOS.

Laptop: Lenovo IdeaPad Slim 5 16IRH10R (83J1), BIOS Q5CN20WW
SSD: WD PC SN5000S SDEPMSJ-1T00-1101
SSD firmware: 34280011
PCI ID: 15b7:5035

I found two episodes in the kernel journal:

- 2026-12-11 15:41 CET, Linux 7.3.7
- 2026-12-31 09:32 CET, Linux 7.4.0

In both cases, read and write requests timed out, the driver reset the
controller, and the kernel logged failed reads. The I/O queues came
back up after the reset. The last resume was about 41 and 16 minutes
before the respective episodes.

Selected Dec 31 kernel messages, with journal prefixes removed:

nvme nvme0: I/O tag 453 (11c5) opcode 0x2 (I/O Cmd) QID 3 timeout, reset co=
ntroller
I/O error, dev nvme0n1, sector 79292008 op 0x0:(READ) flags 0x80700 phys_se=
g 1 prio class 2
nvme nvme0: 16/0/0 default/read/poll queues

SMART passed with zero media and data integrity errors and zero NVMe
error-log entries. The short and extended NVMe self-tests completed
without error. A read-only Btrfs scrub checked 96.10 GiB with no errors.

I haven't found a reliable reproducer or tested with APST disabled.
Would any additional controller logs or kernel traces help if it
happens again?

Thanks

