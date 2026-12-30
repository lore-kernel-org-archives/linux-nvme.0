Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2634C606A686
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 18:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A4zrjK6f;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=Dkl+CBwD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4zQBzaY1D5gfAw7Wv0R6UaBG+XYrSixQZE1dXaM7OQY=; b=A4zrjK6flWkW9I
	Nw1lErIPtGBAUHvGGn70mmcmM+SF0gKMyaYpvLV+DlrOxjaMDFoVz6r89H65GV9q3GfurvU/I949V
	wAOzv8WuEStrE1jiYYvavljM0IQv2+aSTeEauHR0CYqVuVHi2ya3vJ5Gtg1yyaaPZ/YKj4k3oa5Te
	YkKTQXkf0ZgFFEcxT4e8by0lS3egpOCgQ1MVcBKrATGMv9lkBs/89NTExdS6SBNKWJUPWlcRNw3sm
	XSP+EEOTZ0XgSq/unwz3B4MBjhoPUGRLR6esaEo4xFFISMJnaH3ITbuwpx8cBgU6gyCcXEdGWxJM7
	vz6zmcOWuSVIiM/PuKCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiyFL-00000006D4o-1yjl;
	Wed, 30 Dec 2026 18:17:59 +0000
Received: from mailout-l3b-97.contactoffice.com ([212.3.242.97])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiyFH-00000006D4L-0zLO
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 18:17:56 +0000
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id 1EF7783C;
	Wed, 30 Dec 2026 19:17:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1798654668;
	s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com;
	h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From;
	bh=4zQBzaY1D5gfAw7Wv0R6UaBG+XYrSixQZE1dXaM7OQY=;
	b=Dkl+CBwDu6P3OxmlD+rBYTujkqudWRiKNuCTFoD/sKbGTLk/F5Go1kIRausE/hr3
	p0skpO9SNBopdtGmW51KH165T/Vm+N4ltjlicI6D5lJtkx47K1GvoMpYhPh/+QaHZre
	nEfC8Omg3NrmTa4rCxG4uXyvOjsb7k+oiFkzERgoySmdYZPI6FQZBjhb4hYYPn7yE12
	0SXd6CfF8JvZ7DqGl3AIFZyMG9ZVy6KOHxMSumksWrpGXBBnn4sw3ofyMXhy4bJumxg
	kJc6tbfzJDkekI0DPNVWOZStNap2Ylp1G3uR9jPRXNvqtR+x/8JdIEst7U/XYsx224D
	gJftfKRaiw==
Received: by smtp.mailfence.com with ESMTPSA ; Wed, 30 Dec 2026 19:17:46 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Keith Busch <kbusch@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	linux-nvme@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV3 (2646:5025)
Date: Wed, 30 Dec 2026 19:17:48 +0100 (CET)
Message-ID: <20261230181735.217162-1-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <azU-cEW-5RJ8btLm@kbusch-mbp>
References: <20261230033352.10149-1-brianwitte@mailfence.com> <azU-cEW-5RJ8btLm@kbusch-mbp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CO-INDEX: IrN9jhlpLRfW+G2Nk9wZKakTo+PTW25BhvlppH9Fx+c=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_101755_460057_A33F75C8 
X-CRM114-Status: GOOD (  13.96  )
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 10:25:04AM -0700, Keith Busch wrote:
> Duplicate of this posting:
>
> https://lore.kernel.org/linux-nvme/20261228161632.188571-4-ptr1337@cachyos.org/

That one is 2646:5028; this patch adds 2646:5025 (TC2201 controller).
Kingston ships multiple controllers under the same "NV3" name, which
doesn't help on top of the flood of these quirks lately.

> But is there any chance anyone is reporting this protocol breakage to
> the vendor? I think they really ought to know their devices are not
> compliant as this is not just Linux problem at that point.

I just filed a ticket with Kingston support for SNV3S2000G (2646:5025,
firmware P3BR0A27) detailing the DMA read past the end of a 4 KiB PRP
list page and asking to escalate it to firmware engineering. Fingers
crossed it makes it past the "please upload a photo of your receipt"
layer.

Brian

