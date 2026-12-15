Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E26606A6A9
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bEno6vYV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pEHtIfeDO94++EgIxejcIjvagV3ZgSErriaPZGzPtHo=; b=bEno6vYV99dJsf
	h4XM71tFKqrpxE8Zh6jd2yqbWs3loDvK2VfoXxgDwRw5nbAaR1LuayO5ZkrmI6aIYjNyo5ddE8cr/
	9KWaYe9P0eQJPAQILz5QAyWyuxHnX3Hi+MSRnlYDZBLRfB5LkSbs7q65TSUvv+qy+ZmWSINwUaoLz
	Yq9mJ8X+k3fDOZes5VWk1fIiO1mJBauP3AvUyfhWD/BAYC4dC5RXAE6/Ny5LfLL1zhcy2cnP9F7v5
	i0DuP2XF4f2n7eaPMrglnr5SP1Pu1x+uJp+tGkb2hc5MhIknXnWO+HKAbPp3D2kl3llGrF5wxuHHt
	G2U3F/VWkxUiSldlcE4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbCa-0000000BjWH-3XsZ;
	Tue, 15 Dec 2026 22:40:56 +0000
Received: from mail-wr1-f52.google.com ([209.85.221.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbCO-0000000BjKT-0LBW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:40:45 +0000
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1089906f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:40:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374442; x=1797979242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pEHtIfeDO94++EgIxejcIjvagV3ZgSErriaPZGzPtHo=;
        b=FNf4+8lfOSaO/vZjOvJzwIfwHFdcN2xqhrUs1ai2LKVNKl5jKMqVneV+PE9SUl8xdr
         UXUZYSMybYsMrz6QJhqbWohVZ/ZCazLesJSjVZ15P43VFgk3mhWgNTa0/Eoxul1j9l20
         4u3QxRbaPvjRKERQPZvxmJJoP8AY04xqEzkJKd8YqQSuq0iw02oQb83klR2knodr9zp0
         SyLZ7W/jruzpq8BlKozSf8bs0hi2/mJjLp/smkPmLEd6JIcmmn8p0EN7uguIUtT/XCM+
         sOLEINFZumMPG16VasUUmKK9WnQ/5fAfdRogntqmjpTlZuZzxhS+H587ynsa3kJctfKr
         kzcg==
X-Forwarded-Encrypted: i=1; AL+hErFaj9BM4pPvqWcLg9xOHv5VorwVT9t0b5DG8+MuY28hK3i+Cm+IVnwtaG/oVU5BFZ2ilYJAR2Rm6KysIhpVNR75@lists.infradead.org
X-Gm-Message-State: AB4q+uE3LSVin/TfOilLlrHxVMrVKwqc4BmrruZL2DRj+TEoyE785aTy
	Y4a5YbsZVayctFtoRZjz+f3K0n5HCB71aixpJERdvX0Uyt6152u5Trfh
X-Gm-Gg: AZFdTZeP0AoKjTlYadhAhqEPRuw0vXZTR5Y6vVFx7E6lNrFp3W4DuMzGYui8Y9ktUx+
	kil5YprvKX32tJ3YzrkEmghom47RVtYionciWRdBxyuYT3q90Eg+dFNaOI0J3af/Nu9sqP4SJ3t
	RteQokGq9ISLMHFh/aDvERUeNDPvjGlf4FpYdbmkhRlmAJHF7RBO5XTP9hUVpkeE6hQY2tNqqRb
	3IxJ5XJE9z5bidbtXpVe2n8uOinXD6yIDx4MdrZ6GANjlT/KH3sRwlXyryxssxXUa0zSLISSLMr
	EnYvmP+efClyGZj5Amqpsef/7a39hFrkdk4z2RwrQn/uUCacfHbWmCd2OLzEcsdjnBlVeMksN1N
	4FnOrjtnKlaTdpkZuTqZcVPZycNSeD67MeTCTJL/t6NJJZcChvHLPldYlpzt94IhJevv9Pf67uL
	hj75dSrFCFJKwQKuaiFHSlA/VqRm/aanjshjoj9awFN0hEtA9c+0GTzPzV8HFfQxkHe584gIABE
	JveDTmEEVbE3r22atvefFOIH9DnmqtGlbadXZNjZqIoW/VTnzdgtDHhDrxao8YlX0VXmP+yUMO6
	5b3Yukc1RzO/7HlW3Dr0Vp1LiIj3Z8wsT2S9AJ/hEy6W381d/pwTo458CpmtgtKT9WJAbF0jCcB
	aRr7vtNInG8j8K4Q3OO1TEWAR7A==
X-Received: by 2002:a05:6000:2310:b0:4e1:419c:c1c0 with SMTP id ffacd0b85a97d-4ea83b8465dmr470053f8f.22.1797374442208;
        Tue, 15 Dec 2026 14:40:42 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1397219f8f.2.2026.12.15.14.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:41 -0800 (PST)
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
Subject: [PATCH 4/5] mmc: meson-gx: run HS400 at 200 MHz on the T7
Date: Tue, 15 Dec 2026 22:40:30 +0000
Message-ID: <20261215224031.292008-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224031.292008-1-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144044_134181_D7E3CBD0 
X-CRM114-Status: GOOD (  13.23  )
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

HS400 needs a controller clock of twice the bus clock. From the
1000 MHz input the integer divider gives 166 MHz, not 200 MHz. In
HS400 only, run the first input at 800 MHz. Other modes keep the
crystal, as their tuning needs a divider above one.

On the Khadas VIM4 reads go from 172 MB/s to 184 MB/s.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/mmc/host/meson-gx-mmc.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/mmc/host/meson-gx-mmc.c b/drivers/mmc/host/meson-gx-mmc.c
index a0655e04e028..bccc84fbdef7 100644
--- a/drivers/mmc/host/meson-gx-mmc.c
+++ b/drivers/mmc/host/meson-gx-mmc.c
@@ -147,6 +147,7 @@ struct meson_mmc_data {
 	unsigned int always_on;
 	unsigned int adjust;
 	unsigned int irq_sdio_sleep;
+	unsigned long hs400_clkin0_rate;
 	bool has_pipeline_clk;
 	bool has_hs400;
 };
@@ -167,6 +168,8 @@ struct meson_host {
 	void __iomem *regs;
 	struct clk *mux_clk;
 	struct clk *mmc_clk;
+	struct clk *clkin0;
+	unsigned long clkin0_rate;
 	unsigned long req_rate;
 	bool ddr;
 	bool hs400;
@@ -410,6 +413,14 @@ static int meson_mmc_clk_set(struct meson_host *host, unsigned long rate,
 	writel(cfg, host->regs + SD_EMMC_CFG);
 	host->ddr = ddr;
 
+	if (host->data->hs400_clkin0_rate) {
+		ret = clk_set_rate(host->clkin0, host->hs400 ?
+				   host->data->hs400_clkin0_rate :
+				   host->clkin0_rate);
+		if (ret)
+			return ret;
+	}
+
 	ret = clk_set_rate(host->mmc_clk, rate);
 	if (ret) {
 		dev_err(host->dev, "Unable to set cfg_div_clk to %lu. ret=%d\n",
@@ -474,6 +485,10 @@ static int meson_mmc_clk_init(struct meson_host *host)
 					     "Missing clock %s\n", name);
 
 		mux_parent_names[i] = __clk_get_name(clk);
+		if (!i) {
+			host->clkin0 = clk;
+			host->clkin0_rate = clk_get_rate(clk);
+		}
 	}
 
 	/* create the mux */
@@ -1505,6 +1520,7 @@ static const struct meson_mmc_data meson_t7_data = {
 	.always_on	= CLK_V3_ALWAYS_ON,
 	.adjust		= SD_EMMC_V3_ADJUST,
 	.irq_sdio_sleep	= CLK_V3_IRQ_SDIO_SLEEP,
+	.hs400_clkin0_rate = 800000000,
 	.has_pipeline_clk = true,
 	.has_hs400	= true,
 };
-- 
2.56.1


