Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83952606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 01:32:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x091LcQJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYesrTWY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eBnmqSy1g/jh8ddp5Y67k1bNzXi2Q/uRAZSSK2r0duQ=; b=x091LcQJxSGziq
	Xlcm9qz5CvF47tmIaVEGnt2k3vjibYT0MhbP28CFxz5D0GiwUUaRlmJZVcneglKz5oKo4xymLteLT
	ssKIHUPbSsM2oEPsOPkPnQrkXampMZGDGa/0h4dFJzOcj3k0MEMBNLp1VDAYUtSdVu4YLdZM4hx+8
	1jaW8jcU9YkLs6oFDe7lLc60a7Zhor4Y2ROqgLQgbFGR7OexOy6thoGqNdFc32uYFUlBtCM/tv4w1
	B6HOnfl0StZwljzPltK5yRQHT44EW3qVeL9oliBNQ4FhjYhRqjFVepYlAV4/+9spTrCUvOYd8hc3b
	Z3K+yB66WAbODkmuwmyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgo-0000000EHkd-0HEo;
	Thu, 24 Dec 2026 01:32:18 +0000
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXg4-0000000EHCi-1mEQ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:37 +0000
Received: by mail-ot1-x32e.google.com with SMTP id 46e09a7af769-866709790c8so1274866a34.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 17:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075891; x=1798680691; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eBnmqSy1g/jh8ddp5Y67k1bNzXi2Q/uRAZSSK2r0duQ=;
        b=lYesrTWY3pBzXChBi2gWAf8+I8Y1sPq+UWPMbcl6aJLmbtFh3cZ4FSdGIzzYd28SS/
         5G0LOF9Kz7Alp80gmxsdF7GrZEuClE0Y83IO3FlHSFqgVAexKa9T9IBVKErfmuQCXeE/
         jkvgJF0TZPq+NKfXquAn+MUjbFNgyIXa7d6altuacJN64KCO1yMcuMMtKvDKaQhhMueT
         0q3WjQJYf5vMqi+mK30jRU1v1k5AitWEGrjSDvVu2TIUQu4QJIZTawm46nkP28pMe/GY
         GdZCIWAwXve7S3J5Cvn02rp2jcuT86qS8jdwbev9WbTvNhHJ7pHdC7g/DZvCzjFgpTw8
         HUvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075891; x=1798680691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eBnmqSy1g/jh8ddp5Y67k1bNzXi2Q/uRAZSSK2r0duQ=;
        b=XkKezRD4rKnhzotaaEmR1wu25n6DF6Z71RKa8BHBHXvKdgztSYgfauY0nB9dnggryY
         VUHmDUTcgjJrPPp1XQMG7H1APWtn6BKZU7l2Vbb8LLCmEsvNpzEakxbkLSzSgVxO+HGw
         H4fynJP4zdL1pqmaNQwJvoj3DcXYwPydfSsBKOLCphwQEtBzF+7m3JYBuyvQlNAM2MCu
         6peNEpndv8rtlCpKFdLbvudB1th14604lx7/9AzOaUAs7kQfQvDpLfooo+ve0/YWIUYH
         yjr6+Uoeue46CvesQcoNW3SGQa6hRu67uuBwSSPIWV0/Ux6FN4h8nftM+E1uk3tV53nx
         f4ng==
X-Forwarded-Encrypted: i=1; AL+hErE3CRqUCDxhJXrEmXT3QrqOut0xyMhLSbLt79V731wVfaAfFKOurACH9gqEzV79VH4DCEfUeAfFeUKL4OKLGvNJ@lists.infradead.org
X-Gm-Message-State: AB4q+uGWmXgaoDtd4CVl/VHPq7Cmp0PJMdUBBAUnTt4xpZh0k2A63h6m
	X6CF4QopPeQ3NYZq/v7vxL5CYS19SbtVIeT47/ftmSfHduqqdJMPTqhl
X-Gm-Gg: AZFdTZcMdeW6dzNYmkN+H2Y1PJ9+ZO6KjMhSWEezppOJDFfsArJUzugRxfnOxWTZmax
	9Zyilp8LuzPk/OUCQ4mQVJvSsHDpkbFGSEJkdouhDRksiKW7kqGNDPlChNrQxbQB3k7BxF4gTkY
	KeCa9M4emwE2nb4K/34sXmco4JLCr60mGLKj9C2SbkmZep9Jr1dLEizVLzVcP5vdN9Q/OL0oeA9
	eLe+ekEISaKyhQIMNBR9j8Q8+1payCFYSunt9OG6AwmlDhfvuCD/XFNIGd5iIw1XlCrLtr0b6wb
	kK8g9BsvFHqjQALweavPAfJhAlQonAZLyxyJTt/kFIVxLtLNFSIDkIok6G3I6fJWNYkrIKEE4Yn
	4BXdab+rqLfn0nzEQGYoWDxJXDCtbgodkaSgxpbg27Ae8KFzzCuj6lcDlSHuyiZjFqRsypVKvQQ
	xFqNYa7w3hJ8GCEHvySxbIK6ZuTqeiBXuqoePqGC7XNWforyZoxlOPiXCf65QjY6qpchL/PpqQY
	2P0HYXNsmk/HsncvVAJB1RzuAmZyJaVzYADtT6SHSzzc4WTm0qkoDMAMxDXyujuvgJW3X4Yz8KB
	0Fa+D0OTWje240a1AkKfh9uPsD/vAlqAzcMz+wDXuGwSZ0Hoc+h+TpCQ4KC5sMxrALuqaj9ozdG
	TceuBrFxIEcsbQMpNKQnXcIgT/3EZW/13ychIzBt/kpdRnD+nsD0KLIjB+jCfmiCd3UQ4opKxP1
	S7e349+o1fuqaP/Htcm8y576Ob5HLHaNOEPQ==
X-Received: by 2002:a05:6830:2707:b0:862:c685:84bf with SMTP id 46e09a7af769-86683efa73bmr6765099a34.4.1798075891641;
        Wed, 23 Dec 2026 17:31:31 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:31 -0800 (PST)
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
Subject: [PATCH 08/12] clocksource/drivers/rockchip: Put the clocks on init errors
Date: Thu, 24 Dec 2026 01:30:24 +0000
Message-ID: <20261224013057.3518964-22-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173132_785872_84816746 
X-CRM114-Status: GOOD (  12.10  )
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

The error path of rk_timer_probe() and rk_timer_cleanup() disable the two
clocks of the timer but do not put them.

Put them as well.

Fixes: 468b8c4cf396 ("clockevents: rockchip: Add rockchip timer for rk3288")
Fixes: 5e0a39d0f727 ("clocksource/drivers/rockchip_timer: Implement clocksource timer")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-rockchip.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/clocksource/timer-rockchip.c b/drivers/clocksource/timer-rockchip.c
index 540a16667145..31adeeb13d74 100644
--- a/drivers/clocksource/timer-rockchip.c
+++ b/drivers/clocksource/timer-rockchip.c
@@ -153,7 +153,7 @@ rk_timer_probe(struct rk_timer *timer, struct device_node *np)
 	ret = clk_prepare_enable(pclk);
 	if (ret) {
 		pr_err("Failed to enable pclk for '%s'\n", TIMER_NAME);
-		goto out_unmap;
+		goto out_put_pclk;
 	}
 	timer->pclk = pclk;
 
@@ -167,7 +167,7 @@ rk_timer_probe(struct rk_timer *timer, struct device_node *np)
 	ret = clk_prepare_enable(timer_clk);
 	if (ret) {
 		pr_err("Failed to enable timer clock\n");
-		goto out_timer_clk;
+		goto out_put_timer_clk;
 	}
 	timer->clk = timer_clk;
 
@@ -187,8 +187,12 @@ rk_timer_probe(struct rk_timer *timer, struct device_node *np)
 
 out_irq:
 	clk_disable_unprepare(timer_clk);
+out_put_timer_clk:
+	clk_put(timer_clk);
 out_timer_clk:
 	clk_disable_unprepare(pclk);
+out_put_pclk:
+	clk_put(pclk);
 out_unmap:
 	iounmap(timer->base);
 
@@ -198,7 +202,9 @@ out_unmap:
 static void __init rk_timer_cleanup(struct rk_timer *timer)
 {
 	clk_disable_unprepare(timer->clk);
+	clk_put(timer->clk);
 	clk_disable_unprepare(timer->pclk);
+	clk_put(timer->pclk);
 	iounmap(timer->base);
 }
 
-- 
2.56.1


