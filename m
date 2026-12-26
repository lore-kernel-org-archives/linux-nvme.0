Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F86C606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 04:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Oq4RJBgC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLiWmguT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Mv9Qu4qZCMtTMICA/cmWXVkKqIVRVHeRmbARydr8lc4=; b=Oq4RJBgCTwBqIU
	K9alWUycTFd6GflsD+cuE9TQsZezdHBkFPXhLBrETbMnw0PqiNiwfT2TmzLnlU43QRq5uNqhqgVIR
	As5c6wlZni9lWIon4Ah0gVRGERHzhmG4q4/T3VgCztSaZ/lilgaimU6wRU0h2o97JdnN0M9ARlX7L
	7q1gNsEf0z47ymOI0aOFenIdonueKyzMKfCf+FaFEO73Z3hnAnNPLYKz7ESfd3xDvo7WugEXdBGG+
	qUTzQJqVpKRI0Mf0GyqeY7i9N/MWL61fMsrNPahVo7e56ag2Zzs81PRO6VMKYtdcspHKgfjnJIoWZ
	LKIaaOctUBoP7DzLDcKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJim-0000000Gznn-1J6e;
	Sat, 26 Dec 2026 04:49:32 +0000
Received: from mail-dy2-x00.google.com ([2607:f8b0:4864:36::])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJij-0000000GznT-1GLS
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 04:49:30 +0000
Received: by mail-dy2-x00.google.com with SMTP id 5a478bee46e88-327b1d5824fso3057996eec.1
        for <linux-nvme@lists.infradead.org>; Fri, 25 Dec 2026 20:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798260568; x=1798865368; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mv9Qu4qZCMtTMICA/cmWXVkKqIVRVHeRmbARydr8lc4=;
        b=KLiWmguTZNbwZJPci3B8mIXWvDZ0f67Y4B31HDo+g5ECpZ6tMSwzVsnn8O+EPlp3oF
         lhcCpId4akdx6UswN20jTADZINBPFQyr5goSgkxq/phtFHQH+BJaTOy7g8f7SV6ktSeE
         JQKGy6ORDPqgodcKtCi6+0DQPsb8+mEQC//p8mkjQx/zoYH2Z9j3WCpRjTxq5rrPEpk+
         4f3NWSAOorsDf5meS7hnlGlcWLcb1Zi/LQ8zV8jR5F2YFm+Y3PASdx5Ja1JTGtvDdRqx
         BXMBlL08OgiXYhqPuj5Hwk3miAuzcN9GMV1dv1qZVBj+3hvdvZAh+KY8SzB6fyh4R0aF
         1vqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798260568; x=1798865368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mv9Qu4qZCMtTMICA/cmWXVkKqIVRVHeRmbARydr8lc4=;
        b=I5uaoMjbI/ba74iwSLhpQhaluoVvnKsckvq4G6wpKsYKZCe8FTuk8Li/tvercKKTdl
         Ft0q937fYtj7IB8X2g64p/sLrHIg3iB9CaCq3NI4/zpaUTW5SHRArbYQ5X9Fj1M7AIHh
         S0VTs6WgDRHFiA12FNGPUYavVr5r6nLOQX7mzqwRLSZtpEmZOr0wFkDXwfLjflXjrXo/
         RG76SgOMW8mb7eXdIXdioay+bBuWDwOyLtX+Va02ZborSsUfyRXF/upD7xvzZtCV09d2
         ZNbMUMUbiiGirDUwy9xIp53YeKxdexqBtiShqBmWvWgr+fVH2QbYHSVOOlN37Xg57Qmf
         ABiw==
X-Forwarded-Encrypted: i=1; AL+hErH8whPIgVN7YzZvT5P2nX4xZXaq2iCZX1f8nv2HkqREu8utFTR/21qq7LGRr7CJP68TLhy0dlYV3qiB@lists.infradead.org
X-Gm-Message-State: AB4q+uEqSj/tTw6VAvJttK0bHVclXTT/6urpx6RJbONod+zabflpbuLt
	Ia4A7/6jLPoQpcLLdPAiGznIBOOFCCv2C9J40I2EfkhYWL9/mSaMRR9uj5i9YuhF
X-Gm-Gg: AZFdTZcTgGIFj67EJLwcTV6rkK1GBw1fjJRhDcDEHroYpaki5YYM/qyBHfaFzt/PRG5
	fYJ3slRX3ut+feCSgMqzmbk6z9/4GqzSYd2hfVdz0A4A5GN1iXD/s7JG8S6djBo31yd2drMN2sJ
	d3XGy0kz+BDcVy3GnrEHU6YaM+gE5JrnRxn8JGu0AnauwXYG7hFpqWpIMMNVEG8fHa2hHAGUYtO
	uUeKUbyDkzTE2bjT9MSyPnmY6pVYYKfELL0VjwuaTx7msh8s9+7Cjr3L6E1ZpMOi2d6w0zppD/r
	EYC37uPpfOpsOGUa+6Pk7luHLq3HfIW/7ybXmB7dRlO170TJ4Y+yDj5vbguBcZRudpI9u3QzIfi
	JVTyIo9CDDBUu5q6cgnA6OQUCLNpmzYlyxNw7WNXrL0DOPwtNid2zQ1xgv7mZkqbFV1YK9CKdMf
	WMu9UHzGS0mMcCZnEnQaQRhqeiCh1Nk/fm5JCN3wpfH0ERxI6yXLFN7vk50vSyxO8htKWvA6yEt
	EeT+GW7FZPXhOg/AxMnrhU7Q9r6pxJcTZzs/9KHAKHuCZVGdyRR7B8J5CQDXzhxmAxSvYoKKXZ8
	SduyVJrfDDECaTAQUzEynAHy26HkKnbgj5dNZEMDgumIvn4/t/JgAt2ExD40toLQwOT67VPjsaG
	Xkw==
X-Received: by 2002:a05:7301:9c81:b0:38d:3a33:7f81 with SMTP id 5a478bee46e88-38d3a3381c2mr2604735eec.12.1798260567894;
        Fri, 25 Dec 2026 20:49:27 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm81153825eec.24.2026.12.25.20.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 20:49:27 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Cc: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Rahul Priolkar <rahul.priolkar@asu.edu>,
	Nilay Shroff <nilay@linux.ibm.com>,
	linux-nvme@lists.infradead.org
Subject: Re: [PATCH 1/2] nvmet: protect readers of the discovery NQN
Date: Sat, 26 Dec 2026 04:49:17 +0000
Message-ID: <20261226044917.362879-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAF+NdqHLmGWs_361koTh3CjzQaAQk7X+8Z0StM6s5w2qCWtQeA@mail.gmail.com>
References: <20261222163222.277985-1-zhangjiayi1014@gmail.com> <CAF+NdqGn8C2JMjHLCzy49U8y_Bn2pnQ84COkKhwZK2KiwsGfwQ@mail.gmail.com> <CAF+NdqFG-QzJePqfj5GM_MX_Tfj5Osm6UeF0DbqVqa-eK0co=A@mail.gmail.com> <CAF+NdqHLmGWs_361koTh3CjzQaAQk7X+8Z0StM6s5w2qCWtQeA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_204929_345704_B0BFA759 
X-CRM114-Status: GOOD (  12.68  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Soumyadip,

> Could you add the nvmet_root_discovery_nqn_show() change from my v1 [2]
> to your patch 1/2?

Thanks for testing. Yes, I will add the show change to patch 1/2 in v2,
with your tags, and Cc Nilay. I will send v2 soon.

> Are you working on a fix for that? If not, I would like to look into it.

No, I do not have a patch for it. Please go ahead.

This is what I know. nvme_loop_submit_async_event() takes a reference on
the admin SQ and queues the command on nvmet_wq. If that work runs only
after nvmet_async_events_failall(), nvmet_execute_async_event() still
stores the command in ctrl->async_event_cmds. Nothing completes it
anymore, so nvmet_sq_destroy() waits for free_done forever.

I saw the hang twice in two runs on v7.4-rc6. One thread connected to the
discovery controller through nvme-loop and deleted it again in a loop,
while another one wrote discovery_nqn. I can send you the test program.

Please Cc me on the patch, so that I can test it.

Thanks,
Jiayi

