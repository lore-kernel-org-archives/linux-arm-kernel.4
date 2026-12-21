Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC8E606A336
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n6LvbCl8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMrRxxWm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cMt5r6LD7EBhjpeWj8OGKV0iHqcR2ky72/bNj9e6o7c=; b=n6LvbCl85V/Jg1
	qztifzBXdq2s3Ry2vJHMs9WaOPs3Et5rAi//wh+EDLRi7QyBVIQ+Ic0WvPiHgTPltunz89Mm03KGY
	KQfWfLRmty3/u5WREEtQsm+GCxkVpyctMu9J31r5SwI63Dz/q6pOY39UUb3I8ZFUmYiqT2ltqLkLe
	9ADXK0b+mwy1pS7HB643K8lfhOi8HIa3LmsbyU6eaMsFnytVfq0TOeNoW6LluxP0wnq8gZcMr/b1u
	Oesxf0EiMfSiULLz4VuJHtq0yuAsEZ6BkIlKoitD8CYkWBctkDQ/D6u6kkFgylwQrCY/yTvp28oxN
	uNEEenRy1W2j4sHQscuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhO-00000008B2j-206W;
	Mon, 21 Dec 2026 13:45:10 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdh8-00000008ApY-3jqs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:44:57 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-38a456f1491so13027780eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860694; x=1798465494; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cMt5r6LD7EBhjpeWj8OGKV0iHqcR2ky72/bNj9e6o7c=;
        b=GMrRxxWmstXo5pV5TVeHHP3EKrwMdqVrKTbLwwTtUmjLn/IVA8xqxoGkACPCxW2Eto
         KRqlTrsG69exz7mfIs30VyyL9vBMbUGdp29SCpDeRkvIqW1/4/vqVqa10kX3FKSG7exv
         9k5oyMvse1mMDY6T/D7n9SChDtY+KEKnA0XEeSAjCGNnszKaJDkZKSu4LLS1RyY5XULr
         ecnN1V9ARaF4+YD/n89bLLXXmXe9vzXkDMxYM3csQBepQV42cEqZsCLJzA+fJ/eVyA3P
         +RJg75ZzkHzT31UF9tFfYecv5y6I1O+34IQhpwvgap5kvYasDSaKjxys+Fu7QS2VJvmB
         tN+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860694; x=1798465494;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cMt5r6LD7EBhjpeWj8OGKV0iHqcR2ky72/bNj9e6o7c=;
        b=iH/ME4ZyEYN23qJIkmcs7TVB6GoUkMB7fPKbxapjU9qWb7LCw+aNx5CVwJpDc4i2vu
         0HLnvtgZtPPBJfUxS1OH9ev+iaJxM+3HwxUSdLCfW+084u0V2mQ7sLquiAvIo/EU6od9
         qg5nm8r1zzP47xMLdrQVD+5ZsUuNYPoA8q/IZ1mSjjX/D5UrgHmp5QY1iZ/NSfiBrJYO
         1SUKjzPsNt9rjzemW4vD09aZgGVe5NvsrOlCVb4GMuk1HBvDQwoOm/jrC9y5plVrsjc0
         BqQmLSmE2Z9usmdyZYZOfVPwM0gmwW1XVJ7y5H3ZQNYZ+8m4kP77sHc6HRJQ68Dt4IkD
         jjBA==
X-Forwarded-Encrypted: i=1; AL+hErESF/Z6FTEh8BnwCEKK9lnT2tqLVMmia8AlTgjSOyibaBD/pDAFhQh5GQGpDwX/wxiDNxJdp5pHI7sKdiuJBqhS@lists.infradead.org
X-Gm-Message-State: AB4q+uFdRdK8flUFROnAVEs37/ngKSErUh99azIklGAJi8/U2fYz2T3E
	b8bPf734YbzU1CMzXwE4KVB/jeaPhgwWSx0JCHsGfJcNQP1k382dgruP
X-Gm-Gg: AZFdTZe2SnOr8lAo1F9CAKCi7UQ3nTjtAol0ziyfUlMq2cezeCd+ADiz0iRQUdb7YL3
	NS2rILVUYTz5Fl3ycvY3eo6qG5H0EOzY5De/KVRIYOR7A08GY539XUvWS2zoX/HLuOHfWst30yn
	Ep8mco8d9fWrxB3hoT9GIEiho8yWcXt7akz9/IA+RT14SvtGlLiXl61Y/2BN4YUTuffFPTccHxA
	I3ILXbFmenAYpK43+05unDVxqM3tp0ajijTB9EIp/SM1M38tUMYQc93LiIiWe5GTf0CQ0yYKn1+
	KvLrrCGFIqjse6cBTTost8bOvCkwc0tvYy8ktuW+n9Z4ICEwKxrtuCPvlgPpSytHK92OETap1xD
	u3I08yGRpO3+Lm4CGE79VdawQm6bV9UiOTBvhfjqki8/xVw2e2mwBO06yWQXZNsTYToBV5VUxHg
	++xgHyCdWzeRKfaYIB4Pw7B0s6ve7hnsAMbNnjRVaS7/OvojL05nQPj1K/1lmIoMIpbiFw5/xdQ
	DcpTdwCbRgzCJdSSb1hPQ6HVhfEDXBgMMWHkPCSEbxqVM9Bwa8H1UzZGjXB5N8JTdH+y4P/EW1q
	oOi2BftQRjCPoDKpZQfXZ3kctxjBBllcdTqAqnKQ7vFv8KA/B89dSvDWNcjSASM=
X-Received: by 2002:a05:7301:1f10:b0:387:6345:48b0 with SMTP id 5a478bee46e88-38a9a0dbeb0mr9627600eec.31.1797860694049;
        Mon, 21 Dec 2026 05:44:54 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:53 -0800 (PST)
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
Subject: [PATCH v2 08/18] clk: mediatek: mt7986: Keep mux parent arrays alive
Date: Mon, 21 Dec 2026 22:43:52 +0900
Message-ID: <20261221134402.3672780-9-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054454_961464_94AE42C4 
X-CRM114-Status: GOOD (  12.43  )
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

Keep the parent-name arrays in permanent memory to avoid dereferencing
freed init memory on a subsequent probe.

Fixes: ec97d23c8e22 ("clk: mediatek: add mt7986 clock support")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt7986-infracfg.c |  10 +-
 drivers/clk/mediatek/clk-mt7986-topckgen.c | 124 ++++++++++++---------
 2 files changed, 74 insertions(+), 60 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mt7986-infracfg.c b/drivers/clk/mediatek/clk-mt7986-infracfg.c
index 8e479ca6be7e..b56c288adb4a 100644
--- a/drivers/clk/mediatek/clk-mt7986-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt7986-infracfg.c
@@ -20,17 +20,15 @@ static const struct mtk_fixed_factor infra_divs[] = {
 	FACTOR(CLK_INFRA_SYSAXI_D2, "infra_sysaxi_d2", "sysaxi_sel", 1, 2),
 };
 
-static const char *const infra_uart_parent[] __initconst = { "csw_f26m_sel",
-							     "uart_sel" };
+static const char *const infra_uart_parent[] = { "csw_f26m_sel", "uart_sel" };
 
-static const char *const infra_spi_parents[] __initconst = { "i2c_sel",
-							     "spi_sel" };
+static const char *const infra_spi_parents[] = { "i2c_sel", "spi_sel" };
 
-static const char *const infra_pwm_bsel_parents[] __initconst = {
+static const char *const infra_pwm_bsel_parents[] = {
 	"top_rtc_32p7k", "csw_f26m_sel", "infra_sysaxi_d2", "pwm_sel"
 };
 
-static const char *const infra_pcie_parents[] __initconst = {
+static const char *const infra_pcie_parents[] = {
 	"top_rtc_32p7k", "csw_f26m_sel", "top_xtal", "pextp_tl_ck_sel"
 };
 
diff --git a/drivers/clk/mediatek/clk-mt7986-topckgen.c b/drivers/clk/mediatek/clk-mt7986-topckgen.c
index 1489fc58bfdf..5e0eca5c1e22 100644
--- a/drivers/clk/mediatek/clk-mt7986-topckgen.c
+++ b/drivers/clk/mediatek/clk-mt7986-topckgen.c
@@ -57,115 +57,131 @@ static const struct mtk_fixed_factor top_divs[] = {
 	       10),
 };
 
-static const char *const nfi1x_parents[] __initconst = { "top_xtal",
-							 "top_mmpll_d8",
-							 "top_net1pll_d8_d2",
-							 "top_net2pll_d3_d2",
-							 "top_mpll_d4",
-							 "top_mmpll_d8_d2",
-							 "top_wedmcupll_d5_d2",
-							 "top_mpll_d8" };
-
-static const char *const spinfi_parents[] __initconst = {
+static const char *const nfi1x_parents[] = {
+	"top_xtal",
+	"top_mmpll_d8",
+	"top_net1pll_d8_d2",
+	"top_net2pll_d3_d2",
+	"top_mpll_d4",
+	"top_mmpll_d8_d2",
+	"top_wedmcupll_d5_d2",
+	"top_mpll_d8"
+};
+
+static const char *const spinfi_parents[] = {
 	"top_xtal_d2",     "top_xtal",	"top_net1pll_d5_d4",
 	"top_mpll_d4",     "top_mmpll_d8_d2", "top_wedmcupll_d5_d2",
 	"top_mmpll_d3_d8", "top_mpll_d8"
 };
 
-static const char *const spi_parents[] __initconst = {
+static const char *const spi_parents[] = {
 	"top_xtal",	  "top_mpll_d2",	"top_mmpll_d8",
 	"top_net1pll_d8_d2", "top_net2pll_d3_d2",  "top_net1pll_d5_d4",
 	"top_mpll_d4",       "top_wedmcupll_d5_d2"
 };
 
-static const char *const uart_parents[] __initconst = { "top_xtal",
-							"top_mpll_d8",
-							"top_mpll_d8_d2" };
+static const char *const uart_parents[] = {
+	"top_xtal", "top_mpll_d8", "top_mpll_d8_d2"
+};
 
-static const char *const pwm_parents[] __initconst = {
+static const char *const pwm_parents[] = {
 	"top_xtal", "top_net1pll_d8_d2", "top_net1pll_d5_d4", "top_mpll_d4"
 };
 
-static const char *const i2c_parents[] __initconst = {
+static const char *const i2c_parents[] = {
 	"top_xtal", "top_net1pll_d5_d4", "top_mpll_d4", "top_net1pll_d8_d4"
 };
 
-static const char *const pextp_tl_ck_parents[] __initconst = {
+static const char *const pextp_tl_ck_parents[] = {
 	"top_xtal", "top_net1pll_d5_d4", "top_net2pll_d4_d2", "top_rtc_32k"
 };
 
-static const char *const emmc_250m_parents[] __initconst = {
+static const char *const emmc_250m_parents[] = {
 	"top_xtal", "top_net1pll_d5_d2"
 };
 
-static const char *const emmc_416m_parents[] __initconst = { "top_xtal",
-							     "mpll" };
+static const char *const emmc_416m_parents[] = {
+	"top_xtal", "mpll"
+};
 
-static const char *const f_26m_adc_parents[] __initconst = { "top_xtal",
-							     "top_mpll_d8_d2" };
+static const char *const f_26m_adc_parents[] = {
+	"top_xtal", "top_mpll_d8_d2"
+};
 
-static const char *const dramc_md32_parents[] __initconst = { "top_xtal",
-							      "top_mpll_d2" };
+static const char *const dramc_md32_parents[] = {
+	"top_xtal", "top_mpll_d2"
+};
 
-static const char *const sysaxi_parents[] __initconst = { "top_xtal",
-							  "top_net1pll_d8_d2",
-							  "top_net2pll_d4" };
+static const char *const sysaxi_parents[] = {
+	"top_xtal", "top_net1pll_d8_d2", "top_net2pll_d4"
+};
 
-static const char *const sysapb_parents[] __initconst = { "top_xtal",
-							  "top_mpll_d3_d2",
-							  "top_net2pll_d4_d2" };
+static const char *const sysapb_parents[] = {
+	"top_xtal", "top_mpll_d3_d2", "top_net2pll_d4_d2"
+};
 
-static const char *const arm_db_main_parents[] __initconst = {
+static const char *const arm_db_main_parents[] = {
 	"top_xtal", "top_net2pll_d3_d2"
 };
 
-static const char *const arm_db_jtsel_parents[] __initconst = { "top_jtag",
-								"top_xtal" };
+static const char *const arm_db_jtsel_parents[] = {
+	"top_jtag", "top_xtal"
+};
 
-static const char *const netsys_parents[] __initconst = { "top_xtal",
-							  "top_mmpll_d4" };
+static const char *const netsys_parents[] = {
+	"top_xtal", "top_mmpll_d4"
+};
 
-static const char *const netsys_500m_parents[] __initconst = {
+static const char *const netsys_500m_parents[] = {
 	"top_xtal", "top_net1pll_d5"
 };
 
-static const char *const netsys_mcu_parents[] __initconst = {
+static const char *const netsys_mcu_parents[] = {
 	"top_xtal", "wedmcupll", "top_mmpll_d2", "top_net1pll_d4",
 	"top_net1pll_d5"
 };
 
-static const char *const netsys_2x_parents[] __initconst = {
+static const char *const netsys_2x_parents[] = {
 	"top_xtal", "net2pll", "wedmcupll", "top_mmpll_d2"
 };
 
-static const char *const sgm_325m_parents[] __initconst = { "top_xtal",
-							    "sgmpll" };
+static const char *const sgm_325m_parents[] = {
+	"top_xtal",
+	"sgmpll"
+};
 
-static const char *const sgm_reg_parents[] __initconst = {
+static const char *const sgm_reg_parents[] = {
 	"top_xtal", "top_net1pll_d8_d4"
 };
 
-static const char *const a1sys_parents[] __initconst = { "top_xtal",
-							 "top_apll2_d4" };
+static const char *const a1sys_parents[] = {
+	"top_xtal",
+	"top_apll2_d4"
+};
 
-static const char *const conn_mcusys_parents[] __initconst = { "top_xtal",
-							       "top_mmpll_d2" };
+static const char *const conn_mcusys_parents[] = {
+	"top_xtal",
+	"top_mmpll_d2"
+};
 
-static const char *const eip_b_parents[] __initconst = { "top_xtal",
-							 "net2pll" };
+static const char *const eip_b_parents[] = {
+	"top_xtal",
+	"net2pll"
+};
 
-static const char *const aud_l_parents[] __initconst = { "top_xtal", "apll2",
-							 "top_mpll_d8_d2" };
+static const char *const aud_l_parents[] = {
+	"top_xtal", "apll2", "top_mpll_d8_d2"
+};
 
-static const char *const a_tuner_parents[] __initconst = { "top_xtal",
-							   "top_apll2_d4",
-							   "top_mpll_d8_d2" };
+static const char *const a_tuner_parents[] = {
+	"top_xtal", "top_apll2_d4", "top_mpll_d8_d2"
+};
 
-static const char *const u2u3_sys_parents[] __initconst = {
+static const char *const u2u3_sys_parents[] = {
 	"top_xtal", "top_net1pll_d5_d4"
 };
 
-static const char *const da_u2_refsel_parents[] __initconst = {
+static const char *const da_u2_refsel_parents[] = {
 	"top_xtal", "top_mmpll_u2phy"
 };
 
-- 
2.56.1


