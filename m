Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6D1606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 19:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hma+z8hN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Ry0KMi8C;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UY9Vwo6Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uYxXPRfyoe9HTMaOeeTs8QqbxOcgpJa1ttFaFMM0L6E=; b=hma+z8hNKJ9srv
	CrV1sZTzMGTMJOg2dPO9oi5FOMT+x+UsQp5ok1+OoC8DcFeJSEIhGWs+diRr8jadChCutISxagJ5X
	ptqjxxv+60BZQ9jWcWV5p65l+4qQGVnM+gU8KAh6DxsK2XUXR68Mbga23tFmThBUdgcymn1RBdb+E
	cqi5lGARAm8rpaVn5Rat5IXBngI9OAZjc774YP7ZqwQRuGUfVWXoXansKxLroFoSHVzSW+AS4FcNW
	SdZtfqUH2YatFqf5WZQdnVsLpPUc2xftoGSGdZ4z3uQ7Z2E64rLAiOC0WNWeuZEzK5Nk1+id19gsV
	iibaZotb6G25vqZTyxGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedH6-00000003TSB-1STp;
	Fri, 18 Dec 2026 19:05:52 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGk-00000003TCH-0X0B
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 18 Dec 2026 19:05:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=uYxXPRfyoe9HTMaOeeTs8QqbxOcgpJa1ttFaFMM0L6E=; b=Ry0KMi8Coz/S1qdgafdwbFpzSP
	voT9FfqoRORihqEkJ17pYqdTT4sENEdZX5IGGpw0408QZJSNcxS2PO7rY40xyA2hyniZctCbf+JcT
	ZjtSYeLkCOj9AsOiwOLfBa6OCq59t13EllxfS/Qmyy5TxJIhCg/14lfCFfFnVVBmMACZ6d4IQI9sH
	zOji4GDmQ1kaybNn6FLd41bUrUYcgvaOh/D4hzTc8V8OSNFG/BwjCM4fwQspfnGeL40p4zRMByfFv
	9T7UijMHYH27/djzzAeDzVSLTA8/rGE8AZr91EO9vVJl8PhcR/4G9KpWjb36p/mpvsy4MN+QAkyP9
	Rgdkbdxg==;
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGg-00000008wC3-35bQ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 19:05:29 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so18212895e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 11:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620725; x=1798225525; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uYxXPRfyoe9HTMaOeeTs8QqbxOcgpJa1ttFaFMM0L6E=;
        b=UY9Vwo6YEEXDenHpGitjDdVm0K2Q6DQ9oh69GDKc+1IYAntCEzWaAgGATZA/hU6QNV
         jTBQmD1wYgz2eJNIp7hkUA1wFsgvCkM22zI+VI6jwUND5DUTgPAScf/UcgCS5TAVhMay
         JWgCfFyOAH/ZpdK3es4EDNcO8Mty+iUkYTR4mHUFxU3SOaIqeIRYaU8et9YRH+EuAYrb
         xAcD/tBD0Ggzp5nM5YmHXHv9dWgCQ3Z7MD13JdmS3Z0xdGPgQYN3BypQhqrhGfVeNbLu
         1kMRlXmBiJ/WnE8mFx5K06cpvShDwYuuvajutcoAP/d8g6fHQWsTt5yQ1hfFUKMIekYn
         xzfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620725; x=1798225525;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uYxXPRfyoe9HTMaOeeTs8QqbxOcgpJa1ttFaFMM0L6E=;
        b=d+GGu6dvEYR/TcWvvokrSdcqtmbeB3pVx6oIXOFOcR7jswCqL26J+OJ1AEKP4b3MRg
         EpSo3OEUjLYn+vpnZAY3mF9Xv/ceslh74L0iwc36ixLQvjoWHV2V17Yco6on03sFFXf/
         vg6tHRrtocaGPaa5zCJ48G/O1qYGa6a8jRxeaduYKjmY0RkMj6CaOHe0T7eiDD9lBQaL
         qRkN+sJQaae3AdGPYuyrPjlNlrDwA5u14mqiygJISBUzlt3MwI01d+4ktqcjab8vUFJg
         7YZk+E9hHH3OK81pQu55+YzISMROkdGshhl9B+vAB1E3Nw3uUcAIHr0TVbjdPtcxmcDx
         gMYw==
X-Forwarded-Encrypted: i=1; AL+hErEpbpHwnDeHrlmKpUnQ/8sxz44OjiW5AhA6pd5emy7LmN2gJVZ/NWzRATcQLpEvhXD1WtZgtK0UfZSK8wPLBM6Q@lists.infradead.org
X-Gm-Message-State: AB4q+uEFUvFhd5PXfVg9V0rme46c3BXk+KOPiUeaSCxowoDIerG1vUGT
	QlLRGw5Fz3wb+SFxSLWthsMHjpXLQdkdhJ6QdDkwSbx8IrfqdPHnGIMuCV6zfNw/vEtrxPgZX2b
	R3NbV
X-Gm-Gg: AZFdTZd5vfWx+uTcOmlcHpMopTBLiawY/KYCjKhByOoRp3M91cRStbshfeGK7ezNRv8
	XDV9L+Kz79ruMEZ2XzT60gh7+z5HQB3mcoBcxbDqnPQJPi8IFzJ+C76Gga2gN2qatzeKv07tWkB
	XxfsXbYlQd4gJGzH03K+j9hpqU0CiP7k8t6FntHsBt47aIS+d9ArqObh9THSS2G2TGGmLzeCRwm
	XGjUrL7wpe/WvD9ay4o0oXw5426f2s6AfD5khg1tKA2IAFKQ7BVKTJfup1RzGIptcI4Lh7GWyvE
	cp68ciHrXi3YXLiS1YIcoXUn3bUmPvnNKevlX3CJvpP9HKVyESGu56JPjXagMlGDIIQwqJ9dLuz
	01hzt6VynWjwM3OcSppOxEZZn1w8Y43QB5+jLWhoR7ldGOE5qDNdty838xa7nUP9vNd61Xf1V+f
	s48wtk6TupdSL57mDKkl/pPxCjJ/qRE65McfyQyftyoW8/nbvlWkC1LGf220mUIp8LgsOi4tQvQ
	z0LyepMzIkomSjofBFVYRXITe3S/TkOIuEi/s+UMijmJUtejaGa8Agr2fLRlbiEL4PA7k6hMHam
	7fCCprtdD8rwThnflj7S/3JTbNzgA4l42tmceRRFGi9RF0qg5mXfN6BIKSs6N1NcS3+aCg==
X-Received: by 2002:a05:600c:3f1a:b0:4bd:a1a5:451e with SMTP id 5b1f17b1804b1-4bda1a54939mr95661455e9.0.1797620724948;
        Fri, 18 Dec 2026 11:05:24 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm15298925e9.5.2026.12.18.11.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:24 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:10 +0100
Subject: [PATCH 4/9] clk: report a refused parent switch from
 clk_set_rate()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-clk-ccf-range-fixups-v1-4-3c515a04a7f4@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8808; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=BEpJhxYmRVvQWr7gSHVSTYYtLuYzsusUJRJmQYfCfDk=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza/iZB9vebFMgt0kL+VYbqf6eznZCen/GLv+OIi7H
 F+il87fUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgIl0ajH8zza4I9zC7PLiffgX
 29s3a19vNZt6/ud8/oAHSbvSFqatNmP4X8RRHDbzAP+14Dir8OdK4RdmHGq+MttzA3dIkNmFb2L
 zOQE=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_190526_645634_D5C67253 
X-CRM114-Status: GOOD (  30.66  )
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

The hardware can refuse a parent switch during a rate change. In this
case, clk_change_rate() continues as if the clock has the new parent,
and clk_set_rate() returns 0. A failure of clk_pm_runtime_get() is also
silent. In the two cases, the notifiers that got PRE_RATE_CHANGE get
POST_RATE_CHANGE for a change that did not occur, or get no other event.

Return the first error from clk_change_rate(). The clock that cannot
change and the clocks below it get ABORT_RATE_CHANGE. The remaining part
of the plan is still applied, and the rates are then recalculated.

The parent that CLK_OPS_PARENT_ENABLE enables is now released before the
clock is gated again. This has no effect on the hardware, because an
enabled clock keeps its parent enabled.

Fixes: 71472c0c06cf ("clk: add support for clock reparent on set_rate")
Fixes: 9a34b45397e5 ("clk: Add support for runtime PM")
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c      | 109 +++++++++++++++++++++++++++++++++++--------------
 drivers/clk/clk_test.c |  36 ++++++++++++++++
 2 files changed, 115 insertions(+), 30 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 16ca51eae750..816a1d4dac6f 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2477,18 +2477,57 @@ static struct clk_core *clk_propagate_rate_change(struct clk_core *core,
 	return fail_clk;
 }
 
+/* Program the new parent and the new rate of one clock */
+static int __clk_change_rate(struct clk_core *core, struct clk_core *parent,
+			     unsigned long best_parent_rate)
+{
+	bool skip_set_rate = false;
+	int ret;
+
+	if (core->new_parent && core->new_parent != core->parent) {
+		ret = __clk_set_parent(core, core->new_parent,
+				       core->new_parent_index, true);
+		if (ret)
+			return ret;
+
+		if (core->ops->set_rate_and_parent)
+			skip_set_rate = true;
+	}
+
+	if (core->flags & CLK_OPS_PARENT_ENABLE)
+		clk_core_prepare_enable(parent);
+
+	trace_clk_set_rate(core, core->new_rate);
+
+	if (!skip_set_rate && core->ops->set_rate)
+		core->ops->set_rate(core->hw, core->new_rate, best_parent_rate);
+
+	trace_clk_set_rate_complete(core, core->new_rate);
+
+	core->rate = clk_recalc(core, best_parent_rate);
+
+	if (core->flags & CLK_OPS_PARENT_ENABLE)
+		clk_core_disable_unprepare(parent);
+
+	return 0;
+}
+
 /*
- * walk down a subtree and set the new rates notifying the rate
- * change on the way
+ * Walk down a subtree and set the new rates, notifying the rate change on the
+ * way.
+ *
+ * A clock that cannot be changed stays as it is, and it and the clocks below
+ * it are told the change is aborted. The rest of the subtree is still
+ * programmed. The first error met is returned.
  */
-static void clk_change_rate(struct clk_core *core)
+static int clk_change_rate(struct clk_core *core)
 {
 	struct clk_core *child;
 	struct hlist_node *tmp;
 	unsigned long old_rate;
 	unsigned long best_parent_rate = 0;
-	bool skip_set_rate = false;
 	struct clk_core *parent = NULL;
+	int ret, err;
 
 	old_rate = core->rate;
 
@@ -2500,40 +2539,26 @@ static void clk_change_rate(struct clk_core *core)
 		best_parent_rate = core->parent->rate;
 	}
 
-	if (clk_pm_runtime_get(core))
-		return;
+	ret = clk_pm_runtime_get(core);
+	if (ret)
+		goto abort;
 
 	if (core->flags & CLK_SET_RATE_UNGATE) {
 		clk_core_prepare(core);
 		clk_core_enable_lock(core);
 	}
 
-	if (core->new_parent && core->new_parent != core->parent) {
-		__clk_set_parent(core, core->new_parent, core->new_parent_index,
-				 true);
-		if (core->ops->set_rate_and_parent)
-			skip_set_rate = true;
-	}
-
-	if (core->flags & CLK_OPS_PARENT_ENABLE)
-		clk_core_prepare_enable(parent);
-
-	trace_clk_set_rate(core, core->new_rate);
-
-	if (!skip_set_rate && core->ops->set_rate)
-		core->ops->set_rate(core->hw, core->new_rate, best_parent_rate);
-
-	trace_clk_set_rate_complete(core, core->new_rate);
-
-	core->rate = clk_recalc(core, best_parent_rate);
+	ret = __clk_change_rate(core, parent, best_parent_rate);
 
 	if (core->flags & CLK_SET_RATE_UNGATE) {
 		clk_core_disable_lock(core);
 		clk_core_unprepare(core);
 	}
 
-	if (core->flags & CLK_OPS_PARENT_ENABLE)
-		clk_core_disable_unprepare(parent);
+	if (ret) {
+		clk_pm_runtime_put(core);
+		goto abort;
+	}
 
 	if (core->notifier_count && old_rate != core->rate)
 		__clk_notify(core, POST_RATE_CHANGE, old_rate, core->rate);
@@ -2549,14 +2574,27 @@ static void clk_change_rate(struct clk_core *core)
 		/* Skip children who will be reparented to another clock */
 		if (child->new_parent && child->new_parent != core)
 			continue;
-		clk_change_rate(child);
+
+		err = clk_change_rate(child);
+		if (!ret)
+			ret = err;
 	}
 
 	/* handle the new child who might not be in core->children yet */
-	if (core->new_child)
-		clk_change_rate(core->new_child);
+	if (core->new_child) {
+		err = clk_change_rate(core->new_child);
+		if (!ret)
+			ret = err;
+	}
 
 	clk_pm_runtime_put(core);
+
+	return ret;
+
+abort:
+	clk_propagate_rate_change(core, ABORT_RATE_CHANGE);
+
+	return ret;
 }
 
 static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
@@ -2629,7 +2667,14 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 	}
 
 	/* change the rates */
-	clk_change_rate(top);
+	ret = clk_change_rate(top);
+
+	/*
+	 * A clock that refused to move sits below a parent this change may
+	 * have reprogrammed, so its rate is not the one cached anymore.
+	 */
+	if (ret)
+		__clk_recalc_rates(top, false, 0);
 
 err:
 	clk_pm_runtime_put(core);
@@ -2670,6 +2715,10 @@ static int clk_core_request_rate_nolock(struct clk_core *core,
  * Rate changes are accomplished via tree traversal that also recalculates the
  * rates for the clocks and fires off POST_RATE_CHANGE notifiers.
  *
+ * When the hardware refuses part of a rate change, the clocks it refused it
+ * for keep their parent and an error is returned, but the rest of the change
+ * is still applied: clk's parents and siblings may run at a new rate.
+ *
  * Returns 0 on success, -EERROR otherwise.
  */
 int clk_set_rate(struct clk *clk, unsigned long rate)
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 2f0a4b288264..26fe5ab4a876 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -156,6 +156,7 @@ struct clk_multiple_parent_ctx {
 	struct clk_dummy_context parents_ctx[2];
 	struct clk_hw hw;
 	u8 current_parent;
+	bool refuse_set_parent;
 };
 
 static int clk_multiple_parents_mux_set_parent(struct clk_hw *hw, u8 index)
@@ -166,6 +167,9 @@ static int clk_multiple_parents_mux_set_parent(struct clk_hw *hw, u8 index)
 	if (index >= clk_hw_get_num_parents(hw))
 		return -EINVAL;
 
+	if (ctx->refuse_set_parent)
+		return -EIO;
+
 	ctx->current_parent = index;
 
 	return 0;
@@ -2558,6 +2562,7 @@ struct clk_mux_notifier_ctx {
 	struct notifier_block clk_nb;
 	struct clk_mux_notifier_rate_change pre_rate_change;
 	struct clk_mux_notifier_rate_change post_rate_change;
+	bool rate_change_aborted;
 };
 
 #define NOTIFIER_TIMEOUT_MS 100
@@ -2584,6 +2589,9 @@ static int clk_mux_notifier_callback(struct notifier_block *nb,
 		wake_up_interruptible(&ctx->post_rate_change.wq);
 	}
 
+	if (action & ABORT_RATE_CHANGE)
+		ctx->rate_change_aborted = true;
+
 	return 0;
 }
 
@@ -2682,8 +2690,36 @@ static void clk_mux_notifier_set_parent_test(struct kunit *test)
 	clk_put(clk);
 }
 
+/*
+ * Test that clk_set_rate() reports a parent switch that the hardware refuses.
+ * The mux stays on its parent, and the notifier gets ABORT_RATE_CHANGE and no
+ * POST_RATE_CHANGE.
+ */
+static void clk_mux_notifier_set_rate_refused_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_hw *hw = &ctx->mux_ctx.hw;
+	int ret;
+
+	/* The mux must move to get this rate, but the hardware refuses */
+	ctx->mux_ctx.refuse_set_parent = true;
+	ret = clk_set_rate(ctx->clk, DUMMY_CLOCK_RATE_2);
+	KUNIT_EXPECT_EQ(test, ret, -EIO);
+
+	/* The framework and the hardware still have the first parent */
+	KUNIT_EXPECT_PTR_EQ(test, clk_hw_get_parent(hw),
+			    &ctx->mux_ctx.parents_ctx[0].hw);
+	KUNIT_EXPECT_EQ(test, ctx->mux_ctx.current_parent, 0);
+
+	/* The notifier gets the abort and no POST_RATE_CHANGE */
+	KUNIT_EXPECT_TRUE(test, ctx->pre_rate_change.done);
+	KUNIT_EXPECT_TRUE(test, ctx->rate_change_aborted);
+	KUNIT_EXPECT_FALSE(test, ctx->post_rate_change.done);
+}
+
 static struct kunit_case clk_mux_notifier_test_cases[] = {
 	KUNIT_CASE(clk_mux_notifier_set_parent_test),
+	KUNIT_CASE(clk_mux_notifier_set_rate_refused_test),
 	{}
 };
 

-- 
2.53.0


