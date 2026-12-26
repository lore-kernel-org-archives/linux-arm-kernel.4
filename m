Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C1A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 13:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hY95OD1v;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=NOYjRunN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QSMXBie7ffA+D+xY3eDl5K+4QIv+/x1/UFd9aCDmYic=; b=hY95OD1vARi1Kd
	JB6ZhAFwNgaIgd296VGmTvPIdLwKpWklQ4FSUGMsbryqx9N2eNGx+SqAczntmkk8FEdQd7JbR8Z77
	gGvyT+aMX+uqza32bo4g76hQ1qFovusTWC3aPeaCyGaIZcFOGyLrjv7EF8md1smzG0MMaHgDZzSQq
	N4jiJg7BSp9QqXjEYazSyG+XceHwcFZNEsid9s+b39KDcgV2yWjVAscAjPsmXyt/jJJ6U3DDf32xH
	m2NLPIo4SdameYn+KnCuxUjufYXLd9CAmYbC2WI3lj6t/snhGWOarvDTkl1WXPKFcPLpyDg6ZSCa2
	4bc1S9qW/q5NEauOZcJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhRmL-0000000HTe1-2MA3;
	Sat, 26 Dec 2026 13:25:45 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhRmG-0000000HTde-45Nm
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 13:25:43 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c559e9bf774so525439166b.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 05:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1798291538; x=1798896338; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QSMXBie7ffA+D+xY3eDl5K+4QIv+/x1/UFd9aCDmYic=;
        b=NOYjRunNzbkhtUNivomYBLsXYYDC+khMMU47dQoSzPV7px+Q8Vn4Hhv58f/zsxyBpV
         g6ehi343cJkdicFHLPcYsrWdm2aZHt9XicZA11x77FeZeRZ9f/XxuZ2TIhKiaw39X3fj
         DkfTm1j/M8hyYk9L8c9iarvs99lAkLRyaqSpXNXSa5ZpCoNrpzVUpVda6yZw50w5G6lW
         7GQtx1cAiXWzZhIP7NuLYNrAIrvOfL0D4VuiITDvNKURb3+3wCLUgDKSSDOenV/PnnAl
         j08Ow75XVcHxJUo5cnEuoBauA/pwxGuRZllo4nX6S7GVmwkGGUk7EJBLnJDSuLAxvx7F
         +fCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291538; x=1798896338;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QSMXBie7ffA+D+xY3eDl5K+4QIv+/x1/UFd9aCDmYic=;
        b=d6wgPiqDhS1bXFLkfe9rU9J2BPR7MLncFEkjjP8Tf5n1PKdNblj3MiAEeSi/Y3Nweb
         cJm/oLfE21lLoBBiN6mLDWwYqojp+AkIB5y09Mkcqlzb9TflkyDIlT/jYn00dkKxKTc2
         f8ea29W475LVXIGGsVi5vXyx3WbdTY8hBFrdqRM0lYN8yWUlQ+fOqpLZ3z0pfWAhulh3
         a/B8rl/y53/EqZs7W7F9NaCeH/XmqvJ4XzlyxENYm1nMFb3jdAAiJ6tlLUIj3zdFn8kX
         usKiiuDDTASLxzONDFzShsoYFVxOH/5U+0b/6Ua3wErbY+UbMx7pRuZeaHpsY/CuJzdq
         PfZw==
X-Forwarded-Encrypted: i=1; AL+hErGe7iPRX2fPhKfQXtIdaMB3IJBq+ARQJHNf+owINFYALY9I/KgDWK5bbDAIocUgMag17RRZfj+/SvROeobTgdSC@lists.infradead.org
X-Gm-Message-State: AB4q+uFwtONCoWunMhXtZy/95QOONmqedafZD1/sM/pK+13UZ4ebpmRe
	NpSStKASt6hAhdrqr9J1aJLL+qr581/IbiX9Eaon9Zc1CaYLDTkrb4wDhNKmBomlAa4=
X-Gm-Gg: AZFdTZcslHPWwmv2IwpQFz+GnmoJnrLOsREP18rH2Gx3FRHvC9fMmbg9xI/s/h+tQxA
	N4dkTEyFybJk4LVUQWmrm3x1Ytl6Cc65cCa+5lYHCfcPedbWxsTIfDr+8teVcGptZ1EWs5gB1QX
	TM5oc81mbAkXTEaPJzabD/AyfeDTJXeAK+J1Btyz5UttLZ0453T48FRTv3NW9kgcGBkm5IR06vH
	AJa1g4WXx74xQh9k1ulYxQ0+k4O4U8Ylqxh6Pb/E0M5QUfHdvfZYtF2Rhai/6p+66kI/1jpEq9v
	ncjEtt1qRwwMGseXSWof7K4H9AWM4u9PvoY0l/R9QCCwZLI4FGn94H5zu6eRd0feUV47CGuSzNz
	zkaRN6oWniQk3fDqDLG2pWZWDFeWugRj76a6Jcu4UXCGByyVDNIpYSVMKeXq9Z8/qp0bMAuPDee
	ETFC8m7ldwU6G15Wm1i5/5dQ1A2RJUVRXQEUPL/o35+865+H94PORbpVnnj4GpodlEj0xB7QXbb
	ryDAbQG0fwU/nEiFY84dPSUHx/8wORByQle12+mofnYYFJr0EqOK0YVwE/IJFI2wlTPp4NNj5oW
	oLeLA20mayNzNJYJwwBERk7N5yrQc6OtLW6WgOb8LvwKPdMJXiwpFR7r44BbM4o0YyZ3KJhooUa
	7AdfZB5L3h/wcoA==
X-Received: by 2002:a17:907:1611:b0:c35:babe:ab44 with SMTP id a640c23a62f3a-c59ea4a0363mr903590366b.0.1798291537644;
        Sat, 26 Dec 2026 05:25:37 -0800 (PST)
Received: from white-mocha.local ([2001:67c:20a1:1911:1f5c:bc97:7fb3:af77])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm584693766b.0.2026.12.26.05.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:25:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5] clk: aspeed: ast2700: Fix orphaned BCLK and MAC
 clock gate parents
From: Tan Siewert <tan.siewert@9elements.com>
To: Mo Elbadry <elbadrym@google.com>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Cooper Huang <cooper_huang@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Yongbing Chen <yongbingchen@google.com>, linux-clk@vger.kernel.org, 
 linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <1798047305.series_2_clk_ast2700.v5.elbadrym@google.com>
References: <1797372954.series_2_clk_ast2700.00.elbadrym@google.com>
 <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com>
 <1797378648.series_2_clk_ast2700.withdraw.elbadrym@google.com>
 <1797531294.series_2_clk_ast2700.ping.elbadrym@google.com>
 <1797617040.series_2_clk_ast2700.v3.elbadrym@google.com>
 <PUZPR06MB7874918CEECE8D6FFC9333586FF258A@PUZPR06MB787491.apcprd06.prod.outlook.com>
 <1798046763.series_2_clk_ast2700.v4.elbadrym@google.com>
 <1798047305.series_2_clk_ast2700.v5.elbadrym@google.com>
Date: Sat, 26 Dec 2026 14:25:27 +0100
Message-Id: <179829152710.6457.12737246677263988292.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798291528; l=3348;
 i=tan.siewert@9elements.com; s=20260527; h=from:subject:message-id;
 bh=IS3ci1DoOxBOPdqdRCjAa/8YD10VJ9gB3Ccbb/nH0Hk=;
 b=MVNK1yfiwxJ8UlOr5lfTpTTybnFPzEKBENJUAV1jB2y+iU3r1TMPE++LtyAMYIErjFpSWtkRW
 0INtA3cnIkUDVqYM9hS2cpssy8PrmjHd3Bl9IxiH5Dm7JTQQDchwSZs
X-Developer-Key: i=tan.siewert@9elements.com; a=ed25519;
 pk=ORQd/zQf+LsAvJGXP1CjQwVO6t6iEOGq/eGUsmRVTG4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_052541_351125_4F36D6E9 
X-CRM114-Status: GOOD (  15.88  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> In drivers/clk/aspeed/clk-ast2700.c, SCU0_CLK_GATE_BCLK ("bclk-gate")
> and SCU1_CLK_GATE_MAC{0,1,2}CLK ("mac{0,1,2}clk-gate") are registered
> with parent_id = -1, leaving them as parentless root gates that report
> 0 Hz in the Common Clock Framework.
> 
> On AST2700:
> - SCU0_CLK_SEL1[22:20] (SCU0 0x280) selects the P-Bus BCLK divider from
>   MPLL as MPLL / ((div + 1) * 4) (divisors 4..32, default 0 = MPLL/4),
>   gated by SCU0_CLK_STOP[4] (SCU0 0x240).
> - SCU1_CLK_STOP[10:8] (SCU1 0x240) gate the MAC controller bus clock
>   (SCU1_CLK_MACHCLK, selected by SCU1_CLK_SEL1[31:29]) for all three
>   MAC controllers (MAC0/MAC1/MAC2).
> 
> Register an internal read-only "soc0-bclk" divider using a dedicated
> ast2700_bclk_div_table ((div + 1) * 4) via
> devm_clk_hw_register_divider_table_parent_hw() parented to
> hws[SCU0_CLK_MPLL] when registering SCU0_CLK_GATE_BCLK, and reparent
> SCU1_CLK_GATE_MAC{0,1,2}CLK to SCU1_CLK_MACHCLK. The "soc0-bclk"
> divider is kept internal because no consumer needs it directly. Since
> ast2700_clk_hw_register_gate() is already devm-managed on clk-next,
> LIFO devres teardown unregisters bclk-gate before soc0-bclk,
> soc0-mpll, and clk_ctrl.
> 
> Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
> Signed-off-by: Mo Elbadry <elbadrym@google.com>

Please fix your threading... You've sent all your new versions in reply to the
previous version which makes it unnecessarily more complicated for reviewers.
See the kernel documentation [0].

> ---
> Changes in v5:
> - Added Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
>   trailer (per Sashiko AI).
> - v4: https://lore.kernel.org/r/1798046763.series_2_clk_ast2700.v4.elbadrym@google.com
> 
> Changes in v4:
> - Renamed internal divider clock from "bclk" to "soc0-bclk" to match the
>   other SCU0 clocks (per Ryan Chen).
> - Dropped the DT binding ABI / __counted_by rationale from the commit
>   message; kept "soc0-bclk" internal simply because no consumer needs it
>   directly (per Ryan Chen).
> - Wrapped the comment and MAC gate table lines to <=80 columns. (Note: the v3 email reached
>   vger.kernel.org / Patchwork unwrapped, so the wrapping seen on reply
>   appears to have happened on the receiving mail client side; Patchwork
>   v3: https://patchwork.kernel.org/project/linux-clk/patch/1797617040.series_2_clk_ast2700.v3.elbadrym@google.com/)
> - v3: https://lore.kernel.org/r/1797617040.series_2_clk_ast2700.v3.elbadrym@google.com
> - v2: https://lore.kernel.org/r/1797374303.series_2_clk_ast2700.v2.elbadrym@google.com
> - v1: https://lore.kernel.org/r/1797372954.series_2_clk_ast2700.00.elbadrym@google.com
> 
> Testing: compile-tested only against clk-next (ARM64, W=1 with -Werror,
> both CONFIG_PM=y + CONFIG_UBSAN_BOUNDS=y and CONFIG_PM=n). Runtime
> /sys/kernel/debug/clk/clk_summary on AST2700 hardware has not been
> exercised yet.

As Ryan has already pointed out, please test on hardware as well.

> 
> Disclosure: An AI coding assistant (Gemini) assisted with drafting and
> compile verification against clk-next; code and register definitions
> were reviewed by the author.

The author?

[0] https://docs.kernel.org/process/submitting-patches.html#explicit-in-reply-to-headers

-- 
Tan Siewert <tan.siewert@9elements.com>

