Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C28606A332
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p7vNOF5g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hzinG0haioFkGZaZJTZ5pd/0prV4U8tf6DLDsbqio2Y=; b=p7vNOF5g+DBfyt
	qdv04QjakVGuinknYUQYPYQvHvl0q096urwxeBdZm17VUdP43JOz/OQ8uIrsiap+8UO0B+8mbgoHH
	JKRzHmtQimkyYr9PCLMLoe5ypl8D+7ZcKNdnrGwfAgZxMQnk5ucdqhQSHZ52sLFhvCJG5Z2iNb/j2
	nKm48MQE8UOVK85+666d28J46zv8qMb/G86FYec6cSM2FYE6u2G0U0/q4B4yRN0vTiTfjj64qR/OK
	MZaH6aijV3wDJUl24mRqGvJPxfjT4yZfDaDNTOB6WL5//hySy1Jo9YH0QK6Nt6uYlcBVfvMj6fye1
	RewljU0dNSmQID1fpQDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbCa-0000000BjUS-0aL8;
	Tue, 15 Dec 2026 22:40:56 +0000
Received: from mail-wm1-f50.google.com ([209.85.128.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbCM-0000000BjJc-314N
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:40:43 +0000
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so10556415e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:40:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374441; x=1797979241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hzinG0haioFkGZaZJTZ5pd/0prV4U8tf6DLDsbqio2Y=;
        b=Buz9rIY3cMthhanSNfOdsb9C6eLk+oG7RjdmhxNSYc8yYZXb4RFo1Z3bbWEsdaVSvC
         bcAhzcjPpEdLdzGAXHmloOsvcs3rdCHbS3EMNDfqMhL/A3XoFLyWTY67Pz6XAhxKtqYX
         M5RH1FvxwddDGNwY7BWyyVjVTLAz5Dk/SImzRYclSC/hPaABsba49xzEIWh29mdTMOVt
         6ytZNKoYl3WMAfArktC3mdWyBpGr4iKJKAHwxX2LPvD5CVNfabH/xTmMred/eOR/Mp5c
         zRJxOELn57W4cjayDfI2YQktw2OHy0SXaRr78jlumn11eymSjJXTv9kO39/bn2X7m210
         sAuw==
X-Forwarded-Encrypted: i=1; AL+hErGrbqcLorbmte9ciuk0NfesYQvUlbJKpYMgEOi2f1GOkSSDHJEMLIgOrxGawg9hO0xpexQXVaFaWF0LNBGMmOd/@lists.infradead.org
X-Gm-Message-State: AB4q+uFiUKchJ/cKMPpSM7OB6ykJb7TrEQb+o6Fv0f2R35u/Zm+EQLnm
	Gp6MBkVj2Xdjo8x0QYLGeTQNWICYav/9jgLyFNjskm4rvdTjdfP1gwITGvn97g==
X-Gm-Gg: AZFdTZd5wP2mJb25ZxHmdWWh6FgHNz7NkAPcn/rLyHIXa4RgKYmRU8FlU6F6l7kH1c+
	o6PF6nsfhZqMIj41IZ00tQWDvOZ1kRB0hnNyNyg+4wDvQmUi+X/aISIM3tGIlCw+L3UDG3JDEpW
	Rbb0jZvXvDPVfzyP27fEnQGTamH+4afX8rGo7D1bX4RmxsHjbq/6Rfa7ny6xVOvDjaqpSZg7OPB
	iopDZot6la8Mg5NH/hlZQ1W8WjItZWot1JU0BiSvIVI0D+vulcs/6xkS0TaG0KSF6c8JJajzJpN
	QLFS0kkav53U1Zt3FMdTstddTapP9GLvAL2bZQ5CNfCCy2+tQpL/YTaEIcGcCPf3q+FcAtM+VXm
	Aiy1hQoxfRH1Vrd4lrvgkj34Nu1bxhOl0GUlySnem08fdYbCoLFcLGYJH57dvrvEtYhjUYSNOts
	SujKOP/4PH3Q0dKiUaL00bSQtnL1KDqeC5gF7HqOHY2t7IPQ/Ze2UImTjs/oEgkONPK8nqEvSzD
	y7yt6gpfTbfu7npLSUFz2Mxcru/LvFlndHzcDafyqlXp0qoSLTh5mvgs2Z9Ut2YSAo1gaYTh5LC
	Gg8pae8SPENEttcdEU2RaYuMjev4TZUFtZ8ZSSMnnMdR8X29b2QqPvTkvu0D4xdXbjzUFropPCB
	A9Z2mrMoG1094hmuJB3JeXjS1
X-Received: by 2002:a05:600c:524d:b0:4bd:81b8:d7dd with SMTP id 5b1f17b1804b1-4bd92d30348mr13022075e9.21.1797374440707;
        Tue, 15 Dec 2026 14:40:40 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1397219f8f.2.2026.12.15.14.40.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:40 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: [PATCH 3/5] mmc: meson-gx: tune the CMD delay for HS400 on the T7
Date: Tue, 15 Dec 2026 22:40:29 +0000
Message-ID: <20261215224031.292008-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224031.292008-1-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144042_896081_A5DA71E3 
X-CRM114-Status: GOOD (  16.99  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The next patch runs HS400 at 200 MHz. At that clock every command
response fails its CRC check, so the eMMC is not initialised. Tune the
CMD input delay before the data strobe, as the vendor tree does.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/mmc/host/meson-gx-mmc.c | 81 ++++++++++++++++++++++++++-------
 1 file changed, 64 insertions(+), 17 deletions(-)

diff --git a/drivers/mmc/host/meson-gx-mmc.c b/drivers/mmc/host/meson-gx-mmc.c
index 9c5ace847586..a0655e04e028 100644
--- a/drivers/mmc/host/meson-gx-mmc.c
+++ b/drivers/mmc/host/meson-gx-mmc.c
@@ -63,6 +63,7 @@
 
 #define SD_EMMC_DELAY1 0x4
 #define SD_EMMC_DELAY2 0x8
+#define   DELAY2_CMD_MASK GENMASK(29, 24)
 #define SD_EMMC_V3_ADJUST 0xc
 
 #define SD_EMMC_CALOUT 0x10
@@ -608,6 +609,9 @@ static void meson_mmc_set_hs400(struct meson_host *host, bool enable)
 		val &= ~INTF3_SD_INTF3;
 	writel(val, host->regs + SD_EMMC_INTF3);
 
+	val = readl(host->regs + SD_EMMC_DELAY2);
+	writel(val & ~DELAY2_CMD_MASK, host->regs + SD_EMMC_DELAY2);
+
 	val = readl(host->regs + SD_EMMC_CLOCK);
 	val &= ~(CLK_CORE_PHASE_MASK | CLK_TX_DELAY_MASK(host));
 	if (enable) {
@@ -621,25 +625,53 @@ static void meson_mmc_set_hs400(struct meson_host *host, bool enable)
 	host->hs400 = enable;
 }
 
-static int meson_mmc_execute_hs400_tuning(struct mmc_host *mmc,
-					  struct mmc_card *card)
+static int meson_mmc_hs400_cmd_test(struct mmc_card *card)
+{
+	struct mmc_command cmd = {
+		.opcode = MMC_SEND_STATUS,
+		.arg = card->rca << 16,
+		.flags = MMC_RSP_R1 | MMC_CMD_AC,
+	};
+	int i, err;
+
+	for (i = 0; i < 16; i++) {
+		err = mmc_wait_for_cmd(card->host, &cmd, 0);
+		if (err)
+			return err;
+	}
+
+	return 0;
+}
+
+static int meson_mmc_hs400_data_test(struct mmc_card *card)
 {
-	struct meson_host *host = mmc_priv(mmc);
-	unsigned int best_start = 0, best_len = 0, start = 0, len = 0, i;
 	u8 *ext_csd;
+	int err;
+
+	err = mmc_get_ext_csd(card, &ext_csd);
+	if (!err)
+		kfree(ext_csd);
+
+	return err;
+}
+
+static int meson_mmc_hs400_walk(struct meson_host *host, struct mmc_card *card,
+				unsigned int reg, u32 mask, const char *name,
+				int (*test)(struct mmc_card *card))
+{
+	unsigned int best_start = 0, best_len = 0, start = 0, len = 0, i;
+	int err = 0;
 	u32 val;
 
-	for (i = 0; i <= FIELD_MAX(INTF3_DS_SHT_M_MASK); i++) {
-		val = readl(host->regs + SD_EMMC_INTF3);
-		val &= ~INTF3_DS_SHT_M_MASK;
-		val |= FIELD_PREP(INTF3_DS_SHT_M_MASK, i);
-		writel(val, host->regs + SD_EMMC_INTF3);
+	for (i = 0; i <= mask >> __ffs(mask); i++) {
+		val = readl(host->regs + reg) & ~mask;
+		writel(val | field_prep(mask, i), host->regs + reg);
 
-		if (mmc_get_ext_csd(card, &ext_csd)) {
+		err = test(card);
+		if (err) {
 			len = 0;
 			continue;
 		}
-		kfree(ext_csd);
 
 		if (!len)
 			start = i;
@@ -651,21 +683,36 @@ static int meson_mmc_execute_hs400_tuning(struct mmc_host *mmc,
 	}
 
 	if (!best_len) {
-		dev_err(host->dev, "HS400: no data strobe shift gives good reads\n");
+		dev_err(host->dev, "HS400: no %s delay works, last error %d\n",
+			name, err);
 		return -EIO;
 	}
 
-	val = readl(host->regs + SD_EMMC_INTF3);
-	val &= ~INTF3_DS_SHT_M_MASK;
-	val |= FIELD_PREP(INTF3_DS_SHT_M_MASK, best_start + best_len / 2);
-	writel(val, host->regs + SD_EMMC_INTF3);
+	val = readl(host->regs + reg) & ~mask;
+	writel(val | field_prep(mask, best_start + best_len / 2), host->regs + reg);
 
-	dev_dbg(host->dev, "HS400 data strobe shift %u, window %u to %u\n",
+	dev_dbg(host->dev, "HS400 %s delay %u, window %u to %u\n", name,
 		best_start + best_len / 2, best_start, best_start + best_len - 1);
 
 	return 0;
 }
 
+static int meson_mmc_execute_hs400_tuning(struct mmc_host *mmc,
+					  struct mmc_card *card)
+{
+	struct meson_host *host = mmc_priv(mmc);
+	int ret;
+
+	ret = meson_mmc_hs400_walk(host, card, SD_EMMC_DELAY2, DELAY2_CMD_MASK,
+				   "CMD", meson_mmc_hs400_cmd_test);
+	if (ret)
+		return ret;
+
+	return meson_mmc_hs400_walk(host, card, SD_EMMC_INTF3,
+				    INTF3_DS_SHT_M_MASK, "strobe",
+				    meson_mmc_hs400_data_test);
+}
+
 static int meson_mmc_prepare_ios_clock(struct meson_host *host,
 				       struct mmc_ios *ios)
 {
-- 
2.56.1


