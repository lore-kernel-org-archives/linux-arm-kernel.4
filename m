Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C557A606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DDAGHKXK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5lSnACy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VHJ1rXD9Zszjx06AqQze4ZY3d0VXOT+BUam14DyIsbY=; b=DDAGHKXKW4+vbb
	tkNrfZRnfKPWdrWpQzxl//m9t3OVFsD5ecxRyeKTF/RG3Pi7BZOyfAzDRlOH7z71plv6boocc8bvm
	NxCHUwq2kk31sJeupYisGYqauU4KeAOgDcjSL3S+k/g0nuqqrPk8HcrKJqvIb4T5AtNBzLrlPnWcN
	196FWSIxwbLXFA+OcadOWKD+lg79mBbDKpuIVaWRqDMthWkoiWbR1SJ2QJ4jkeQVmG894joaKt7KK
	hUAtDsMH8igBfSs+D9lwHeZc/G5uFNw0nme+MHUSW9dhfrtVaiNDkAAsBzlLooZzKQ5mBlMXx9FX5
	YGUs/kuAZhX/FOl9W9mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhz-00000008Bum-1cxI;
	Mon, 21 Dec 2026 13:45:47 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhW-00000008BKv-0f3M
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:45:20 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38a456f1491so13028814eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860717; x=1798465517; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VHJ1rXD9Zszjx06AqQze4ZY3d0VXOT+BUam14DyIsbY=;
        b=Y5lSnACyu4V0sgYyGOxdQkqOnnHr8Q2qITM89yEn5/D7x4S/bbwSAsUYQD9dBl/frB
         0bkUcFqoXTxsnPhMAUzHd5mOddPdrvkexfRE67FbDsCrSZMzneTl60ruIynvLyc8YxuO
         yccbFklokKCNLO5XZ6PsULLoKWoIpnuXs2X9GdOCDjoUIs7qcUy8UlYXTVPaksVgxgdH
         xd+mazG63KsIrNZXOkbJrHFpLT+CpXW45XubDcZHTpoItiEJuL9tmnodww4oQ4sBooJS
         i0MkImFBoPpPfso3qcad5LHntJqMsoHJ0GeSATuZW1IQYSbiqA+DDAWEfHuRwsDv2gHX
         AXaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860717; x=1798465517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VHJ1rXD9Zszjx06AqQze4ZY3d0VXOT+BUam14DyIsbY=;
        b=Nb3GgwVG9LEd7slvx+Shcz6n6998wWyR4CTvf1Gr5XiDm2knDKogDayC04nrKtAyM8
         bXYStzZPYKIgJ0a7N2btPb6XHSLOilQcuzvpo5o/3EIgD8x1ZDRhxhbCKWSiFZ5bkk2b
         SfRhugZw3TEPwC5mU43qqiZOdRT6uhD67+kENKaC41nP/5gaf/65D4QjmyCTKnYsnXJ/
         zz/YI80rHauibNJlmPxBLcPSQPXsod86A7AQnL3mToyd8ZM7STfxt5CrH9FNYOSQXN3c
         kxoAXacHKxALrsUrGKg7reW4uxC0OximFmO6Tgo1JAiVau6KmdJtEuZSLIkic87QLLYq
         lQTg==
X-Forwarded-Encrypted: i=1; AL+hErEEwnsnumFsxalIsn+EUtp9LAbV6EWBs0tpoTOOpv4qcBIx34WYEGQJ0azp0LvocVILkGrysx4GHNP9mjGT234y@lists.infradead.org
X-Gm-Message-State: AB4q+uF/gfgNSlKR8q9bihvOumNLUbY1xitLVG0p3wZ4QERWDLlSw4rR
	OdYbS9y1a342SapPD+pccweMo4IExgrmV1ZCLc1C+b9NqdavQ9HRM+wt
X-Gm-Gg: AZFdTZeM8R6Qm2PjbGyr+DBBpSNLucQnR0FRE9Uh85QUhkLTJzHys3yu8XPTum5j2G6
	ZEQ+s0tyeWvSIv/lirFcuJ4P53nWdVkvV/3kW6KFeMdHX5A78IaGcYB97UMjwOhFPapoLS9Ygzz
	uZX/E4oUUPtflJDCQE8NMy50kHR32Jjr3WtN2RW8Nzu9KE1vx7AYXvU0Blg+CR+JZe2Ie9JbGeP
	KHocHFw3wiLaLAwzuixsVvg7y4ODYUwOe4EjzAr83HxM1LW87/p25Gr7Cih+YgAcs33XyTwLzXt
	S8MkTzLalgXxX+pr+/Nx8i4rGNCD7vjLk1WiETiaVh5G0lcD0GGCnYBRGLlyBV6V+RPo949DhnD
	s5ZJxJywgZUp8FPdQJQr28uIHeVWDxEsp8pdATLIDRrH1PNWoZp8kyxl0pwsq+fLzC7SoSIvEhi
	ohGOlxE7eaN1EN9dz+fnoTchf3FPm6eiZBTavRUaIrjA36zuo895RBkgxxWoj3yEO9bi3i+0pU8
	MtS9HRxVa+OlEi/YQLaqaOJheUGSE6oF93RWVIEynMWlqVz47D3zkTrcvrWNR/Z680M0ZUIxRnH
	wnc+oszBa3pR9N2+xklt2+FsHWGAJ+w+/Z1OD+NgMMRnTVE+MetUqjAdcTawMjTBCOtYqWdZ1rj
	YYUNfqOrA
X-Received: by 2002:a05:7300:72c5:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38a9a0b670dmr11183354eec.30.1797860717342;
        Mon, 21 Dec 2026 05:45:17 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:17 -0800 (PST)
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
Subject: [PATCH v2 14/18] clk: mediatek: Fix MT6779 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:43:58 +0900
Message-ID: <20261221134402.3672780-15-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054518_242425_90223019 
X-CRM114-Status: GOOD (  11.11  )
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

Migrating the MT6779 topckgen and apmixedsys clock drivers to the
common probe/remove helpers stopped using CLK_*_NR for onecell data
allocation, causing out-of-bounds registrations due to missing dummy
slots for ID 0 and several unimplemented clock IDs.

Add the missing dummy slots so all clock IDs stay within bounds.

Fixes: fea303572802 ("clk: mediatek: mt6779: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt6779.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt6779.c b/drivers/clk/mediatek/clk-mt6779.c
index 45a9e5693658..61c23e1148b7 100644
--- a/drivers/clk/mediatek/clk-mt6779.c
+++ b/drivers/clk/mediatek/clk-mt6779.c
@@ -17,6 +17,12 @@
 
 static DEFINE_SPINLOCK(mt6779_clk_lock);
 
+static const struct mtk_gate topck_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "topck_dummy"),
+	GATE_DUMMY(CLK_TOP_MSDC30_2, "topck_msdc30_2_dummy"),
+	GATE_DUMMY(CLK_TOP_PMICSPI, "topck_pmicspi_dummy"),
+};
+
 static const struct mtk_fixed_clk top_fixed_clks[] = {
 	FIXED_CLK(CLK_TOP_CLK26M, "f_f26m_ck", "clk26m", 26000000),
 };
@@ -1114,6 +1120,8 @@ static const struct mtk_gate_regs apmixed_cg_regs = {
  * apmixed_appll26m is the toppest clock gate of all PLLs.
  */
 static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+	GATE_DUMMY(CLK_APMIXED_ARMPLL_BB, "apmixed_armpll_bb_dummy"),
 	GATE_APMIXED(CLK_APMIXED_SSUSB26M, "apmixed_ssusb26m",
 		     "f_f26m_ck", 4),
 	GATE_APMIXED_FLAGS(CLK_APMIXED_APPLL26M, "apmixed_appll26m",
@@ -1218,6 +1226,8 @@ static const struct mtk_clk_desc apmixed_desc = {
 };
 
 static const struct mtk_clk_desc topck_desc = {
+	.clks = topck_clks,
+	.num_clks = ARRAY_SIZE(topck_clks),
 	.fixed_clks = top_fixed_clks,
 	.num_fixed_clks = ARRAY_SIZE(top_fixed_clks),
 	.factor_clks = top_divs,
-- 
2.56.1


