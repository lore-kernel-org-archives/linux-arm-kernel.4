Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B4A606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 19:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y7swjET9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=mqnMzcBs;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=e5AqAq9s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ffHpL/UP2GG5abwcoh3GdadGsfmMAcNmRDJAw5W6Lmo=; b=Y7swjET9Qvm1NQ
	8dmf5eR1Gn0qrEyFy6PPY9oP/0yMdn/Hj9onIBRtKPZinAmOEthGGPlJnExi6kolIWLeLRWJie7Cd
	GIFQ2eaVNsy88RlQ7jNhg29pDnx72HsoiM2VDZ2z9lzbIrRgL5FFy6Ey7MKV/h9Py9h5E98OXARZH
	OWx9oupODbJiiqeH3mrvrrXOPJ9DMzmCfhv5pDOk2nRFgB2HTvUxubYNFDj2mB/5QPncwzIPz+sHX
	qMjYHdhoKDGBLhcY47SVr0vt6eKuaniaFetfkfbq4AS264fMsdM/qdkSfcMWbA0MLq8QZZrI9+gtc
	NP/9TKY4AfGcpZvvC8XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedH7-00000003TTK-1xhe;
	Fri, 18 Dec 2026 19:05:53 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGk-00000003TCI-0ggm
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 18 Dec 2026 19:05:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=ffHpL/UP2GG5abwcoh3GdadGsfmMAcNmRDJAw5W6Lmo=; b=mqnMzcBsmXmVOzx7SMXmZVyYAg
	unbyIbzRfciQgvEsaSJYFs8lTN3nFJEVgzWVMvj+YZ7VVxT0pvS98H7/oQCC/LHRkCXey0vMZiYOX
	ViBY2s49TWg0A1DRlsFyoBxaqx4UrlyFJY02p6kkL94+f/3x7XUD+b77qWy/7TrpjyiVMwHEHXtZK
	XMPCRP4KLoK/+XcmNQ3UlN06/589vKry4georNjFQMDYL8StAimIzA6vO/UDXTqJvTmIx8wDn0idq
	sMbBtX+B3r6DVtn4o+XbqPlssHk2PtZLvJhciODxVtyCR+AtkOPGdKaPSEtfy2/SqtZKMpGK8JzXn
	BSh6l+/A==;
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGh-00000008wD8-2JxC
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 19:05:29 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso19836555e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 11:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620726; x=1798225526; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ffHpL/UP2GG5abwcoh3GdadGsfmMAcNmRDJAw5W6Lmo=;
        b=e5AqAq9sf+KPUvQj6v2kPShkCqkv4+1if9+QZ8dZX2VYFVXXHPXIawswaS2G6csY/T
         SfYQbs7x0DiW9FhtfFdGFs0Pub5sLEjtYppnGPHUyZUqMRGX9FPTjyqo0WU98Unmu7qU
         u3WZ2hy6kZttV4v5yVZQj1nwoFuHqUWMgrJqAOeS1RwmO+ub6mvPn7W3FWkEb6GDJun9
         0UNrSQN13fbUIymbK8SHRA/eG1di6I0K36DcSug3bHqIfhIYHm87Jqdg28xSw6khJGlO
         ALm/rnjRbR8sRlVcVE4AcFNStKqLM16oG4j01yQeTQBophiEsYBJ5DoOrRTJHIZfTC7V
         /1mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620726; x=1798225526;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ffHpL/UP2GG5abwcoh3GdadGsfmMAcNmRDJAw5W6Lmo=;
        b=kPjQpn8i2wQogmfK07FqRrHVSonc00Sz/MjSwyqzRAO1c4CmCdV3aQfBGLwORsOW3c
         fzXquOpZkvNcV+LEo3VoNrfl+FhQJz3bGOn9O9wkWeLBF4uj6ga/PNN99fWyrfbmv2/n
         pKJSWpO8s/ltFcTC3I1bYLlAV8iS/YE1f4kOmjW3hmXYcN1dYtF4VdUYjOj92HiEvUE4
         ttkO6qzu4pxVBM5Gb0d+ekJrZUo3peiGaemOmJAvxPlk4Hm76ijEp1gkhXp+wXVjGfxL
         eu6FNVhDw3uSW8LdaKv0bKGmbghaZwxyukgeOIde85yZ20lV487OFkW+YVgOZLScDpGs
         KmZg==
X-Forwarded-Encrypted: i=1; AL+hErE1jgyMilM9Cz+7jIYE5u3gfYXVrCrI9qBvXHRqw/om9YCOBwk05dfoOGDzGF720Ao0aO+GVafOrrluBouXsV9a@lists.infradead.org
X-Gm-Message-State: AB4q+uFsl+oij1kpA9+l0voluhy7TCzrB2UnNUMx2c9hqLPlXRKkytVt
	em8GM/oHcPAtlSUm+yeWL3yXwLg/J/91bj/GAtnJDibSDDTqhCwZ1zF+QhRVD9FPuxo=
X-Gm-Gg: AZFdTZfhWGuC7byLj0OeaRXDcP8Luzg/oZeKnxR/802mlzBYtfwryLGWPXiaQt781Xd
	XtCQZjP2XSBZUHk9GvR33aJzzrHqRqaMpyjcJ4uKBPwmTccybJ0MeQH/oz/Gt74uYBAa0fp9Ojx
	aKvG7oa+n7K6T1OBktP4Vi8wgmbr14fW7gACqOFVgTYtZ42KiZDGnQbA2+SZBTY9hBbRcjvQ2Dn
	7JMaequcBrP6orq2LMmTFQOF80D2DXrMKvglcW8R5Qp1alyMNFglo2hLnJSkOJtp/tnoPEW/QTH
	sPrlKUdjZX1AC2Cr572fYJQ8u0+TaFwFyAONODuoGNchx2y1qATMfTl+2dvjSJK5AVQhr2Vz1Vt
	ggKqY3siNUiPErPZT9XOZWY+YSVdiFzmw5av0ggphGPesMM9um5u4IABtxMQRm3Vr8MSjEsyQPh
	ozJsqkEkStJ9Dc9pN438PeENt54mc8oz2hyrob3k4VX2qwi1s0MUkeXn/HLHrY1OeHQFmKSxqQP
	zESJAKT9vLzXCT+zs3UHCWAP8XORNrUGkw4wh0KAK3RitSk8HUMSoE4B0KaNZUy2TqcQsV8XVn1
	JyfHB3Pu4Jz44G3QbdVThCqdmIZieHZDj6zVChHUwPXUkA6zY6PuD1AmPBKYsjvBcDKd8g==
X-Received: by 2002:a05:600c:848a:b0:4bd:98bf:d9b3 with SMTP id 5b1f17b1804b1-4bd9e0de1f4mr130433015e9.26.1797620726220;
        Fri, 18 Dec 2026 11:05:26 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm23333705f8f.4.2026.12.18.11.05.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:25 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:11 +0100
Subject: [PATCH 5/9] clk: move the protection a clock carries when it is
 reparented
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-clk-ccf-range-fixups-v1-5-3c515a04a7f4@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4382; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=GLfAZTb38Fl03kH0HBPXL6fISfuH/aol06PY7SXsDqE=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza/SeBjaJH6tlue23zy7t7Xu6ZmV68o9vu8OUgu5I
 PFVNHRTRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACYS/oGR4eg7ucSvc9RVyq74
 dCxf/zLdSOh6qdDbmVff/r6jG7WhNpGR4contg1TAuo0GArStZ0+HSttmt98Z89hY95NnXyLAkV
 +cgEA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_190527_590548_A27EF5A2 
X-CRM114-Status: GOOD (  21.01  )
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

The protection of a clock also applies to all the clocks above it.
clk_hw_reparent() and orphan adoption can move a protected clock. When
this occurs, the protection stays on the old parents and the new parents
do not get it:

- The new parent can change its rate while the clock is protected.
- The old parents stay locked.
- When the clock releases the protection, the framework gives the
  warning "already unprotected" for the new parent, or removes a
  protection that another clock has on it.

clk_set_parent() and clk_set_rate() do not move a protected clock.

Move the protection in clk_reparent(): take it on the new parent and
release it on the old parent.

Fixes: e55a839a7a1c ("clk: add clock protection mechanism to clk core")
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c      |  6 ++++++
 drivers/clk/clk_test.c | 58 ++++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 816a1d4dac6f..e33f99c29f9b 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2140,6 +2140,12 @@ static void clk_reparent(struct clk_core *core, struct clk_core *new_parent)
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
index 26fe5ab4a876..d31ab87a5147 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -1613,6 +1613,63 @@ static struct kunit_suite clk_pass_through_test_suite = {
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
@@ -4120,6 +4177,7 @@ kunit_test_suites(
 	&clk_orphan_transparent_single_parent_test_suite,
 	&clk_orphan_two_level_root_last_test_suite,
 	&clk_pass_through_test_suite,
+	&clk_protect_reparent_test_suite,
 	&clk_range_test_suite,
 	&clk_range_maximize_test_suite,
 	&clk_range_minimize_test_suite,

-- 
2.53.0


