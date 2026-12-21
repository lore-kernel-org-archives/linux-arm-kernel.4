Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E113B606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sZT+WjsY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uL+zL1aC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cekF/wU1UGP0ju5+KYHRTHCmrH7OmOcFsfIgltoKlUY=; b=sZT+WjsYFP9j6r
	LqCpN5K736MkF/a3KoYaaGrXvSiGT1FFeBPsABtE5MfAqsmF6wP0MT6ng9z0C876Mgmv1YqVWUVPq
	8PWAeuTMNkB6d9VKXj6vYEmO2ZEmWBhBG4YrcHHI/0akNZBj07yQ6Q6t9Ea1QseL4FLqmBeteqS8B
	3Vv4jcVpNndXJFgLohrIiai4gR7boLTS8dhIw/y4nyUawd5PX8ai/tWblrceJfctzKZ+cPeeFAUpB
	KCUEyiWoUC0aV7P+XOpAu4x36zrBljaPRbRQO3Swp1qHqQRZznolrnZ79Ue69yK4DWvc1Ai8v5TAw
	NHomXrCohjBATlKcp7nQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdi8-00000008C7A-2js0;
	Mon, 21 Dec 2026 13:45:56 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhf-00000008BZm-1c4t
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:45:35 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38aa42d64daso2984235eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860727; x=1798465527; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cekF/wU1UGP0ju5+KYHRTHCmrH7OmOcFsfIgltoKlUY=;
        b=uL+zL1aCswY05yDJXwU6XBUJ278Xln/P26aq+Z4UgqSfIu3VMAy0xanGP1UMsr3UzL
         4rnrFCWkU2DsYGVy0gQkXPp2xZ0Lsvr14+ASqeglvySLNkt3R2wvT0/IEPnS861EeYLi
         30CquRDU/pvTSTn5oulZeXB4tWngc4bYGq2kogTqwNjZ4q7qGmAnYO0Ck+60784MFrc+
         7/ePI/5JiY6/1EjXbpNbwyayTHiubDpfgkI0vMkM3l6jdUPstzDANmJqm0ljPvHoNFLn
         ro9eIv0Yo6DMq587uubIwpEQJW3uWlK+vrIq/GABJqy+PazJeCuMBRqzZsKfzm/ijsBQ
         kmNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860727; x=1798465527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cekF/wU1UGP0ju5+KYHRTHCmrH7OmOcFsfIgltoKlUY=;
        b=D/HdxKEYanxh/YKDhiX3RLRQwRbr/7R1J09KZcw5nVDdBYbPn/uzAmXJ5jS/y32pxu
         M5IRtngAECFDQS6ZQLDIsrwLBTG/gsNKCjRCENz5ZiSUNZD/Ive8d7d0cRnGsCvLo8gF
         3lDXXLgdTATLWuIdIadu7vfr5E+6vLxmRGZAaWQMwdmRpbFXYkM+va77BemH7D1H9KPn
         Me7wpCQb0j9j7nqtF89Qd68GxlQLiKQe9AFDCi8fQwdN3tQH3f+7hTfs4Nvt4Ltr4GPV
         cxLPpU3EOSsOYNJo5+M2++W0Ke3qW/mY7bhA55zoMDlJwHqyAB27Ucp7k+IVcxUTdScM
         NMrg==
X-Forwarded-Encrypted: i=1; AL+hErEkSdDfKlMfQVsKuIe1+Oi8IgI66BrvbjY35rF5I/u/bjWp/r8NwZlLugb5QJiXQDy4czMKzOoB+W8wyNaD4H6Z@lists.infradead.org
X-Gm-Message-State: AB4q+uGmXPEkH5EFSY+nBHOwaZsHJ15mPRMUniGc0yl3JEliKyhAZ0CP
	d67o5gffFzorE7HK8czBiK4aR1EgEDtudXWBbeLK2d+C+0aTlv02DvSw
X-Gm-Gg: AZFdTZfALpR+r9As4JAutdOjhw6sJXzHnuf54mu69jv+mWrj3Uwl6XZlHtkaoO/Ox4M
	hWI8W0PAjKGI1PVgXaph3PnF+BnogyF4YjscaJRTpatQr3hToqZl6haogTWWiVFFx9uAdCDTaRH
	5MopNJgInCS2pIDwm0MH+OkgT0vbo8fGjcJLq3WIxwDYn8OPJI80cbbCxQPjOzzndlf6iepA8K1
	V3/Ck1GD01nPO6Te1RW7Jj9wctk0IaXQaYSlPzHcnZvlZRhdTkkArsM26kgtzn18sId+lE+5HPb
	XYlq0eR5/3XGtu5Ft5260cXEY8XfWjIMo2H8jm0t7h9IO0TlFI6CeemaAtMEfuHvHaDOjAsoUTo
	aJ0gCqjuL+K9PSAiJEQGYJFdISOolItCa3W729cF20cWRAxKyQX0imyLVahplh8u5pQjKQjMTea
	CBL7FbpTYFCCM7fXfukhmjfMANYQnlMFvH+xGlXJSynwkMpnKPwZbeMdSnzvr7N+WkzUMO2P6ic
	Aj1t3kskKMx3SRRaY+NDNWlQhsusuGvHFQ6xptvsTR9eeaBJHLZowC6RtodNbjiN8UYSk9b+kif
	jvtLsnQi3k67NeI7lwLMxTiPq8852prWao7Dv8wd90jNRGb+iK1hwvaK5BMd5aE=
X-Received: by 2002:a05:7300:3244:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a9d0b3032mr10171968eec.30.1797860724509;
        Mon, 21 Dec 2026 05:45:24 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:24 -0800 (PST)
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
Subject: [PATCH v2 16/18] clk: mediatek: Fix MT8135 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:44:00 +0900
Message-ID: <20261221134402.3672780-17-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054527_462746_73EDE657 
X-CRM114-Status: GOOD (  11.53  )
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

Migrating the MT8135 apmixedsys clock driver to the common
probe/remove helpers stopped using CLK_*_NR for onecell data
allocation, causing an out-of-bounds registration due to a missing
dummy slot for ID 0.

Add the missing dummy slot so all clock IDs stay within bounds.

Fixes: 3dba20de43a0 ("clk: mediatek: mt8135-apmixedsys: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8135-apmixedsys.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt8135-apmixedsys.c b/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
index fe868417de48..2de7ed9b1510 100644
--- a/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
+++ b/drivers/clk/mediatek/clk-mt8135-apmixedsys.c
@@ -11,6 +11,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 
+#include "clk-gate.h"
 #include "clk-mtk.h"
 #include "clk-pll.h"
 
@@ -47,7 +48,13 @@ static const struct mtk_pll_data plls[] = {
 	PLL(CLK_APMIXED_VDECPLL, "vdecpll", 0x304, 0x31c, 0x80000000, 0, 21, 0x2b0, 6, 0x0, 0x308, 0),
 };
 
+static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+};
+
 static const struct mtk_clk_desc apmixed_desc = {
+	.clks = apmixed_clks,
+	.num_clks = ARRAY_SIZE(apmixed_clks),
 	.plls = plls,
 	.num_plls = ARRAY_SIZE(plls),
 };
-- 
2.56.1


