Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EBE606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 01:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uj2sMxTb;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dMtB4ADt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D1gEeyRZULQ1PVpeLkRue5sejd9H+la8mxd7P4b/r5k=; b=uj2sMxTba6/Fo4
	RrKZjRHh88qy5/kWFcwkTRNnEEo6b1+p9MyJZp1Q1brP906xcxsGypCNPFDpVCo6TVl+dMB2P7fKm
	XhByHxl09/xHaWzzF7Zb21ZwaujWC0YPa1iDC8LyEhPARWVNGxlEpvywZWBY5KvuSGJAuwbFbdWSY
	6tz81oigcCqSQm9Lp5r5i351S7J8eP/rrXbuUyjSn0SRkfpda65mMfmbxp7yXQt77wE5GGNiPwh10
	1miDNkJ5qbbipKEja8gHr2wFnuWJqXoU1jre8h9rznzE1VmD0Fcv56D5kJ4P7Z06J9cvj+pThROBv
	FaZcxASsY/LVJdJVMn3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzZ8-00000001QfC-21di;
	Mon, 28 Dec 2026 01:30:22 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzZ6-00000001Qef-0Lec
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 01:30:21 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38aa699ce1cso8119475eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 17:30:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1798421419; x=1799026219; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D1gEeyRZULQ1PVpeLkRue5sejd9H+la8mxd7P4b/r5k=;
        b=dMtB4ADtXksYk8xKlHOgq6P9RitfBK9cn37RKInwpPgKJp+Nq1RQNPVNzacfVInxd0
         P5JPDU2Cd/gAq5CJTazxal2sb/yD95VowTUptY+8kBJ5l3PIDVd6dkZanq+riUbDYjh0
         vKWfWJ29akzZpIYajTB+mrXta0HuJbWwGPZqW2xvxULw0tuzBJIzUTynFLfKqfW5sTEO
         nrbFtx1Kby1wKk41kJwWO2TSiwX0Fkv56+912Q5xjQ2p0xOn081krD95ujvSXKWUD2gM
         fwJuemqUiH4yf/FR8+BIBGHV/3968dx5LJS3NAkDvTrZU6VC2LfXVLeRXkUTn+57sgHa
         oygg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798421419; x=1799026219;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D1gEeyRZULQ1PVpeLkRue5sejd9H+la8mxd7P4b/r5k=;
        b=cYTN6cDeKi9YkbH5jCHLuUZluyazGgWGfIt/NhUTbMVmqxHBg+lFf8R5CJc3Gs/QD7
         ONZOoNxcRdp8O3eeVgTnFRFUqeFum/RRiRSASjiuAE6BMj1G+QuUUKlr5Qi9pqtpT7Ch
         R0fwVNwyrRdlUfzDXenvJG+motxWuxY3+1tr2OTJUj19UODDEOldTtIUEeU5xviEdPoM
         Ykwz3acm3XYgJgVDJL8aT9tLJN2wXO9JGNtR+z4Ff9oqWAvZJCyhlXAm6xk4IUslYfc1
         0hDimet0IVMtmJWmS7CkvYlr4hI+MK7HncPOgEirBT/mHlI6tnFBRFWeAiTgDOUIzsFZ
         323w==
X-Forwarded-Encrypted: i=1; AL+hErH/sUV9DKHo6gA/NKtTBCAL2b2iET8/UAa05uheSV4TXpUYseFneM53GzC/5WP34lSYHebRgkIsHGKkkd+5guQH@lists.infradead.org
X-Gm-Message-State: AB4q+uGIUAfXxd02FJqjzR0Z7F6MTinJkSp8Z7eMUyAsIATELPoPGcYC
	w0b+mjVl0FVZYwC++9hPA3mxx+/nAwGlcdBCrJm6WPCWonuX8vmTl7oZMkdSnOYJ7Q==
X-Gm-Gg: AZFdTZeVHRqcccV6+03W4CwOFfJLTwh8tUhfnI2WXISwLDCU/oir+MYbXPMDRxHm9tG
	f+WTicjkJNMPtG7y2clOkjU941Wox6ETlun0VB+OKyqEZ7o2d4bhaIyVcy92Kmip8fsl2ax0Ilq
	zIE3oQfR3NcvUfYnQnq4jIVY+UaBcAgPrHi+Hgqk0upkdPLB9MtLJCoFD9fM/bC2JGQE6mFI+6E
	twWFclWLqBVv5k/idNUywK1M2/wwfwyFu755gu1QNGQCdWNnX7pVumM27hePMFuawjP8q93yTjt
	KzmDkzYtFfOkCuyIwBVYmEc8da1ww7hJ9HFq7uFUAaT8dAtOgCMT6qmQIU4LOXSdr3l2d54QfOQ
	EjG1CsLC0Gc0IpAaYKtywflTqiXrqtrHSsSbHbbCBufaZOhz5X8+Y4E+k6GttpFNpQ/yKt6eBBN
	vOfd/+N0mEEnwVWuqp/Cw39Agj+jGOz3f6g23TUQLBkRBkKo/h2F25bdTfDdJfAHB/hozV8kql0
	3nUrRQzE5Nx7yETqTp3vySxKdUkWnY59D92gje3nTio32BD1zMyIGz+BwdQiVr3as8iFpybeUOM
	Q5DoSEMbhiWuVJQ8mMwBEsg2GcoH40VK4jPShrlXnm6ZStYNUvVUqRk7WtgGfIXpl9zcdCyI75u
	nIANbo+Wlp4sQAoUdygk4EQMoQ2ebMOmbtBErdTc=
X-Received: by 2002:a05:7300:181f:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38b2783ccdfmr28533503eec.9.1798421418444;
        Sun, 27 Dec 2026 17:30:18 -0800 (PST)
Received: from cantal.lan ([58.136.73.247])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm37442845eec.2.2026.12.27.17.30.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 17:30:18 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@debian.org>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	Stefan Wahren <wahrenst@gmx.net>,
	Eric Anholt <eric@anholt.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Artem Martus <artemmartus2012@gmail.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Arnd Bergmann <arnd@arndb.de>,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: broadcom: bcm2712-d-rpi-5-b: Add fallback compatible for brcm,bcm2712
Date: Mon, 28 Dec 2026 08:30:11 +0700
Message-ID: <20261228013011.720509-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227142537.2488276-2-ukleinek@debian.org>
References: <20261227142537.2488276-2-ukleinek@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_173020_134890_5889C40F 
X-CRM114-Status: UNSURE (   9.42  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 03:25:37PM +0100, Uwe Kleine-König wrote:
> Instead of reverting the commit
> that switched from brcm,bcm2712 to brcm,bcm2712-d0 add the former as
> fallback.

v7.4 with this patch boots on my Raspberry Pi 5 Rev 1.1 (D0 stepping),
with the 2025-08-27 bootloader and without os_check=0 in config.txt.

Tested-by: James Clark <jjc@jclark.com>

James

