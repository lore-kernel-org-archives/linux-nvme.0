Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48580606A325
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 17:10:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cC9L4pMj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmIUzLBZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vAffCLgT8csX4SMCfdM/b4PWBs+MWn4rUx+d5MvxQ1s=; b=cC9L4pMj8yphGXpcvIlm4N2YWe
	t6A3cCRbg/ANy31IkjtOuy+c4Fj1S6yBhX9EM8hsJx/8PfrvPjJzsnMJYIAfjJ+ep4YjOgQ3EaHje
	Jk8nsBUJ3l/k4ydr+RhKfa5ggQS8s7Q93kazRDV9XPormYYUbyQpCdCcHYNvPLgwIQQwAAjucGlkn
	HlzeQAm/gk6vPxHDuhLM30ETrJNeBb2CSLMF6WmHFngGO7+2lS3SN5+RAecSXySI6VcI0IRDWf+NW
	xFoKuN1ZnjARPlehlXVGYNzVrHPtPswPoC85AxHi+cY9/9TaXLyhYDuu5NSAzoJiE5S5g8Qw66IR+
	DZfWqmhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4tc-00000005MaX-1imE;
	Mon, 30 Nov 2026 17:10:32 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4ta-00000005MZw-0DO3
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 17:10:31 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c51d158acc6so530829966b.0
        for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 09:10:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796058627; cv=none;
        d=google.com; s=arc-20260327;
        b=aIATsXeX5EmBgjbj1RAeuASJZcSaK6+jDS0bUprBtqkeYqBUb0OCVvv3SE6+kza8gH
         bKkpAJD7m81jw3bUAgJidBKFpXggyhPrKsaBEfzCVIbnqbPABOprred8EnjQgC6n8Vd5
         KDgFYMJbzU6Scse4ObmAyaRslp3bqCFjqQUV0CvyOApgCly9xdIVsO4kR00vTPmhdl/Z
         7Pheop8UoTnd1Wnc1p24xQoUSL/yzC23Mw6jqc75q4T9bgPBW4elMo8KRNCgqntHbL4j
         Ah+TkNci1kukQE04Ty32An0kFZkG91OfClblknRnQPE4peIi2rgHZG2w5VC+sKFiQqa/
         sXgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vAffCLgT8csX4SMCfdM/b4PWBs+MWn4rUx+d5MvxQ1s=;
        fh=ergTMNMXajALim4+oTigrwmzsSypG82qG0S23EvmSkU=;
        b=VbFn3TKz/OnOZi0K28zvbvdt3YTcHiZroTQ1DBAQlmQUuehwSYa5q5Kxtr5q7/BFkZ
         fvMFHsDi3NrTPdbyVVcMhJ3rGajXPVf+22kc7nvVx+75OAd5ScVvJdqZ2n78J3peyOZq
         WD/SfPUW/PLrcf2Y1JzWBpfYcBJrukGthLI53CDFHTvfOUSRPF65czM9LgAXeNIYPwIp
         rb9ce0yZAfhfLn5itve6KAVUkjawqm9ED0kd9T+bfCcIVtR280knBv7Z94qy0/ijbKCb
         +n1EXr6xq2SZVNYyRDkbFOg+4+zCec25uEI5mb+i3nUOIWdH9Oxl/vh/dedPMVTM1DJi
         sPoA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058627; x=1796663427; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vAffCLgT8csX4SMCfdM/b4PWBs+MWn4rUx+d5MvxQ1s=;
        b=vmIUzLBZUcSr6jCIMR12qyOFjN96YRFdMmMgwZfs68yEPaZopMNMlUys3UiMLm3r/e
         ZDJ4YayX9G0HUFDk6rwWvXOdADNAJPX9i7VMuVyWloEavsAcgNP5n82JBRFlJZqTElel
         PKfK8YQPAwhsR6IU3pLU/Ubvb1JMZrLa1Me9T4zD6V8XZEdsP7G4BzqrsVG8+Fnemy0s
         VC9+Rg+s6WVPZoslIkWm8CQHQl97WYCQNGH6osyYkjlNqqsvbllYQ0+f6gbeZ9XJWTOi
         VgGTieK2AsqmGCFMN8gPOD6y7XhStRtAq5AR7qNo6LUApa/EZI2JwpTNvkA4pI0CzTz2
         hj4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058627; x=1796663427;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vAffCLgT8csX4SMCfdM/b4PWBs+MWn4rUx+d5MvxQ1s=;
        b=jsG8d+GK6hAH7UeTmxjBqN4CnJ8GpFdpfArK/2IVKw2fY9clLM6zOjHauwTY0YxsTa
         zaZd3sLlKqbRdtbqyoZp16rbaxNDCb0Y6CUxVROqosRe6lFuvg86Rpgew6Ew1QxrkbGb
         G8Tzmsta0PrTipBqGSgqlu98ZbqYZXpplKJFM0bMpmS3wal8NyexplPPI8qInfeNR3zd
         Ai4zIky6x2kc2YaQ72F+LBRGjtOuDFeOXsTViEcvAypFGCoGdKvTUoNkxWl3o6IEjWsA
         Ud99GMIFSZcMWsfsAhT+LwdpnTvQ4UAlkPZY9TBSfI4BOJGkciReRbmlaTZNCVloO1ew
         zvwQ==
X-Forwarded-Encrypted: i=1; AL+hErHM8mwq2BLHRZfvQJXdJO0rzPcK5fychslI8C2hoxBZyoaQdQBe0SciG6CFKk1sJWnTBcU4lWc0Wpwb@lists.infradead.org
X-Gm-Message-State: APuU4Z/9TvAKDSNYP0ZXvi5vUtK4r4NtkJR0fXYnBCQmXzobpgFL3CAo
	JQDWjZ6OpDtFJ7h80TXXgn2MiZUNE1Zd18TZtuIsbsne0nG7JH1X2fSuZmVi3rFMpVUL8w2hloC
	TVE9sSXhzZ9g68Dm+a6y1a5dTJhRxnCM=
X-Gm-Gg: AZFdTZfEYJlJ58MRFU4B6TTKkcIoCiHU+RaE7GZml+1SYRBT+Tn3YLWcZhEEblmlQIQ
	oLAsaVDK9VtIIp9LpxtmYuaqLCsXKIR1qLIPqEOMDUyvbwx3m+3aQyYFI18zfOAQvC2nDikPYMU
	D5V5pULUSmF97TuX3yadg+YgiUJN6bY9kyK1Yp7EIicA/lJO+VRTxI+VuKSiQE4ZgzTJv7dOea3
	X4CP5+lbfckUSZaXVksL/pCcWP5pddoIzx0jYrPzhOf3nbXUaYLYhAC5eWNIvgfJEOOhItlKASf
	QRgIG+O7WF5tJFX5UkI+pl18sCaNw4PzAaRw8yLrDcCJqOmtnd6Ah2is/S0G1NlfoZWCRubnpHI
	pEl4kF1jskAFlJfH5jN1Sh7MFku+2QVKi8W/MD8NCIepXkG5nN6jyOyzKVoRTes30VPAzw+HE
X-Received: by 2002:a17:906:9555:b0:c50:52b5:e17 with SMTP id
 a640c23a62f3a-c513a5e1d53mr2339090366b.13.1796058626784; Mon, 30 Nov 2026
 09:10:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261016141208.2641974-1-e.velu@criteo.com> <atJXYHJa4jkUWJmP@kbusch-mbp>
 <CAL2Jzuz1qFwLSA=iivp5qLCTL6-4rvKmvFzJbOQzjPu6j_7Y2A@mail.gmail.com>
 <atJeazM_rJ0uj3vt@kbusch-mbp> <CAL2Jzux8v6zCxfcdd=MY5n0zQMVSa-_8Lki9z-fz7bFShNf7vw@mail.gmail.com>
 <atJk_2FmzjUZYO_Z@kbusch-mbp> <f665dc3e-fc5c-4352-8e41-a46b7ae97946@criteo.com>
 <CAL2JzuwuZp0gg1D7wSn7cdgpnhotnuLP6YpPd-SrdVyqhkeiJw@mail.gmail.com>
 <atqZmctbU0siYmVX@kbusch-mbp> <7fec6534-9e57-4041-8699-72c5950c7e2a@criteo.com>
 <auId5RuBhMFGirJ1@kbusch-mbp>
In-Reply-To: <auId5RuBhMFGirJ1@kbusch-mbp>
From: Erwan Velu <erwanaliasr1@gmail.com>
Date: Mon, 30 Nov 2026 18:10:14 +0100
X-Gm-Features: Aa3M54pIf5DqfLV1YTMHGCmwZWrjIleOVQteLiYEgN5ZWYw_z28NHGQloXa1u1M
Message-ID: <CAL2JzuzOWqTmNbvk_0NLNPBrTHVN51tXeZX=ktPKLbBbyPrgLg@mail.gmail.com>
Subject: Re: [PATCH] nvme: honor the volatile write cache enable state
To: Keith Busch <kbusch@kernel.org>
Cc: Erwan Velu <e.velu@criteo.com>, linux-nvme@lists.infradead.org, axboe@kernel.dk, 
	hch@lst.de, sagi@grimberg.me, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_091030_138754_E7ADD558 
X-CRM114-Status: GOOD (  13.09  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[...]
> There's just a gap with the multipath head: if you start up with WCE
> cleared, then turn it on, the head isn't updated to indicate flush
> limits. Let's get that fixed, then I'll queue this up.
Hi Keith,

Back to this, I'll work on a v2.

Before I do, I want to be sure I fix the right gap. With a single
controller, my understanding is that the head does pick up the change:
the Set Features triggers a rescan that we wait for, nvme_update_ns_info()
commits BLK_FEAT_WRITE_CACHE | BLK_FEAT_FUA on the path, then stacks it
on the head with queue_limits_stack_bdev(), and blk_stack_limits()
inherits both flags through BLK_FEAT_INHERIT_MASK.

The gap I can see is with several controllers in the subsystem: the
Set Features only refreshes the controller it was sent to. The other
controllers keep WCE cleared, so their paths stay write-through. The head
is write-back, but a flush or FUA write routed through one of those
paths has REQ_PREFLUSH/REQ_FUA stripped by submit_bio_noacct(), so it
never reaches the device.

There is also the opposite direction: since stacking only ORs the
inherited features, once the head is write-back it stays write-back
after WCE is cleared. It is harmless for data integrity, but the head
keeps reporting a write-back cache.

Is the multi-controller case what you had in mind? If so, for v2 I plan
to refresh the WCE state and rescan every controller of the subsystem
after a successful Set Features, waiting for the rescans when the cache
gets enabled. Should I also recompute the head write cache features from
all the paths, so that clearing WCE is reflected on the head as well?

I'd like to be sure I understand your point before going further.
Erwan,

