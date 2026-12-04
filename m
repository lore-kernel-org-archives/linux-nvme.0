Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C0D606A32F
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 19:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GuzbhjEG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qn6EjwN9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KEkPT6xXVGhR8PxKcN3aBi5ZfiLJiy8HcM5Obg64jE4=; b=GuzbhjEG6GoNFQ
	TwHX5q098ZE93Lap6N9WUDUg1SKiJF6I+ZDdiD6AOHi6Bzgvv9Omwsp8so7jyOhPieYu5tHo+kfU2
	COP/Cc6rDVGxWzmyQt7q/vu2wtcTC0zkxuMEX9xFOx05cT+V8F8cS+clRsi/9IRyIZJaQqajrmaAs
	0QYxjrFwGikA0FS7z6AXRpDMhX42dLoi2JdA3V4990XcyPEyCUeljG2lIYZ8dkp6GF60PbSGqVaO8
	TLhZSS4bgNvkpH98HDfuj4u22KfZh8Wu3SpKCoOuCWolzLz2lmVP/FyMHRW+DcbF6ty2fJ2IllEzE
	jhdMl2YbyGxbftoZPwoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZDX-00000001LGq-19MD;
	Fri, 04 Dec 2026 19:45:15 +0000
Received: from mail-qv1-xf42.google.com ([2607:f8b0:4864:20::f42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZD5-00000001L85-3IwU
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 19:45:12 +0000
Received: by mail-qv1-xf42.google.com with SMTP id 6a1803df08f44-91c847584b8so15156446d6.0
        for <linux-nvme@lists.infradead.org>; Fri, 04 Dec 2026 11:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413486; x=1797018286; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KEkPT6xXVGhR8PxKcN3aBi5ZfiLJiy8HcM5Obg64jE4=;
        b=qn6EjwN9Oei63wPbC0DLXRlZxgLzAwpRMOZbsjj4oB7GCTd6BM2o+YazuJrRulSoO9
         pHNmQK+8rsjnpti9RAcc2B5CyIYiNF5wR6gMnBMHPb0xSPx7Jy3Qrp2PDe74sKWzojCL
         DgW8kqC7Y3QgiaOjLShx/3Vh5fJ7I2LxLiVzYw7idOdV+Hg8j9BFavwFP5Jh79sW8zik
         yrlXVx8OKp38dl7wAW+UlUkLHDfHKytSjRjHlhkTxYnYO/seI/M8MOqrwPVCG8RpaOEz
         FIgdqVBjtMPeff1887I5zHv3lUgYAB5ZFffe/dMXabzb1hcunqkAEgwT/TrPhjk9USXv
         THpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413486; x=1797018286;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KEkPT6xXVGhR8PxKcN3aBi5ZfiLJiy8HcM5Obg64jE4=;
        b=FWQtJ8rWjpGo0CARIsKInWL5fUD43oB+1iKbOhZKWCmus5eD2eFBz9y9BeATPstt5q
         ONP9SAKqxQFWJa17NA4wNBxTxZLSJDbgnrYfCsh3Num+LpGlequtyYynFOpgxUVx427n
         XAqgSjfGJJTNnARnZaNepYHXqsknIYyy6vLq6CCvw2ZtV7zp8dUNqQEHDer/a4wP5pnD
         IGZED1fbhq6rkNWb89n4Qf7OaeiJ/4ajssBrFW6waJ6ySdPKHJCgsbTkfSX5jcvf9QKF
         ZVNTdhjnM1z0GBm89LYO3FO5gLgd5kXltzgEca0kb3lVkhdWC5hx0B1bkvuUDYNbBgHL
         3hvA==
X-Forwarded-Encrypted: i=1; AL+hErEwS9EitoZTikYl6BlLT7q1vLMcgX0Z4LTWBbkMtUmjVVTiE7HyoOmIP9FLPJN/yKxxdB37AMpFgmK3@lists.infradead.org
X-Gm-Message-State: AB4q+uHOrDNvp6c5lLZ7riwTJi2Pn6hVmn9vl1lnDh7dUumC/jC9/ZDH
	uDpTXsgusSyCmUFeBn5acKJnr/1dyEocp9IedqTEYGKNrXMN2+XVwz6+
X-Gm-Gg: AZFdTZckUcb7UmKgpxYV/mnrT5E0D/3momdCDyJyuV23ckPIbF/LRpmTILwCRZlqtZc
	HZpbvkzNs+9ZyP/s8Cz6ONC4PS7U1IrnvQSa/ceJAaIOWI0YsdjOGQpEqG94bSCTjI/8LCNNbBy
	fRInHWFcJ3DK1RQQ9oDwhBVlNcqHTH9d/d9+KOPFZfF0FY/eLErinAL4iXK9wu40bNfj779RL+j
	BmeDOmchODB3gyzdMAHCQ/9IGp9m1eX3YXwrpI7+UTGsEw0LJirWdM4AFr8JS/SEIVQKhAVcZEr
	rEWdQXW6w0UDScUuPaBRvLAeiIhbvEfb7Ri9voMmUyd2yt/HEVzJab+L6GZyhk9RTHLCVJI21/C
	PoGiNFCTHlCEd6qT0mcqcfuy7y80EjMma0ZHmRsp4IemcB5f4syPHhdyjj/21w9CKJjs2f0hu0i
	nE+FKUr4CP9k8gJAFWoA8fSOCuV2YhuIh/XgBlU5q26hqdfBhWl3J8I0N84+dWPqfodm8sru5Bt
	um94eKlSYj6GZbjrwcgWjMgKlTkcwXvTuhT5X8DXzI246vhDgo1Nlp8dhJ59ychPuFhNWajbC9h
	z/iQZONPTQzwCz1Mur8XApZ/bJgTWBmB92g=
X-Received: by 2002:a05:6214:2a49:b0:921:cac9:9bc4 with SMTP id 6a1803df08f44-921d4d927bfmr113284566d6.4.1796413485796;
        Fri, 04 Dec 2026 11:44:45 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05934e1sm30568096d6.24.2026.12.04.11.44.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 11:44:45 -0800 (PST)
Message-ID: <34853fe3-1c08-4d05-967b-cb43275532a4@gmail.com>
Date: Fri, 4 Dec 2026 14:44:44 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v6 0/6] tls: perform TLS 1.3 KeyUpdate in the
 kernel
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: John Fastabend <john.fastabend@gmail.com>,
 Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 Hannes Reinecke <hare@kernel.org>, Chuck Lever <cel@kernel.org>,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Martin Belanger <martin.belanger@dell.com>,
 Daniel Pereira <danielmaraboo@gmail.com>
References: <20261105-keyupdate-rfc-v6-0-99b695f9eb4f@gmail.com>
 <au5JP__7P_PzwDUe@krikkit> <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
 <aw6-EhjhIh5TuHIt@krikkit> <f198d112-d8b1-455c-932a-e191b441a2ec@gmail.com>
 <axL2DV43klkpbqiY@krikkit>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <axL2DV43klkpbqiY@krikkit>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_114447_886950_87D99EF9 
X-CRM114-Status: GOOD (  12.58  )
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



On 12/4/26 12:19, Sabrina Dubroca wrote:
> I'm struggling to parse this and see what hooks into what.

Sorry, here it is in terms of functions.

When the handshake completes, net/handshake calls one inline helper
from include/net/tls.h:

  tls_set_handshake_ops(sk, ops, priv, tx_rec_limit);

It stores ops, priv and the limit in the tls_context. ops has three
callbacks into net/handshake. From then on only kTLS calls; it calls
them with the socket locked.

RX: tls_check_pending_rekey() already finds received handshake
records. If ops are set, it passes the record to ops->rx_record().
net/handshake parses the KeyUpdate and returns flags: "consumed",
"install the next RX key", "send a KeyUpdate". For the RX key, kTLS
calls ops->next_key() and installs the result with
tls_set_sw_offload(), as your user space rekey does. The record does
not reach the consumer.

TX: in tls_sw_sendmsg_locked(), before a new data record, kTLS checks
two values inline: the "send a KeyUpdate" flag from above, and
rec_seq >= tx_rec_limit. A normal record costs these two comparisons
and no call. If either is true, kTLS calls ops->tx_record() for the
KeyUpdate message, sends it as a handshake record with the current
key, waits for the encryption, then calls ops->next_key() and
installs the next TX key.

> I wonder how you still get 200 lines in net/tls

Counting C code only (no comments, no blank lines), it is 212 lines.
What remains is record layer work that has to run inside kTLS, with
tx_lock and the socket lock held:

- TX: the KeyUpdate must go out at a record boundary, after the
  pending data record is closed, and the key switch must follow with
  no other record in between. This uses tls_sw_sendmsg_locked() and
  tls_encrypt_async_wait().
- RX: the KeyUpdate record must be taken out of the receive path
  (recvmsg, read_sock, splice_read) and the RX key installed before
  the next record is decrypted.
- the ops struct, the context fields and the inline setter.

net/handshake decides and computes: when to send, the message, HKDF,
the next secrets. It cannot do the sending or the key switch itself.
Those steps need kTLS's static functions and kTLS's locks. Also,
net/handshake is built in and TLS can be a module, so net/handshake
can only reach kTLS through inline helpers or callbacks.

If code is easier to review, I can post the prototype as an RFC.

Martin

