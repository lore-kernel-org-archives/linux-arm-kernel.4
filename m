Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4108606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 22:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QpQtnTDO;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=U72You8l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=udayHuNaZfkbSunAKT9fQ2PiwqMtDW06/o0u4taPlj0=; b=QpQtnTDOlAMt0y
	QsWeP2cOAOyeIuLUYBc5UfWL2Byi0RwuOmLmAsnz1DT6iGAwOFSicgVavbCVc0G8QusxAWkB8hkGt
	DbSXMVmAsYCTbEHcxZlLFjJ7EzPUZR6GMtk6f7ngWIFAb4Vhvv1xGWi3/uewdnY+Xg1mc8f0h3TZ3
	Og0CGqZpz0BSMNzOqFqd+ZnttheY9wDppdI31BsaUcYnS4IoJTWb7Q/dqTvegScRkuId7gq77H9AE
	471F/TiJN7gOyCwsP0+vusmciFba2bmghI16TF2urQMiCVMUgyhmCaqeKWdJd33XcwJuxTkuYsdxs
	R48ngMr6erfP5juwhTxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2D9-00000006VxC-0HDF;
	Wed, 30 Dec 2026 22:31:59 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2CG-00000006Uwu-1F2i
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 22:31:05 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so4784759f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 14:31:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669863; x=1799274663; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udayHuNaZfkbSunAKT9fQ2PiwqMtDW06/o0u4taPlj0=;
        b=U72You8l88wZawM7vtlQ8sMOQsRDDF1aw7d6HDPak8umhZLx2KzaVhvjqXi33ccizB
         3TdJvFGreA84/xAOOnUyp+MpcE4DSMxObZrjQ/DhRhw09qxhBK9HhIxec4ou0JOSDIMA
         jEU4ZpwDTYO4L9AMqXqVEDqneXZkgXIqo1WrAWTE5pMDNV1YmZ3LvwKhtGVmnv5wUifx
         MpqpN5FAPbVecYW+mEkN79tm3qN60t9UtAmIApaKdNMisjva9v8l0ZZmCqinHDivMq17
         /5c8DGpEkqT0UgSXARIq3+nQ6hBCJdLMBP0XrnaXsr4rBUg15TZCav64nMFrV4s6vrGj
         GdQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669863; x=1799274663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udayHuNaZfkbSunAKT9fQ2PiwqMtDW06/o0u4taPlj0=;
        b=ymtJbxYaVApRNcSK1wNshH3xhHYgAbD4a99quYtOGbpQXIymzlIYWrMuVGQlj8HpRM
         sY4UejjYW6IHYeBV0UisHp5IV7bcZ/rXXfT+/7ZqL11mBO2LcZBCKp9amPmzJbe4hou/
         7VdeYCq72WgbOxnW+CfNfM1Yfug1bpZbWlv1QOZqttsSD827FPlQ3EX9DB78JQWXgSja
         sUKiv4480+x6cJUaF+YjZOTYObWuPOqdvkpeUAL8wLFMNyPiNptiWlNrVqYGloC9+jDr
         I0xxUcPmscNmPJgW5LmJIs3+h1Ek0TL7Cl8h2nIQiUOkl8Jgu5jtGwIYJlXO8ee3SXbz
         RQTg==
X-Forwarded-Encrypted: i=1; AL+hErFheR1UINMGvfFqVSkecYs3eiGMy3pxhC9AWzADY4clNoVwDO2wne1WVTkmOz+IxgU5EVTFdFHwoF+Gp+BcM5Dg@lists.infradead.org
X-Gm-Message-State: AB4q+uEYA9PlSqe1gwOF3UhJMCbkwjez8wIQ4OtA/HjEQk2MPFtxWmTs
	weS9AvH7YpZBHf47LRw21P5DzDcu92U/lpviogoSlI+6X9Ptv6rENspBVjUAPlB72F8=
X-Gm-Gg: AZFdTZf69b33ryZEWOvZIccKj7BF9DBtCwC6hdjcIqQMUCdGSrZ1E042woGpjF1Kyx3
	8ooiFZh5bXz70TTMwftFid3CfnM5w8I5rLbVHSO0O4XFeO2Oc5d9z55N5lODe1dFGN2m/u3tOUS
	c8wMhdPHbnG2sgaBUnKLK17kV7GVPMAH7Gjjg4LzlYzSY9MFF0iqhEMvJEr2MrCuL3GEVaBYPAl
	FQB4e+Tm+YtPxVzvM43p2vioI3MZvxQVZT582eRauMCBDL9p1n9DN9N+4shBdYQOR4WFw0O9Ehr
	HyJWcHEfAv8OYJDrbmO2oegzlc9TG7D8GfKvNLlmK1WqQni+zLJ8oUf/rAMECbaDZOEznimPBOv
	RkjoL0kspVzp/mLeHBW3gDp6Kfv6bAX6qIqimYoFjOidcdmq/NiT0opkWztf7q5DCPucOxugV1J
	LmVKrOMHyVfkNezDbXdBiOFfYzkN6vM8Bz/XvaQBAFFBBLCUKOVRy535sM/RYG/8V6TiDMTjdcn
	hFq5ueM0WcK/gcm3O7EPf8ZkAqSvPES6DrdQpZh3QIk89cRTkaKt7XS3j7o463FR3jcr7HeWROQ
	c5JBI5jgbchVgd/010XBHm0ryZZLMEYlZYfxr4VbShrFfxowQX9CRfWqF022PvUarcLG2Q==
X-Received: by 2002:a05:600c:620b:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdcf8b0938mr441098455e9.22.1798669862565;
        Wed, 30 Dec 2026 14:31:02 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm902187735e9.5.2026.12.30.14.31.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:02 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:41 +0100
Subject: [PATCH v2 06/15] clk: only record the rate requests of the
 consumers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-clk-ccf-range-fixups-v2-6-bfa55375deb0@baylibre.com>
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
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7933; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=s6f64XMwWlzevmehA22bapJototrs0JwqnjnikTwwv4=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZLbj9xSzjZda8O6/ujixrpDp1ziW+f9NhWqXOPOt
 txWvq6+o5SFQYyLQVZMkaWGu1r8naTWl1nTdW7DzGFlAhnCwMUpABO55sbIsGC+yX+dmWsOfJvx
 KOxkpNK6OatYV1UZl7x6Lzfl/3GLqxcZGW5vEazpnj5TaJcu29mWBPOn/LpLD4QEBDvNvP5/w8S
 yKzwA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143104_445044_6BFC802D 
X-CRM114-Status: GOOD (  23.16  )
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

req_rate must be the last rate that a consumer requested. Currently, this
is not always true:

- clk_set_rate_range() records the clamped rate as a request. When the
  range becomes wider again, the clock does not return to the rate that
  the consumer requested.
- clk_set_rate() returns early if the clock already runs at the
  requested rate. It does not record the request, and an older request
  stays in place.

Do not record the request if another consumer protects the clock. The
request can only succeed because the clock already runs at the rounded
rate, and it must not move the clock when the protecting consumer changes
its range.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c      |  23 +++++++++--
 drivers/clk/clk_test.c | 106 +++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 125 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 9438e22f9c70..dd86e078c12e 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2643,13 +2643,28 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 	/* change the rates */
 	clk_change_rate(top);
 
-	core->req_rate = req_rate;
 err:
 	clk_pm_runtime_put(core);
 
 	return ret;
 }
 
+/*
+ * Set the rate a consumer asks for, and remember it. A request that another
+ * consumer's protection keeps from being applied is not remembered.
+ */
+static int clk_core_request_rate_nolock(struct clk_core *core,
+					unsigned long req_rate)
+{
+	int ret;
+
+	ret = clk_core_set_rate_nolock(core, req_rate);
+	if (!ret && !clk_core_rate_is_protected(core))
+		core->req_rate = req_rate;
+
+	return ret;
+}
+
 /**
  * clk_set_rate - specify a new rate for clk
  * @clk: the clk whose rate is being changed
@@ -2685,7 +2700,7 @@ int clk_set_rate(struct clk *clk, unsigned long rate)
 	if (clk->exclusive_count)
 		clk_core_rate_unprotect(clk->core);
 
-	ret = clk_core_set_rate_nolock(clk->core, rate);
+	ret = clk_core_request_rate_nolock(clk->core, rate);
 
 	if (clk->exclusive_count)
 		clk_core_rate_protect(clk->core);
@@ -2731,7 +2746,7 @@ int clk_set_rate_exclusive(struct clk *clk, unsigned long rate)
 	 * so before the consumer code path protect the clock provider
 	 */
 
-	ret = clk_core_set_rate_nolock(clk->core, rate);
+	ret = clk_core_request_rate_nolock(clk->core, rate);
 	if (!ret) {
 		clk_core_rate_protect(clk->core);
 		clk->exclusive_count++;
@@ -3572,7 +3587,7 @@ static int clk_rate_set(void *data, u64 val)
 	int ret;
 
 	clk_prepare_lock();
-	ret = clk_core_set_rate_nolock(core, val);
+	ret = clk_core_request_rate_nolock(core, val);
 	clk_prepare_unlock();
 
 	return ret;
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index fb474142599b..428694a9868b 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -1231,12 +1231,50 @@ clk_test_single_parent_mux_set_range_no_request(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
 }
 
+/*
+ * Test that a rate request is not ignored if the clock already runs at the
+ * requested rate.
+ */
+static void
+clk_test_single_parent_mux_set_range_request_current_rate(struct kunit *test)
+{
+	struct clk_single_parent_ctx *ctx = test->priv;
+	struct clk *clk = clk_hw_get_clk_kunit(test, &ctx->hw, NULL);
+	struct clk *parent = clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw,
+						  NULL);
+	int ret;
+
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+
+	/* First request */
+	ret = clk_set_rate(clk, DUMMY_CLOCK_RATE_1);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The parent moves the clock away from the requested rate */
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
+
+	/* Second request, for the rate that the clock already has */
+	ret = clk_set_rate(clk, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* Both requests are in the new range */
+	ret = clk_set_rate_range(clk, DUMMY_CLOCK_INIT_RATE, ULONG_MAX);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The clock must have the rate of the second request */
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
+}
+
 static struct kunit_case clk_single_parent_mux_test_cases[] = {
 	KUNIT_CASE(clk_test_single_parent_mux_get_parent),
 	KUNIT_CASE(clk_test_single_parent_mux_has_parent),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_disjoint_child_last),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_disjoint_parent_last),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_no_request),
+	KUNIT_CASE(clk_test_single_parent_mux_set_range_request_current_rate),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_round_rate_child_smaller),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_round_rate_parent_only),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_round_rate_parent_smaller),
@@ -1889,6 +1927,72 @@ static void clk_range_test_set_range_get_rate_lowered(struct kunit *test)
 	clk_put(clk);
 }
 
+/*
+ * Test that bringing a clock inside a new range is not taken as a request, so
+ * that widening the range again gives the clock back the rate asked of it.
+ */
+static void clk_range_test_set_range_keeps_request(struct kunit *test)
+{
+	struct clk_dummy_context *ctx = test->priv;
+	struct clk *clk = clk_hw_get_clk(&ctx->hw, NULL);
+	int ret;
+
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+
+	/* The consumer requests a rate */
+	ret = clk_set_rate(clk, DUMMY_CLOCK_RATE_1);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The new minimum is above the request. The clock moves up to it. */
+	ret = clk_set_rate_range(clk, DUMMY_CLOCK_RATE_2, ULONG_MAX);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
+
+	/* The request is in the range again */
+	ret = clk_set_rate_range(clk, 0, ULONG_MAX);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The clock must return to the requested rate */
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_1);
+
+	clk_put(clk);
+}
+
+/*
+ * Test that a request made while another consumer protects the clock is not
+ * remembered: when that consumer widens its range, the clock keeps its rate.
+ */
+static void clk_range_test_set_range_protected_request(struct kunit *test)
+{
+	struct clk_dummy_context *ctx = test->priv;
+	struct clk *owner, *other;
+	int ret;
+
+	owner = clk_hw_get_clk(&ctx->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, owner);
+
+	other = clk_hw_get_clk(&ctx->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, other);
+
+	ret = clk_set_rate_range(owner, DUMMY_CLOCK_RATE_1, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	ret = clk_set_rate_exclusive(owner, DUMMY_CLOCK_RATE_1);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The range turns this request into the current rate: no error */
+	ret = clk_set_rate(other, DUMMY_CLOCK_INIT_RATE);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+
+	/* The request of the other consumer is now in the range */
+	ret = clk_set_rate_range(owner, 0, ULONG_MAX);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(owner), DUMMY_CLOCK_RATE_1);
+
+	clk_rate_exclusive_put(owner);
+	clk_put(other);
+	clk_put(owner);
+}
+
 static struct kunit_case clk_range_test_cases[] = {
 	KUNIT_CASE(clk_range_test_set_range),
 	KUNIT_CASE(clk_range_test_set_range_invalid),
@@ -1901,6 +2005,8 @@ static struct kunit_case clk_range_test_cases[] = {
 	KUNIT_CASE(clk_range_test_set_range_set_round_rate_consistent_higher),
 	KUNIT_CASE(clk_range_test_set_range_get_rate_raised),
 	KUNIT_CASE(clk_range_test_set_range_get_rate_lowered),
+	KUNIT_CASE(clk_range_test_set_range_keeps_request),
+	KUNIT_CASE(clk_range_test_set_range_protected_request),
 	{}
 };
 

-- 
2.53.0


