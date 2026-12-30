Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23BBA60A262C
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 21:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l49/3N1h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:From:Subject
	:Message-ID:Date:MIME-Version:Reply-To:Cc:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8zLPH2sU5zZQvB7ycVaGwTEDvBOfykdQ3ZdIufyvado=; b=l49/3N1h6UGUS0amSRZLw2SnSi
	IxiTcDu6fRP+eOxvIF34NQ703p1YSTuEzR5gsX9gqS6con3ZP/FsbbCm/J6B5RsLEn+znqkIXdk2s
	W4VREM5Wxws2XGFawQFLIi6sukKzDsgJpkA4KOuBXDfY6STmQ86mFfTsIiVK0ilM0OkYYFu0ROqht
	1lTOqtD1zg9A1faLTxcTPm/FdA3rFEivzouV1V2A+t3HZBZMuekylS5KiSNTAHg5HfJEhgZugcWnW
	MfY/NEQ9i8xyohhae7SZR/wCB8vKuVkOzo/DWT8jR1J1c/bZ/KDVf7sNYUxLEp8KPAh0Oof8imCa3
	G/aO/6wA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1CK-00000006Q96-2sC7;
	Wed, 30 Dec 2026 21:27:04 +0000
Received: from mail-oi2-f7.google.com ([74.125.231.199])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1CI-00000006Q8C-03CB
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 21:27:03 +0000
Received: by mail-oi2-f7.google.com with SMTP id 5614622812f47-4b39374fab5so3163896b6e.1
        for <linux-nvme@lists.infradead.org>; Wed, 30 Dec 2026 13:27:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798666020; x=1799270820;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zLPH2sU5zZQvB7ycVaGwTEDvBOfykdQ3ZdIufyvado=;
        b=Xet9FvhcR+YZdbnwKWd15+z8p2KRXmBWLykO7E37hs9JRAzXa4ETh7wRtlO1aKVtNR
         8fp1Z280Ar03hNaw3v4gxjTDgUUAPb792k6Tns7eEDJzIH9wT8QLTypppNhv5pMJTq1/
         NzJi2lt4wwmxDuPTl+BhSoRa3/JaWJwYx4O/8lYsP6PrDxb0YvklIlC8h2YcBBqb6SEM
         SQN11xa1mni9b7PYTFzJksV6adXMXGL0fur+nWhFTe7imhg6Cw2Eez8BatvDc10TChrB
         u/Bl8pTyyecYeoUwDLtcwanRlNmcIvwCIs61F1thNvPAT+07+rq6QugchPCdPGZtacnA
         gAUQ==
X-Forwarded-Encrypted: i=1; AL+hErHXiKtVwzZ9nLiKQy+6ydvKa2Rk5b2zAOXxvisSwxP9fy7c5H122Oj2ydpGOBAY5WUNLH33ZuSSZM6l@lists.infradead.org
X-Gm-Message-State: AB4q+uH1Gokq0Ye/YiHT2oHXzSzbBH4cW9HQXKV/nvuTe6hyXGSMg3ju
	ZmTcsJpjbBw0YAW32Z7+046jIIxAQkvCKtZ5p93YpEyxZzgG1CI8NKmIPOb7TfjPMyCr5TRNQKk
	BqXbuSC5yXm9EJ3CLZHkO8bHBwoRnSJbP07KcODRNbfx/C7DPCYqDJc8PAX4=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4f06:b0:582:54a2:3334 with SMTP id
 5614622812f47-589a4a6c08cmr23909461b6e.41.1798666020212; Wed, 30 Dec 2026
 13:27:00 -0800 (PST)
Date: Wed, 30 Dec 2026 13:27:00 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b357724.2d87765f.1a89df.001c.GAE@google.com>
Subject: [syzbot] [nvme?] WARNING in ib_cq_pool_cleanup (2)
From: syzbot <syzbot+eb701385dbdbe1c66bcc@syzkaller.appspotmail.com>
To: edwards@nvidia.com, ernis@linux.microsoft.com, hch@lst.de, jgg@ziepe.ca, 
	leon@kernel.org, linux-kernel@vger.kernel.org, linux-nvme@lists.infradead.org, 
	linux-rdma@vger.kernel.org, metze@samba.org, michaelgur@nvidia.com, 
	phaddad@nvidia.com, sagi@grimberg.me, swise@opengridcomputing.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_132702_083071_0F0BB092 
X-CRM114-Status: UNSURE (   9.74  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.6 (+)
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

syzbot found the following issue on:

HEAD commit:    9c9253b2eda8 Merge branch 'for-next/core' into for-kernelci
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git for-kernelci
console output: https://syzkaller.appspot.com/x/log.txt?x=1334de6b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=17a56a55036ef4ac
dashboard link: https://syzkaller.appspot.com/bug?extid=eb701385dbdbe1c66bcc
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: arm64
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=10079039580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/e592b7e2107f/disk-9c9253b2.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/194ce61e5e54/vmlinux-9c9253b2.xz
kernel image: https://storage.googleapis.com/syzbot-assets/17c20f101264/Image-9c9253b2.gz.xz

The issue was bisected by AI to:

commit e87a911fed07e368c6f97e75152e6297a7dfba48
Author: Steve Wise <swise@opengridcomputing.com>
Date:   Fri Sep 2 16:01:54 2016 +0000

    nvme-rdma: use ib_client API to detect device removal

reasoning:      https://syzkaller.appspot.com/ai_job?id=33fa2663-e34d-47bc-8203-67ad53bf4c98

AI-generated root cause summary:
In drivers/nvme/host/rdma.c, both nvme_rdma_alloc_queue() (lines 632-633) and
nvme_rdma_free_queue() (lines 661-662) call rdma_destroy_id(queue->cm_id) before
nvme_rdma_destroy_queue_ib(queue), which destroys the MR pools/QP and returns
pooled CQ entries via ib_cq_pool_put(). Destroying cm_id first drops the cma_dev
reference and unblocks cma_remove_one() -> cma_process_remove() during
ib_unregister_device() while the queue still holds its pooled CQEs, QP, MR pool,
and PD on the device. Because nvme_rdma_create_ctrl() only adds ctrl to
nvme_rdma_ctrl_list after nvme_rdma_setup_ctrl() succeeds,
nvme_rdma_remove_one() does not find or wait for a controller still in setup or
failure unwind. Consequently, disable_device() invokes ib_cq_pool_cleanup()
before nvme_rdma_free_cq() -> ib_cq_pool_put() runs, triggering
WARN_ON(cq->cqe_used) (with cqe_used == 129 / 0x81, matching the NVMe-RDMA admin
queue reservation 4 * NVME_AQ_DEPTH + 1) and allowing ib_device teardown to race
with queue destruction.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=eb701385dbdbe1c66bcc

AI patch candidate, your feedback is welcome:
nvme-rdma: synchronize device removal with queue and PD teardown
https://lore.kernel.org/all/c8afab9f-4a18-4215-83ca-3c3afb3cffbf@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+eb701385dbdbe1c66bcc@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: e87a911fed07 ("nvme-rdma: use ib_client API to detect device removal")

------------[ cut here ]------------
WARNING: drivers/infiniband/core/cq.c:370 at ib_cq_pool_cleanup+0x198/0x21c drivers/infiniband/core/cq.c:370, CPU#1: syz.3.20/5053
Modules linked in:
CPU: 1 UID: 0 PID: 5053 Comm: syz.3.20 Not tainted syzkaller #0 PREEMPT 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
pstate: 83400005 (Nzcv daif +PAN -UAO +TCO +DIT -SSBS BTYPE=--)
pc : ib_cq_pool_cleanup+0x198/0x21c drivers/infiniband/core/cq.c:370
lr : ib_cq_pool_cleanup+0x198/0x21c drivers/infiniband/core/cq.c:370
sp : ffff80009b926e50
x29: ffff80009b926e60 x28: dfff800000000000 x27: 1fffe0001ad99b08
x26: ffff0000d6cce040 x25: ffff0000d374d148 x24: 0000000000000000
x23: dead000000000100 x22: dfff800000000000 x21: 0000000000000081
x20: ffff0000d6ccd840 x19: ffff0000d374cee0 x18: 00000000ffffffff
x17: ffff0001ace733e5 x16: ffff0000d7649d94 x15: ffff800084c918fc
x14: 00000000005c333d x13: 0000000000000001 x12: 0000000000000000
x11: 0000000000000000 x10: ffff70001152eb44 x9 : 0000000000000000
x8 : 0000000000000000 x7 : 0000000000000000 x6 : 0000000000000000
x5 : 0000000000000000 x4 : 0000000000000000 x3 : ffff8000844be010
x2 : 0000000000000081 x1 : ffff0000d7649d80 x0 : 0000000000000000
Call trace:
 ib_cq_pool_cleanup+0x198/0x21c drivers/infiniband/core/cq.c:370 (P)
 disable_device+0x144/0x240 drivers/infiniband/core/device.c:1328
 __ib_unregister_device+0x214/0x33c drivers/infiniband/core/device.c:1571
 ib_unregister_device_and_put+0x5c/0x80 drivers/infiniband/core/device.c:1636
 nldev_dellink+0x338/0x37c drivers/infiniband/core/nldev.c:1906
 rdma_nl_rcv_msg drivers/infiniband/core/netlink.c:-1 [inline]
 rdma_nl_rcv_skb drivers/infiniband/core/netlink.c:239 [inline]
 rdma_nl_rcv+0x4f0/0x814 drivers/infiniband/core/netlink.c:259
 netlink_unicast_kernel net/netlink/af_netlink.c:1336 [inline]
 netlink_unicast+0x73c/0x934 net/netlink/af_netlink.c:1362
 netlink_sendmsg+0x670/0x98c net/netlink/af_netlink.c:1921
 sock_sendmsg_nosec net/socket.c:800 [inline]
 __sock_sendmsg+0xc8/0x188 net/socket.c:818
 ____sys_sendmsg+0x388/0x658 net/socket.c:2713
 ___sys_sendmsg+0x1d0/0x278 net/socket.c:2770
 __sys_sendmsg+0x158/0x204 net/socket.c:2802
 __do_sys_sendmsg net/socket.c:2807 [inline]
 __se_sys_sendmsg net/socket.c:2805 [inline]
 __arm64_sys_sendmsg+0x88/0x9c net/socket.c:2805
 __invoke_syscall arch/arm64/kernel/syscall.c:35 [inline]
 invoke_syscall+0x98/0x244 arch/arm64/kernel/syscall.c:49
 el0_svc_common+0xec/0x23c arch/arm64/kernel/syscall.c:121
 do_el0_svc+0x4c/0x5c arch/arm64/kernel/syscall.c:140
 el0_svc+0x60/0x1d8 arch/arm64/kernel/entry-common.c:797
 el0t_64_sync_handler+0x44/0x104 arch/arm64/kernel/entry-common.c:816
 el0t_64_sync+0x198/0x19c arch/arm64/kernel/entry.S:606
irq event stamp: 9536
hardirqs last  enabled at (9535): [<ffff800080c0df64>] kasan_quarantine_put+0xb4/0x1c4 mm/kasan/quarantine.c:234
hardirqs last disabled at (9536): [<ffff80008698d5e0>] el1_brk64+0x20/0x54 arch/arm64/kernel/entry-common.c:484
softirqs last  enabled at (7174): [<ffff800084cb00ac>] sock_orphan include/net/sock.h:2146 [inline]
softirqs last  enabled at (7174): [<ffff800084cb00ac>] sk_common_release+0x138/0x284 net/core/sock.c:4151
softirqs last disabled at (7172): [<ffff800084cb002c>] sock_orphan include/net/sock.h:2142 [inline]
softirqs last disabled at (7172): [<ffff800084cb002c>] sk_common_release+0xb8/0x284 net/core/sock.c:4151
---[ end trace 0000000000000000 ]---


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup

