Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B80606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 16:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=avFWZ4pZ;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CgixIiyl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=32G8Q9gwVfdgNLtKRC3HnAxiZ8SZaQ/phSKuPL1OkG4=; b=avFWZ4pZO6MNI6
	ubpGhSsXqstPSqkf01b2CfY4UfgGFY5IaZlnFs2cnUa8hP4FF+N78mdWnk2BdGAkQwogTjBxkSHuX
	ygFwSyAdigVXKXR6gh6Md4imS/axwlWPs8fBLbaZZ+D80PMJSprDl/81XnUpkBHbGweP0T+YvTzW/
	Q2U3JWxui1BWxYJDJtzT3gJL84xWnA3dKXDI6DpBSxKJmQ5RwVkHXOxAGXSG3n/ssAueUtMOYVciF
	eZ1Kn7OQLzV0sIjVqs2xdxs1YKxmyRipfXW/MTM08InJjX6louxAiafszydLtKT23Jfhtq+LDb2fp
	gU3mbH8kTsnatMG8ZT7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeati-0000000396n-1f90;
	Fri, 18 Dec 2026 16:33:34 +0000
Received: from mail-oa1-x2a.google.com ([2001:4860:4864:20::2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeatg-0000000396G-0hIE
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 16:33:33 +0000
Received: by mail-oa1-x2a.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so1232398fac.3
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 08:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797611611; x=1798216411; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=32G8Q9gwVfdgNLtKRC3HnAxiZ8SZaQ/phSKuPL1OkG4=;
        b=CgixIiylyUhqpiBgoTkLLQmcV0JFyWJzTbCly3n851qj0baZAT9ICmIrZcuBVEo3tE
         dPDGT+E/Pfxe6PUSUW2QSPwY18VBeMNlV6wEcbCARcObYNtULdgP17W9xGDbdX8iN5vv
         FoNx40btabKgkgD0/TRcsEpdH670ZLUykNmJTk6c7ovDqIuVuNnGFBU+aHcVx8ldSua7
         NRFDPhaQ3rhAHmTj08Hiyo1k+TL3QgFe+IUtkH5mxTl/nO4JrKgrWRxpQPqX3DLgbhwp
         OiU1BYQlBURUEMETUPqPWP7bq4FLl+bFdZPUsvdgEJ8H7S+qkaqtaZe6dPGf7a7G0wCu
         umJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611611; x=1798216411;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=32G8Q9gwVfdgNLtKRC3HnAxiZ8SZaQ/phSKuPL1OkG4=;
        b=k3YdcnJja29Nq5gBpqWkNhir+zKyd7dMyoBJ0YoA6pS5XgqTx977qbYLo+p98S5KP+
         DHnWD+a+bFn2g9AaXx7PnLwtKoHOjvj/f84g7/3kTyeZiExgQmiLt0bHCvZyLn5qM7uW
         Z3tTDm49aLqu1c4nOuH9CKwmT+9ZA6FuBVEb3tOtpgDuV64BJoTEZeiqnHALF2SnBYYn
         aIeXKq5w/xDDzxuG/5/T5NAri+sWBZO8LTaPJCENNtm3ZpoQrt2vhjhxHuxOgaU44d/W
         p5oewkBOxxWjaHr/y63VjHZnr+dQOlvVhiw5/71oXFLIJoiLmSJZP3UcJRdfSMQ7OZRg
         855Q==
X-Forwarded-Encrypted: i=1; AL+hErGQb+22ssfwNcaz/Uoj5+BxlIKiT1Dy5ddUjjLS9dWE51rcHXjst766hsr09O/WgFRFPdIXlizgfaq+@lists.infradead.org
X-Gm-Message-State: AB4q+uE59gvFyv16M40oraGiNjwBWjBhm2bu67iumreLPD3/ZnTU5vwn
	iVKPTvMzqo2nWJCMH6ztyhVvZgjzts4c8pDEbJ6o7KswC/W11uh45FhgRkKyjWMRcZi6TlLcmDa
	HYngEU4Y=
X-Gm-Gg: AZFdTZf7sZ3XDN/Mi27z+RK011iLwiIhGoHEteEg6sI/8ghUonPKOsmOqmWvSX3/G6z
	wJGxFHxfUD+xjRRymvR7FR9aEFTqFtIKG7ZOePW95BFUH8G3/WpCEobst+Yr3kh7VP0iAMuZdhC
	cAx4n5zEsgaV37lzqpelzQtdCfrdyWBhs1PRQxthhu+yjH3RxOY6hU9fUnBvxIp7chkLRcCopre
	RERgqEyrFsWEuDyxLjgy1/010WjoxwYfG8sW679e7204ws51flLjLqY2iuYdGviAFvofLafNK6b
	GJJ9cVgfLO9ro+MEs+YD8xwZSUvrIvO7SPnnEKBmyIvPLEj/1dINHMsSPMwml/znnDgLsRrr31m
	OFHUjDFoZyBLEXXFc18lKO92/d+TveWswdVVvWKx2sBVoDvZydQJk2k2Nz7Ach/ujnvkyvHCsfW
	cgk6FUl5nAQLxWZs5md8y64PAi3WYJRJt5ao0k2+79FE5j1utKlL2U/YLMG8scN6FObhSmgoXar
	66Hytq7xmJNc1jcNjWOIdmOgqa+xFqmWqAsf1I3q0Fxt8TlWGnhT8F/SwMNYYi5xLz0ZDr8t2en
	55PNL/Vc/ghfhJZfvvb+cIpk2qbk6hOHlAofDSKu+2Fa7bkZkt8Dk4qSXmf7ROMGtUWFxPfZzWE
	FknoKki2aykINtsOiy47RdnoKyJwMIQT22LxwgjfKanF7R1FTeApYlulwdh/+hACpHamC
X-Received: by 2002:a05:6870:7990:b0:4d0:db26:a34f with SMTP id 586e51a60fabf-50c9016e1dbmr4685743fac.59.1797611610988;
        Fri, 18 Dec 2026 08:33:30 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1810asm10654980fac.5.2026.12.18.08.33.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:33:30 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Keith Busch <kbusch@kernel.org>
Cc: hch@lst.de, linux-nvme@lists.infradead.org
In-Reply-To: <ayVcM_zmTtAZA6iN@kbusch-mbp>
References: <ayVcM_zmTtAZA6iN@kbusch-mbp>
Subject: Re: [GIT PULL] nvme updates for Linux 7.5 (part 2)
Message-Id: <179761161013.43476.14907683756640064981.b4-ty@b4>
Date: Fri, 18 Dec 2026 09:33:30 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_083332_293027_4CB11B13 
X-CRM114-Status: UNSURE (   9.63  )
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 09:15:47 -0700, Keith Busch wrote:
> I'm taking some time off for the holidays starting next week so just
> wanted to get the current batch sent out early. There will be at least
> one more pull request during the merge window to pick up some staged
> patches that need to wait on a rebase for dependencies in 7.4 upstream.
> 
> The following changes since commit 107866d58005cc114a17d67e10131c1ca3461479:

Merged into for-7.5/block, thanks!

merge commit: 1147c483c1157c512365e1c9c4b6fe248589a29e

Best regards,
-- 
Jens Axboe




