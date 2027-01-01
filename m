Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F40606A683
	for <linux-nvme@archiver.kernel.org>; Fri,  1 Jan 2027 01:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X30HTMs/;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cgA7nQhA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z28PiE2y7x4UF2EssFYNpB8nS580vYUGVhBBCw9sLCM=; b=X30HTMs/iLyhK6HophVpf0RDby
	spBa6lPBM8EmPmjqI51o0y+mHE4L9BJvM5Prj/Hm9hK9sbVRAjzsXBXve2wrNFYhCPh3nyU8iG3EG
	3/JTDn8HQdfdG7CSWYeGUsi0N9ZqU8WsHXCxL1rbywKJG2EvF+aVxizWQlIbkSkUpUmNrld4S/O8i
	jFZnCD/TczYhbEEaAJIutxw7kf46WEc1ct7aO4PXvCYCgVxBfQ0iRt+lLyZmiSJ6FGapnJPAICix0
	uheBgvDIJENoY4sB7NHMvEZt9H1ozpphuvxIIeXURW19pNt9FTpGte+JrJ94nAz3dcywvH7GOFCuH
	eLz0/Ubg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjR1V-00000000nOO-2gpw;
	Fri, 01 Jan 2027 01:01:37 +0000
Received: from mgamail.intel.com ([192.198.163.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjR1S-00000000nO3-43JQ
	for linux-nvme@lists.infradead.org;
	Fri, 01 Jan 2027 01:01:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798765295; x=1830301295;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=z28PiE2y7x4UF2EssFYNpB8nS580vYUGVhBBCw9sLCM=;
  b=cgA7nQhA+2hbyorzGn5JqJpjKM4KFBMBgP8L9SndbvXLuKFjY/hqQU4B
   oUSxk3pQRdygWltKouKcesSfsM7Zus4uNPsKsv9rgNxqYs1HZSNP160/+
   8ZbAZOaYOjfu6hUipgfQItfbY1b3fudQRQ8KWgZFZuwxuOgAMlFuGSQmt
   dFWZoy2uwiarPy2rN4AnPLEfzEF/25Q/KYQJ4XOZDCgkwz7y6sjVTrJrz
   pWnOuVHDHiE7EmV79/VM6RJ46kNZIfR/snCsnwYbmfAqPRi/QkXZI/yyw
   M6sBmbAVe2oNUlx13qKAs2+Fb9oEX/3OufVnRqHrn/mqHAsHPlLbf1kxX
   A==;
X-CSE-ConnectionGUID: 1w90yFoIQzKFaSCbTFS5jA==
X-CSE-MsgGUID: agvvZ/+2RJu1HCzpGdKlCg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7574342"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7574342"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 17:01:32 -0800
X-CSE-ConnectionGUID: Fa7siY5aQhyxvEDm80utpw==
X-CSE-MsgGUID: WSij0nj8R/Omy67ebcfTbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="17773550"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 31 Dec 2026 17:01:30 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjR1M-000000000jj-1Mc9;
	Fri, 01 Jan 2027 01:01:28 +0000
Date: Fri, 1 Jan 2027 02:01:12 +0100
From: kernel test robot <lkp@intel.com>
To: Cao Kai <ck@hitmux.com>, Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: oe-kbuild-all@lists.linux.dev, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, Cao Kai <ck@hitmux.com>
Subject: Re: [PATCH] nvme: use XArray for namespace lookup in
 nvme_find_get_ns()
Message-ID: <20270101015406.FYQ1mvDR-lkp@intel.com>
References: <20261231093555.468837-1-ck@hitmux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231093555.468837-1-ck@hitmux.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_170135_045537_5AA4A3EF 
X-CRM114-Status: GOOD (  13.36  )
X-Spam-Score: -6.0 (------)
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cao,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 742bc5bf1c12d4ca86de3d45fc3347781332dd54]

url:    https://github.com/intel-lab-lkp/linux/commits/Cao-Kai/nvme-use-XArray-for-namespace-lookup-in-nvme_find_get_ns/20261231-173554
base:   742bc5bf1c12d4ca86de3d45fc3347781332dd54
patch link:    https://lore.kernel.org/r/20261231093555.468837-1-ck%40hitmux.com
patch subject: [PATCH] nvme: use XArray for namespace lookup in nvme_find_get_ns()
config: x86_64-randconfig-2103-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101015406.FYQ1mvDR-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101015406.FYQ1mvDR-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/nvme/host/core.c:4349:1-20: nvme_ns_add_to_ctrl_list() asserts &ns->ctrl->namespaces_lock is held but lacks __must_hold(&ns->ctrl->namespaces_lock) or __must_hold_shared(&ns->ctrl->namespaces_lock)
>> drivers/nvme/host/core.c:4368:1-20: nvme_ns_del_from_ctrl_list() asserts &ns->ctrl->namespaces_lock is held but lacks __must_hold(&ns->ctrl->namespaces_lock) or __must_hold_shared(&ns->ctrl->namespaces_lock)

vim +4349 drivers/nvme/host/core.c

  4340	
  4341	/*
  4342	 * Add the namespace to the controller XArray and ordered list.
  4343	 */
  4344	static int nvme_ns_add_to_ctrl_list(struct nvme_ns *ns)
  4345	{
  4346		struct nvme_ns *tmp;
  4347		int ret;
  4348	
> 4349		lockdep_assert_held(&ns->ctrl->namespaces_lock);
  4350	
  4351		ret = xa_insert(&ns->ctrl->namespaces_xa, ns->head->ns_id, ns,
  4352				GFP_KERNEL);
  4353		if (ret)
  4354			return ret;
  4355	
  4356		list_for_each_entry_reverse(tmp, &ns->ctrl->namespaces, list) {
  4357			if (tmp->head->ns_id < ns->head->ns_id) {
  4358				list_add_rcu(&ns->list, &tmp->list);
  4359				return 0;
  4360			}
  4361		}
  4362		list_add_rcu(&ns->list, &ns->ctrl->namespaces);
  4363		return 0;
  4364	}
  4365	
  4366	static void nvme_ns_del_from_ctrl_list(struct nvme_ns *ns)
  4367	{
> 4368		lockdep_assert_held(&ns->ctrl->namespaces_lock);
  4369	
  4370		/*
  4371		 * Use pointer-matched xa_cmpxchg() with gfp=0: storing NULL never
  4372		 * allocates, and double removal from nvme_ns_remove() after
  4373		 * nvme_remove_nsid_range() / nvme_remove_namespaces() is a safe no-op
  4374		 * that cannot erase a newer ns reusing the same nsid.
  4375		 */
  4376		xa_cmpxchg(&ns->ctrl->namespaces_xa, ns->head->ns_id, ns, NULL, 0);
  4377		list_del_rcu(&ns->list);
  4378	}
  4379	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

