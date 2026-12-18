Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3319606A683
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 19:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GSDOaMUj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=dtyfU3pP;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kNI033/1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=koSoUMK1wiKWsGuIwe2zpP6419G06gE6pRHdrok9UkQ=; b=GSDOaMUjsXZowO
	bf236qgz81Za8w+6peQm0fljizNLQSZ1K0ndb/HystcCPz+1cz5u6s+EYAtscA05PGkfFLTe0rl5S
	EQFQnS71gOZeOkM1b1obJmOYPEY8hd0R1d8XZnjNWuiKr0AgfWlpvEbMoOXP6vdyn6psMK3wArCWt
	dvh8qAB90U8vf29cP5keDrd62sRRw0O/H+bmqcMWqQjqnaPd9ie0xXuuT3nQjXMZ4cEX6Z2iFETnM
	N0siSixADtqlLCI0+YvagUWiYaMabiuD2QEpDNrOwm21hPD41EQZSi4XrDwPgq/p8H4VUKgJsE30E
	sXxD5tSLb58QH74vojlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedIA-00000003UN4-2amA;
	Fri, 18 Dec 2026 19:06:58 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGo-00000003THG-0lkD
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 18 Dec 2026 19:05:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=koSoUMK1wiKWsGuIwe2zpP6419G06gE6pRHdrok9UkQ=; b=dtyfU3pPsJ4WBraz+UhufBX/7s
	NAXW+pf7CLniZCdnFWhHNGvNcJfJZxu9q6TOl3/R5d34s+5sZFqnxhuQ2egyAN8D6Gg3L1clcmUaP
	NEV2qOrP93RgU1YxAgw1LbJIGk2yWnV2pKNk1cmSPUJSwfXFGgSlq7NVoQCDzDeTPipRm52h9YALW
	f8wbHm2JnAZLejFHSVX9L5E/6yNj33wjJ6OkVz2X33HLdc58LwP5rDm9SuCH+IeylxxYuIgOEl3HW
	p/7nCxVL5xRZPUeKxfOjS5ETieETC6e6/lPqlDI1xK+NIGAOJJiwFacsLWEBbuNj9mCBPc4c2e49K
	i4rLrsSw==;
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGl-00000008wGy-0vM6
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 19:05:32 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bc36889656so15058015e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 11:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620730; x=1798225530; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=koSoUMK1wiKWsGuIwe2zpP6419G06gE6pRHdrok9UkQ=;
        b=kNI033/1Rd0C6qqz+FWA8pFoqzSCbOEeWmr7kZwgTlRl7fHHIEhsI7cVCbp/U62Eag
         6QrCZePiDS1dXxUaYYNe+JNFyN+iPv4o7LNHMwzl9QGmx++E+aSkuxfi76sMxl2Z3i73
         2ZOL6qs77jcA4jWEoSFB94XzMRxPJu3b5k5U/kFNzStajiwdFaBVz7Gli5r7PJGW/uxM
         znKK9poL7otuUrAcf9G+l1q5aR6IRTgyYejUy8OmPR628iSA6ZPjkd9HEX6A95gujE1G
         5+bGzqFtH+LwDg0u8WIimaVy4fWR9Fzg8xdDfqzjrIbq5efkf/vr17x3SxGpBnvlz4Cc
         VtDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620730; x=1798225530;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=koSoUMK1wiKWsGuIwe2zpP6419G06gE6pRHdrok9UkQ=;
        b=ptwgz6Xx/QknmTqU49zhsv31T6tAo987w4Mcc3TiF05ro/6gshgD8BvnnTPZwSloGS
         3mgD95RCGnOHIJkXc9VdINroz84oZ46ROGNpAAdUUycdJSmXdueicD0RIPy6kJlbme2t
         4DcYxBFGDjKfRqo/cu47BMEj/tTj7Vrak9a9SkAH6jCWim1jHyL0DOqv2PU6J61JGV5h
         Je1a5Wpo9bkKN+twWr0ThEYIZ3PTfIdIBDoX4WvhE6PLtCrnePhlCds+6Hbxi5jksfFS
         w5WQyTuE8IcnVirNwOYS8H7WUtcP4X58CNMeQNFjS/trWtOy+koMu7qrhKH/G4c4TjfU
         gnKw==
X-Forwarded-Encrypted: i=1; AL+hErH5rGP/0YopT1jk8XnPLZ32PcDKKqgG2oUgCfg74kSrelQh9y18gEJhzvNnYNC6JSB/OZWbWKND7Vp5QHqOQ3uu@lists.infradead.org
X-Gm-Message-State: AB4q+uGD+10SQ4WcVDTASbHdx5qwVqdkdV9bll3uxxdFEtesX+45YYkY
	BunGpOwX1SdbDBvRYYRPpmtu4d5wyNuPtpq6/+17ZTVtkLzOcII+jFPLdNoONh0YcS8=
X-Gm-Gg: AZFdTZfw5KH15arwTHa8uUk19f3B8YiddXePOoG7VUpl+YRQ6oT8TrcKUO9gKgosZ5W
	PkD3yujHG0MAnlpW2xxcC9gDCgyUnAuPkpqHJ+bwjb/M5S8fFx+lN4ZRofYofjUP76pxVl47SIC
	HW/BguA3NtZKcVJRihked9/X8wklkA3rSoWgv6FYa3UHQUXMeG0IZUYJzf0VbCTQBbEMt4KTd/0
	9LO5njS+FGR1ZBVaGm+R8Kv3cpCX3ElKS9mKs1ESKE3mAvNpLhGSEcG1ALaeOqs51X2NnNZuFLh
	mO0vg7wWYGUhacTHLM3PEdVyz6JzU4hRB/Jskx7OfVsJ814lTMqocbChMENxYM1iHPDKSgruAo6
	fCk2E2ZwzAe36+ZMgro+CARKjaI2QgBr2bL0N3v79s8GYFXXTQk0+FX6gcaUEsSOYry64Y5gH8z
	yVnkdfsz/sN4GXz+R9FKzgw3AJjo/h4qJfCeutpo2ov0pUYwQ3QyRZwG9iKYRlq273PX8fKK3KQ
	DogB2yA+xNlhNvRcWuFzDbN801aBCnHWpDtDl7JQjzfmPMOzKfGB8tz+U/dwwZhaCZCzZvTbH0T
	Xf41GuqWytKFeWbnld9RxBieIyUD9UfeLD/lk2p8iA/QP6wA8ZLS8iAv6utwM0ACRPYfP1XRZ29
	KvlV/wn+34XKtbsY=
X-Received: by 2002:a05:600c:8b27:b0:4bd:a3dd:189c with SMTP id 5b1f17b1804b1-4bda3dd1b21mr69419685e9.7.1797620729965;
        Fri, 18 Dec 2026 11:05:29 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ae2b32sm63535735e9.4.2026.12.18.11.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:29 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:14 +0100
Subject: [PATCH 8/9] clk: meson: drop CLK_SET_RATE_PARENT from the
 read-only vid_pll_div
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-clk-ccf-range-fixups-v1-8-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>, 
 Mike Turquette <mturquette@linaro.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Stephen Boyd <sboyd@codeaurora.org>, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-doc@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2015; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=JhB78+Q9XUcJvHvlny1WWVGvocWQW2Pkt8XZWmpEfFk=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza8SbNY8+7l1z8azr3/3PolTqe18t222hkmbSmn7O
 u8eg3VlHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZhIfCAjQ1vGgRmtjAmy0/9m
 r33csnrWua0CVctXPrNheVaqOm/9Mh5GhsMqJyY+z3r/T8Pn8oZbV85pOnz77fLoafumr3rFqzf
 szGcAAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_190531_093628_81C4586E 
X-CRM114-Status: GOOD (  13.89  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On GXBB, GXL, G12A and S4, vid_pll_div uses the read-only ops and has
CLK_SET_RATE_PARENT. These ops have recalc_rate() and no
determine_rate(). The framework handles such a clock as a pass-through
clock and sends rate requests to hdmi_pll without change, but this clock
divides the rate of its parent.

Remove the flag. A rate request no longer goes to hdmi_pll through this
divider.

When read-write ops are added for this divider, they will need
determine_rate() to use CLK_SET_RATE_PARENT.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/meson/g12a.c           | 2 +-
 drivers/clk/meson/gxbb.c           | 2 +-
 drivers/clk/meson/s4-peripherals.c | 1 -
 3 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index beed610e4a82..9f872f5ce392 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -2760,7 +2760,7 @@ static struct clk_regmap g12a_vid_pll_div = {
 		.ops = &meson_vid_pll_div_ro_ops,
 		.parent_hws = (const struct clk_hw *[]) { &g12a_hdmi_pll.hw },
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index 2d5128c0bf9e..fb172afdb122 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -1902,7 +1902,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.index = -1,
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
diff --git a/drivers/clk/meson/s4-peripherals.c b/drivers/clk/meson/s4-peripherals.c
index 0d275628e78f..be0a5b368938 100644
--- a/drivers/clk/meson/s4-peripherals.c
+++ b/drivers/clk/meson/s4-peripherals.c
@@ -659,7 +659,6 @@ static struct clk_regmap s4_vid_pll_div = {
 			{ .fw_name = "hdmi_pll", }
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 

-- 
2.53.0


