Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C839606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 01:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1qLbL+ou;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=twLmy3PY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=K52UFawL49TJMbGFsQWEgaDQVLKwwGjJdf8dx6K8kP4=; b=1qLbL+ouZhHhcT
	PtjSocJ7k9qeSAcwPKcwPKgwKghauPLTwlkw0t5Dx1c8T6Nak6w/X2DHcajpAjEFt33LwTXiXcQJG
	5jYR3+E5YBhkRVlme2ScbF7u5tSv7xKZGSwMUIm8AYNgILlBcmwdKTWdPBwxUsSD4hbX4F5goP7oX
	JPESjlo0dqtgtKYSQIlM2UD5hVGv8lDtkRi7wk0ivJKWWp0PHIQklGSKgwl74a7LSry4ImZQPLFhR
	/3lEp3nrOAGV+ywgZMchHyb3TK1HjnD09N5w7TaPZQvdbiF1K+mMre967J1mI4NeDJ822auBgTaPd
	0Y36KTU9mP8P/8OTQhyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXfz-0000000EH6o-3p3F;
	Thu, 24 Dec 2026 01:31:27 +0000
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXfp-0000000EGwU-0o1I
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:19 +0000
Received: by mail-ot1-x32e.google.com with SMTP id 46e09a7af769-865d82bfaecso1446662a34.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 17:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075876; x=1798680676; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K52UFawL49TJMbGFsQWEgaDQVLKwwGjJdf8dx6K8kP4=;
        b=twLmy3PYe9bd7AFKE9+9/Lb8h75S5TRfXMCOxCsJC/ncP5nX2xqWm7NvhOWdLvaM6w
         MT2Yb1REK2TncW9FKhpgKsDuvW5wtu4YgppobxLWS4uKzV/l+MQny9CzvjWm/EBbF9Ha
         6iAoQhA78RL93wPRbfEaZVh4yU1KcM0fJcvvJFcXU1Dhc+WQTnR1QTrTBC6C8PoBm0VF
         SVJfDzeIW02/MXUYoX6/pzxAeLjscx6Po6E9pwwfd/bT0TGbKx1rxnp6rV3mxaRzpo2I
         HWupZt9ss81b8O06/W5zVbTgx/xVBTRbe3mNaTe5wahIR82SmjkKSPKYXxrjfcpeD4kP
         cZHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075876; x=1798680676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K52UFawL49TJMbGFsQWEgaDQVLKwwGjJdf8dx6K8kP4=;
        b=MHLz+HjxQCSBV2q/XX72m3Qucam9GKNCc0TCPUj3s4FFD0p2t870V7OBVgBz3ube57
         fPNa6n3nLLwQ+fvF+Gis5cwUElyoGpTPSzE4/M4E+HsQcqw7VZPl9O9ues0kD+/AQg7S
         jrGZyWrJVZaCWHq9BBnsTdan+1zgeCuQVGvRm4WHF8XJ+z9iqWtyTx/5FCf1rw2CYImu
         LCNmfpIorbXRcSBTi9xKhIi2A4MEyjsEcOpq9Txz4WnNoi0gqKC6+fSkYCZkxPqLjBnp
         dSvw7ZgolzYAA7S1PMEZ6jWDL7SxA1LzAeZ7Cujx3VLs/P65j53vstyaautoqDyG6/hZ
         OC/Q==
X-Forwarded-Encrypted: i=1; AL+hErHJ1rxbxlghzhMEUBtWMNN4AL9w2i3+PkJe5iOlQnockmuU2U5lVY2Uq9w2+f86U0GgjHjQ1nO8mccXDOZjwvfP@lists.infradead.org
X-Gm-Message-State: AB4q+uHUSRWTKyerZi0H5G71c5PH3kB1BZa4a03wH7vwUbpi+DZbTbb9
	2jEuQPLp9DCPzZQbMwVbcsMfyloF3X4mZXyWOME4+trd0Fa5ZzAbYmJd
X-Gm-Gg: AZFdTZddwb/7pfzWTn7kXiLFfI8IGi3/igzc0cnMllgLISVdtcBGOnGofb9YqcxRcx0
	miWNkTn/g7xWMf3wce2stVNPt2lci0Pfi5y86TY8+1yayiYBjUGIEL4FjXrMoINEgeFfnod8exL
	tJg0lDWHWgiG3kviEGg7gM0wn3PAD4uh0E0Myr9fVw77Y1CkjvtwKoSAF6OGN3UaS0JAFV5XDIy
	wtnCPEGEwZIfQ+tb/mzYx0SaaybBx5WiYb7Awieh0U6d4Xxn3Jd2uRhi4xEXDgZT47LDrtiKuxH
	gDCqaFreI4h0baU3gOtqwE7nPJSmct+/8cm44z9pSGkXTKgxrrvEzDACe3CWqdpKbJIlvnyiIK0
	5JqUpqETRNutUbVQhAfNmGmtgRSqrh+bjpjhiFErQtyCO0RGuf6mkoPzskK2Qz3puYPYmCidw/z
	lHgUTntr11pWNuCL0Svk+Tbt+VuVsL3+ch0WA7U5rmcFHZ9Jg/MxWvnB9ScwTB+V7mvDdrd208a
	p39b3PJKwTpEocMYAs94MJ2t/dufnIOrbVt8us+gRC+dn8+wS/0oKSfa/CpTtF4Ceh8lYh/je96
	gu9uHG5MZp/MmERnZUbDdAz1iCqgs3iE4IAbaON29k4XGPqTeKEg3buJ/FiZ+K5+VCKXAACzGdE
	lhsOkFqWuVWvmJxsjkEa0vweqRSf6FCAwl742NmgNZXVXtSJ/8GzQDHj8yj527JdPy9I9BV1R3u
	xUsdguhqDhUJqY
X-Received: by 2002:a05:6830:3e04:b0:866:73e8:f747 with SMTP id 46e09a7af769-8668400fc39mr7899333a34.16.1798075876105;
        Wed, 23 Dec 2026 17:31:16 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:15 -0800 (PST)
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
Subject: [PATCH 01/12] clocksource/drivers/exynos_mct: Put the tick clock after reading its rate
Date: Thu, 24 Dec 2026 01:30:17 +0000
Message-ID: <20261224013057.3518964-15-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173117_243712_A0FDA95D 
X-CRM114-Status: GOOD (  10.70  )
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

exynos4_timer_resources() gets the "fin_pll" clock only to read its rate
and never puts it again.

Put it once the rate is known.

Fixes: 415ac2e240f7 ("clocksource: mct: use fin_pll clock as the tick clock source for mct")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/exynos_mct.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/exynos_mct.c b/drivers/clocksource/exynos_mct.c
index da09f467a6bb..659629d5b584 100644
--- a/drivers/clocksource/exynos_mct.c
+++ b/drivers/clocksource/exynos_mct.c
@@ -518,6 +518,7 @@ static int __init exynos4_timer_resources(struct device_node *np)
 	if (IS_ERR(tick_clk))
 		panic("%s: unable to determine tick clock rate\n", __func__);
 	clk_rate = clk_get_rate(tick_clk);
+	clk_put(tick_clk);
 
 	mct_clk = of_clk_get_by_name(np, "mct");
 	if (IS_ERR(mct_clk))
-- 
2.56.1


