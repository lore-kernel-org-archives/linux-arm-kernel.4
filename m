Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC78606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 19:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JHCwdlR6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J9V1IQt3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=72728vM3ISOdgBozCqRuNKvaWv3Ls3xHKtuuw0qdpvo=; b=JHCwdlR6Sv5jAZ3+Rw3ySweHtH
	UECi+6RW3cKh0b68ZWNCog9t+0mZ9/P+bo3NT9izUHHw6QbmOcO/Y0UpNJYX43/lOPNMiK9tfXJqU
	zQv6AhHhl0m1KFsEsFY+mALlUtrwpUXZ99JQRzt5W/Z6SryJUr5DBNJX+BvfF60w4GRv7DbHHa81j
	i+CTVgUB47v6SAJidSZU5BQbpunlxIt0VrQiUVzE8BoMfHUiVP+12u2g/iHM14piSSTwMm3p1rxnb
	G4IBqRGvEoc9pnhwmsVjhctWoX1hRi2KXVaPVa9noRi9TuMiyp+Gv9jAAOQRWxILGYKdWzepbg0D8
	v1o7G0KA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkhz-00000002PTL-3A7k;
	Sun, 29 Nov 2026 19:37:11 +0000
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkhx-00000002PSo-1zKp
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 19:37:10 +0000
Received: by mail-lj1-x22d.google.com with SMTP id 38308e7fff4ca-3acef9307c7so79177361fa.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 11:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981028; x=1796585828; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=72728vM3ISOdgBozCqRuNKvaWv3Ls3xHKtuuw0qdpvo=;
        b=J9V1IQt3mU4UhFgpWack4QsJhJdbsUhLea3NEuLeeeeuBp6c9vnwbnCu6alxWofoVi
         fWM5twtaosUBDzyxPQ9MtjMPdSrEPHcBawhgQLSlKkqMc1/Zpknmv+gpQB6+iZV3UVMj
         F81RXuD3xhNOEBWwp8ucZ9MuU0avd+nAYslfRNMJjjVJm02Q5/RZmTaWgSWKB1whBfEf
         usKZr1y9vyK9Qx3m4eXsiLY/BcAYpKCDBDQokxmPQS6DmXdBFeLa4VWC6lNHPS318u9u
         tD8oc8Br7Y28YEEJIt+Y3yRtj7h0z63yzvEUCJRec2W8GE8+fkHpcT4L1wtZH7aopEb3
         Ptcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981028; x=1796585828;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=72728vM3ISOdgBozCqRuNKvaWv3Ls3xHKtuuw0qdpvo=;
        b=LMQhwA0m4K27DUtvxC7L5r9iEj7rQE0cIn98d+oQ48XJxioNbKmfbGpQ01YK4BTTRl
         5KMRYhRfgHG+fyhWeCUlPqtCOk4XmQy4sOOgE+DHUSZvPXvuQx+U8IraqIeKbm9Cd7RF
         flqU19IZyA65FpMTO53BcnKsGPNjzvcL33DWkZoU4v6xg1Yzh1WYeRdxP4g9HGYIP1ws
         MgG2rOcTNtkaPB6G3MG5hgJVTNjJFq4W4AG2cN3NCWCk9m0z4g65OGvMMP/H4CZyquJH
         J39OxnyjfkgF41mijTvPf2KXLUtt4+43aFzeEGIx51NJSVf8KGMfz9FTBxvuNDSuaLqX
         ds0A==
X-Forwarded-Encrypted: i=1; AL+hErGpAzoXs1WKkVyWYQfjZSX5e8NN8xnwCSKEiPpaxSLtG6aNcN6pyBqdsl4BNJa98FDZtk+XxlFjZozzaCkEBVYE@lists.infradead.org
X-Gm-Message-State: APuU4Z8UKhwE9XYx5JOtPceretfCd5NtBZPl0UnpYGl5vlMWs3y6ieRX
	C758eu1bkkepcpmJMMxkOzv5FbIcA91Yu6vKZbHwK9hQjbqJXQHEJs6L
X-Gm-Gg: AZFdTZeDtrUMdL/RsjWmaX0e1clHgKRiJ5/Ce7wY5YqAyK2x698qnhnhIG7J4BPvHKm
	nB7sCGN+GoKXHSPj8cprpExd/5eeSSyicxWGdu/85q057cl/0VxM5W9BsQstS3W/jXl2eNlio+a
	rBTCEHSf7zWE7JSBVlsPPGM3GQvf13zilOCtI1AHQNGa2lbTUncY6FiJdF843GW6KKo41hlYLb1
	+pv4ognZHKDZiaL9I7iTdVqniSImvk1qy3sdrgcAw6P6/4GaaxN829g1V1BMHvZsLtL1JUWIdVj
	cJAUKdsYgW30+GbN32Z5JWx1VHwuV8hhnjyJSd1IQc/DXM1+S8gp9UdAkk3p3KGlSDJ4mywOy8E
	5viSo+RhLQoOVxdm6xDtYQPnAOyHYIpLhkR0GiaLUMMIs0+HdVzwIZ8nipURe/NtdY9ywWVgv1B
	3m9d9yox4inS2j0VNoGch4oC11QJYV/gUz1UvlQC5dQ+tWw7syAOSY8drtI+rB6foDxjVXmJRWI
	OhIiaz5TxDp15eaO3zh4FTG4N1BzJ7DvvL6SsbJ45JpjcCGi+Q3oWJFqMR7tCYUXUmbz7lmxNYb
	t8N60dcMU0foEhMs20uY6bwgN9esug==
X-Received: by 2002:a05:6512:1081:b0:5c1:44ea:cfa6 with SMTP id 2adb3069b0e04-5c1bc7bcc56mr9345757e87.18.1795981027489;
        Sun, 29 Nov 2026 11:37:07 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.37.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:37:07 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>
Cc: Peng Fan <peng.fan@nxp.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, linux-clk@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: [PATCH] clk: imx: Drop unnecessary i.MX50 IIM clock toggling
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034157.2.12985192856369003609.pattern-ext-123.20@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_113709_528792_5DB2B3EF 
X-CRM114-Status: GOOD (  10.68  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During early boot, mx50_clocks_init() prepares and enables the IIM gate
to print a fixed silicon revision. If IIM gate registration fails,
imx_check_clocks() logs the error and initialization continues.
clk_prepare() then dereferences the error pointer. If preparation of a
valid gate fails, clk_disable_unprepare() still runs and can warn about
missing enable and prepare references.

Drop both IIM clock calls. The revision helper only prints its
arguments, so it can log the fixed revision without the IIM clock.

Verified by source and diff review,
checkpatch, and an ARM imx_v6_v7_defconfig build of clk-imx5.o.
Runtime or hardware reproduction was not performed.

Fixes: 7a9cc1ad213d ("ARM: imx: add clocking support code for the IMX50 SoC")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/clk/imx/clk-imx5.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/clk/imx/clk-imx5.c b/drivers/clk/imx/clk-imx5.c
index 9c5f489b3975d..a012971e6dee7 100644
--- a/drivers/clk/imx/clk-imx5.c
+++ b/drivers/clk/imx/clk-imx5.c
@@ -351,9 +351,7 @@ static void __init mx50_clocks_init(struct device_node *np)
 	clk_set_rate(clk[IMX5_CLK_ESDHC_A_PODF], 200000000);
 	clk_set_rate(clk[IMX5_CLK_ESDHC_B_PODF], 200000000);
 
-	clk_prepare_enable(clk[IMX5_CLK_IIM_GATE]);
 	imx_print_silicon_rev("i.MX50", IMX_CHIP_REVISION_1_1);
-	clk_disable_unprepare(clk[IMX5_CLK_IIM_GATE]);
 
 	r = clk_round_rate(clk[IMX5_CLK_USBOH3_PER_GATE], 54000000);
 	clk_set_rate(clk[IMX5_CLK_USBOH3_PER_GATE], r);
-- 
2.34.1

