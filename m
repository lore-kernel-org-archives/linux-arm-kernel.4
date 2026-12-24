Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21CE8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 01:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HViBRpGX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uffclalc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dqaSXlNVNIP0TLQ6DJBJ802lnBMut/HIA2XP1U/mGA8=; b=HViBRpGXxVEzq1
	gPLy7xD/FDMfhypXET7AbFjDUQ82iGsErR2wHU6GS0JEs72ERyH576cLZQshOH2hXh3jS0YOQA/2C
	sXAceAsFnP6mUvfHpza1jKZpAA27rlPOAukpRLwuv2sLyUdDs0COhUcdWFajNTbhaIbagZd0ZX5M9
	Es/L/+B6xN98nLo3AWwbOUi4kbxsbgTAXApulEn8SoNUyK5vXwr3ZTZooCsog9o12/nCWPT6/re8Z
	Qzm1e9f1CyVONpxbXZeIKYRiVd02ke5/smGeEiN/vkdr8lQKwGsfBDYTpTNZ3rLLcD3a6aIQ3HXko
	DCt8gu3ApWnotSeFRvXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgO-0000000EHSD-3A6q;
	Thu, 24 Dec 2026 01:31:52 +0000
Received: from mail-oo1-xc33.google.com ([2607:f8b0:4864:20::c33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXfu-0000000EH1A-0RkE
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:23 +0000
Received: by mail-oo1-xc33.google.com with SMTP id 006d021491bc7-7401ba7613aso360787eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 17:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075881; x=1798680681; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dqaSXlNVNIP0TLQ6DJBJ802lnBMut/HIA2XP1U/mGA8=;
        b=Uffclalcae2Fk3wIbiN98L3RLgCaIySRyYOaCkwdJuR5Er0YbewsXXA3c5in+AYBxM
         V2bZCOOH1N4jGBujbFQJIVezkUDF7MRTbYsPc7N03xogcFfoxTJP/LcKB1kZjfxoyNzT
         exIvyTe9vAWVCXasFLjsviLzQrpP2rSsTAz03ugrO+3p9g+v/yq5WTfSoaYCCOg/o74I
         M042GnDizZVW8tjj7QstMxJmuriEbmn13LZVYIqAbMeiH55E4q2kdkEED9evY/7hL2l/
         WndKeATZfcwtuY0XANW8N9OSzCqEHxI1jCY+GEvoPHtWN570v/hd8efyiOPPCn5slSR8
         CF3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075881; x=1798680681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dqaSXlNVNIP0TLQ6DJBJ802lnBMut/HIA2XP1U/mGA8=;
        b=HkgigB4VKLu2wrvnTLS/Y27UUWVM81kDlWusEoxUgqqLtyHruv8hTZRe99FteBZe4p
         DEchNOs+XW3YzKSDQNNc6SSQcVZc+5yquLzT5D4wvMnIzn4TFZU8rpqqEYYU6VOk6oS2
         AIlG24/9wo9TQo365bKbZDH4KXpyRaD4/OO7/+y79r1m4UfiUCTP8+Cqz+YCS8TdZzX5
         FyGJibF5Zj3ApRzKMQXJR6e933J7fR3HKjXRp47QknpgiXA8G9WBMu37qCG4AyGuUBs0
         hM6XJuBrNhSxkBpPoEiEhHO6GFi4y37jRlHu0LIuQbKAxyyKccjTIEkkEWuOayrWKjeK
         jTpw==
X-Forwarded-Encrypted: i=1; AL+hErFWhHEhdcoPsmgxwHSbG9ZebYlD32YxBaNqWsmS5dG42aP4c0/+bLCRs3eA9f4FAIIFnS16cwCJ7VCl5rFkatjA@lists.infradead.org
X-Gm-Message-State: AB4q+uFsP8W3S7gALgd9SIG9OM6oGMC8uArH/QfVtwSocNt8jgVoGZsZ
	w3GbjiPWjVDWTq4l1NmGxG8m0r6/69cHxqaP3XiDn6kuOQY4DCeqdpHl
X-Gm-Gg: AZFdTZcpe4Dscuqi6nb8Z89XWeWRiq6v2YQPOoc84AES3j9t5XYLaO9op9OkwM0jQXd
	qGdvs4zs2JXmOCyUvnUSm3GC1Q2qgfENL6fz4LNh7Eh4ex4Mkxi/A5BwguLZ1EhlXm7kwraHuCn
	UxVHoSGGm2b0mRGBGIUHVoD39IAZsXf2bCDxSOwWJmrOyhMmHE7Ho9soM2b8MvNrGHr1J21or01
	aFG8ezAXf4aWhAOzw+FTo8DrjC23p6gwPGeGor/J9JTgcQRu+hAWjDwAXwPSY8wibxVtQJyZH9C
	xYGaBerdOa/xFlpgR8mfVimPYq9wYYfhLjiYMxckK6Heoq1sZO5g5xFosMTc9TQCNOuWM0gVzxI
	RxCF/NTcv6PQBXemmgzqC0wHZYPa1pSuYvBPHwGtwn/FQdL5zMOK/gwgm7ooQmhIYJOYar0sGnm
	5Q7doU022xfYs9MIu0FFTJjcwQkKFWo0FYcGeKDP+6e29QumKRkDburVtYzIK/4USzvsZz3g/nf
	togWXbOOcUEEzSiktfuEqsUHyy0n6SRt+L2fOwlKOcn7DMiZ66jMiY3MSroEZBENf8sPB4YEwF8
	heckW3CnT/SElviFHsCEjk8sSLTa5f6suC7kzPH3YRrjb+aIdtx5GOS1JB/XG/4Cg97Si81rkBj
	jClSnimY0P0UwRcOQdCQtpUeDqZ6xcdZNDD7XQ7vclEqex48al2zB4fuHov+hZJS/4G1LtbdyAj
	8c2SxnLQLtDYGS40nt9JP9g7yuHe2bSiZjIw==
X-Received: by 2002:a05:6820:1384:b0:71b:3b7:f5c0 with SMTP id 006d021491bc7-73ac7d99553mr6117548eaf.66.1798075881039;
        Wed, 23 Dec 2026 17:31:21 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:20 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 03/12] clocksource/drivers/integrator-ap: Put the clock of the unused timer
Date: Thu, 24 Dec 2026 01:30:19 +0000
Message-ID: <20261224013057.3518964-17-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173122_239802_20D5EA89 
X-CRM114-Status: GOOD (  11.35  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Integrator/AP has three timers and the driver uses two. For the third one
integrator_ap_timer_init_of() disables the clock again but keeps the
reference to it.

Put the clock as well.

Fixes: beb5818bd012 ("ARM: integrator: move AP timer to clocksource")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-integrator-ap.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/timer-integrator-ap.c b/drivers/clocksource/timer-integrator-ap.c
index a4c700b11dc0..5f736b1ec9a4 100644
--- a/drivers/clocksource/timer-integrator-ap.c
+++ b/drivers/clocksource/timer-integrator-ap.c
@@ -217,6 +217,7 @@ static int __init integrator_ap_timer_init_of(struct device_node *node)
 
 	pr_info("Timer @%p unused\n", base);
 	clk_disable_unprepare(clk);
+	clk_put(clk);
 
 	return 0;
 }
-- 
2.56.1


