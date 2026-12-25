Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCCA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 22:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d1jbRrhC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6jkreBf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yfe5zc5/xYHetzE3bDnD1Huk5XpuJXx9h1I2v3H1eh8=; b=d1jbRrhCOSwpwJ
	M+Cri5ksm48boiPiYR3MN5vT+0dlzh4d6j/W+pLf5wzSXuPUNSDBqqlP2GDnWHXf66+P4v2iBZQmF
	5YeBtoFRe5nRUp3WKRp4tFPXSaI6A5mtmG/Sod5zC7NULD7r2FCtTFn6b0vkDHYOG6xGvpaRIb34O
	YsHejj1O6cebdE6AYamNmMkkFsW1NhIRtS4BzGJDE+8LGJ4Lx0AkHFT+wAKcnMp+lJ2YtFvwTnHio
	Qe1pTooQ7lw6pd3XnLLs2lX/6Ph5lU06scNDN+UWgJij/GYgeQ+uwAGxvrXkFBAvJsyo5E2UYhx54
	nH8Iq1khc4gnPsLR3qfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhDjl-0000000GmqE-3yZZ;
	Fri, 25 Dec 2026 22:26:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhDjk-0000000Gmq5-0Btv;
	Fri, 25 Dec 2026 22:26:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 135E9402D4;
	Fri, 25 Dec 2026 22:26:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26AC81F000DD;
	Fri, 25 Dec 2026 22:26:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798237567;
	bh=yfe5zc5/xYHetzE3bDnD1Huk5XpuJXx9h1I2v3H1eh8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h6jkreBf00HlTyuK2YGZPe/+F/eIC82EokXeBO3JDqdaLT7luYpOwDuI+6+6bA/y8
	 2dsTKK6Ql1GFQiGfkZT5BK4LVuaNYCDAP8DKHcj0sJGMlc04PjG0xKdZSvW0zTv2yI
	 e4rke1ogxTufjxqLjsvJKqNpjA6loRSEbia2FZ2+sByrm0qsuKJIBkMxkjFeLK0LMu
	 ykksKBch4hMTtzMk33o5P/CB+Fjqw8+ETebLxSOwSnwdVXJP3qBd2v67vRscm6xSW9
	 0U6hze/ltMdOMZnIyN3Ti4pqugVY2gjmUL2fx9hcFdgZAMaEHd2QLtXE+Zmfiarbif
	 TZ5YJbRpZiKKA==
From: Sasha Levin <sashal@kernel.org>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>
Cc: Sasha Levin <sashal@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	Eric Anholt <eric@anholt.net>,
	Stefan Wahren <wahrenst@gmx.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compatible
Date: Fri, 25 Dec 2026 17:25:53 -0500
Message-ID: <2026-12-25-1-daily-reply-r2-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ay5oircIf0RCLGqV@monoceros>
References: <ay5oircIf0RCLGqV@monoceros>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 02:06:12PM +0100, Uwe Kleine-König wrote:
> This patch became v7.4-rc1~162^2~19^2~7 = ef76568f5191 ("arm64: dts:
> broadcom: bcm2712-d-rpi-5-b: add compatible"). It was also backported to
> 7.3.x (as v7.3.6~2456 = e5038c8f5007 ("arm64: dts: broadcom:
> bcm2712-d-rpi-5-b: add compatible"))

6.18.y carries it as well, since v6.18.65, as bc94d4d5a346 ("arm64: dts:
broadcom: bcm2712-d-rpi-5-b: add compatible"), so the stock firmware
rejects the D0 dtb there too.

> Patching the dtb to use brcm,bcm2712 again makes the machine boot again.

We won't revert it in 7.3.y and 6.18.y alone, that would leave 7.4.y as
the only tree with the bootloop. We'll take what mainline settles on (a
revert, or a "brcm,bcm2712" fallback in the compatible) for 7.4, 7.3 and
6.18 together.

-- 
Thanks,
Sasha

