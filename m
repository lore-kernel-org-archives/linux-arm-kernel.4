Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4836D606A686
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 22:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0DfWOdZi;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dygPObSv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yL/Jj7Dpc4v6+BkUgV/oCEOmcare/2H5j2Ck5FyFeFI=; b=0DfWOdZixTcKvP
	3oJ5plyqnMoM4U5vLKsdGhZDPuyECrN/AH6qJ2csDelGa3wpWUUlxcN/dPWDNd7OM2fsM+romzT5i
	vvUEhSM+79huHkHK9a9XmSxo395NgiR4fRAjd9BBfpVPtkWg10S5n7IPe+jxrmlfH65NMK8DTKq2U
	xdZWs/PeOVg06BqhSK/YeC2JtEQk0QhU3B9CmeKW2YQvs5o4pXw/vLmpxSGhJrxkpHQOdSdUxhVHM
	0ixyHpCps0Zdbxn0smPE4nCCHn/lnQaC51Dwku7O/5uROI2lMdtq9xleSHIkDRvX1vdhAeYb8ORIW
	Z3+NrvKwGxqYzvIg6XzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2EL-00000006XTX-0OrC;
	Wed, 30 Dec 2026 22:33:13 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2CR-00000006V5V-17iy
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 22:31:18 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4f16c8604f0so1740990f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 14:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669873; x=1799274673; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yL/Jj7Dpc4v6+BkUgV/oCEOmcare/2H5j2Ck5FyFeFI=;
        b=dygPObSvlS+mdb0y5N1bbujYEr0wOozBZg2v4b4pFbSVPdEGdalHl1QVraTD/mQzrO
         Jk/YgevkLYKpldbR66YU+LK97VXN8hgk7cgCjRRLGeNIIYDHy88xPjnU5OWnd/Jz+Xh4
         WkUu3CRcajy7bcxmNh5AH38nbi0W0Cy+aJ4l/prun2kzwRtW6I187awQ1Dal8kraLEO1
         PeuzrwyumIDaiFEnKPlP0Z8F8atQk2fzJrWf9CAKHE99JvVgWmn1gSo9VZSNYNA3q+z7
         vSul8VXslgOZgTkK82WVeQRaMNaLoO3TnuMhmSMLZFCiqZkUshA/QIwpmQaHVU2lEHNf
         +EGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669873; x=1799274673;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yL/Jj7Dpc4v6+BkUgV/oCEOmcare/2H5j2Ck5FyFeFI=;
        b=shAMzPi7ziMzFKlW79nuOv6bzsau74YtfluIhfTYpFTeI5zJK31wVbbl0v7Gu3zW6Z
         Pe2jMN5H+QCD82zXZDhW45Hd8hrJKsV3jzN0h/MHUNlRAKyHsBL4bUHcHrNxsupYxG56
         AM5sM3JvF9/Qef+kfOJHU97EdAITKS8sobDWKz4RQQgTBr5ZE1i1CaUvKW3+9ij7CIce
         3IrSTVCiWKI+tNaUITPTNOceQL4b05jqK03VKKvivJd6wO+3cqbG6G7ASFlapiQZ7uhf
         aTvmrdnEmStBnPT3A3p5jpiUhqQ5X1sGPDIWvqoj2ENcWcdIa+9xEJw5OPLQuwrLxXCi
         YGfQ==
X-Forwarded-Encrypted: i=1; AL+hErEmcsiPkDlF8dTCGcni2q/rYh3wFxePKrusTQ9KRKvao0EiXa2awwz7AAld6RMdhmv2wMmeEFOGT86LzNNJR5iW@lists.infradead.org
X-Gm-Message-State: AB4q+uFy5uW+hQHSbp1R4AroU7M/knscasLGXtDRf1k1T1y+kdspcdhB
	jcgWCL315JMH0bN46kGS4oc5bStijoNUzCiDNMAlvSdQkf5PkaFj5XJJRhVGGp2v4qo=
X-Gm-Gg: AZFdTZfsctI3j7keDMNRvobA63rTaarURncn9oJC5rnpib9GGJk33axc59/tGvgW9qL
	QXSOxcyYsRnGeP2pPbfIvscQZ3WgUXzlralY2nr9afbIxas5M6wEyN163pq9TwuQACtggLcINlC
	dyevw9+VG0qy9IDE0aqQ25KLYhLyupWBQCLxvXtN1Xd1T6TL7nSEShkG5a3oUo5DWtpwylZnDnK
	N9fHNDsVeufot+DZcSQe6eLy/ySKzNROWMAzf2iCVzMwnmajW5ZGuLM1lMAxPGFmuElONT27ddo
	5oZxKaOOk9UCpyDbXlL8a7nYndBwn0uR5CvTqQK3Yw8G2W+JHY4EylIncXX0xYBb9P4RlxqBpnG
	xsPjj8U2H8J9Z7OnP24c3PSkxQ2tA535z0gJ5sW6DlgC7vP2zO70tz6S9xmmekGCECzt3+23m3h
	QODDMzeZURleNZp/LEunVBE4u2gGJOe47971qFOHWk30oSgeZuN2CjVMPnI72DbTndkB7u70gLi
	of5L2gdCa7IM/GSgwkbqmdk37MVdl7PC6q3Q9xjAfzO3zGtNBoPJgbWSJGujAj+KvudYfL3dD3q
	+D/HmMrlsLi71LIgwV1Ov/BkNrFl7nrEPviTxfSh4V1WYUwZzZfQtOUuPIf/XOGLx6bN/A==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdcf8b89fdmr454100885e9.29.1798669873540;
        Wed, 30 Dec 2026 14:31:13 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm868592945e9.3.2026.12.30.14.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:13 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:46 +0100
Subject: [PATCH v2 11/15] clk: ralink: mtmips: drop the recalc_rate() of
 peripheral clocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-clk-ccf-range-fixups-v2-11-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1040; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=rGKmy1yr9O1rd6FbCbO7ABbNyoO93hwAj+cPcu/tuRU=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVIVhguEvr9gU1CJjfNaof5+0bbTKfty1DbdyWBhv
 lX48bBuRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACai8Z6Rof0DK9fMlmn297Xe
 72968qtnl+JFl/CWK97Gb5csf1B96TYjw84HUtqLPqZItx7ZL/V3pphMwcZVHB7eKU9vSN1U636
 eyAkA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143115_355004_CEEB9F56 
X-CRM114-Status: GOOD (  13.09  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The peripheral clocks are pass-through clocks, but they have a useless
recalc_rate() callback which only returns the parent rate. The framework
already does so without the callback. Drop it.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/ralink/clk-mtmips.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/clk/ralink/clk-mtmips.c b/drivers/clk/ralink/clk-mtmips.c
index ef0e14f25a32..d5d9fff3a9c6 100644
--- a/drivers/clk/ralink/clk-mtmips.c
+++ b/drivers/clk/ralink/clk-mtmips.c
@@ -132,15 +132,7 @@ struct mtmips_clk_factor {
 	struct clk_hw *hw;
 };
 
-static unsigned long mtmips_pherip_clk_rate(struct clk_hw *hw,
-					    unsigned long parent_rate)
-{
-	return parent_rate;
-}
-
-static const struct clk_ops mtmips_periph_clk_ops = {
-	.recalc_rate = mtmips_pherip_clk_rate,
-};
+static const struct clk_ops mtmips_periph_clk_ops = {};
 
 #define CLK_PERIPH(_name, _parent) {				\
 	.init = &(const struct clk_init_data) {			\

-- 
2.53.0


