Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6EF606A685
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 22:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PVIALnwD;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iweKA86H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pU/asZnNiFPbEHZHpyg3B2kqpNwjNYbH9OrUKsIDKsE=; b=PVIALnwD4ZTc2f
	EvaPmXttBJ/yBdAuc89h+shJaf0z5CBPmFFbL43eUMw0ts7c/3GIAP7QvE4qRP1J1ECcD/spDFGzC
	5exDuGVPKot4Yr49qiuA4HAjPWA7I005ytfNs7/s5od/OH717AjVkIGTRRZqy2Ka+j0KcoMoMybtW
	nJVgTaFYcZRxdzzgTZ05OkFAMl5/TkLdrZ/KgH2DY3nF6uENtd2QwBAlRVhthAEcat2YF1oRI2/+j
	DF2KjSgjEPBLBmYL5SH1bZs8Gx/N0O458pf4anO31fX7+20TcfuOa21KHsgiPv3a/3YI3xoDI/UFK
	dtteIrhGRCt/0ejzU0Xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2EK-00000006XTC-3AdF;
	Wed, 30 Dec 2026 22:33:12 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2CP-00000006V4P-3THr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 22:31:15 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so12291565e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 14:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669872; x=1799274672; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pU/asZnNiFPbEHZHpyg3B2kqpNwjNYbH9OrUKsIDKsE=;
        b=iweKA86HDGb30VbmW0Oqw78iMXc1MyNETZKi/4Q36fVeW6UQGcMeEhJ3SPWrN8qx07
         pXH7uW5NUuck7+nKztLCxqVtcEz+A6ZnGKfF+DJBNnar7WROkHiULjJyJBRWJWgDi2ms
         oneUUPjQiQJe0eHsFkFzq9W91lCbSq+QBuTyS6FjVlkB8qgiBh/48ItLskeoIsG+U1cO
         sJKjK6NfNDEb1Nffhn4B8tV2rHSpOTGes5EMheDCoBnZGmlIt62o1OUmQjGQXtNQYWsO
         1bzG7y5G/YpOEs+ImVxsnwiTLLVwhMqBvZCDK/h7MYJVJlnKrtBM+IuPY06z5wuB1jOn
         /Rcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669872; x=1799274672;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pU/asZnNiFPbEHZHpyg3B2kqpNwjNYbH9OrUKsIDKsE=;
        b=jIn6+/7PUBs2TVO0oJPRoqSI9U5Vf/MEyZ//ub6Ij1oeljt3172nIiFFPktvLpJkAM
         C+QsnA4r74rl7yVOvTLmxBPaJ1EVf9BmULeDU4PvJMJyhhxbY0Aq1a0SKoFyFjEhrNhf
         W0O9yQIybg9NeL0VFgduayZ59sRMiRJ+Z9XsHdBMyKE/5CvWF4Eh5xNX938Jj21ZyokZ
         Wy/TjFCya2RLxOJn5hdFfyrT6RKYEg9hCg6kKjnTEiUlCpGl1E7fr91IYxF9Exr2eAOu
         huCV6BEl2xtGb+CftNm02VBKDQMa8h9MaBAvAghZ26SaMwPi+zDI/qrvpLzCsejqFrF5
         xvKA==
X-Forwarded-Encrypted: i=1; AL+hErGNLgRMOdVCsvJVygueyQ19or5WN+n71vIaTiOsIyVpg/Tgv/OM5GHisY87Nl+OyTuW04BgV22I1OL9ITSjGQ0B@lists.infradead.org
X-Gm-Message-State: AB4q+uHzsE3fJWdFC7/2e/6eKC6VlS60H0hzbho5hCYLNbsEk/0lCqiz
	xmA8RjrFgmyVK8wFxI86fUMRJpdw7DBs1N+kjEuluhxogc/ZZe8Pm1hOLP3E6/Xnsnw=
X-Gm-Gg: AZFdTZeDeQpD0H1FCsZbqMqdJi3Y90DRRrOMlxwFM3iN8IzjzhHr8i33SQkofXuIxIz
	c2dbnsHpfAgl0dm8r8ahY1lzhv6CyxieRyuM+MDCA5VdUgSZIxGVUXjWF/PioVO1JsE3xmxQeqH
	332FHezV6PAzc8GI8yPW/9N6DEsvrbVAirV4l9xEOMHPKbuqZUI1hDdI2biLUHBEg409JjAPGK2
	5g6JXC/VlqPnaYRslZCvY9epejvTWw2tjpebSzAaJ79yBwgjTVkmw3ErpieKlRGRXjqJmI+vHXK
	WDnzvs0q09BAYC99d9xisE+ZzHqcDELuwp+ptnBBkn5EDIVtwjE3QaHFAQ6fpKFp+4SVPpGImfG
	6fDgG2YyMTvi7IbTok13N0l5xf4gFIjJkgrnu2o1MK5jWX3PurOT7eHLDudf1+YgY/1WY/cZl6z
	WyQZfwf5AMa+Q+BgRc1tU1XeqFwJrrvVwB4wGKbvJzruPVo0Adq2MOgAnDymC87iMfwktcnU/2w
	mMIg7qxTkGu3TWIXwIgPttNvqCshXL+qYjKN5dd0dHP1Mg/FGrudEboesROGRoW03L9H4EM3iQF
	sxeTXw3KZ5nLHstsno/NgdH0zXIY7lVr5rJEpR5ZS0oaYT+0Z30vL4sGsfJPAQYL0TOfzw==
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id 5b1f17b1804b1-4bdcf895a1dmr457433105e9.7.1798669872247;
        Wed, 30 Dec 2026 14:31:12 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm376564345e9.0.2026.12.30.14.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:11 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:45 +0100
Subject: [PATCH v2 10/15] clk: move the protection a clock carries when it
 is reparented
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-clk-ccf-range-fixups-v2-10-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3986; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=VH17PqiRutKnOuBnn6A4d+SJJ0+fcIST0HX8W9IsdWw=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVISL6+aRU3YuefHpS3hOn+F1ncGLV75PfrjSaFLX
 5g7ojdEdZSyMIhxMciKKbLUcFeLv5PU+jJrus5tmDmsTCBDGLg4BWAistUM/wN6+aNZz2QfPy3J
 qL450GHjckGPuAhpm9D/sVUvrurH7mb4X+wTKZT5XyNSLon1+qdlJ5vvTXwaultbklHkxsKkTQ4
 lfAA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143113_922219_C33FF5AC 
X-CRM114-Status: GOOD (  19.89  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A protected clock also protects its parents. When clk_hw_reparent() or
orphan adoption moves such a clock, the protection does not follow. Move
the protection along with the clock in clk_reparent().

Fixes: e55a839a7a1c ("clk: add clock protection mechanism to clk core")
Cc: stable@vger.kernel.org
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c      |  6 ++++++
 drivers/clk/clk_test.c | 58 ++++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 2372b53995b1..5751e9b6d1d2 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2147,6 +2147,12 @@ static void clk_reparent(struct clk_core *core, struct clk_core *new_parent)
 {
 	bool was_orphan = core->orphan;
 
+	/* The protection on the clock moves with it to the new parent */
+	if (clk_core_rate_is_protected(core)) {
+		clk_core_rate_protect(new_parent);
+		clk_core_rate_unprotect(core->parent);
+	}
+
 	hlist_del(&core->child_node);
 
 	if (new_parent) {
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 91656f3d987b..186cc3bbce1d 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -1624,6 +1624,63 @@ static struct kunit_suite clk_pass_through_test_suite = {
 	.test_cases = clk_pass_through_test_cases,
 };
 
+/*
+ * Test that the protection of an orphan follows it to the parent it finds:
+ * once registered, that parent cannot change rate, and releasing the
+ * protection releases it on the parent too.
+ */
+static void clk_protect_reparent_test_orphan_adopted(struct kunit *test)
+{
+	struct clk_single_parent_ctx *ctx;
+	struct clk *clk, *parent;
+	int ret;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+
+	/* The clock is an orphan: its parent is not registered */
+	ctx->hw.init = CLK_HW_INIT("test-clk", "parent-clk", &empty_clk_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->hw);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* Protect the rate of the orphan */
+	clk = clk_hw_get_clk_kunit(test, &ctx->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	ret = clk_rate_exclusive_get(clk);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* Register the parent. The orphan moves below it. */
+	ctx->parent_ctx.rate = DUMMY_CLOCK_RATE_1;
+	ctx->parent_ctx.hw.init =
+		CLK_HW_INIT_NO_PARENT("parent-clk", &clk_dummy_rate_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->parent_ctx.hw);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The protection applies to the parent: its rate cannot change */
+	parent = clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	KUNIT_EXPECT_EQ(test, clk_set_rate(parent, DUMMY_CLOCK_RATE_2), -EBUSY);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(parent), DUMMY_CLOCK_RATE_1);
+
+	/* Without the protection, the rate of the parent can change */
+	clk_rate_exclusive_put(clk);
+
+	KUNIT_EXPECT_EQ(test, clk_set_rate(parent, DUMMY_CLOCK_RATE_2), 0);
+}
+
+static struct kunit_case clk_protect_reparent_test_cases[] = {
+	KUNIT_CASE(clk_protect_reparent_test_orphan_adopted),
+	{}
+};
+
+/*
+ * Test suite for the protection of a clock moving to another parent.
+ */
+static struct kunit_suite clk_protect_reparent_test_suite = {
+	.name = "clk-protect-reparent-test",
+	.test_cases = clk_protect_reparent_test_cases,
+};
+
 /*
  * Test that clk_set_rate_range won't return an error for a valid range
  * and that it will make sure the rate of the clock is within the
@@ -4171,6 +4228,7 @@ kunit_test_suites(
 	&clk_orphan_transparent_single_parent_test_suite,
 	&clk_orphan_two_level_root_last_test_suite,
 	&clk_pass_through_test_suite,
+	&clk_protect_reparent_test_suite,
 	&clk_range_test_suite,
 	&clk_range_maximize_test_suite,
 	&clk_range_minimize_test_suite,

-- 
2.53.0


