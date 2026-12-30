Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE8A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 22:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XOwSuVao;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=i55b5s6i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=t6zs+uGbCBtE0s9dt0Sy9anvJ8Ct9/4qwGAPXGd9QRA=; b=XOwSuVao/8u3Xb
	b/CY0eAY85Nf/xBD2+kIiUoJ+Kh5HScKbN1/o7NRDQCAOpNXnn5kLuMEmiYo8z9SKCkyqeduyOmco
	LBmEFyCyxQ/dUYKTtnkUMCZrVCMw20r0QeVsjKGHnti1Gz0arbYhyt47fEyHzRo4q0VjRoeuUqBEG
	KJvw9wajRydkePECHV2b5V7shRiB1Rl4I+J21JVH4RmHQcXBb9txIVcE9vb37nzIFpqO6LRvXrgIB
	4tZTS6s4mDMiKTXoR/fWQCg20vKHmVxamtd5hNKhuPuSqh+kS4U9zKc0G5zxez+D6evtrD5Sb2K9a
	aHnHDRT7JtCCrSsdyCCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2Cy-00000006VlJ-0lRV;
	Wed, 30 Dec 2026 22:31:48 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2CF-00000006Uvf-0JJy
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 22:31:04 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4efdb556955so3976615f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 14:31:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669861; x=1799274661; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t6zs+uGbCBtE0s9dt0Sy9anvJ8Ct9/4qwGAPXGd9QRA=;
        b=i55b5s6ikcjnSZmZTkBYQ+U6QFEMZ7usFqDlhDkLzwC2if4lulhcGG+yn2P7qn8pHu
         a2HDx/bJFJv4JPegf9h40S1ywyGXwSSDOgxSH+h/FvHwBoU8Y2TBDLi7+zzXUUU59eVS
         tJEUD5PavI97ZlvaNYPPIHGV2LhCLztKRIH/Pgb7SpTfOPGaFV6H0SGYTn9HFIWc/G2V
         jU7yN/TSq8c0Z5KMFXuA3BhrA6SObRXKfxXrsmNT+zuISrMnagtJnQYTmVDz+sJmd1xW
         1ldOX4R7Kh7ukw7Uo2fDwln6A7aJ/Yt4Qmoi/V82dib/lhpk3IeKv+mIwGRZyeSBL6xt
         xVAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669861; x=1799274661;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t6zs+uGbCBtE0s9dt0Sy9anvJ8Ct9/4qwGAPXGd9QRA=;
        b=DXwYpzPa/9MWPb2CFJzoKOrE9TvJONw+euD39BWncgZh/qOZD0xRe9ucgXhR7dlzvb
         bl+iFJPAWXv/aHJsfx7W3l/uIh8pbF5QDy2JbTf8z6tQ9EjdLCZN0CZ9fS71mQnbfC1F
         ftTwzelo25jEx8oPcAPARqT0FeFlVj8NAu2XdUM9rhvl2qu3nKn3MfMBgF2ZbIexw1I/
         DmuEO8CJAxhkReyAWlW8zxYP36DNOFIhKJmW9KoQ7mQo8bY+X6rk0w1ZjEDRcXFeerOZ
         sfLyU4Yx+wi9KhcpKrDJPm3JgSRh5C63r+3Io+7lLcD8Tcze+hhAe6vkjjTDv4w/mPYy
         Mbfw==
X-Forwarded-Encrypted: i=1; AL+hErFEsx1zJqRPXzYNxD13gxxFthP5DzFwT0+NxM2suMzhSX15Z8lqvR/25HgF+sg1WTKSv/mVDUSHFApysEhNac9R@lists.infradead.org
X-Gm-Message-State: AB4q+uHMsamzqcLsFaIC6buMj/qtr1gRkRMkKizbh5Zk6EAtCNiAoG+Q
	TJ49DBZpTZEUpxMcqqL7cFo6q4D3A/+ZTPkjTxsZTfafNxc1a56ROhX/TjMjg9XfO68=
X-Gm-Gg: AZFdTZd6D3lAzO/pSWoYsCfcI1P5h83Gvlpk35la/AXDVBj44+TfU+qTF1IyOXYIrVH
	OGHHsr2rMoO3kCoMbCuc0nhyQjeCRRC3QW+o9bSrUlW7NW4G6xfRgzXUn87cTdT543Z6ZJ+KdqN
	cJ6s5ZCqP41v3BlfN/q9HfhD6Io1rnmjtGGtw+QvyWqWqyMsw3cJflyXuVatjU+vnsqvLrKXbwL
	eR5C948HEmFWoZJG79EjKzYjJvlRi0/KTYeuQ4yCfxBe1e6kPLfgZ2tFHszKMBuuzYPjoaYNV9A
	w5yocV0c/3jLOS+x+BuNncZFVXgt2/hfvY947lq4soMzjffEgEPo/IQmPFgJ7IcDqWRA3s4Tmf8
	FnBul/7Nd7XXj5xr0RB6KlnMV038zLggchp6/OM6omCxlB8AO6JmDDUznpJ9vu5QvUcW3mNdoEZ
	Gm7PA5fq+m88EnXPH9xJF27zSPR/NvLs7rPgFBiFBvh2tfDpwno2lzzj5nZiTtK2GyjmAQ8s7YN
	XQhZwLGhitAi2YgIIEaPl1n1bW3qHlvkmSchP+Xn7QKyMVohOiO14i0yuwWRmS7J/WRqA7fsdZr
	jBpHiN+lkbfTHyz2rKUtLRIVD1a0o1+j2Zkpmi+ajiIAXxaMV7ld8h7ADUrdWA+aKOonDw==
X-Received: by 2002:a05:6000:240b:b0:4ef:c756:a421 with SMTP id ffacd0b85a97d-4f005ffb974mr46412716f8f.18.1798669861306;
        Wed, 30 Dec 2026 14:31:01 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm55998023f8f.8.2026.12.30.14.31.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:00 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:40 +0100
Subject: [PATCH v2 05/15] clk: do not take the current rate as a request
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-clk-ccf-range-fixups-v2-5-bfa55375deb0@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7325; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=dnUIAuk1oLJcjK7NHGTfGJ9hetfdNvm206DVeOIvWoo=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZIHOmd1WOx84FOe933t1W1vZaYuDvrVtDrRdOLje
 48259td6ChlYRDjYpAVU2Sp4a4Wfyep9WXWdJ3bMHNYmUCGMHBxCsBELsUyMnyuNbv2MNhy9Zkf
 C5UvmQapXF6z/lepl3zs7kNsRzPM9U8xMvzqP5BU0bn+9+sb14xltZ4KFmyrzA+Mmnr9n4HrSoW
 mDEYA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143103_196459_F011F840 
X-CRM114-Status: GOOD (  28.93  )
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

req_rate is the rate that a range change aims for. It must be the last
rate that a consumer requested.

At registration, req_rate gets the current rate of the clock. A topology
change also writes the current rate to req_rate. Thus a range change can
move a clock back to an old rate that no consumer requested.

Set req_rate to zero when there is no request. In this case, a range
change aims for the current rate.

A topology change now drops the request of the clocks that it moves.
This replaces the fix-up done at orphan adoption. A parent switch that is
part of a rate change keeps the request.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c      | 38 +++++++++++++-------------------------
 drivers/clk/clk_test.c | 30 ++++++++++++++++++++++++++++++
 2 files changed, 43 insertions(+), 25 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index ecadf4c55401..9438e22f9c70 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -79,10 +79,11 @@ struct clk_parent_map {
  * @num_parents:       Number of possible parents.
  * @new_parent_index:  Index of the new parent during parent change operations.
  * @rate:              Current cached clock rate (Hz).
- * @req_rate:          The last rate requested by a call to clk_set_rate(). It's
- *                     initialized to clk_core->rate. It's also updated to
- *                     clk_core->rate every time the clock is reparented, and
- *                     when we're doing the orphan -> !orphan transition.
+ * @req_rate:          The last rate requested by a call to clk_set_rate(), or
+ *                     zero when there is none. The request is dropped every
+ *                     time the clock or one of its parents is reparented,
+ *                     except when a rate change does it, and when an orphan
+ *                     is adopted.
  * @new_rate:          New rate to be set during a rate change operation.
  * @new_parent:        Pointer to new parent during parent change. This is also
  *                     used when a clk's rate is changed.
@@ -1997,7 +1998,7 @@ static unsigned long clk_recalc(struct clk_core *core,
 /**
  * __clk_recalc_rates - recalculate all rates in the clk subtree
  * @core: first clk in the subtree
- * @update_req: Whether req_rate should be updated with the new rate
+ * @drop_req: Whether the requested rate should be dropped
  * @msg: notification type (see include/linux/clk.h)
  *
  * Walks the subtree of clks starting with @core and recalculates rates as it
@@ -2007,7 +2008,7 @@ static unsigned long clk_recalc(struct clk_core *core,
  * __clk_recalc_rates also propagates the POST_RATE_CHANGE notification,
  * if necessary.
  */
-static void __clk_recalc_rates(struct clk_core *core, bool update_req,
+static void __clk_recalc_rates(struct clk_core *core, bool drop_req,
 			       unsigned long msg)
 {
 	unsigned long old_rate;
@@ -2022,8 +2023,8 @@ static void __clk_recalc_rates(struct clk_core *core, bool update_req,
 		parent_rate = core->parent->rate;
 
 	core->rate = clk_recalc(core, parent_rate);
-	if (update_req)
-		core->req_rate = core->rate;
+	if (drop_req)
+		core->req_rate = 0;
 
 	/*
 	 * ignore NOTIFY_STOP and NOTIFY_BAD return values for POST_RATE_CHANGE
@@ -2033,7 +2034,7 @@ static void __clk_recalc_rates(struct clk_core *core, bool update_req,
 		__clk_notify(core, msg, old_rate, core->rate);
 
 	hlist_for_each_entry(child, &core->children, child_node)
-		__clk_recalc_rates(child, update_req, msg);
+		__clk_recalc_rates(child, drop_req, msg);
 }
 
 static unsigned long clk_core_get_rate_recalc(struct clk_core *core)
@@ -2778,7 +2779,7 @@ static int clk_set_rate_range_nolock(struct clk *clk,
 	}
 
 	rate = clk->core->req_rate;
-	if (clk->core->flags & CLK_GET_RATE_NOCACHE)
+	if (!rate || (clk->core->flags & CLK_GET_RATE_NOCACHE))
 		rate = clk_core_get_rate_recalc(clk->core);
 
 	/*
@@ -3034,7 +3035,7 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 
 	/* propagate rate an accuracy recalculation accordingly */
 	if (ret) {
-		__clk_recalc_rates(core, true, ABORT_RATE_CHANGE);
+		__clk_recalc_rates(core, false, ABORT_RATE_CHANGE);
 	} else {
 		__clk_recalc_rates(core, true, POST_RATE_CHANGE);
 		__clk_recalc_accuracies(core);
@@ -3989,19 +3990,6 @@ static void clk_core_reparent_orphans_nolock(void)
 			__clk_set_parent_after(orphan, parent, NULL);
 			__clk_recalc_accuracies(orphan);
 			__clk_recalc_rates(orphan, true, 0);
-
-			/*
-			 * __clk_init_parent() will set the initial req_rate to
-			 * 0 if the clock doesn't have clk_ops::recalc_rate and
-			 * is an orphan when it's registered.
-			 *
-			 * 'req_rate' is used by clk_set_rate_range() and
-			 * clk_put() to trigger a clk_set_rate() call whenever
-			 * the boundaries are modified. Let's make sure
-			 * 'req_rate' is set to something non-zero so that
-			 * clk_set_rate_range() doesn't drop the frequency.
-			 */
-			orphan->req_rate = orphan->rate;
 		}
 	}
 }
@@ -4171,7 +4159,7 @@ static int __clk_core_init(struct clk_core *core)
 		rate = parent->rate;
 	else
 		rate = 0;
-	core->rate = core->req_rate = rate;
+	core->rate = rate;
 
 	/*
 	 * Enable CLK_IS_CRITICAL clocks so newly added critical clocks
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 3159f171dc0c..fb474142599b 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -1202,11 +1202,41 @@ clk_test_single_parent_mux_set_range_round_rate_parent_smaller(struct kunit *tes
 	clk_put(clk);
 }
 
+/*
+ * Test that a range set on a clock no consumer asked a rate of keeps the
+ * clock at its current rate when that rate is within the range.
+ */
+static void
+clk_test_single_parent_mux_set_range_no_request(struct kunit *test)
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
+	/* The parent changes the rate of the clock. No consumer requests it. */
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
+
+	/* The current rate is in the new range */
+	ret = clk_set_rate_range(clk, DUMMY_CLOCK_INIT_RATE, ULONG_MAX);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The clock must keep its rate */
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
+}
+
 static struct kunit_case clk_single_parent_mux_test_cases[] = {
 	KUNIT_CASE(clk_test_single_parent_mux_get_parent),
 	KUNIT_CASE(clk_test_single_parent_mux_has_parent),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_disjoint_child_last),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_disjoint_parent_last),
+	KUNIT_CASE(clk_test_single_parent_mux_set_range_no_request),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_round_rate_child_smaller),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_round_rate_parent_only),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_round_rate_parent_smaller),

-- 
2.53.0


