Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CDC606A31D
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 23:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hNwZglE1;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=JC4/vVgb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:From:Cc:To:MIME-Version:Date:Message-ID:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Lm6pjvKw+vfa2w6UlofaRXxlcyGtcpdx18/Pp2HHbzo=; b=hNwZglE1JyP/hZ8CoPHJSlilZs
	eWtb55QVm7YTT/UsUXQ+ls3VBQF1KtVgPQ/+ASK4F/oByp7d6txzpPOcJgdZUUzpXFd4QsllbdAcv
	Ij5H7Lc4f1qNvqXW5Mf/nbYSdjmPZPLW4YChuC2opPGZTV+MlRkgmCM/SwBe9rnnXZCmJY6nZ+0eU
	38JtttBlgXtA81X/+DxiOzdX/9J2s8fwlT1zsWduVSfQsQwbmYE/uziH/jFZM0nsGHmnuVMOlpxqO
	Dc5a+RkeGLU2+tCs8f0BF8+UMswmwwdp/GAHNZdjkgyNDdjAQtzIfYOYxAMy274r1aJl0olDxWpw6
	ghasudaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbts-0000000Bpbd-1zgu;
	Tue, 15 Dec 2026 23:25:40 +0000
Received: from 011.lax.mailroute.net ([199.89.1.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbtq-0000000BpbG-0MTX
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 23:25:39 +0000
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jptSv6FZLz1XLX6n;
	Tue, 15 Dec 2026 23:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:subject
	:subject:from:from:content-language:user-agent:mime-version:date
	:date:message-id:received:received; s=mr01; t=1797377129; x=
	1799969130; bh=Lm6pjvKw+vfa2w6UlofaRXxlcyGtcpdx18/Pp2HHbzo=; b=J
	C4/vVgbf2qsSL6fWKWKCWUYSU+U0GyUoCBF2yIxgEkTmUSJ4cuCBknrnVxLyJB0l
	Ehjc4IA9VHS+ny6qmkJCvyiElWINvaIhZCEHuiiuwpn99KdDKCSWR5lG9ZwBlKHg
	rf+5bZRpPCRrEy6T8qFxLaYMvTqb6nyyCGBHHVEDahOIz6xKUhzlV/Rg24/uSyZJ
	7Sl4m28pELG0r0LFNjfOYF4ytgAKV9zH8d6AM8Ous/aaiWGaF90RSO2rxLHdbnbP
	iwDI4JYObzHdnp/Crsssi5Sh1FsyDVRE749zKhV3DjWThO4w1uU+wChGzV38Iy6k
	lpx3EsdMJWKEwPcyutFZA==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id C2Igkf9o3_2s; Tue, 15 Dec 2026 23:25:29 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:572e:9480:39b:1543] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jptSn07yVz1XMYJp;
	Tue, 15 Dec 2026 23:25:28 +0000 (UTC)
Message-ID: <3666576e-e12f-4811-8ebe-8c501691d463@acm.org>
Date: Tue, 15 Dec 2026 15:25:28 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "lsf-pc@lists.linux-foundation.org" <lsf-pc@lists.linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-block@vger.kernel.org, linux-scsi@vger.kernel.org,
 linux-ide@vger.kernel.org, linux-nvme@lists.infradead.org,
 llvm@lists.linux.dev, Marco Elver <elver@google.com>,
 Peter Zijlstra <peterz@infradead.org>
From: Bart Van Assche <bvanassche@acm.org>
Subject: [LSF/MM/BPF TOPIC] Advancing compile-time thread-safety analysis
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_152538_171053_720DAD96 
X-CRM114-Status: GOOD (  12.24  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During the Linux 7.0 merge window compiler-based context and locking
analysis was merged into Linus' master branch [1, 2]. That series
replaced the Sparse context tracking with Clang's more advanced 
capability analysis. In addition to the existing __acquires(),
__releases() and __must_hold() annotations, __cond_acquires() has been
improved significantly and __guarded_by() has been introduced to support
capability analysis. Since my 2026 LSF/MM/BPF topic on this subject [3],
adoption has grown from 7 Makefiles to more than 70, including block/,
drivers/scsi/, drivers/ata/, drivers/nvme/host/, drivers/ufs/, and fs/ext2/.

While Clang's capability analysis has already proven useful for
finding locking bugs at compile time, experience with enabling it
across more subsystems has revealed that several features considered
essential by the Linux kernel community are still missing from Clang's
thread-safety analysis. These features are:
    * Annotating functions that return an ERR_PTR() value. ERR_PTR() error
      values fall in the range [(unsigned long)-MAX_ERRNO, (unsigned 
long)-1].
      This is not yet supported by Clang. Today Clang only supports two 
sets of
      return values for conditional locking functions: zero and not zero.
    * Supporting idiomatic return value checks such as
      `if (mutex_lock_interruptible(&lock) < 0)` without having to
      rewrite existing callers to test `!= 0`.
    * Verifying that the implementation of a function annotated with
      __cond_acquires() or __cond_acquires_shared() is consistent with
      its annotation. Even with the latest development version of Clang,
      annotating a function with __cond_acquires*() suppresses analysis of
      the function body, just like when adding the __context_unsafe()
      annotation.
    * Expressing that a function requires that at least one of a set of
      synchronization objects is held. Since Clang 23, __guarded_by() 
accepts
      multiple arguments for variables.
      Reads require holding at least one listed lock (shared or exclusive),
      while writes require holding all listed locks exclusively. By 
contrast,
      __must_hold(...) and __must_hold_shared(...) already accept multiple
      arguments on functions with AND semantics; what is missing for 
functions
      is OR (disjunctive) semantics.

To support the first three use cases, I am proposing to (a) modify Clang
and (b) add support for two new thread-safety attributes and the 
return_range
attribute in Clang. A Clang prototype that verifies the consistency of
conditional locking code with conditional locking annotations is 
available in
[4]. Additionally, I'm proposing to add the following Clang attributes:

* try_acquire_capability_range(first, last, cap, ...) and
     try_acquire_shared_capability_range(first, last, cap, ...)
   Declare that the listed capability or capabilities are acquired
   exclusively or shared if and only if the function's return value lies
   in the closed range [first, last]. For example functions that return
   an ERR_PTR() value can use [0, (unsigned long)-MAX_ERRNO - 1] so callers
   checking IS_ERR() are analyzed accurately. Functions
   returning non-negative values on success and -errno on failure can use
   [0, INT_MAX].
* return_range(first, last)
   Declare that a function's integer or pointer return value is always 
in the
   closed range [first, last]. For example, combining 
return_range(INT_MIN, 0)
   with try_acquire_capability_range(0, 0, lock) on
   mutex_lock_interruptible() tells the analyzer that positive return
   values are impossible, so both `if (ret < 0)` and `if (ret != 0)`
   work without modifying callers. A range cannot express that
   mutex_lock_interruptible() only returns 0 or -EINTR, so callers that
   test `ret == -EINTR` still have to be converted.

During the session I would like to discuss:

* The design and semantics of try_acquire_capability_range,
   try_acquire_shared_capability_range, return_range, and a syntax for
   expressing that a function requires holding at least one of a set
   of synchronization objects.
* Next steps toward broader adoption across storage, filesystems,
   memory management, and eventually tree-wide checking.
* Whether or not to introduce support for OR (disjunctive) semantics for
   annotating functions.

Linux kernel code annotated with try_acquire_capability_range*
annotations is available in [5] (return_range() annotations have not yet
been added).

Thanks,

Bart.

References:
[1] Marco Elver, [PATCH v5 00/36] Compiler-Based Context- and
     Locking-Analysis, LKML, 2025-12-19
  
(https://lore.kernel.org/lkml/20251219154418.3592607-1-elver@google.com/).
[2] Jonathan Corbet, Capability analysis for the kernel, LWN.net, 2025-03-10
     (https://lwn.net/Articles/1012990/).
[3] Bart Van Assche, [LSF/MM/BPF TOPIC] Compile-time thread-safety analysis
     for C code, 2026-02-27
  
(https://lore.kernel.org/linux-block/d132a95f-8a24-4cea-b09f-68db804c137b@acm.org/).
[4] [clang][ThreadSafety] Add try_acquire_capability_range, trylock body
     verification, and return_range
     (https://github.com/llvm/llvm-project/pull/250738)
[5] Bart Van Assche, Linux kernel annotated with thread-safety attributes,
     November 2026 (https://github.com/bvanassche/linux/tree/thread-safety).

