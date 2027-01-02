Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC35606A696
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 14:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HY3O3kls;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cxSE613J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VRPC9Sr6fahiqyicGa1/2JHSIA2IXAlpV+zIqUQJbIQ=; b=HY3O3kls5txiXbM5mGbn+Q1pFP
	qcYY6iqrbM8/NGot9Zf8/e1STjsBPrSbOEekBClmbh7/GM6QIIr2IfVaEkStfuXrMiqk6tWxyCDxY
	7io97ZCE9xx1xCuwVn18RRgP2bwAJZe6nx8DKeOEGUWRGSuQIBVqTITXDg9Z1cJPbEO3a71aCVduT
	l21PVYWp3jgvBCa3esjFC1/A9VKuf/Cw6Wm+gVm12vLMCpHkqDhTttNdlsCjQ2kBWzOnmMlkulefm
	OGDecaWDd2E9spmnwrL3LU/6dt+Sk41xu754Eb5CRSKwOtFJJVz6NjFuiJOGgHIPYlqoqC/CTg4zD
	R5CTITcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzvb-00000002cdT-0cJy;
	Sat, 02 Jan 2027 14:17:51 +0000
Received: from mail-pj2-x0a.google.com ([2607:f8b0:4864:39::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzvY-00000002cd9-13E3
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 14:17:50 +0000
Received: by mail-pj2-x0a.google.com with SMTP id 98e67ed59e1d1-3bca6f0fc00so2087519a91.0
        for <linux-nvme@lists.infradead.org>; Sat, 02 Jan 2027 06:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798899467; x=1799504267; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VRPC9Sr6fahiqyicGa1/2JHSIA2IXAlpV+zIqUQJbIQ=;
        b=cxSE613Jv8SB2kQdHarGXX15CSiT54xKmhsqWn7rUUN8qwIt/qre7+SgSbA/ctN4ik
         g6fmMK2nXmqNyD/76XMJ9A2h9hugfbqDsHZhK2jwa7OzPfovfLBC6C8TtiU5GcZS2mul
         +GcduhxHChb7c57itCmHZZTcdTaIlrfSeL3RIFXrDtEpYuhTl3tAmuwYbaqAjv9qjqqj
         2E9xmSuYSxf37/J7/0hQrmtz3uN+CtAgi8Fu83xjStrX6O5+A1G8lGvordovv4VOviVt
         QDHZAR4K0x1VPcDpQUevNSBU/UVnNGvHuEy+Q20D3X5Qn87TXVS5g/coRedfgS5KC1fL
         /EpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899467; x=1799504267;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRPC9Sr6fahiqyicGa1/2JHSIA2IXAlpV+zIqUQJbIQ=;
        b=Da0h+YJqkRZzIq5AF3nWXX3lkwYgyI4MayhyQsDoUgMgZaVy4801ipL8IDRIu5PTmP
         GzAriZshbWMnx15SGPG06G29eiauMYMKWlmLS6m+xjSyme3/z2ykqVJSak8aDlyo5Rm0
         XZ9HExl0eqgylR+Xou/Ud8DbsCFJQ4xH2nl6NYs6l7mA/72QuCpVYx0jwv9oJWIwxGKs
         umA4Tbg5iCSAKkPIFptAxebyZzUE4YSrpUHn7K6lEH4uJfD6PJwMV+ZaD2NuKpAo6nCE
         8mPdQGKdgd/qW2fA60xLNvzqUzx+MM8+yQNHMcX+xzCGo13Bem1HjG+i2KU8zIXFOoK3
         aHdQ==
X-Forwarded-Encrypted: i=1; AL+hErGw/v1kcY/kpnAoy1qwNiH5vqFdsOV/lVPekF8uXcb5s5YjHz/fsYMAzB4WO90AcmPASMSNTaKIsTfF@lists.infradead.org
X-Gm-Message-State: AB4q+uFSAteYC+/hGMuDtwiBLKjjcA+0UaLAPGSnLNQED6sLitaDVAQg
	MSLIPyFb0C1iEZ1AIkYDP7Crj+lBkeaDT1ePxYFUEYVsJNS4bKv4DVD1
X-Gm-Gg: AZFdTZefm898Es1vRlFCEp0pWHXxcXBPprwFEVFYcxTEV++x6kkVWSvZgb2JcgWTKdR
	pBRIPYTW1xSgYK1uC7qx/b+mW9H90EfAv6OfILW/sPZjDMzRmUCuy+eyZjPKZcTKSi5/Ih4i/ak
	b62OudVyxI6ZBfu5YDWySx+G/qrVH+lf8CDccNj/7XTGzKbtLZ2h1SL/3Jk/QIT5BNVOBc4mXD8
	O+4Ip4owXC36LBa3tPelMvPJi9e5ERjQ85+/zagCjR+vBujUAnBhctzu8P9vZpAC+xZx1glvSov
	fMogHzDGkAfoTKUMzqdaS5wZXFiPsw6/schpaAUptYSp6ctCpC5d/nw2R9JpS/gHZWY4u23otIj
	JiB/pFsabTlLNIM0hP3X0qIZLcSzqD9CI7h541hAI3wvMANEdTQhqnXOd2pioMWWOKFpwAiHKC6
	Sj1HCmFwWzHwImxok//ahKNM9cmfBBeJeltt0r0TlPr7FKMuAnp5cBmlGLzMFvNva9YfKnJMjuY
	yew1jsS+lwtsWchS15wPjfyqvDv61L/pHgwRRpfJG9ouypVaWzx9Bmkn/SBjsfZD2iH78oEKLaV
	TuUUoZRBLbA+12cGwMdoXDQISsfrFbOSXGwuCz19Pfgg9QiRft2VCtloaM4=
X-Received: by 2002:a17:90b:3852:b0:3be:dbbc:b703 with SMTP id 98e67ed59e1d1-3bedbbcb929mr1890566a91.28.1798899466964;
        Sat, 02 Jan 2027 06:17:46 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bd31278cb5sm4324618a91.4.2027.01.02.06.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:17:46 -0800 (PST)
From: l1za0.sec@gmail.com
To: hch@lst.de
Cc: sagi@grimberg.me,
	kch@nvidia.com,
	kbusch@kernel.org,
	security@auditcode.ai,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] nvmet-tcp: advertise the command transfer limit as MDTS
Date: Sat,  2 Jan 2027 22:17:39 +0800
Message-Id: <20270102141739.4180675-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_061748_314681_10CF149F 
X-CRM114-Status: GOOD (  20.36  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haocheng Yu <l1za0.sec@gmail.com>

The allocation bound rejects commands larger than 4 MiB, but TCP still
advertises no transport MDTS limit. Report the enforced limit so hosts
split large I/O before submission. Correct the stale PDU size comment.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 4a3f00262a04 ("nvmet-tcp: bound SGL data length before allocating command buffers")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
Validated on Linux 7.4.0-rc7 at commit 
9e74372f2d5d53703018ea93805f0f3315399193 in a QEMU 10.0.3 TCG x86_64 
guest (q35, 1 GiB RAM, two vCPUs, no disk, network device, or host 
share). NVME_CORE, NVME_FABRICS, NVME_TCP, NVME_TARGET and 
NVME_TARGET_TCP are modules; BLK_DEV_RAM with a 64 MiB guest ramdisk is 
enabled; SMP, MODVERSIONS and KALLSYMS_ALL are enabled. The patch only 
modifies nvmet-tcp.ko; the vmlinux and bzImage remain identical before 
and after the patch.

The reproducer uses the guest's NVMe/TCP host and target over loopback. 
The target exports an nvmet namespace backed by /dev/ram0; the host 
connects over TCP and creates /dev/nvme0n1. The C probe first performs 
a 4 MiB aligned O_DIRECT write and read and verifies the pattern, then 
requests max_sectors_kb=8192 and performs the same 8 MiB operations.

Before the patch, the target reported no transport MDTS limit: the host 
showed max_hw_sectors_kb=2147483647 and max_sectors_kb=4096. The 4 MiB 
controls succeeded and matched. Raising max_sectors_kb to 8192 was 
accepted, after which the 8 MiB write and read both failed with EIO. 
The target logged "failed to map data", and the host reported the 
16384-block write and read with DNR status sc=0xf. This occurred in 5 
of 5 fresh boots (LARGE_IO_REJECTED).

With the patch, the host observed max_hw_sectors_kb=4096, derived from 
the advertised MDTS value 10. After requesting max_sectors_kb=8192, the 
effective max_sectors_kb remained 4096. The same 8 MiB O_DIRECT write 
and read both returned 8388608, and the written byte pattern verified 
in full, with no target map failures or I/O errors. This occurred in 
10/10 fresh boots with the original candidate build and 10/10 fresh 
boots with the kernel modules rebuilt from this exact email.

 drivers/nvme/target/tcp.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -24,7 +24,7 @@
 #include "nvmet.h"
 
 #define NVMET_TCP_DEF_INLINE_DATA_SIZE	(4 * PAGE_SIZE)
-#define NVMET_TCP_MAXH2CDATA		0x400000 /* 16M arbitrary limit */
+#define NVMET_TCP_MAXH2CDATA		0x400000 /* 4 MiB */
 #define NVMET_TCP_BACKLOG 128
 
 static int param_store_val(const char *str, int *val, int min, int max)
@@ -2306,10 +2306,17 @@
 			(struct sockaddr *)&queue->sockaddr_peer);
 }
 
+static u8 nvmet_tcp_get_mdts(const struct nvmet_ctrl *ctrl)
+{
+	/* MDTS is expressed in units of the minimum 4 KiB page size. */
+	return ilog2(NVMET_TCP_MAXH2CDATA) - 12;
+}
+
 static const struct nvmet_fabrics_ops nvmet_tcp_ops = {
 	.owner			= THIS_MODULE,
 	.type			= NVMF_TRTYPE_TCP,
 	.msdbd			= 1,
+	.get_mdts		= nvmet_tcp_get_mdts,
 	.add_port		= nvmet_tcp_add_port,
 	.remove_port		= nvmet_tcp_remove_port,
 	.queue_response		= nvmet_tcp_queue_response,

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0


===== io_probe.c =====

#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/fs.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/stat.h>
#include <sys/sysmacros.h>
#include <sys/types.h>
#include <unistd.h>

#define KIB 1024UL
#define MIB (1024UL * 1024UL)
#define LARGE_BYTES (8 * MIB)
#define SMALL_BYTES (4 * MIB)
#define PAGE_ALIGN 4096UL

static void read_trimmed(const char *path, char *out, size_t cap)
{
	int fd = open(path, O_RDONLY | O_CLOEXEC);
	ssize_t n;
	size_t end;

	if (fd < 0) {
		snprintf(out, cap, "<errno %d>", errno);
		return;
	}
	n = read(fd, out, cap ? cap - 1 : 0);
	if (n < 0) {
		snprintf(out, cap, "<errno %d>", errno);
		close(fd);
		return;
	}
	out[n] = '\0';
	end = strlen(out);
	while (end && (out[end - 1] == '\n' || out[end - 1] == ' '))
		out[--end] = '\0';
	close(fd);
}

static int write_knob(const char *path, const char *value)
{
	int fd = open(path, O_WRONLY | O_CLOEXEC);
	ssize_t n;
	int e = 0;

	if (fd < 0) {
		e = errno;
		printf("SET_MAX_SECTORS_KB requested=%s rc=-1 errno=%d(%s)\n",
		       value, e, strerror(e));
		return -e;
	}
	n = write(fd, value, strlen(value));
	if (n < 0) {
		e = errno;
		close(fd);
		printf("SET_MAX_SECTORS_KB requested=%s rc=-1 errno=%d(%s)\n",
		       value, e, strerror(e));
		return -e;
	}
	close(fd);
	printf("SET_MAX_SECTORS_KB requested=%s rc=%zd\n", value, n);
	return 0;
}

static void dump_limits(const char *phase)
{
	char hw[80], cur[80], lbs[80], mps[80];

	read_trimmed("/sys/class/block/nvme0n1/queue/max_hw_sectors_kb", hw, sizeof(hw));
	read_trimmed("/sys/class/block/nvme0n1/queue/max_sectors_kb", cur, sizeof(cur));
	read_trimmed("/sys/class/block/nvme0n1/queue/logical_block_size", lbs, sizeof(lbs));
	read_trimmed("/sys/class/block/nvme0n1/queue/max_segment_size", mps, sizeof(mps));
	printf("QUEUE phase=%s max_hw_sectors_kb=%s max_sectors_kb=%s logical_block_size=%s max_segment_size=%s\n",
	       phase, hw, cur, lbs, mps);
}

static uint32_t pattern_byte(size_t pos)
{
	return (uint32_t)((pos * 37U + (pos >> 12) * 13U + 0x5aU) & 0xffU);
}

static void fill_pattern(unsigned char *buf, size_t len)
{
	size_t i;

	for (i = 0; i < len; i++)
		buf[i] = (unsigned char)pattern_byte(i);
}

static int check_pattern(const unsigned char *buf, size_t len, size_t *bad)
{
	size_t i;

	*bad = 0;
	for (i = 0; i < len; i++) {
		if (buf[i] != (unsigned char)pattern_byte(i)) {
			if ((*bad)++ == 0)
				printf("PATTERN_FIRST_MISMATCH offset=%zu got=0x%02x expected=0x%02x\n",
				       i, buf[i], (unsigned char)pattern_byte(i));
		}
	}
	return *bad == 0 ? 0 : -1;
}

static ssize_t do_pwrite(int fd, void *buf, size_t len)
{
	ssize_t n;

	errno = 0;
	n = pwrite(fd, buf, len, 0);
	printf("DIRECT_WRITE bytes=%zu rc=%zd errno=%d(%s)\n", len, n, n < 0 ? errno : 0,
	       n < 0 ? strerror(errno) : "ok");
	return n;
}

static ssize_t do_pread(int fd, void *buf, size_t len)
{
	ssize_t n;

	memset(buf, 0, len);
	errno = 0;
	n = pread(fd, buf, len, 0);
	printf("DIRECT_READ bytes=%zu rc=%zd errno=%d(%s)\n", len, n, n < 0 ? errno : 0,
	       n < 0 ? strerror(errno) : "ok");
	return n;
}

int main(int argc, char **argv)
{
	const char *path = argc > 1 ? argv[1] : "/dev/nvme0n1";
	unsigned char *wbuf = NULL, *rbuf = NULL;
	unsigned long long capacity = 0;
	ssize_t wr, rd;
	size_t bad = 0;
	int fd, rc;

	printf("NVMETTCP_IO_BEGIN path=%s\n", path);
	dump_limits("initial");
	fd = open(path, O_RDWR | O_DIRECT | O_CLOEXEC);
	if (fd < 0) {
		printf("NVMETTCP_IO_FAIL stage=open errno=%d(%s)\n", errno, strerror(errno));
		return 10;
	}
	if (ioctl(fd, BLKGETSIZE64, &capacity) == 0)
		printf("CAPACITY_BYTES=%llu\n", capacity);
	else
		printf("CAPACITY_BYTES=<errno %d>\n", errno);
	if (posix_memalign((void **)&wbuf, PAGE_ALIGN, LARGE_BYTES) ||
	    posix_memalign((void **)&rbuf, PAGE_ALIGN, LARGE_BYTES)) {
		printf("NVMETTCP_IO_FAIL stage=alloc\n");
		return 11;
	}
	fill_pattern(wbuf, LARGE_BYTES);

	/* Control: at or below the allocation ceiling, both reads and writes. */
	wr = do_pwrite(fd, wbuf, SMALL_BYTES);
	rd = do_pread(fd, rbuf, SMALL_BYTES);
	rc = rd == SMALL_BYTES ? check_pattern(rbuf, SMALL_BYTES, &bad) : -1;
	printf("CONTROL_4M write_ok=%d read_ok=%d data_ok=%d bad_bytes=%zu\n",
	       wr == SMALL_BYTES, rd == SMALL_BYTES, rc == 0, bad);

	/* Let a host that trusts MDTS=0 submit a request larger than 4 MiB.
	 * On a host bounded by MDTS this write is expected to be rejected and
	 * the existing max_sectors_kb remains clamped to max_hw_sectors_kb. */
	write_knob("/sys/class/block/nvme0n1/queue/max_sectors_kb", "8192\n");
	usleep(100000);
	dump_limits("after_request_8192");

	wr = do_pwrite(fd, wbuf, LARGE_BYTES);
	rd = do_pread(fd, rbuf, LARGE_BYTES);
	if (rd == LARGE_BYTES) {
		rc = check_pattern(rbuf, LARGE_BYTES, &bad);
		printf("LARGE_8M_WRITE_OK=%d LARGE_8M_READ_OK=%d DATA_MATCH=%d bad_bytes=%zu\n",
		       wr == LARGE_BYTES, rd == LARGE_BYTES, rc == 0, bad);
	} else {
		printf("LARGE_8M_WRITE_OK=%d LARGE_8M_READ_OK=0 DATA_MATCH=0\n",
		       wr == LARGE_BYTES);
	}
	if (wr == LARGE_BYTES && rd == LARGE_BYTES && bad == 0)
		printf("NVMETTCP_IO_RESULT=LARGE_IO_SPLIT_AND_VERIFIED\n");
	else if (wr < 0 && rd < 0)
		printf("NVMETTCP_IO_RESULT=LARGE_IO_REJECTED\n");
	else
		printf("NVMETTCP_IO_RESULT=UNEXPECTED write_rc=%zd read_rc=%zd bad=%zu\n",
		       wr, rd, bad);
	close(fd);
	return 0;
}

