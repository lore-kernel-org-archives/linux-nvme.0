Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E17606A32F
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 09:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ExHCL9W8;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.net header.i=d.scheller@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=n3/6h2pL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=weVEp90vlx3qwytqIpezDk1cD+NiXb5YSmaUrvZvQl8=; b=ExHCL9W8vYgdlH
	X7eErJ2lZd9fnfpJXs1Adv96a3+oy272U1hOkcQgkFYWUiXWnFnnYshutPmqfxXV3mhhoULiYPCp8
	TLECVp7fOIuLNhpu1ikhvsiFJjP80nWgq1YkNbJ2Lsc6B165SxAWk71jLMKNF4i+nqPUzD0I+qzCl
	tdp66KlrFjQdNIlDN7OkAa3Tqcf+3Yb1Y3olyUS0BY6gsjLMtGDzmyHjFxP9jZjhS+ouK0fcMxYc+
	gSYs4OYprSbxyDRCsNRye3jWR1T3HlXUQYpmf/3/S0e3rGAkGqCspIWmStULyG7NU6h2QhAtuZUgT
	xYIN5NyZLGxV2rfSpoRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPaG-0000000HMTo-1V6y;
	Fri, 04 Dec 2026 09:28:04 +0000
Received: from mout.gmx.net ([212.227.15.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPZz-0000000HMQ9-2JOw
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 09:28:02 +0000
DKIM2-Signature: i=1; m=1; t=1796376462;
 mf=PGQuc2NoZWxsZXJAZ214Lm5ldD4=;
 rt=PGxpbnV4LW52bWVAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
 d=gmx.net;
 s=s31663417:rsa-sha256:INwEIAjKyGVtJbvZ91uMHAFYYWcO
   Lans6wzmM9mYWvGAIpU6VSUObzs13BYtKoteTZwd8z2Z7rPPp+3BGZDx5F312jI1FEx5BivdvuP
   YdI4wG7dQUHS3CyRM1tru+YWrkXaHM2jBkLoMxpN3M5Y/9rKcRgFbADLdj47DP4a6HSPqj+77Mg
   bRf9mQNbMM0ncD6X584xFQuK5x6/Bdm2ZhvhrzZWf79/MaxIgIZrd0rMX9diQ0oPhJ5D0mecwHq
   P4PJaFFqchofitypqAYLrM1UgqrZL5mqkMy9VzJKcCEC8Hq4vHxeYxj/v9FkXrX6WlRLR6WuZft
   cKnhiGvLWLQTYQ==;
Message-Instance: m=1;
 h=sha256:
   UMiu26CkuFwGQUGY2WJZ2FeSuJ61RSh55TmfZoxSI98=:
   TzqTAf3UfdlRoA6nf9XKD/hNMhgTVdpw6QD48gzxT0I=,
  sha512:
   to+N0OIzMChN73YUAmBPZBsOZMwq0BLco/Tb1u7gENjod8TVKx8gDC5IL7+kigWYfxBwKianjSHad8kWHWjcbg==:
   57OpwgjOWNzUht/NfhvJ3FGFZlHo89vJRxa72YnDRUms6QT5kGyCDa6eTttifCjEGztc7AzvN7vmQSFtADW6Rg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1796376462; x=1796981262; i=d.scheller@gmx.net;
	bh=weVEp90vlx3qwytqIpezDk1cD+NiXb5YSmaUrvZvQl8=;
	h=X-UI-Sender-Class:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=n3/6h2pLARb9FP1zTyD4wSl9NMCS3AYwvQfaJqnPfqwHF04MEzm+GmV3U6Z68L82
	 OnRNozdHlCADvAtlP9JZLCBq2iwO4QanWk0fP5/Kr5Co0w6zuEIzKcNF2A8CxUxJh
	 mqbifKsrCtft3wRt3ZPWG1wp6iXFvS6bnwl4pF5CLl/zVxHJ1jAQ77YTx3HBSYbqK
	 8Viu1EBdwKjtEixFphPLoV1cPAGp5OWcarkBlfjMe4ZSF5Obz2FxiRwbbMAW/8LUW
	 pY0YjSC4ho2mvuil6psGp+hq8Sgxmr1MKK5N2C3XWly/EXahNg6lI9fv0X2j6feKS
	 VlJECtGSwelQnO36Mw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mqb1W-1yCvGw11Zw-00hJX4; Fri, 04
 Dec 2026 10:27:42 +0100
Received: from localhost (talarian.wuest.de [192.168.0.122])
	by methusalisk.wuest.de (Postfix) with ESMTP id 93A4B41A0A53;
	Fri, 04 Dec 2026 10:27:41 +0100 (CET)
Date: Fri, 4 Dec 2026 10:27:41 +0100
From: Daniel Scheller <d.scheller@gmx.net>
To: Christoph Hellwig <hch@lst.de>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Sagi
 Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org
Subject: Re: [PATCH] nvme-pci: add NVME_QUIRK_NO_FUA for Kingston KC3000
 w/Phison E18 controller
Message-ID: <20261204102741.000052d5@gmx.net>
In-Reply-To: <20261204081844.GA17125@lst.de>
References: <20261203-nvme-kc3000-nofua-v1-1-6639a5aadcf1@gmx.net>
	<20261204081844.GA17125@lst.de>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:8EZHO+Mt7r/Fg2LnhWykYxTChdvMFjxhi4QZGLpTLRBkP7rG3pn
 NmOxUfLcXN2APe6X59Gt1QyDSkqRaXXbRhQI6HPmurepUWHkgWSS5BYt+Hbcxe+aKaugdPd
 me2un1f9lozgqWVnqI9uXVIz9l9GychXi0RiA+g8xLRHhtR3N0x2SowKb8tsuNo/NeRKr57
 vf6cOcqtd171/xvVF0Awg==
UI-OutboundReport: notjunk:1;M01:P0:1liZq3jRpD0=;ht8uQ/52DYSPQdPeEPN59hbqFye mtMnu3LuHMDbFJoxLjj/Qz1I4tYV3mtJuGlCEBGXe2Ml3BfTW5E8xQP79xBvj/UKVeiXq7GCJ S2SS/FT1A+406BIAP6WEIDXC1joGhrrZjdojC1ynrTfuhgEQpu1f7m6ZyuUxF6KvdLkhwxqG1 mahqBqXKd5MuJZzeFIyeQkBy6BhuxgmS6M7oArKbOsvmfYfEGigyxvSqY3OgN3hwh4oqv51d+ 1S4oTF5wFeWgR0jJdzUOWaXMYS+pYn5OjiBaEn/say70JkD2171SvNPH0yo+HO6fB03ljlP1d VuiDzPLw6FZ9ioYMtp7VjpSiaOokFmihBJ0WOsY15Ttw2wUqkc/BOu2DENf/qfeM70ufBNCB1 //EQtmIWkd/jWU7Vl1moYsSM6SUWN18OxAlvcrJZVr7A7r7EQ0gdprorshg/HmxLAdvAt+S61 TTlMPvyif/1eMK9Awn3dFYsaYlQMdEHeWntQ385HFM+lJWuumy4O1XO8eKr0Us/XmB/cKTUWv Ebbl0Lxm9WRzs1k0FwVSFybSFeMeEbbKkClTclNFc54EP18/ZUS2CNMJJLTy5md0YMPirpw2W PIaOuFmpD1vJG5JfnQni0lZt8cjXVB9ME8v4s/qFI7VUH/sdb9iY7UDAO4kH3aMRHW1jWgKeH jSIt1XshAyYTBmg0tiCpCwsH6LyOeePfkPaONcfN01eDERvujpgzQCWdeVQ7ajnwdrdE7PGNx 2rFHNiSznJBSBsihhi8FTY/GepmRWErQR7kltxrojyfYRu/pY6RSBiLqvdkXrc+uOC+SRYofs IFPyh3K2p7GJAiNSMItRzyppSiD4fdnMzcwA0FmRRjKl1qHnoAMziXbTJbtU92/3PVbVVI+N5 G5J+JnyN3rUnO+5b44zvq4RnQYFr+gxUo4esfYYrUfy4bCXsm7vMRcMFGJ/+LYKa+mi3h7RPa /blEFea+Pm7GPVpVjADSx0SDDz3xiAdMshbIXJOEfWVjybCx5punWPIHURawnwynIZ3Wpp+SA 41vTKIAT3LoHEaC9RKoNi2lCFBT0xs3l697RZuRP+7j4tvLoMGfPSEA2Zjv/5X2hJYP3rQqfC bZX3Kh2ZjeEEkgau1ocHHVa2jHTRT7mL6m25JRhvQKCMzYq1ZKsQBuhHARWGYw5gUZu1yreUC kly5wB8s/or2Cmdx8t+N+zpxzODB45adt0GFYjrEEZi2QyjLRjHlYja1cmqOUdnyRl1cgOAWs IPEhGoG4OvLU/II6jh/xe08ECLOL7YFRWPsZ3s71ppH0E8tlahcLTiSa72hWmtSJmddPhBU/i lIM8d7t5Hn6ikwrLn3m13RJ1NZzMEgiBwJ7CpS4s3S5KlxM8velHhOvw8hFhPl/2ENZkwZ70s ldax87jxpJfO6LrhTyrFw0WAoUB1/TxRwpIb+KtIIg5345P35t2XY7mT/cOWBUSgLl7GJhNVJ VYyZUc0WRx0tRWL1pFx/EznrPFQ2w7fLuvQhzhnYY/xy33ReJd/xDtsqVoMOshvE99rz9PN5E AZIxtMK3XqDLzfxYGGZUj9FERted88IdRyzNqbirFzhXSOD2vzJoevw3US754jgzDfw/auEJd XppWn56SPrwrkKxz8H2Es2RT3+XtaUZ/Cr1UFuv/KcFbAS+lrCZ8F61r2rfSLhZtRChvxB3Nz 3oXAkYeTZcnUdgMhPpFj2f6oA8jtjQjtfBIY5PsEod90lR2H6lkD46kXYqMu7s5TiBtzoNKO/ zR43BOhUvMBR3CoOhYjWITmxMKmnPTD3gTCHCVmsaQrj3UTCuSGS4DZFh6UghternBcbLufvQ S7Xq5csyjePXaLNyM4itrpb2MbzkFQhqbP+EpOznXLb7Jtqqa1VoBHFUexJulQoXll6vmtYh8 I2JR1qNGJZAVpi4zY909uwjAEUpJfv1vuGrMgrsn3csHDN+6lh3/48NlWoQdADLRdHqIgPyQV dM9K6n8YiKHdKr1u2jaQAoGBtMi/8T1RgZXrMP7Suk+9mh4CR6WOCB542KPk2H9e5veOpwAlq KovY5KaKFSwvyA/gSgRF7SjUnd5IMsTGlVSa4GG80trQMUrz46ofidhwsQw+SxOU3x6kxViUJ 0pz5sLZbtNFffu+HZqelIBdiQINyqorWDJoWgGQT9hEq4epekXqS8GNv7iO0j5x+5trfGUEGZ Y7zHncNdEyD3cLqzwbZ07BAlJt1Rns+dXJw0hTvlMqXjnP2W2Aqojpx8MQtKZyMv2kEgLXY39 Rk4sqwilVpNN0dsn2gE80jcJZuJ8W1u1jLykEzZ2OSk14+2DJn32PvAmJ3Y4EM7BN0/K5GxuF vxqqgPQ3PREFRKc08AXbovzXp4UxK5fZbGqFr0INb/w66c9pBYd/NAkbiOvbMwypmIEyLY1AQ TmbdhtYBIS1KaAueaFppAEGPR2DLoPQXtPORkrJnC2t4WJMB9on/vCfOIBx1eu16/4KGv7sQ0 tK5DxBlFR/6SdOATUMpit4zYIJPit9JBMz+Cw9qP1tGMTj+rJkFXkDy6ThRQez4bCXEuDB1mD 58XrzOG03OvUn3Y9h6Bq/lgr/iJyM6vwkisUEhyRIpm0lMItHJUtVuUTr1nbX7DnUhfgtYbQ7 wFuaIsbZKTVRyYyo6/INfYGfwimJCDJKEXA3/jvD82y9d2n6yKKerTFjpm2/TbKXbXq33C33M sOU4Lkh0hlJwu/f9n+HoL/QgH8U/2Kg+OVEmugno1zPQmeYaQTnN9jJ4o3wZfXky8ua4D3BJS u37P9q8URg7mA80l4ZNqJyrUoBYJpbz0fjtDAqT8bCQsmxVQfDplcrAtUk99wXIQSfvhrY1fK goVj+ZzAP31Q8dZb9/68Y7ZeKpg2kC0P0s0M6OEwU4D03moCGG1eQmtJtyhkzeiAWEze0vDu4 ccqPXOIK5oEeOiIyUKYT0DRl+eOFmuYPkdzlRadFm3JLCE0G3+k+XC5FL/BECklV6PXk47BIj vQ/jVPRD/66+x6de+N508ib4kZIFnX+w8teFgIGKi/HyyGfZp6HdcpOVIEMWP5BjlzkwR17UR n2U8qMTPTXDYHd3M+uXtDTX17qQXJbZn/YLTeby5eMi5aauFm/5Q9/yXRfSpdrEReVoNBKWU2 YZEpFkh9SMgmHj6EcfanyiwTkCao52GnPBjyZ8xVmuLJMVCCz8J3yrT2tkJKHgk2DL11eZ3vv qq+eqK958cItxUPDpHH/DCaiVwTWA5kw8MJGurydddtzwcu1GLdF4IBsTGI1gWR+QKvNAnEsi w9d73VbZRa+r2AX1YJmTJS5bXpputYS0tQjSu+Xey38i8J8jlhlKV68Yrztqdq+cTiAVaPhXB hIADCMlZ3EANAt3bQ+AKbeKNW1oWW+DgkrYfQGfa9Vc3AI3floM5eMdRAmf7C4PSL6Y2treoZ CKL+KkMZ8Oa538ZV8Bxr1MkkDf8+Rq1vfG4LJHaAq8Ydyu1pMzVGWL6et2XGsFk/d1F9OIAv/ 4zB4OaXKE4Mv1P9yveMPNw3tBqNxBtayXIFv2VBszBVCu+E/N09Q+cnwYXR4VeEXHRdmT7qub Xi1K6uZ/KTgABvfXZhk25cU5Ww2tkXHg6qsgOVCuB5cRLjLHqttHoGEILd7Ij+1si7wxpIVHb BwNs8/KwbDtfbqcU2ppSe5Qwx2TmchaRoKrllPDKkL19LjhlrHHIJOkuRrfXSOiGNvVMMGIwy lueR3FBvXu1qSx2gChy1HN0uS1KBL0S4aAAt/GddSYF4PZJGcH2YA+/85c3Zb8xElQEVR/8+X Z3yvFak9EOF/JdFHblPo3OX88c9heZDwRPWk/roJtdCMLqvNoz+WQ1BU6pq3n/74CeE1ePojV oBJ/YjVOvBcNhRZjW+EgwaoVdwIGD6J2qgA/pWN1o6E3UhlVK9yZsWQ83VMpEtkrigbU/nvaB
 aCwnWe03oaynZnLCVG09EiOK8z317SX9q3sEMRDsnIR5xGTWlYW0MtLd66FFDqsOm3P5kZZX1 ElE+npQnxN8qtgkaES209JUP+ieSm4EnEXxJj1xrNv4ZkQ0hJaABBtB1FuobqbNxUiarkX37e 58eeKcPOdD7w10Hrk+V7p+1Fxlzfa3pd5mo/2Ytyp6imiitEOYJZlvPKaqHQjltGbcBgUP6K4 v86GMpwun+DmwRUuZeUKpqn5uouNB8w0onuOj2Izpg13ll9FlrOzctDglJHuc9IdB7G8lyYce WdkXrfXiE1tXRRshQcGygqrvza5rni3IyPSA9dMJWzcShzFglKOv1rFSz/B8TmAffqc0RX7nG jjYSFVdR0YQFjRs+IgDWkm9G5dz0UvAFzPwoC+kLGH1nhHibHR+RRP3PhD8tFcNTYWY0Zh5gN DwkAFi6K6wXIA1YH9osHqPYVeGkD6weQEdljzrPP5cV9O0+FinCfO6qvSS+tSjvZhYPCeCAsu lBiN+eoOIOfdx/YNEAdzuNEuyh1avEdQvp8NdbjBMqt4Q/bTReTFjUE3RCZpyPi6Sc5RVDqQ1 hadqyzUFrbtUyamvSGW7KcgjiFfYeN+ZbxLsFpWeDhqjdmHxgTaKQOS9mxUYzOL+FQSorfg4H 9dnYYyNZvfI/iyUbHBMk8tqj8Wdcsy2cH+rzI/yH0B8rNPoIA+7K7Qu7dMnmuq2nNqQ9V9S/Q NxEBnn0WFr3kVyy1SG6SxUzne4gkoFdwwGNNLIlz0b8kZlJefHZPHDOKb25OczzUjy3TezTol NrPVmJuR0/OmcJe+Br2b9cr0Mi3gEr5x3Rwjp9lBrpiI28hKo+9qII7ESFcq5yKauuO9lFbUf E39YhbuLqB+pmqZKjY4LX6Cz72YtP17nl5aGiNgU5VC549eIzMNnVPTPP8HdHnfPckP9HqDx3 XpCN2xiBoMlU5P/udk8eHHN8Ky05FOOYWUln0+/p1loFdmOSnPOUivpK0zyJsk5go/xdrBa6k dvW3u6F/6Pb96gvb5bBxIcouQdQq00lRMErsd1ckWuVFaKamNrEj7zVzBIoFYsyLtJHbitdEJ Wtki51p7X/jT5/hyx2+pDXve8Rap/ZxZCIDD/mmU7RPwTPcyP9geMjwRJfyKx7S5EVzSQmTRt hTbk06Na4Vjr9EqJNPbwgfuweZZHg5ru3NHECtk0PC37TBrsUO+TsmSmSIE0XkTnE9z340ca7 z9pOZ4O288M5NwFsfclw+AqnEDgQBHKGbCtXUXu96yEoDsNWxcZubNVJxeIL2ZUTA5BR8vy1I NpX3F87Xd/H5pKNgHmUYyORXLuV4YBvwjtoV9ANHo/WyGJODTQy4xS++Hv/7fKe17ZGAeepOy krxjhIBMhGLrsvniRgoKmXbiKy5EcTiNe/ZXL6iUY39lzL4QcnBF4XyLgzGx/BioULe17fHzy KQbeo2ntiluCa57fZpoOoQ6B91VBsFf5cHr+JAA+zO3huzqfqEy/xUvog0J3XoHBAs4tMCx33 7tXNAqzxL0PVIjGUj+5QZRKLGaeOZtT6nXJVbY/LK/58AYkf56n229RZroWskXtj+AefeYLzJ ZBs3DFynO0p1UCORsG6aIQ6VshrMBorJ+h3n/c2w51rGEZghwKBFMVOwLMd/isj/ts80EFzF3 UIc3NcHxbmBBU0Rz+QTOSdkYVwAEey7oXWOmOe0yffvaeJt21VD4T/TAKYH0+3YUIOgJlNOqc /LVc0qDeT+AazaWybvpHxAOCA7bKOFqTAae0m/8a3Tg0+yz7Kkl8WdXHIQUYqYccpfl9Wc7AY 3FoIAJ7UkISaIMaQYmWeOP6/31GD6GySu2fyx1MPYtFy5bPtM0IBzzwf1QkAH3lpZHeKj2Lor 6xMWaC/mFnRzWVRNLoZgyzBeS3FV6ewZKM8dnlmqAkH48F2nv+jlP8F4Dcx75Tfi3pSjafrg7 eJxFgtVjRzzkfBzHzBSvjUg7NJ4OmrFdFQm3p6FRSaCv164aKGaNs5NJAV2ehXafvYB/DH/2T QCmElAQQxGJhRIILQp1FTa+1ZU8uwusH+cN0x8QzkbnqB+7A0F2Yvq0lipSypziF2M/fR9NvH sqiYEWyEBEYe/jfPD97VjZm3o7NbpwW5banfNWrif8GM1g6jHycXAbOHJZq3RFwgiv3u417q0 Qh9hsyOaSDc0SK+NvFuz/3qkt5dfBnmDBH2Vz6xNOoYIi4LS9Ga1kFnwPL+7hbgXjMaAAcaQS OYc8yECGf8Z6HBtsn8wQ4wjIk76qzah0vLYxVSZvko56fxJQbwhiB7dS+iY+gCiV40Q2HdftF 1xm2qxb2W7WzpgwoCGVofM4a9tHC0hCuZZu+XclFdA4xp6rrDBDXpDi5F6m2RT/6K2y21+akj RDWvbBn1Xu4MY8clnmOP+LJn2SE9EVlKoXERXN+8knVy011C6vvzX1TuZlRG8gb1wW4IFRBar yYdYPPcklnggnsnNwkJhaZMqAM7ftkQtfNR2yzAn1R8KMt4GVfmxhukD3EbufND+xzCb8Pfad xiWrsKuVI3EFyEE64+rNrRf8Wn77q/DYZdLROh3JubwIO5VW1f5HLhAd6F/fr22ix1imUH0jR Wzmj4GOk0r58pLiOhy9QaO3op/IGVPYlU5fAe1vhlIXqTjKuRSmOd3PNLcdrIfu6U841FNSqu ciU5a+cpuIlFUf4P5dT50YueA7dwz70meedLCPfHbGcI1ZPcQd2udEV+Kpo0JT1bCxt7ZG4JK hV7eVdrreztopxK3mi5SVYAyey7TuDA72kwUahYWY+WPTJ4MLZCblFlRHoCytjmNx2Pbue56X 5fnDaudXT96LDRLfg3Teiu0ua30n6mO0LjLAJ2UuhjA2TrM/JWIob9m+83OUJKfEcS+/czWrC 1VXDubOkjYHWRzZK5Kx5NmySVRiVC9xPMZOYAysdBI0q1RrNNBCu9PJs12KBr5xjkS7BTy9Zt +/oSJrogPxU2AWQz9eSgvWvM0MafVht1LWuQRR1B7oLAnd6LSWJqJ/k51no1+Z6vqbEOoOHWD ZryNPPh0Jm18EtZdavnGCnKbx6lhcBfM4xJW+bFm3g9Gi1tavDoI+QnAO19tATIlcEdFbGX3L FxLOzmWjV6AgzULK2ztjC5DdUqXemETg3FDaPdgCiSBrc8YQwg7uq7c7WI4+XFK5lPd2roltr A9Gos2jxNBCKu0LpClLRNhHKfMMTRj7zQYbK76rluO+7Xyfcmd5avR8UAqTBXznvsUD5LKPBz wx5Wh5+5w2EEDNjS4yFB/AGDog9MNJj04wkIUP1z155PA52r7wgABjyZtw6nZjbe9F+0fpZV/ ZLWdhmBePaPagwxUGXXP0s1OhjPJtb7EmjCxQahBnN26YxOPli5KB/5R9giiygNWttPFck36Y 2wqxA0PjTlAOeAYwg6s53m87vRElCZ8yeYAx+Is1dlyrG20yDIvGBxOs+uKhH3jij4gR3CHXW JLa1FYuZURMW36B
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_012750_791029_51E89648 
X-CRM114-Status: GOOD (  19.67  )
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Christoph,

On Fri, 4 Dec 2026 09:18:44 +0100 Christoph Hellwig <hch@lst.de> wrote:

> On Thu, Dec 03, 2026 at 10:49:10PM +0100, Daniel Scheller via B4
> Relay wrote:
> > From: Daniel Scheller <d.scheller@gmx.net>
> >=20
> > Reports indicate that newer Kingston KC3000 variants using the
> > Phison E18 controller and firmware EIFK51.2 fail to enter low-power
> > states after FUA writes, resulting in increased idle power
> > consumption and temperatures.
> >=20
> > Disabling FUA has been reported to work around this issue.
> >=20
> > Apply the existing NVME_QUIRK_NO_FUA quirk for these devices.
> >=20
> > Also, add a note to the NVME_QUIRK_NO_FUA definition that FUA may
> > also cause other issues besides high latency. =20
>=20
> This is all a bit silly.  Please report the bug to the vendor and/or
> use a different firmware version.
>=20

Thanks for your response, and of course it's understandable this should
really be fixed in the vendor firmware. Though, after reading Sashiko's
response I dug a bit further especially regarding the FURY Renegade
labelled NVMe's and found [1]. It seems there already was at least
one attempt to report that and the reporter was just pushed back to
check the issue with the CachyOS folks. Also from the report, there
were attempts to tackle this with power management quirks, to no avail.

As of now no updated firmware appears to be available, and in addition
only a Windows tool is provided to manage the drives and
update their firmware, so...

Would it be acceptable to apply the quirk as proposed by the AI review,
ie. put this in core_quirks[] with a match on that specific firmware
string?

[1] https://discuss.cachyos.org/t/kingston-nvme-overheating/20207

Thanks & best regards,
Daniel

