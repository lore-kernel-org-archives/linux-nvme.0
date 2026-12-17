Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B56F606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 11:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1dgbEcYZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHLjcIlI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iRoZ5UVTl7SaquPTNss0qKXy7Fd5f/EwPRzayixd8VI=; b=1dgbEcYZKQQpHW
	KYYsRhoUPY7HucRFEM24AAYABr6pAfhR5jCHGz9R0s5s4u5hHEZgIoJkX641YEk7lBHbpgy0IhpaD
	lrc4j9eIwLpNmWWFtAoTK4K/mpgjoE3I2zelS4EvVkd4dipiYXQfJ+nJzenUFqACB4m3bmpMZDA7o
	6CxeO2FzDYcvINyi+HTllimrs6dylmc1Oo8u9VBCh7frbBvvr2nJ+SqC/wQFPZLy03oIVQEPTz+fU
	G4J3zFIaL+F9gJdc3W/D94qRgzpjS0Mct0QpLNh9W4S482o76vYUsFgleJ8p4g3mq+ltybKkBu1n5
	P5VsumFDXbw8q7OkzUTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9sA-0000000Gd3a-0nUw;
	Thu, 17 Dec 2026 11:42:10 +0000
Received: from mail-qv2-x08.google.com ([2607:f8b0:4864:33::8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9s4-0000000Gd13-3fXw
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 11:42:09 +0000
Received: by mail-qv2-x08.google.com with SMTP id 6a1803df08f44-92114c502cfso2724966d6.0
        for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 03:42:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797507723; x=1798112523; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iRoZ5UVTl7SaquPTNss0qKXy7Fd5f/EwPRzayixd8VI=;
        b=EHLjcIlIecr1KbBkUTBi+rfQNW/+byW/JmTBW5Rdyq59BLHZVmXxmD/IF+3nOpW2aF
         X+ckZPQl30S2TlJSUxur8zjH5N3ulHmiDOP0H96zfCfAolCiEzmpu2Ql+E34397ARwVh
         cxPqR/rNenEBsZ61Mhqvyo2lekDRcnIJ39KIPJkXrnT1XfSIwKCjLd9tvb/kk2k64gxn
         V8n4y6AvZxN8UYBSXSi0tFu6XUJQDPFS6CPPUWt4xxrCCxgBzpkSWOAHkb0OmZ69Sl/+
         SegFSHy9KBYZUc6sMQPRVOwoz6zz/FiEm0FvPhCNUNmM/bzIqBOOa5zaomwwjcSnb4IQ
         R8NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507723; x=1798112523;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iRoZ5UVTl7SaquPTNss0qKXy7Fd5f/EwPRzayixd8VI=;
        b=PfH/6Jwg3MF3qd8CdwUg/1tUaFcezPr/oKCXOA4TzYTGREVEK9Jq+bCjxsxhlnuHzW
         u3udKWW53B4WyPYPQU1sJs6gPI7Uh/Hx+RLOxll5Ad/uEpnguj1wPyuiAsG7GjG2/f03
         ivxvJ7c22ZrhTWsj92CbRaLBeh13xRFSCJDMUfLfDYj2ZWP/lxWe/R1jwEUm+SHVv66Z
         RvDRDnFdEyKG43XNVGzMi4GZmQLXaXS5+r+Z/EuMtwXXJ8OBe6Hakxi/SFiZ166vXyyQ
         g0BPJi5FXCj7X8Ib7ioUThBjqGKnHGpJJ24xxZ7V9krcGtVyECOb+0nVL49WBv1Fmuqo
         2mMg==
X-Gm-Message-State: AB4q+uErimsEP+AsVMwnpwWHt28q7/qyi0xDQ1/wNR6B05zAPA9QEvbn
	/QzfofcGsN2fkj/b7RHwdV3MavEvr5n08ofc48fK1juehrB0BZcawcM1
X-Gm-Gg: AZFdTZclo/oJPtzpxCHPhOgex+RCwAGz7rGM14hH3GwhC6AxQD33o9/8ecwaAVLP8JZ
	WNjmrqoy/QOjBzX0WvVc135sTlVuIBEUIXVIKswrpsn1sWwWrdKjRUuhf1xGrRU0aotnW9zeRhw
	sPsAYpVhswC1eSb9kue5VdEReBP3weiu1vvkCV2npOCBLiJLOSRzyYn4VuZcAosFDKTzG62LZ1F
	muM+lCJVcmrlUHIEzQG4NN+zYlt3dZAtXmsDIoqLlsDN6aw1ecNW6t0o1PLrmyMX5ujCBKA6bDu
	61EYOGkZAYoSI6EWxaGRfoB9PzJ9iU509RN7sMADWzkI6JfKXgVNKCnGpyaACnUSyhn9NEgRXeY
	ILHKCqQCy7w3FX5GA5l+pmQ7AwtlTUqyxtx78rwX87ZNwYFuw/Kz3VvU0w0mi6J7yj79uplxgt7
	tDnNJZeiFZqqdUghuTSRnEfgaZJ4D0dKS49/q2/6MdLDNeM/PDXjCIip3cAUrflPAcnoNN3tE4b
	PjeHMccWjtuE3KBqJoz9d7TtlbjUUz5c2rIOHEe0W5ovbq4JeDcVqXhdbZpfvqNYPigC18yYk9+
	93oCEpA2zxwBYND9SOELEYgp3X+minnqhCP+wPpr0j/EhCrdxl0iuzbv
X-Received: by 2002:a05:6214:4610:b0:924:54c7:9e6 with SMTP id 6a1803df08f44-92454c70a9cmr18967536d6.20.1797507723468;
        Thu, 17 Dec 2026 03:42:03 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3fafsm42390216d6.13.2026.12.17.03.42.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:42:03 -0800 (PST)
Message-ID: <91f707b5-8328-4ba3-b3d5-0f8ecc19e841@gmail.com>
Date: Thu, 17 Dec 2026 06:42:01 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 08/11] nvme-auth: switch to use 'struct key'
To: Hannes Reinecke <hare@suse.de>, sashiko-reviews@lists.linux.dev,
 Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-8-2aa8028e00fa@kernel.org>
 <sashiko-outbox-273536@kernel.org>
 <19cf60b9-53a8-4cc6-88d2-800df9e98806@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <19cf60b9-53a8-4cc6-88d2-800df9e98806@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_034204_923690_CFC214CB 
X-CRM114-Status: GOOD (  11.57  )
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



On 12/17/26 05:29, Hannes Reinecke wrote:
> Obviously. Dropped 'user_revoke()' as it'll interfere with the intended
> key usage.

I tested this on v10. Without user_revoke(), a revoked key still
authenticates: connect with kxchap_host_key=, revoke the key, reset the
controller, and the authentication succeeds. The same happens with an
expired key and with an invalidated key.

The reason is that nvme_auth_transform_key() only checks
key_is_negative(), which is false in these three cases.

I think these keys should be refused. An administrator who revokes a key
expects that it is no longer used.

I then kept user_revoke() and added this to nvme_auth_transform_key():

                up_read(&key->sem);
                return -ENOKEY;
        }
+       ret = key_validate(key);
+       if (ret) {
+               pr_warn("%s: key %08x not valid: error %d\n",
+                       __func__, key_serial(key), ret);
+               up_read(&key->sem);
+               return ret;
+       }
        key_len = user_read(key, NULL, 0);

All three keys are refused at the next reset, and the crash is gone. A
valid key works as before.

Could v11 do it this way?

For the test I removed the key_get()/key_put() calls in
nvmet_auth_sq_init() and nvmet_auth_sq_free(), because of the problems
that Sashiko reported on 11/11.

Martin

