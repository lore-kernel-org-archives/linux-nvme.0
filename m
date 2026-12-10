Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D3A606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 22:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eNrlZvOf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3p4LTyr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IL9w7vtzh3vFNHjeKCxjyfIzghdyDzq7L8ezBNW3Z/o=; b=eNrlZvOfmxCe8J
	tNilSuPtm7O5nuyDgeSFT2aWRgfOsVs3vEztoFI24fPbi7+UKk/cS3jATX3FIeLrZz0oCrB3qGvTa
	g+8hKIzaGjAgG1V6nAVl/h6RdCFeovBYUiEMBYd+GlRt70m+kROTarzduzu0IZuhfPFz47L8d+PPD
	D6quIwq6cWKDFc2bOUZuWcmxWGveGRErABKRDrsXhO2TwF9K1fHcbAPi/cHu2zB2vGrCjUE5iO2Je
	/6AO1w1xid2VJUagcQDgtYLMrzhE2/yHduPTHPTg9+6EBkQfO5NivTzeVUe/BRsfK3RFFhqM8uviW
	EKbAWnwy86QWzZurswcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbmcB-0000000GmDr-0cYR;
	Thu, 10 Dec 2026 22:27:51 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbmcA-0000000GmDi-1dL8
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 22:27:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8A92361E0E
	for <linux-nvme@lists.infradead.org>; Thu, 10 Dec 2026 22:27:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29C021F0092B;
	Thu, 10 Dec 2026 22:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941669;
	bh=IL9w7vtzh3vFNHjeKCxjyfIzghdyDzq7L8ezBNW3Z/o=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=O3p4LTyr58H7g5rYcLIHwdGkIxuMapwItU+8KeXFfOlPzKfmwOmwPYj0nABPk8Ujh
	 B4F8bdlAZrcTPigzQIxs71Q14Y5TNGDNw1Tm9lcby12qzdhh83420AGOro8sSqbV5Y
	 sPp7aVkFvjDcB4puI6mg605CHG6xDbeoaULF683ELv73NkjGtJca0kMP2bhgyfSOeH
	 C0kxGFPTuxshZ2pGHfpnd/oKQa79NK9Gmgm4/jtY9X4D5G/MmHX7zoqInLNKnm8aK3
	 mpS1A3NwJGeRZBaRVV4E/Hrjxhrn2FlVd9DyeDE8roYyXMu7doJlun8LMXlwKW3WLH
	 CC5YER81JFnig==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 97627780043;
	Thu, 10 Dec 2026 17:27:48 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 17:27:48 -0500
X-ME-Sender: <xms:ZCcba-Rr37iIzw_xx7CGj0lVKmUS835CwCTuX0GJcABw1ihSJMkd_w>
    <xme:ZCcba-mbznt7DIiapNQ92JqU4RHAI0XYTzbegnNAT0_tYp9qW2zNszVBV11j2EbCU
    dLmLWiYcLdRAdRzHWOyyDgua70zPnkwILidiCcCwW1O4VC6B8EYyzsj>
X-ME-Proxy-Cause: dmFkZTGjqqz4WvV09mSQi/hEIANbVFQ0ZiY6Hl8xsMTMKZ4N7AvZS8wFgZWvSePMt03KpH
    gODwTHBbFV42TrUrkEGm4d2Qqjg6E33u0bG65SM8OGl40FcKAQ1BM60ET7vKk5kVVhMNbX
    HZFwSB+ZmAY4k+0IgQSsklh2QL7ltEQbGUcv6aScIICy8Jg9HTqtgl07+7+/47gq4lNMBl
    Yps+2E6x7auYemduLyl1474G1UK10p4O28DLjwsQ0oqqarpoVNQoQxBBN36V9mJkn++/kY
    nlWq+Tt2UBPab6Ib55Ncq6KmkLpMLoKWFmUkRLZyd/5maHfxJ6nB0iHZYkEID34fsEnVrh
    auPj/X2w9l1vZcq+MD3jWv0gTUjszoeO6Iz+5TUYc2MMZwk5viC53i+GTm9o33OcjWqXl2
    9tBKoZGtBQ4vZHrF7Qkf3ZtKBQGPio2SxF+FiQwl9/YFRk2/V9bSW9P9YhW3ZYjn3lb1vE
    bThEDeuZ+PrTL4849JZZnplfb5SuEIij66Gvp16tiE2Oau2ZS3s0SsP7a/ACgDtZ72mYaA
    KMfT+1Tavt2e0xXn+nQkSHEyhznWcZTONcclX+ZqqDoIZIGmwcQw2eH2e7v2KnWDYDikKD
    MOe6wuTyuOlJlqDMzoNhQ6Ge2BfYRGNz02lyP1Plq4trXW+pXe8+x7n7yXxw
X-ME-Proxy: <xmx:ZCcba9kveQNbOtOPuwWwZpUfVFoyDRBZNKJLK3qKTiR7fB84Z0ticg>
    <xmx:ZCcba9JAOkMoBSlvlzMyUzlRiI_AmPJQmuPVgom4k2lDrIcyPpMVsA>
    <xmx:ZCcbayz4Nq_CHaNzuWvLxE4RWLU3ETTTMtJmeFmzHBIil74vnNK40Q>
    <xmx:ZCcba1sqwZ9YW05BCn1bCE0wXK7I3O2OFoz2qn8SFLmKdW36l0XSRA>
    <xmx:ZCcbaxvTrru1umEMU7cRoPSsLWMnYYTi-rx1S5tN-PqUw92451PN2a0A>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 66A94F60088; Thu, 10 Dec 2026 17:27:48 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 17:27:27 -0500
From: "Chris Mason" <mason@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Message-Id: <1796935697.1.48498.0@kernel.org>
In-Reply-To: <sashiko-outbox-261971@kernel.org>
References: <20261210192717.31744-1-mason@kernel.org>
 <20261210192717.31744-4-mason@kernel.org> <sashiko-outbox-261971@kernel.org>
Subject: Re: [PATCH 3/3] nvme-tcp: stop sending after a truncated PDU
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026, at 3:00 PM, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should both stores to queue->wr_enabled use WRITE_ONCE()?
>
> nvme_tcp_queue_rq() reads queue->wr_enabled locklessly with READ_ONCE(),
> while nvme_tcp_try_send() clears it under queue->send_mutex and
> nvme_tcp_start_queue() sets it during reconnect after
> nvme_tcp_error_recovery_work() has unquiesced the queues.

Both stores can race with that READ_ONCE(), but it looks like
WRITE_ONCE() wouldn't change what can happen.  The flag is one byte, and
nvme_tcp_try_send() checks it again under send_mutex.  At worst, a stale
read costs an I/O one retry.

I'll add them if the series needs a v2.

-chris

