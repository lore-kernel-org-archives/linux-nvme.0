Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F110606A31F
	for <linux-nvme@archiver.kernel.org>; Fri,  1 Jan 2027 20:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZpceO2SN;
	dkim=pass (2048-bit key) header.d=dancol.org header.i=@dancol.org header.a=rsa-sha256 header.s=x header.b=VBFsigu6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rirR+NqkAiLX+Xj0wRLNJuZwUOT63bDRazqKHZLGuqw=; b=ZpceO2SN+h7PKLcVMHjVHXRpjn
	vZkCWDHyUnfXgQaUCfitTU6PTkHAo95bVdePiVoebjGL1+6nTPQHD1GbupyBd0eYMZn/IogZQLShO
	ki9yyJCXxB8o0R9ZbiKO8f2TyugwnqnXPc2/tnNdolKvbbD8JFOcR1awN+cejeEnQJDzRQapA1Ir9
	rCmUU0ufGzHk7gHV5QhI2Oi06MwQ6NVqQLfXEVcnz/H/38Z3YiztwGXySJgbvaAcyydrHrVo25CWa
	8+K5hJUTJRQ9pCzkNcaR+9k/UQ2i2vnzTxw8kQjbcVjQ85F1plRcHNEcYlrJE3MLC+ulO68jt/JKw
	TDhNoBNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjj6Z-00000001rUG-2AmF;
	Fri, 01 Jan 2027 20:20:03 +0000
Received: from dancol.org ([2600:3c01:e000:3d8::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjj6X-00000001rTS-1WWT
	for linux-nvme@lists.infradead.org;
	Fri, 01 Jan 2027 20:20:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=dancol.org;
	s=x; h=Content-Type:MIME-Version:Message-ID:Date:Subject:To:From;
	bh=rirR+NqkAiLX+Xj0wRLNJuZwUOT63bDRazqKHZLGuqw=; b=VBFsigu6O0UyuvOg/s9h4MXyVh
	CvB+nAY/65Pp2uOGwymyJn8BOmKupy8JFZrxkvhIzYesdspRu1DcxLjHf7p0d1V1XtLtfTopHeFRn
	HZ+pR91iCh1jHp67hwDQE01RRBxh5+zi26UoJn8rHw5YXLM0oLY8frHQSsB0S0oFEPtmgvOdb0XDL
	GGGY/Iuz0gPrZzdhbhIhNtXlOs8YKQ6iVQ1CxnpuHW88XSf9uiv7O3mqtvAG51iwvWHz0RJ8SBp+s
	tASZ3yvN/wAGQhbw1OGiAtnhY48u+WkoHnh8E5rU3HI78bEzqoeASr3YwY5xFXxdnekctbNFsntRc
	j+a1sDug==;
Received: from [2603:900b:c400:2d50:fb90:16d:7c2e:15e4] (port=44410 helo=localhost)
	by dancol.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <dancol@dancol.org>)
	id 1xjj6T-00000000G9x-38rp;
	Fri, 01 Jan 2027 15:19:58 -0500
From: Daniel Colascione <dancol@dancol.org>
To: linux-nvme@lists.infradead.org, iommu@lists.linux.dev
Subject: nvme-pci: why are maximum external NVMe transfers so small?
User-Agent: mu4e 1.14.1; emacs 32.0.50
Date: Fri, 01 Jan 2027 15:19:55 -0500
Message-ID: <87jykn3mvo.fsf@dancol.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_122001_407554_6A95A86F 
X-CRM114-Status: UNSURE (   3.06  )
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Why do we limit external NVMe request sizes to worst-case SWIOTLB limits
(something like 256KB) when 1) lots of transfers are page-aligned and so
don't need bounce buffers (we could just bounce head and tail in the
unaligned case?), and 2) we can scatter-gather anyway, in theory
decoupling the maximum segment size from maximum overall transfer size?

I checked nvme-next.

