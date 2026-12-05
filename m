Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0F0606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 06:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WtNC1x5e;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvjNsoX6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BWxhzDUuEapzHv348rvIIcraL6BsUm2/pbowmnBmNME=; b=WtNC1x5eIMmnL9lVug+or4WA57
	DhmBL4GbmN+AqMAsFyCssJl1J7FnhwwfFAflpW6OSa7FYBnaz7ZiGdtE5JEm/i2kdRPRSL0AkYwb9
	hBOng5xqYIaMjKgYPFNLFPNR8+2XwFO0EvYrbkSWifuSAFc+z3kIpA4m+d3dHcz3RkUj5bIrCSJhZ
	iy0T/AdEEuh8bVCCfNHPbRmeFW5JGI3/A8ULjJKuW2L1fp+srvfnFKPZuFVnt9i30Jfiq3OVQCaBY
	T9VPcxP4XCULM8/ASRgImEi6B7a/9CO51Wxjg42iG3ZUNIiTp8AF6obAv25iN8ShWAQ+C1UV+QIpV
	gBhVSh5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjRd-000000024r8-0Wd1;
	Sat, 05 Dec 2026 06:40:29 +0000
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjRa-000000024qP-3W6A
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 06:40:28 +0000
Received: by mail-dl1-x1231.google.com with SMTP id a92af1059eb24-170135e43c7so3940496c88.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 22:40:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452826; x=1797057626; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BWxhzDUuEapzHv348rvIIcraL6BsUm2/pbowmnBmNME=;
        b=CvjNsoX6iIs4vSYMN0sgaDn38BTbyOPdPn4zlIfPZsxdPDbG/HU8gDS/4e6FP1OjmF
         u+0WPeqkwtyG5xhlGLp9B5QQIbXQxkv1bV1feupJ4TYX31BE5Zvb9921M7VyD188/luU
         nVbyYyk0nZcxr+2GNmDKUcSbLUMcaPvJjWL+26g/jyPtvDj2CORlGXNVAE8E2uK5ELmA
         W7hvoh+yapiI2VU1FIpT6CHCg/7wi61Q0NcPtOj8I/JTT50g6O15BflW1MCyGDjxxCR9
         Z+fyxDP2cSnWhR2LD+QmD/a8zd1qjL5lIbHo/wosH1U59n0ItTlh3mNxZvMPrKRC4sjA
         OArg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452826; x=1797057626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BWxhzDUuEapzHv348rvIIcraL6BsUm2/pbowmnBmNME=;
        b=ym8QKfmElU/FJnAGTeZbJS7ZYZE1ZvyZ9db0xWdpzdr6G6ApAFMRzQinQxynBvpa8+
         ceMpnSDQIf4X3O6u+olyp+D+ervAUvKFX81LsEDPq+xnlXptUMU7ynbGeMtdDzUnkkZP
         QPU0EhiQzyY6ImAH0AFFfOqi+YH87cuC/3tTClp1VQinxWqg4gFypHGbrm3QzXdqi8E0
         A7RLUjPt/g2vEnM6EnCwybyO/t7M7ZLzQaPCdtkQkqQYtzhqPBICaalUxyFD98VYp2Un
         YpbdnAzFO8UEnTncHJgUxmJvkcq+meLJYknsMDfJ4PHBUt1Ne/ClLXptQGyInH+5mc+I
         F0Sw==
X-Forwarded-Encrypted: i=1; AL+hErF8DMUL5M4HmP5FHNtAYJEMcvKxl80t6nn5P4xoVvlDYpEO0eLMG93WZp0LqbNevn6AC0frQDZGZ4H8k94USH1z@lists.infradead.org
X-Gm-Message-State: AB4q+uEdknTVE1KpWBCUSho6+UYE4ZEHPnQzSwlYtc6ChibnEaWPe99H
	8t6TzMfPk3n2GDwrUuaK8VQQYdQzcBTsEXXlm46mN4OCm6FWY58jtrzR
X-Gm-Gg: AZFdTZf7xcXKAQc4eOlGvXLOUtxuecr5CV9ChD4PLKCFXlrtuHEsK1Wtc3QgAw3PSB5
	X1/dhA9zePs5Sm4LIZoRZfnIQpVowmYogi9afxj9ypdfljj37076mmWGh6lTlsia6re/0Z8hzhH
	Yc+ybGsn1NPrYmnEuw2NhQZmRJmVSnd9WWM3PsMo69zqvZKHs0aOAUsUZwjWk12ynNlojSCajju
	wyxA65dzLmKUcaduqoMYysy9ZhsXpzhV/wgKR7UT/L+mw5LR0FX668BNym4fkGJi24yObrNTHZv
	RQ09o6uJEY+vFUC/kVuFteZ58H8NC1D1B5IYBeyI0IIw/mGlnkavAxdnS2qQBcoc/p/p/1SgYLA
	cQvIqMo9zwFq68p81eb0T/kp0Y3gQSjaB1k0HKFt3O56830WJlTgWuW+tE6W9p9YY+N+l7W0gwt
	3u6pba24nO32IQqNlFwZJ2LeDhVLejXKcabiSjszhX9i9WYO6axYL9rZ3lCV/3Lnbwwrj//1EWN
	7B+mV99dstjIMK0GMUgLhMMLZs+iRFf1ZRVgsnKlfyO6Pha4GHbx1vRsNMDEt0dKBQlrjvDR8Lp
	wkOKUVuKG5+WnbpoiZVbm2EXUcZla4/Xqvy4uIEUlOwbJmp10eQBdtZuxYb8CXyIlVKH
X-Received: by 2002:a05:7301:d805:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38751fc94b6mr4240814eec.3.1796452825882;
        Fri, 04 Dec 2026 22:40:25 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14766308eec.24.2026.12.04.22.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:40:25 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] clk: rockchip: Skip PLL lock wait when GRF regmap is unavailable
Date: Fri,  4 Dec 2026 22:40:16 -0800
Message-Id: <20261205064016.2525825-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_224026_927156_5215F6EB 
X-CRM114-Status: GOOD (  15.73  )
X-Spam-Score: -1.8 (-)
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

When the DT node for a CRU has no rockchip,grf phandle,
syscon_regmap_lookup_by_phandle() stores an error pointer in ctx->grf.
For rk3066-type PLLs the registration code then selects the no-rate ops.
Those ops still install the .enable callback. rockchip_pll_enable()
calls rockchip_pll_wait_lock(), which passes the error pointer to
regmap_read_poll_timeout().

The only way to reach this state is a DT error, so the harm is limited
to robustness against a broken DT. Add an IS_ERR() check on the GRF
regmap in rockchip_pll_wait_lock() and return 0 when it is missing.
Without the GRF the lock bit cannot be polled, so the PLL is assumed to
lock after the powerdown bit is cleared. The set_rate path that also
uses the GRF is already excluded by the ops selection.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 90c590254051 ("clk: rockchip: add clock type for pll clocks and pll used on rk3066")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3 and
    checked against the source with Claude Opus 5.5. I reviewed the patch
    and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig),
    clang 23. checkpatch.pl is clean. Not runtime-tested, and there is no
    reproducer. I do not have this hardware.

 drivers/clk/rockchip/clk-pll.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/rockchip/clk-pll.c b/drivers/clk/rockchip/clk-pll.c
index d371c66800df..88bced1915e6 100644
--- a/drivers/clk/rockchip/clk-pll.c
+++ b/drivers/clk/rockchip/clk-pll.c
@@ -95,6 +95,9 @@ static int rockchip_pll_wait_lock(struct rockchip_clk_pll *pll)
 	unsigned int val;
 	int ret;
 
+	if (IS_ERR(grf))
+		return 0;
+
 	ret = regmap_read_poll_timeout(grf, pll->lock_offset, val,
 				       val & BIT(pll->lock_shift), 0, 1000);
 	if (ret)

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1


