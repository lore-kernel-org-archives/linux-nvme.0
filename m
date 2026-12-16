Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4DED606A33A
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 19:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C/OEyh1u;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ITiA7wTQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ls40+3CAIuqWV2brkQ+Lz0jRmDki80o6ZpFui+h3vM4=; b=C/OEyh1uK6u7tH
	BLQ1d8huj2xkNf5r4ypJTKW910wlgH1CqMYs+BK4FOU7Gz7//2BOen3mBr66hmovRlKoTo3DhiGAb
	W1U+BvUXlD33RAs9ygi8KTVp12ewmdjpkJE6QyN4CKwCR9nrNmeCyIontar9d+DlPULEb6QN35lhb
	S7BU6BCTubJ1qB/GzCt4WLlGbwlmMvyHZF714mnOrrE4E+wtq6YrX9aaf0h9ge/oZ08TNaA6JSDxd
	V0DjMUr+/kGV7apaw/+GN84EPtsPdApx7Nln3mfa8xOabZG4wVST8yWiukca1AWgGltBNYeFmTMco
	n8TpWlOeuCr5tn+kGy8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduMH-0000000ErE1-3ssT;
	Wed, 16 Dec 2026 19:08:13 +0000
Received: from mail-dl2-x04.google.com ([2607:f8b0:4864:38::4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduMF-0000000ErDf-0eHE
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 19:08:12 +0000
Received: by mail-dl2-x04.google.com with SMTP id a92af1059eb24-1b5e3f5d33eso1051346c88.0
        for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 11:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448090; x=1798052890; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ls40+3CAIuqWV2brkQ+Lz0jRmDki80o6ZpFui+h3vM4=;
        b=ITiA7wTQa8A7jc6nfHOpABR3XV/zXxqblAgF9rd/7moc8kKA/pVpgs4+f3WeqKaxXG
         MnXpLy7o6rR45jVJa5f4zF+doImmGkRcIUMNV148R51v2cB+fGOZBXYwMmOQmbv0Zd8c
         eDKHKstJZEtfS+K9VagYnO0LhK1KucZKEDD5ofsgGO9FXjcvpIHsg+CbtLo1HUK7+8ps
         wfZGjQbJoYb8sA0PN0J8+OTHLuEQiZVK/H40Z4W8OjnpiDRfmCu/Kt0sPn5dGpzArJse
         MOvCbCqtsfjidwtQf1Efb03N+7FsxhlDMper9IjGYe2t7LMrSxBtwmtIRf3SXCEKfwya
         Yd5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448090; x=1798052890;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ls40+3CAIuqWV2brkQ+Lz0jRmDki80o6ZpFui+h3vM4=;
        b=RH67hPKif2b8BLuYutPZOy74zqlwdeIUL0zdpVpvkypaX0A6bgw0HSsOJXoJU9vqqM
         +EEm5aa3cDJIbt/ljMZ2MeJRyKDkOIX+BA0w6d2iRE1iDbnRWJlLkmRzBP6JX2aYdsE3
         TdwTG2UTKaMiE4SlkHZyWGKh4IZAuRyLdXRF1bx1tuOyijxgxx4F2G4VaCQEgwN3bpJ4
         X7oQ3KUXkZ1k8wIh9DXz8YSPZLwFl8avsXYqU62T2B37BpaVFcEVfhifn2f3lrzQ3BgX
         azZ2IlorfFMMlZRyfPal60Ef5hE6CjzcDwEReUnCMFSnWGXIMsEBx0tBE887J44RdwIl
         epsQ==
X-Forwarded-Encrypted: i=1; AL+hErH+biWnkuYCJxbbZiqD0XqUZWZO6wNh/GOqbp9CLOgDbKunR1PHU0K9cZ3YmcYUPOCIXWmQCeInoAUo@lists.infradead.org
X-Gm-Message-State: AB4q+uFszJJyitO2XrD3QwYeCcYX0UjKf5ZKP1UZspQwX6OuphzDu9gN
	FEyVsjIvp5cMIlrAvSxtlrMabygb4AswKtAyFAWipToGLlc5NUKjmLs04RSBPMtnJqI=
X-Gm-Gg: AZFdTZd045b9Aye/6u6/5ldhtQsaRGdIkcs5T6uDTA8wfHc2QuDzUDvdiqRSfsa7an7
	evwRsoUSjYM5cIokbMm5Gov0CZYd4fMyO0WKbkZJASi89nwTkrpPkpYoayN5IdbD47JKeNLm8/Q
	EvngHH0ZyFBQUBXnVHOiURN393Lek1vBCdr7KtkPdr8mxlZrM6Auzf//9A4GYISHipRxLXIa35m
	rVVL/PkDdiuiMJ+83MzUVIDSBM4lWb3GC+/W7Kl9IVg44zWBEf9+iIdR68BEORisYWyKHW5cHD5
	XxmcuQ4XKkvoxgik5fGoBA1rBpG87CTRUwLs00SpkmFiQ4GO+CI7gar51YCr518dHQu8nMM5/b6
	BEuL/oUghhcpHWg8Cmm9dUzUIURbYzVl7qFzsihhpWLY8/5mDmpvu+rZW/eKaIKKyJVprTauKmx
	826ZqWZOmugRrgnuCuYAvO9UBRDJwciZjlvjUYS9F2U1WtseC/aObKUMUkTO+O3S9JS61RK/0k3
	nhPlj7CXvDQI5UYWAjdclpM5TGfZze7ZWMfppmQ58yFqw3rvyHrqQiW+51au76OOyZT65dJFpoU
	vINH3QkjrTXeXtg1NYgkawjJa0RVdUzBbsUlDWPraRgffJ25P0UhAW+sT89eQmo/Jt2zH+7navO
	NDA==
X-Received: by 2002:a05:6214:dc6:b0:924:4a58:456a with SMTP id 6a1803df08f44-9244a58458dmr5443566d6.39.1797447615550;
        Wed, 16 Dec 2026 11:00:15 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435841f84sm24463936d6.33.2026.12.16.11.00.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 11:00:14 -0800 (PST)
Message-ID: <75b5470f-ee1a-41d6-99ee-3c8d1856ffe5@gmail.com>
Date: Wed, 16 Dec 2026 14:00:13 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 00/11] nvme-auth: switch to use the kernel keyring
To: Jarkko Sakkinen <jarkko@kernel.org>, Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <ayLcjNY4B3mUHORX@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <ayLcjNY4B3mUHORX@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_110811_224684_BE77AEFC 
X-CRM114-Status: GOOD (  12.87  )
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/26 13:46, Jarkko Sakkinen wrote:
> I think it would make sense to support provisioning a dhchap key from an
> encrypted key backed by a TPM trusted key.

Some background on where the keys come from today. nvme-cli has a
daemon, nvme-keysd, that adds the keys to the .nvme keyring. It gets
them from a KMS (over KMIP) or from systemd credentials. A systemd
credential can be bound to the TPM, including a PCR policy.

The plaintext is in user space for a short time in both cases. With your
proposal, nvme-keysd could load an encrypted blob instead, and only the
kernel would see the plaintext. That would help for locally stored keys.
With a KMS, the secret arrives in user space anyway.

I think this can be a follow-up: another way to create a dhchap key,
while the NVMe code still finds the key by its serial. Hannes, do you
agree?

Martin


