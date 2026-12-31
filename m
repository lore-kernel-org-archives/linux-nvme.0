Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4766A606A31F
	for <linux-nvme@archiver.kernel.org>; Thu, 31 Dec 2026 21:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vpGKn/ec;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MAbiB67j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=m5s5e0K4ydhbdLlbpvDrfayql02+aufcDO2AgsT5oPY=; b=vpGKn/ecgepmQ+
	NwGNSkyCPCZvLTdNevlNN/Hp7vO3jJwF+hz5wkIizDUc3ifAJnxtAUY24++4q44Gcb1WLGdKcBEmW
	R8ruPM9ghLtKWi0A42Nintl4ECjmXy5FU3HGsXhgiI3eQ7qpW3gZyZJSu3abxdKS33m7A5iCUeAvr
	F2uenacJ6c5L0s4bF8X24owTQo9Z+CdDi0aqlehTdZhlCVROcsBV6tQGM4mvk6G7ja8LqxS8UEUEU
	4LlQVzgXZrOWXJzOI0qc7Vf6TTDRQklLMXYK+JAFv6LLlfPxw9YiQUJH1IVet2d7SuYcgN/OoUTo/
	0PE7OhEU6MYq4efRuq9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjNzF-00000000ZW4-1gDq;
	Thu, 31 Dec 2026 21:47:05 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjNzC-00000000ZV1-2rLy
	for linux-nvme@lists.infradead.org;
	Thu, 31 Dec 2026 21:47:03 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38aa699ce1cso14312831eec.1
        for <linux-nvme@lists.infradead.org>; Thu, 31 Dec 2026 13:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798753622; x=1799358422; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m5s5e0K4ydhbdLlbpvDrfayql02+aufcDO2AgsT5oPY=;
        b=MAbiB67jBsJxHiFNU3XRENb0MBg8jFxFkUN4nxWVPwrvc6yiRDm4+HI85WqcS4bzyu
         sSkCtzR+FSZlxau67yB4xJjMiBWJAA5Oz5yBErJ7TKHZndqY1YVoCi3UM3dPU2ytdV9W
         zvY9xfKslqt33t+b4pSGNNFtDFWh0j55vTuCEvyvQpmbMRCd8qgF5dGJCrse+2i1KL7w
         KuN+SEafN0YAnV9h5J/j9RdG6jbNK26Y7SC3G4YmeoLdAggBQ7N1hKUMSSSVWyBwqurN
         7QAcUQ/vv6pOqMIsDTvB60mJjtJze4hHfN+4UiI5FQxKVz3U1aW8vskJ45MNcGCo/YM8
         0FZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798753622; x=1799358422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m5s5e0K4ydhbdLlbpvDrfayql02+aufcDO2AgsT5oPY=;
        b=efQT1NTBKTMR/7qXiyThYigZwFzpHP4O0GJQJONUrcJxeydgM/qTRnMta7FV7eFC0w
         aVKHx6TIxX6XMIVyDrOyJ1uPgjqa0JdrFzxmM9URplv2lklpqX4k6q1vwtyd6SX56sr5
         1rPdqFXJXgB8j9wdH1JhfpD+da/g0bZng4AHgj74ZaqB9XLMQ1VUolWtSDkixwlBO0tJ
         b6X03f9xJT5uAD1OO9x0t163Hp9s4ZS7MPHa2Z7ntheTsQBjgsib44yDe3IFSnOhdxUj
         yiwKUGsew129MnOxidk7K2xTZRPGTH+KzZfjDxAVMyttU0zoPV0nLwBnFm8A0SfClrT9
         5/yA==
X-Gm-Message-State: AB4q+uFkDlpEw0Ai8jheod8PzMLo+u9SEaZFOYfXPEL1DKy1rK3PyWKF
	xrJQmhmT33M2lpO78SsXjE8AostSlxwXGCpNcHGCjKsyYXNHhwYA3NBI
X-Gm-Gg: AZFdTZem4UxI4oIoRuqFAh+SZz8BzTadQx4aAgxQV3RBUhYz64PkfEHWpVSZAZxqyIw
	9gRNGyIUy517yL+qtI/y/AfvUQilYtQ8dB9virdRnZr+rOCWgX9gvjf3uS+9Q/qdfsvyl0dGcvW
	Pq6HA/5dfLSO7YpjYm0JFtxeYm6XKOA/gXo3icWqTGc/rKO0Z2uIsZeUYSRMb5XxUu02GFiuUds
	xKtZHf1IMEVDq1SAilReO/LYZCbQVdy7TqiUSwli5Bite3h99XaJsP8Tluvlk/HunGOAnLdV1bb
	XzaA18A68/nFvqiT7MQHGMFy0WiqZiq3dU5MnE3u5dTFnJL24NBdIj4C2vD2SqLa2QFro9xJlo3
	8v15GbIoC/DmArJL1ZpAPKvtTr5H2iSHn9yWg2Cbm92v3wTvXlafWGI5RBP2f4zvGr64MJ/BQA/
	qIlKFcsSthd9AaA+XFA2LDrxX4PkPpnFpr+az+SD5Fg45NpFHURNzbTvrqWa+gCL/1MsuumIs9d
	BzYN7YPJxmfMuxLexKInYOp+DuMETPxd/JaNwc+gIdBoXghEdcY1LyQH7UVFMvncHbTuykcBhb2
	M3yaM47DA3wYoRD1xi+9KfXyaHI7PpPraWY=
X-Received: by 2002:a05:7300:6c20:b0:38d:19f9:e12b with SMTP id 5a478bee46e88-38d19f9e2bbmr35170122eec.21.1798753621606;
        Thu, 31 Dec 2026 13:47:01 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm96139522eec.0.2026.12.31.13.46.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:47:01 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH] nvmet-fcloop: flush RSCN work before freeing remote port
Date: Fri,  1 Jan 2027 05:46:55 +0800
Message-ID: <20261231214655.3341923-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231203152.3229042-1-0xbeac@gmail.com>
References: <20261231203152.3229042-1-0xbeac@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_134702_721383_07C6AF79 
X-CRM114-Status: UNSURE (   5.54  )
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Please drop this patch. As pointed out in review, flushing nvmet_wq
here does not safely synchronize lsreq_cache teardown or concurrent
remoteport access and needs a different approach.

Sorry for the noise.

Regards,
Yuansheng

