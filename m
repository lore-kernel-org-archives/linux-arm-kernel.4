Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9817606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SdZdlXyB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1PdLg5P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LFoVkc8lVAtqeFsAFAqLxcOIqYcRnt+Wv1F00Jm9W3E=; b=SdZdlXyB9F8nrG
	hzN2/AhLn6DTF0cvqb0tzbefznsvzMlJF428cUrzkXt7+f8FHF6KLJRa8fPr5dvjIKbnE9YW2JgtO
	ClgkzrFXFq/Ev3JESXSHwAJngTgO/gK4bj4ZRLKD48Sohooky6PIOb9oe5PFbo207eBPiMynOKjHf
	EsQ6P+CuNg28M/MtNw1HtwmD9IBq5bEOzbRNOsI1UzY0A+7+YzKNTQzVy01I/mrcXx0cKBtHTtaMY
	MWXGPwm+SI2kbtRSr7xf7w1IZgc1I/NV6ncPuLJiWjn2bbzqLDiF/yO2BO8tFIjOSS5MQek89IZBS
	oXzVWhsOVgcbMNjNA8Tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhO-00000008B2D-0yDf;
	Mon, 21 Dec 2026 13:45:10 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdh4-00000008Ali-28ZZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:44:52 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-38aa42d64daso2983149eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860690; x=1798465490; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LFoVkc8lVAtqeFsAFAqLxcOIqYcRnt+Wv1F00Jm9W3E=;
        b=y1PdLg5PKg11Spvc5Xb2KseTLxZZjScsB+Y5rEZIIpx1XkIDp9Xaton4L2viGnavmo
         VNa2l0zH9dPxlK5GAjAXWoNMYQIKljAgpJy7/P6+PkkXTpz7ptqaBjWfoI1XTMvT3WVP
         bc19FHlh+llIqHnUseiEE3dH8zb7OeBUKA2RL3m7JL/FVD0xxcNAHL7nWtvVXplI7Rcp
         co6NWBGKJYf6qkS5IV5xpMaGJ+R7TR7Cl0l7lb81noN18mp2ZaqyNsi7J9ssI0JFoUtb
         i7oWrarn4J/spaG4vpE0xPJeYqWl3CPaVQTIe+8xJaHvLuSQOXHIZlUlyWUOBQh3hkQI
         HOjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860690; x=1798465490;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LFoVkc8lVAtqeFsAFAqLxcOIqYcRnt+Wv1F00Jm9W3E=;
        b=dcI+UjiJwbG1hggmX84amMHN3DQ5uX67m3gY9ZoAyD44Yl7S2FAqwEvOv+2RDX08B+
         QmS1GNrT10mLiK1B7EGJt3OMGP4mE1tdumyuAf2+0+hogjZ33Jmlob04SqU3R1hVUfsD
         bsjLGJZ+kxtK2Snc954NVDbYtdgEUr8S4HxYBBkIK/+M//2NFDM5EpZHBgtFVDaU+vk4
         NxszMP4InUhU/5jRkDdBd3UyinZFcfhJpFQgEOVMaOnl5NiwQJhsBOeF2bU9DWpA0s+i
         i4fgbg1+XYutPTTwkKBGAPUHX80GsZFmWp27593qPSVfi11mm6BIdZgeOJOXECZY5gdx
         NNwg==
X-Forwarded-Encrypted: i=1; AL+hErFcFozZO/jmJ+B7uS5ha1q4ejp+HG801einwuOwgEfh/Ibl2qtIT23uoVSar1/rPrcZm5cCkwx9uIle48+Dz5Zw@lists.infradead.org
X-Gm-Message-State: AB4q+uHQf8pDH1pVmA2pPoX4/6/dIt6FVu+6JraftxYY385RnrEJlzqr
	ZQep8EbYizGsE1cqZuVC5Z7rqrxOf02NSPRz8hQ7A/t47NZiRcHp4bse
X-Gm-Gg: AZFdTZfOaqqiQOhBscEbPx1/MQiBXXSwbwJVP9v2OuTE04zbVxPtH7UFv2xWss8lFLF
	HDxJfFX8GbqQQEB6L9gpSaV/5R1mteYjpPfllPZq6/eTZN6r5mZT94oUbQS6RTumPSTHp8NDgn1
	cZJGniQ4VrhafJt/0jTGlxGhjt1LWeWR2R1kwG6O5VcIbMgDHOfG60eacDCM1dMTsO+8eYoo5tF
	xfPbmeTSGwYP7ix72hkQHNv/Ge30faLjLVyz8LUzkDpvCmMLhOJc1NyPZd2Dpr47prhlaYusgac
	3lJyhwlehj3xNBjT/2aXB2v5ttCphHL9Bok+WGMqT/5elGjP0etD6tK5l7BHYyzAG7ujNcgXJdB
	iYeamylge6pLrjX1Pq6gSpzgUxuxJDI8WZxgg9JXu4+yMsI+O26NVkybFFGsJ+AuvYHf/2LjA5n
	dNBUyvCjq9mPQGDGFeSUmF86aoGNaIyx4uUAf9cSnfMeGS8q1cac1qUYTWZTAAttCXsFd6NpLrK
	08qnKKlUAMajKbt1fd2gjx6DmH4eOfhsd0Zo0ML6Bo7v6k2aJ+bxX1v0WFgCccPLfxbCT3/au/c
	ncFbJCxzZw6d5vOQjunmfjFBzlJzcpgjbyzpAmDxYiX0Nz/sxIDTQJUxyy7RpUSF
X-Received: by 2002:a05:7300:d0b:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38a9d0406f5mr11015149eec.20.1797860689669;
        Mon, 21 Dec 2026 05:44:49 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:49 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 07/18] clk: mediatek: mt7981: Keep mux parent arrays alive
Date: Mon, 21 Dec 2026 22:43:51 +0900
Message-ID: <20261221134402.3672780-8-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054450_974983_CD5063FA 
X-CRM114-Status: GOOD (  12.88  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The topckgen and infracfg mux descriptors reference parent-name arrays
marked __initconst. Although CCF copies the names during clock
registration, the descriptors are retained and may be used again if the
provider is probed after init memory is freed.

Keep the parent-name arrays in permanent memory to avoid
dereferencing freed init memory on a subsequent probe.

Fixes: 813c3b53b55b ("clk: mediatek: add MT7981 clock support")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt7981-infracfg.c | 15 +++---
 drivers/clk/mediatek/clk-mt7981-topckgen.c | 58 +++++++++++-----------
 2 files changed, 35 insertions(+), 38 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mt7981-infracfg.c b/drivers/clk/mediatek/clk-mt7981-infracfg.c
index 68a102d21380..ca7efd412539 100644
--- a/drivers/clk/mediatek/clk-mt7981-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt7981-infracfg.c
@@ -22,22 +22,19 @@ static const struct mtk_fixed_factor infra_divs[] = {
 	FACTOR(CLK_INFRA_66M_MCK, "infra_66m_mck", "sysaxi_sel", 1, 2),
 };
 
-static const char *const infra_uart_parent[] __initconst = { "csw_f26m_sel",
-								"uart_sel" };
+static const char *const infra_uart_parent[] = { "csw_f26m_sel", "uart_sel" };
 
-static const char *const infra_spi0_parents[] __initconst = { "i2c_sel",
-							      "spi_sel" };
+static const char *const infra_spi0_parents[] = { "i2c_sel", "spi_sel" };
 
-static const char *const infra_spi1_parents[] __initconst = { "i2c_sel",
-							      "spim_mst_sel" };
+static const char *const infra_spi1_parents[] = { "i2c_sel", "spim_mst_sel" };
 
-static const char *const infra_pwm1_parents[] __initconst = { "pwm_sel" };
+static const char *const infra_pwm1_parents[] = { "pwm_sel" };
 
-static const char *const infra_pwm_bsel_parents[] __initconst = {
+static const char *const infra_pwm_bsel_parents[] = {
 	"cb_rtc_32p7k", "csw_f26m_sel", "infra_66m_mck", "pwm_sel"
 };
 
-static const char *const infra_pcie_parents[] __initconst = {
+static const char *const infra_pcie_parents[] = {
 	"cb_rtc_32p7k", "csw_f26m_sel", "cb_cksq_40m", "pextp_tl_ck_sel"
 };
 
diff --git a/drivers/clk/mediatek/clk-mt7981-topckgen.c b/drivers/clk/mediatek/clk-mt7981-topckgen.c
index 8df0dcfe30c6..4e9368861330 100644
--- a/drivers/clk/mediatek/clk-mt7981-topckgen.c
+++ b/drivers/clk/mediatek/clk-mt7981-topckgen.c
@@ -97,7 +97,7 @@ static const struct mtk_fixed_factor top_divs[] = {
 	FACTOR(CLK_TOP_USB_FRMCNT, "usb_frmcnt", "usb_frmcnt_sel", 1, 1),
 };
 
-static const char * const nfi1x_parents[] __initconst = {
+static const char * const nfi1x_parents[] = {
 	"cb_cksq_40m",
 	"cb_mm_d4",
 	"net1_d8_d2",
@@ -108,7 +108,7 @@ static const char * const nfi1x_parents[] __initconst = {
 	"cb_m_d8"
 };
 
-static const char * const spinfi_parents[] __initconst = {
+static const char * const spinfi_parents[] = {
 	"cksq_40m_d2",
 	"cb_cksq_40m",
 	"net1_d5_d4",
@@ -119,7 +119,7 @@ static const char * const spinfi_parents[] __initconst = {
 	"cb_m_d8"
 };
 
-static const char * const spi_parents[] __initconst = {
+static const char * const spi_parents[] = {
 	"cb_cksq_40m",
 	"cb_m_d2",
 	"cb_mm_d4",
@@ -130,13 +130,13 @@ static const char * const spi_parents[] __initconst = {
 	"net1_d8_d4"
 };
 
-static const char * const uart_parents[] __initconst = {
+static const char * const uart_parents[] = {
 	"cb_cksq_40m",
 	"cb_m_d8",
 	"m_d8_d2"
 };
 
-static const char * const pwm_parents[] __initconst = {
+static const char * const pwm_parents[] = {
 	"cb_cksq_40m",
 	"net1_d8_d2",
 	"net1_d5_d4",
@@ -145,21 +145,21 @@ static const char * const pwm_parents[] __initconst = {
 	"cb_rtc_32k"
 };
 
-static const char * const i2c_parents[] __initconst = {
+static const char * const i2c_parents[] = {
 	"cb_cksq_40m",
 	"net1_d5_d4",
 	"cb_m_d4",
 	"net1_d8_d4"
 };
 
-static const char * const pextp_tl_ck_parents[] __initconst = {
+static const char * const pextp_tl_ck_parents[] = {
 	"cb_cksq_40m",
 	"net1_d5_d4",
 	"cb_m_d4",
 	"cb_rtc_32k"
 };
 
-static const char * const emmc_208m_parents[] __initconst = {
+static const char * const emmc_208m_parents[] = {
 	"cb_cksq_40m",
 	"cb_m_d2",
 	"cb_net2_d4",
@@ -169,55 +169,55 @@ static const char * const emmc_208m_parents[] __initconst = {
 	"cb_mm_d6"
 };
 
-static const char * const emmc_400m_parents[] __initconst = {
+static const char * const emmc_400m_parents[] = {
 	"cb_cksq_40m",
 	"cb_net2_d2",
 	"cb_mm_d2",
 	"cb_net2_d4"
 };
 
-static const char * const csw_f26m_parents[] __initconst = {
+static const char * const csw_f26m_parents[] = {
 	"cksq_40m_d2",
 	"m_d8_d2"
 };
 
-static const char * const dramc_md32_parents[] __initconst = {
+static const char * const dramc_md32_parents[] = {
 	"cb_cksq_40m",
 	"cb_m_d2",
 	"cb_wedmcu_208m"
 };
 
-static const char * const sysaxi_parents[] __initconst = {
+static const char * const sysaxi_parents[] = {
 	"cb_cksq_40m",
 	"net1_d8_d2"
 };
 
-static const char * const sysapb_parents[] __initconst = {
+static const char * const sysapb_parents[] = {
 	"cb_cksq_40m",
 	"m_d3_d2"
 };
 
-static const char * const arm_db_main_parents[] __initconst = {
+static const char * const arm_db_main_parents[] = {
 	"cb_cksq_40m",
 	"cb_net2_d6"
 };
 
-static const char * const ap2cnn_host_parents[] __initconst = {
+static const char * const ap2cnn_host_parents[] = {
 	"cb_cksq_40m",
 	"net1_d8_d4"
 };
 
-static const char * const netsys_parents[] __initconst = {
+static const char * const netsys_parents[] = {
 	"cb_cksq_40m",
 	"cb_mm_d2"
 };
 
-static const char * const netsys_500m_parents[] __initconst = {
+static const char * const netsys_500m_parents[] = {
 	"cb_cksq_40m",
 	"cb_net1_d5"
 };
 
-static const char * const netsys_mcu_parents[] __initconst = {
+static const char * const netsys_mcu_parents[] = {
 	"cb_cksq_40m",
 	"cb_mm_720m",
 	"cb_net1_d4",
@@ -225,23 +225,23 @@ static const char * const netsys_mcu_parents[] __initconst = {
 	"cb_m_416m"
 };
 
-static const char * const netsys_2x_parents[] __initconst = {
+static const char * const netsys_2x_parents[] = {
 	"cb_cksq_40m",
 	"cb_net2_800m",
 	"cb_mm_720m"
 };
 
-static const char * const sgm_325m_parents[] __initconst = {
+static const char * const sgm_325m_parents[] = {
 	"cb_cksq_40m",
 	"cb_sgm_325m"
 };
 
-static const char * const sgm_reg_parents[] __initconst = {
+static const char * const sgm_reg_parents[] = {
 	"cb_cksq_40m",
 	"cb_net2_d4"
 };
 
-static const char * const eip97b_parents[] __initconst = {
+static const char * const eip97b_parents[] = {
 	"cb_cksq_40m",
 	"cb_net1_d5",
 	"cb_m_416m",
@@ -249,39 +249,39 @@ static const char * const eip97b_parents[] __initconst = {
 	"net1_d5_d2"
 };
 
-static const char * const aud_parents[] __initconst = {
+static const char * const aud_parents[] = {
 	"cb_cksq_40m",
 	"cb_apll2_196m"
 };
 
-static const char * const a1sys_parents[] __initconst = {
+static const char * const a1sys_parents[] = {
 	"cb_cksq_40m",
 	"apll2_d4"
 };
 
-static const char * const aud_l_parents[] __initconst = {
+static const char * const aud_l_parents[] = {
 	"cb_cksq_40m",
 	"cb_apll2_196m",
 	"m_d8_d2"
 };
 
-static const char * const a_tuner_parents[] __initconst = {
+static const char * const a_tuner_parents[] = {
 	"cb_cksq_40m",
 	"apll2_d4",
 	"m_d8_d2"
 };
 
-static const char * const u2u3_parents[] __initconst = {
+static const char * const u2u3_parents[] = {
 	"cb_cksq_40m",
 	"m_d8_d2"
 };
 
-static const char * const u2u3_sys_parents[] __initconst = {
+static const char * const u2u3_sys_parents[] = {
 	"cb_cksq_40m",
 	"net1_d5_d4"
 };
 
-static const char * const usb_frmcnt_parents[] __initconst = {
+static const char * const usb_frmcnt_parents[] = {
 	"cb_cksq_40m",
 	"cb_mm_d3_d5"
 };
-- 
2.56.1


