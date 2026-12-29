Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FCA606A682
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 11:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1zJ65Hpr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RmGhfd6G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q9MJiK+LdfWKss1kGtvWP4YldgMQd/cT3m0y8C4vF2I=; b=1zJ65Hprb41NrpQS34h4IS6+59
	Yz8IGYaqJ0qhdrGt/0lgLD6BiRGJWY2rBAMCK7v6bGx+HPLhPK/B/iZVoU+2481Hz52HpnVwqcSL3
	9D37OvyqeK5MeADtjrEyo2sNEX6Hf8yPLZL1FNlLeQ3DERFDUoaRsXOT3TCMpKG6X1Bak8K0EnvC8
	e3oilTh6BlYJjbrmumcDIZBILbyXHhVQklwY7vSvLP2GYuTjh6wuVpJnY0k8HA+fwtyRpiBASxcSU
	xFefGc3DDBFn02zV9xGn6BDicnRr7AWLPwKRq1O9L3Cbv+WXxdbZ7gYu+rRwn8bGnT7gvOU5LuxNP
	JUr/BZlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVQO-00000003qwX-1qIZ;
	Tue, 29 Dec 2026 11:31:28 +0000
Received: from mail-qv1-xf29.google.com ([2607:f8b0:4864:20::f29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVQM-00000003qwB-01BA
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 11:31:27 +0000
Received: by mail-qv1-xf29.google.com with SMTP id 6a1803df08f44-924912b2c25so54029366d6.2
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 03:31:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798543884; cv=none;
        d=google.com; s=arc-20260327;
        b=MPrPvf8oG+lhPw5MD1hh3r4zOWhG50Gbx602ctL4eq8KLQJMG61ejNUEJD6Am7HOyT
         yqUB8C+VUUD20UGxdshRu0uHSvOm/mpaFgwDjofAFaca9Owt3os+bpe5FcmHJhkJc+1c
         r7oXDh6VbbmDZqSMChpUqbbWCzY5SOZ8pcIF1A+He9Rsyheqd/I2ylrrg6mpUM31O2dB
         /1GVoTXpeYSx1O6idwaJW/Ssd9z6+6PbA3I32C47VfLGnXjm30E0fuP7PY+NlCRmjOVZ
         AWQW+qhsp0ZjNZAMhQWzG7+gsfQogtS1acLploIYTg2fWyI27w38HbVrI2o5FNx/X6Qe
         owZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Q9MJiK+LdfWKss1kGtvWP4YldgMQd/cT3m0y8C4vF2I=;
        fh=MZDHKVjBbobf6peNgwDx9SNVASrjorxPNSQiWH0PlQ8=;
        b=ZW02WQjzXfYupaAEhmXkZoqsJIVrbEJWY6rqgczkHBkUrOSxcZYsMLJlqHAVx5uPLy
         zMBnxwzPCHTbCFpUrsLb2C4ZkXGpZPmHff8xGkDvSXDfw31YrmANRStJQZyYbFyFSop5
         JuyZqq/W9WcdT2pzqUMHqbhjReFxFLL2aLWYk63+jgaj3a1UIgUyi6qAJ1Q3CdL7l8qN
         jlnNDzdVisFmhTup7zdQw3ZyWpbC1pviYgcxbL7xAj1DlKjIT6kRKJr90XdDrAVLMokd
         tMLMWrvdPI3aAPm8jMkuKkub2RiIFtAfZg2+DPVeUbyR9pY7h3Cz9eakxmP930hXA7TG
         z42g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798543884; x=1799148684; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q9MJiK+LdfWKss1kGtvWP4YldgMQd/cT3m0y8C4vF2I=;
        b=RmGhfd6GQuo/768V496PekAIDUncDJYpPq+P3PoGFJMZ8P8p+drb5myoTHNNe6CSix
         BHN9M7pG67VeIYCfKId4+eR9S0LtFPtW+LW1TVd9WZgSkdhDF8achTobwDQkLGF1CeKR
         BV7nFNC3KOVs//ML4LtGovuKm28XpdfIqBQLjl3bBf+wYOMD1r4JoTtOsvGIdmP4OyFc
         5lpkC2rohQ+SaLXw48wP9f+QpEcVum8vexYCAfmil3iJSRjik+VQoL4Q8D4aXMiGhiAI
         POen+E4WJ2nY2O76KQf9UtBypyAQERhTn/h3G+K0E9ujHdZIQf6FeF1XIsCD4ZncLRvC
         Q8yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543884; x=1799148684;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q9MJiK+LdfWKss1kGtvWP4YldgMQd/cT3m0y8C4vF2I=;
        b=wE79AwebDRqRyFm0sV4x4gSrQGbsvRIA2OKc9yaIsOo3xunDbQLtBo8w2aEnnzc3M/
         M3MKpq+PUT3lquSl7EfD/REGAhw6iEHqzmapl1XtRmJ8+rNrhnVbMo0PwHk2IWpPCckB
         s7yrnyWnl5KiiW0zHmrHU/iP6cHf1Dk5vAM8DT5HeeycIyIKw9XrQ/MXn4TIBub1x8IG
         aHpOPPh/oe31tb4W2JxzLYiGO9Wff+LCbAr/b5j+dpVBHM0pR5294ahyUSlnlE3E9qrZ
         5FsDYTw+R0cKa9qYXzMEviJ/EFdwOPSjY/zN1PSFfIivRr0iLaZ0ba79uwTeFQImD2RU
         BRjQ==
X-Gm-Message-State: AB4q+uEVoVNx+qMlvZSNIkQGMBvK/wFJftRI5YteObqgl3RuL1dNrYrU
	CM8bTkrIzdEofntjYYi0VcN9MZ5fggZZj/1IP7npUasPaXG5g6IpNKvEleRfcNcpkkH6IR7rd69
	fprbVY96i/9n+YhY0TDFRjYZMKpo7Whw=
X-Gm-Gg: AZFdTZeVA9Hz5qnm6FyzGK3RCbI+MAdky4CnOb/gDKXeHuMlAwK0S5T7uqCAy3yO9Ez
	xk6VE2C30ErukrNd56IT6VlSLLTGKssFFpDfo9GZMc/oiDHWvoL03KhTDhcnfH9dbSui5b/lJEd
	Ryd3eiM00CCrk3ZDIFHSEOR9/XumVmPi7FOYdsyYkYz/BwAAwtR2bZyrOw/satnyVwxZQ6gJuAt
	sb9gNN6rhjnuc9UrIL9VIMAiZPm7VqkizNuIYvJXQSaHIpwkjMsRM+3k+iK8ITpR1E8gI7cm8II
	0VC7Ca+lIWBTVEACzM48gRk5NitcEUstX4NFeR4sK5LTdFoOBfWU+4q3LoHWlWvWHjl1BwuiHE6
	rlIB0albal+axMm7QtiMOEWxzooJuBBZEWPCeHYZFM+/kt1g5Jtk7GY3LXXgH44r3IhauAz436G
	bFsnt9h7GLkN5UOheA6e+KNBShjVU0J6jInYfBzXlD6qeA3AUng7HRh6HiBMN7gB8EgswBQOR4d
	VXwp5J2FTGGFaiEh/n9iF/or3WDyy/Xdo/qLLOgCXFCbg==
X-Received: by 2002:a05:6214:27cb:b0:926:4d95:e3c9 with SMTP id
 6a1803df08f44-9264d95e494mr405656956d6.14.1798543884540; Tue, 29 Dec 2026
 03:31:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226181229.28775-1-soumyadipsaha1990@gmail.com> <sashiko-outbox-289160@kernel.org>
In-Reply-To: <sashiko-outbox-289160@kernel.org>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Tue, 29 Dec 2026 17:01:01 +0530
X-Gm-Features: Aa3M54q-f6x0HcSS98v0PBnhWjAN-ISnD518eAUWQPZ3FPhJzX2c10G0x8aGQdk
Message-ID: <CAF+NdqH-+p+KOmvFu7wjHW4YQrg2ggakYD_d3DSnTniXoEmDug@mail.gmail.com>
Subject: Re: [PATCH] nvmet-fcloop: fix use-after-free when an abort races with
 a data copy
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org, nareshgottumukkala83@gmail.com, 
	paul.ely@broadcom.com, hch@lst.de, sagi@grimberg.me, kch@nvidia.com, 
	wagi@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_033126_072450_8B1288FE 
X-CRM114-Status: UNSURE (   9.01  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Can both wake_up(&tfcp_req->active_wait) calls be skipped on normal
> I/Os?

Yes, that would be safe: the waiter adds itself to the queue under
reqlock, and both wakeups run under reqlock too, so waitqueue_active()
cannot miss it.

But fcloop is only a test driver, and the wait queue is per request, so
its lock is normally uncontended. I would rather keep the plain
wake_up(), as it is simpler. If the maintainers prefer the check, I will
add it in a v2.

Thanks,
Soumyadip

