Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E349C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 23:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ulJnRFod
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=S0H3bACtMkLRgFPlcOi/cMxnTD1/eHJ/sZ+tYZseQRE=; b=ulJnRFod/d1u3T
	znsdPhjoMpf3cIvetSqXb3rPmzGKhtCyFBg28dC9CEpFFfqbo+ebtNkbK0kgDRUzvxsESrTAEXj9/
	TAWeqFaeSa5LFV3i18A4suF+arLB4Vz/hxVN4g2SLHfj2ueze04btkOBb5i/3fNsVOPoqAcxcv8f2
	CdgZAHkjD++r+nhvPirfQ4sqMe0sbuqJaqJ/nCQ36CSnNtwS4yflyNFWGOFx1RW9epnSVHY7IPFFo
	XF97MZCE0teQlz+wMiQQ46/z6xW0vq04mF28jkFOiDnfD9n3TVnTksImGnBYmZCC2SIyr79rc8nZs
	SBwW/nz7s8wCvhH3gfUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVt-0000000Bn8v-1lHk;
	Tue, 15 Dec 2026 23:00:53 +0000
Received: from mail-wm1-f48.google.com ([209.85.128.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVl-0000000Bmy4-0sre
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 23:00:47 +0000
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so11260465e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 15:00:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375643; x=1797980443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S0H3bACtMkLRgFPlcOi/cMxnTD1/eHJ/sZ+tYZseQRE=;
        b=AMZK8UwFh/AnqRnDGl6wZPVoJZXb8dcxXfpsHm0f7J1ws44W1JrbGO9a5/qeqnh0eL
         S2N1XP5cA0C4DKjJ9n0xOUWS62CYE7oqs4K6AXq2T+he2+V7jfTq7g0crpK0kZFi8bpW
         P6/faFPR8v30cBS93kH0AwIgwFtHTDx2iBglbJUVo3sWb7Qne22sD9oafxZYZZDGTxWv
         TXYxBXf23xKSzK0uUZOug3yU4aknLPvQmjRB8kaW7PcfYyUcUSXqTnU+7SeZPUsVZfVV
         EUB3v2v8534ZXk7pWETUO6DCNQPHChyzNaDN9Anc+3+UaBKVe+g0V8UH2ntyRdcFu9u0
         dSnA==
X-Forwarded-Encrypted: i=1; AL+hErFgnY+95Ya6d7hSoqnkgJA4EvoJBA0nT46wIGCw/tS2pKQrFD+0CXrVgxRTJqWlHM+VCKe01LMLesoVFSR/0OpQ@lists.infradead.org
X-Gm-Message-State: AB4q+uHi78jyAgagJpG0keTVOLaZ4SyYF0rFYemuc0Tpk2YfUDfMnPIm
	fJl1yWa1uGxmyyoEO4j/EIzJfx5+TR3lApwyya5h+sIhkxd1yr1NM4Of
X-Gm-Gg: AZFdTZfGQrRITi/Ao++c87GebW/czM6B+4L4ERf/8V6bc5uzLiUDh5Db2zlwuj4AvYF
	+60k09+pZcKwYZ1mzMqLETlhhLhWvrQ2LzeV4AT5JzWdz3xh2Wu89DT8jvus/P20kkuAIndnKyM
	YHZATPA02kbB7PwDUkNHpwXV0SUDNk3FA6GdeIsOkx5tdDRTAjwOgft73++EmrOjlqngMtw5Qmq
	1a1LvI1xnUeZiXZneYlsMAHjMChI0ckCB2OvM1/T3U3wt/NzDbqFd1gDS2SkZc1bpPLFwIdZcdB
	Lx5EosJAtbRDL2wKJT+wloZtvRf9UqVemNuCefCll1K1lKUJcppG/Oj/bWV+Q/+0lUpxFs4C6+/
	M3l7UhDlOZuid71Pb6ogVKcNw3seJzel7c629YY0cOoEIXzBTaJXNcVTkwCJaD/pgKSuCAVkrZ4
	poTM6kUuGDnOc0wEcmPn5kfyg3fUUM5N/jdxkJZyMzgc+jU8+0Ez6g5Rjjk979049XYr1k1BrI7
	a4cY2gH1zlDz8sDfO+pjT61PWFimgwnB2PjY5iUBuszHhrXYnphpT2AEN16ds5VGiZl7MqhMpU2
	8W4aZALqUfRgeC4+cDuqLrSg6eSsnM5HK+SMpcKP8XMOtAJxeg+eVEutnVsKyU9vQixHmcDIJdX
	qXdNK65GuZ9AWJGzUYOxmfEkl
X-Received: by 2002:a05:600c:c4a7:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bd936d1796mr8378385e9.28.1797375643299;
        Tue, 15 Dec 2026 15:00:43 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:42 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 1/7] clk: meson: t7: keep the memory controller APB clock running
Date: Tue, 15 Dec 2026 23:00:31 +0000
Message-ID: <20261215230037.460215-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_150045_273824_9D5ACBC6 
X-CRM114-Status: GOOD (  13.33  )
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

The secure firmware accesses the memory controller registers through
this clock, for example when it opens a DMA window for PCIe.

No Linux driver claims the clock, so it is switched off at the end of
boot. The next firmware call that touches the memory controller then
hangs the whole board.

Make the gate read-only, as the S7 driver already does.

Fixes: fab4d651b592 ("clk: meson: t7: add t7 clock peripherals controller driver")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-peripherals.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/meson/t7-peripherals.c b/drivers/clk/meson/t7-peripherals.c
index 2f429ea86796..eccda4e188f8 100644
--- a/drivers/clk/meson/t7-peripherals.c
+++ b/drivers/clk/meson/t7-peripherals.c
@@ -934,6 +934,9 @@ static const struct clk_parent_data t7_sys_pclk_parents = { .fw_name = "sys" };
 #define T7_SYS_PCLK(_name, _reg, _bit, _flags) \
 	MESON_PCLK(t7_##_name, _reg, _bit, &t7_sys_pclk_parents, _flags)
 
+#define T7_SYS_PCLK_RO(_name, _reg, _bit) \
+	MESON_PCLK_RO(t7_##_name, _reg, _bit, &t7_sys_pclk_parents, 0)
+
 static T7_SYS_PCLK(sys_ddr,		SYS_CLK_EN0_REG0, 0,	0);
 static T7_SYS_PCLK(sys_dos,		SYS_CLK_EN0_REG0, 1,	0);
 static T7_SYS_PCLK(sys_mipi_dsi_a,	SYS_CLK_EN0_REG0, 2,	0);
@@ -995,7 +998,7 @@ static T7_SYS_PCLK(sys_i2c_m_f,		SYS_CLK_EN0_REG2, 3,	0);
 static T7_SYS_PCLK(sys_hdmitx_apb,	SYS_CLK_EN0_REG2, 4,	0);
 static T7_SYS_PCLK(sys_i2c_s_a,		SYS_CLK_EN0_REG2, 5,	0);
 static T7_SYS_PCLK(sys_hdmirx_pclk,	SYS_CLK_EN0_REG2, 8,	0);
-static T7_SYS_PCLK(sys_mmc_apb,		SYS_CLK_EN0_REG2, 11,	0);
+static T7_SYS_PCLK_RO(sys_mmc_apb,	SYS_CLK_EN0_REG2, 11);
 static T7_SYS_PCLK(sys_mipi_isp_pclk,	SYS_CLK_EN0_REG2, 17,	0);
 static T7_SYS_PCLK(sys_rsa,		SYS_CLK_EN0_REG2, 18,	0);
 static T7_SYS_PCLK(sys_pclk_sys_apb,	SYS_CLK_EN0_REG2, 19,	0);
-- 
2.56.1


