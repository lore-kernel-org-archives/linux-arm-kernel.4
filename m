Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA3F8606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VVFaw3Jl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecVHHSJC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Cswzl+RtUJkvBbXdIj7PLs8UKNAfLOYDzqHovqbIzDQ=; b=VVFaw3Jl6m8U0W
	IyqKQX93Nk9dHcl6ffDbXah9j3zCfRN0YXH7pqGkGlUsSup1b2VL/SwdYK5Ftvww6Xsi+jqn8OY01
	mWg+vnCx95t+GtSperbCINp3JSqgGmpAb5RzUCkkNzbCq4HfHbeNVZXFjUcE4sBfkZ14P7oQC9uEb
	ONJk7ln2gzI1/72DSKGzJEBO9s1IBzWajkOg7U1TcGCF6ueLaRtsRsE1JIjzaMQVQOua2QepQaQmz
	JFXTOHMKEfSEr8D77Kpmyn0buX84AncbvEFfmfnNvolnf9wWJyS8P0iSR7Yb/bcQlB26rw3BTZqXl
	GWxdK8ntX7OOMCUG4Uqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhO-00000008B3c-3LW7;
	Mon, 21 Dec 2026 13:45:10 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhD-00000008AsB-0eGU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:45:04 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso10323239eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:44:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860698; x=1798465498; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cswzl+RtUJkvBbXdIj7PLs8UKNAfLOYDzqHovqbIzDQ=;
        b=ecVHHSJCMp5JfI2Gl45VQDuP4JXdQVaG12WCNWqQfpxwCnp3FjMkbT0I4SMBKnreOC
         /TaNJ2Xk4cH3ZxkYQML7nLCKggUNlEBXdBiTm+tQqDpNmAPTCvHhRs+3nSVe+ZICf1vo
         3AuqvvEq/stxreQ3ugh0HxG436diJD3xhWcoew/cyA9BNiB6gYer/OADc6ziePx6RSv9
         rZLNVnj87pGuZYULHtr8f4L3xnFCUS5pf/jYF1SELJboldxyh9XE1CIIrn1M9Q0ovU85
         sXyqWm1OXKmkqJDv2nV2+wpxZ0iShhEYk6rVGH827BuraTpaYQDNvtqtUkBgCIN4f9BH
         pH8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860698; x=1798465498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cswzl+RtUJkvBbXdIj7PLs8UKNAfLOYDzqHovqbIzDQ=;
        b=MuIdgWP/kHmQptHdJXpbF0BMTH/BFIy/bhqj8uglnyfNCMDzXP9I4DD5Pz1Np5aDUo
         6NOQfKP9LBP1lBIPEQAs9bTSl73fFSj1aSVbEnQ47yh7WRL1XzDh37rBOcdBoCMe5AFM
         ZT7xYbi0QIUBpKMBZ1qCaR0q3oq+ouXRilmn/i7zDmKche1llVyFkiacYedPKLyNG3+3
         D7wkNDew24fWwRZ1aHbSDOa/HtXLFeGRvifGy9JCIrRN6g2brdhQULFpIysGpVQHz4/S
         hogSdhc5nKwj/uc6qUGj0/x6ZWp1xUDWPwi13bUjYwZYiIiRk+pgq2zbGx+bX646z1o/
         DdeQ==
X-Forwarded-Encrypted: i=1; AL+hErGQi0kYTMN4XWqaqieP40u+OXfm4ezMLvPzVvKq3HjTGFBjce+PqL8o7irFAmnnxykaoCQkJLNhia/KitQV2E8e@lists.infradead.org
X-Gm-Message-State: AB4q+uEZrEst2p0C2ZDZHFYOuRt4K/oa0NS/yST9pH/6Wb4Umje3rp60
	FmCFDb7BFLEvCFvqC7K5aYLs4QeCohheGdcmSP1GV9vmxVO9XRak6oQR
X-Gm-Gg: AZFdTZeeuqQumsz3qce7aFALLSmd/Gdk2T8aEJldnuL/66A3lQQjvxAaq9X7wq3KcwX
	SHJ4rcdC+uXeZq3eEQgEvDA5PmPzPkxlyc42Y5k7gWdE3MusTNOE70OdL6RvswOaHGx5v2dWgQx
	HOI/0A79F3okLpRDsw+0goLlRhbRxZr9x3wYvGUXg7nV+NbHQCb4G3SUHE55bhhTNAWk15DzAbO
	4n386fTu7Imd7HZy5YW5ufQiDc+o3sV7AKyQsCqnY1s2i4+p/YuReXsctZH+O90s9pOURwtWUnz
	We06Stha9aphXMmmMsvCiDT0IL/e2zSpWEGMf6y48TOW3fK7kf6sJNglzsQWbfYel+t8Uh2iNUO
	duFv+WgznZNA78sd9l6QD5cGTyV/oRkT8TWnBjfY+dA/SI94s4WA+7aN9r4FOmppF3ZS2ul+sgI
	r/9whiDUJmeqporQRmwWV8zgb+reTanY9CKnePiijsNA6q5731JO8rvh245iYRjfaDUMOSnDJSx
	g7yzHGq1ObXnF9yeFtidmaf/1KSiEl2jSh+JwZXLkXAvR3M9WEKOff+Yd+edNUFxiXaCbrxCIsT
	bVw5GkZqYd5ocwrn2U7a17OqFzRQwhClhVxaMRTTUApu29niiNgfZO41dDxH5A==
X-Received: by 2002:a05:7300:2149:b0:38a:5525:9f9b with SMTP id 5a478bee46e88-38a9cfa7b94mr11634106eec.20.1797860697682;
        Mon, 21 Dec 2026 05:44:57 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:57 -0800 (PST)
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
Subject: [PATCH v2 09/18] clk: mediatek: mt7988: Keep mux parent arrays alive
Date: Mon, 21 Dec 2026 22:43:53 +0900
Message-ID: <20261221134402.3672780-10-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054459_244244_25853D52 
X-CRM114-Status: GOOD (  11.24  )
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

The infracfg mux descriptors reference parent-name arrays marked
__initconst. Although CCF copies the names during clock registration,
the descriptors are retained and may be used again if the provider is
probed after init memory is freed.

Keep the parent-name arrays in permanent memory to avoid dereferencing
freed init memory on a subsequent probe.

Fixes: 4b4719437d85 ("clk: mediatek: add drivers for MT7988 SoC")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt7988-infracfg.c | 37 +++++++++++++---------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mt7988-infracfg.c b/drivers/clk/mediatek/clk-mt7988-infracfg.c
index 13ffa9d88e24..938cd65e96b4 100644
--- a/drivers/clk/mediatek/clk-mt7988-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt7988-infracfg.c
@@ -21,36 +21,43 @@
 
 static DEFINE_SPINLOCK(mt7988_clk_lock);
 
-static const char *const infra_mux_uart0_parents[] __initconst = { "csw_infra_f26m_sel",
-								   "uart_sel" };
+static const char *const infra_mux_uart0_parents[] = {
+	"csw_infra_f26m_sel", "uart_sel"
+};
 
-static const char *const infra_mux_uart1_parents[] __initconst = { "csw_infra_f26m_sel",
-								   "uart_sel" };
+static const char *const infra_mux_uart1_parents[] = {
+	"csw_infra_f26m_sel", "uart_sel"
+};
 
-static const char *const infra_mux_uart2_parents[] __initconst = { "csw_infra_f26m_sel",
-								   "uart_sel" };
+static const char *const infra_mux_uart2_parents[] = {
+	"csw_infra_f26m_sel", "uart_sel"
+};
 
-static const char *const infra_mux_spi0_parents[] __initconst = { "i2c_sel", "spi_sel" };
+static const char *const infra_mux_spi0_parents[] = {
+	"i2c_sel", "spi_sel"
+};
 
-static const char *const infra_mux_spi1_parents[] __initconst = { "i2c_sel", "spim_mst_sel" };
+static const char *const infra_mux_spi1_parents[] = {
+	"i2c_sel", "spim_mst_sel"
+};
 
-static const char *const infra_pwm_bck_parents[] __initconst = { "top_rtc_32p7k",
-								 "csw_infra_f26m_sel", "sysaxi_sel",
-								 "pwm_sel" };
+static const char *const infra_pwm_bck_parents[] = {
+	"top_rtc_32p7k", "csw_infra_f26m_sel", "sysaxi_sel", "pwm_sel"
+};
 
-static const char *const infra_pcie_gfmux_tl_ck_o_p0_parents[] __initconst = {
+static const char *const infra_pcie_gfmux_tl_ck_o_p0_parents[] = {
 	"top_rtc_32p7k", "csw_infra_f26m_sel", "csw_infra_f26m_sel", "pextp_tl_sel"
 };
 
-static const char *const infra_pcie_gfmux_tl_ck_o_p1_parents[] __initconst = {
+static const char *const infra_pcie_gfmux_tl_ck_o_p1_parents[] = {
 	"top_rtc_32p7k", "csw_infra_f26m_sel", "csw_infra_f26m_sel", "pextp_tl_p1_sel"
 };
 
-static const char *const infra_pcie_gfmux_tl_ck_o_p2_parents[] __initconst = {
+static const char *const infra_pcie_gfmux_tl_ck_o_p2_parents[] = {
 	"top_rtc_32p7k", "csw_infra_f26m_sel", "csw_infra_f26m_sel", "pextp_tl_p2_sel"
 };
 
-static const char *const infra_pcie_gfmux_tl_ck_o_p3_parents[] __initconst = {
+static const char *const infra_pcie_gfmux_tl_ck_o_p3_parents[] = {
 	"top_rtc_32p7k", "csw_infra_f26m_sel", "csw_infra_f26m_sel", "pextp_tl_p3_sel"
 };
 
-- 
2.56.1


