Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B05606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 22:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eb9+aWLG;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nhYpiCNk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ib6/dh/iPq52dFV4QxqlEY+6Yc08eQQ8eU6kq4P9FPA=; b=eb9+aWLG8KBRjy
	jNHByWtdXaYb63PisC+NpOQwNp84JkYampLhTgmXdnP68h5RWPQe2pxN71AuWyPhcjKv2qQbrsa14
	u3olzCIiTd0ru1Y7ZTcrPzuAdchnsiw6tJ8S6l2S7A/CZpNA7RKP/zNDdDKK83VFYa4uVYMhkqGqI
	NcGl7HjTsyJr2iqL38Je7tFgbPtp9rXYpwAZg6FLK6OQnwOR57e64ciGv4wmw1/ZQGqhbHocNKnU1
	2BNahA5kKyOfFD0R+Z/6a6gEJ4lA5LkdYsRSXyWykn3Gsb1eBO9snmtYDBfr3F5CBv4kT++Rrty4S
	KiB3UJQWj3RBJjpb3zhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2DO-00000006WLV-0yVd;
	Wed, 30 Dec 2026 22:32:14 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2CK-00000006V02-3YXR
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 22:31:11 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so2477942f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 14:31:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669867; x=1799274667; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ib6/dh/iPq52dFV4QxqlEY+6Yc08eQQ8eU6kq4P9FPA=;
        b=nhYpiCNkQMrAnLHd5Fj2i4l+bUJhMjxhCni2yVdGAersW+iLM98W5263yIlrCZubYj
         IKlTBQs11oZTmgo+lC4xmxhhAr1wXCOuFezx2YNGZK9oT0Nzoipfe2pTACRBVnZ/bYHy
         zISACBnSaGbctY7Om//orTnYP00iJfcKuEomZEuhi6V2E6HCp4UklCSBYzHdYAEE+aEs
         UQz30RrGUeCU5O7EAH0M0z2kXbSOZv9tLx858pbDw+90+fTnP6wvJuVRp2HrDstni/YS
         /D3MbpDrBf73bno8FNpJTTBqe6OJYxQvlkCpOXShJgL8+lmz/HJAZisr3AtBwabZSyMX
         eArA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669867; x=1799274667;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ib6/dh/iPq52dFV4QxqlEY+6Yc08eQQ8eU6kq4P9FPA=;
        b=QpmPDdcbphw04zxD+P/Y9Z+MnE+r1NNN1+w/xeinlmtS6PFClcDE8/w1RYJhasi27A
         BQVRMdfYIqjW1uOhRQ+tQX7hQy5WdJ+9LD61sfLnYoLyNFcr+U0P2IvgAp6giQSN9Uq/
         qUkmsLiN5xw5XP1CqfQZmWirH80OyUvy3a08HIPM5cwqsbyAeUGNuHma7QHFvEBKFfAu
         0oqNgBpTn3s9BjN30+cWp3x89M1sutgEV7VrJ07sb/VSbNvQXQKr5iLobhleHa2Tztdi
         9SBcyKx28G8ymiJbPb5oghZMzqIh7TV+ayDuyTqnRqqTmI4G6ShT5VXeke+1BNsl+0ba
         FWWA==
X-Forwarded-Encrypted: i=1; AL+hErGvMJbRuQL+1xktT2nctNflyDHPcBfwS91wXturjR8Tx63xQna374ZtC9FIEH2hfLYx9g3kDimzWm5MoWgIuPLU@lists.infradead.org
X-Gm-Message-State: AB4q+uFPY9E+UwN5jzeGrUl5BifJO6M6kJEwzJjUOxDTqUtfSN/YhTMv
	f4fSDZ8E3Uqwl2cLm+eoLOwYHyLWSqzEmFm/C7o/SHFLXjjvwgyHEEZjpseIeZ6IBcY=
X-Gm-Gg: AZFdTZcMRoBopnVoM+HnmWaG8Ww/XuhjjDZcXXvon6O9sj7STmOJWH8kHLx2ph+P6cI
	Nz939KinAld7UTY5s3gE7DJzHRtoFO01hnx/17w/ySKGMdRvnu62njm+h3HHoC9jlCSOIJPOH2a
	vvviio1o7+T+gQHR+WOFsnOlHt9n3vjY5QfSTSxwljLkCbsF/3ay08oRbYuFMSGfMXt5OPx8bKR
	DzxjXuKWXzwzuPCd3ln0wqv2s4akWF4EHXUpenxusCHXAg+ife79bY0tS6O2xOYmhaiFuo42lj1
	n9fc5MOLnsWwmrSCKWjcDzwP5JHMMkHZpF0uZtyQpJtdiR1kqCHRRqWmkiGWcJ0LjmQfMEvTQXH
	Nlh2xnNBo1SsTFgxJrJ09cFM7pqdoMPGyYnNloKjfLLW3wFTnpFZ3FeJEvBvTEsrgdfWy5xRtGK
	HAIsLSVvuGANLSfInMYf6xq5Na9lOHUwxkM4P19J/FYE0IUwnDjIF6nVkBMf0XJRCb8+mNNDVKV
	GCGR5cU+rsdvqPpnML3qhj+lQyEbjxrquWXjZKhiTXYmxieWAtojnksxZDEd7OLgKuWOeuR4S4K
	SwgM+PzqdbNqfp59o4pXckiU0L/unxH+FYR6ixcxyatecrycCVzrZoqBu2vlQ1Xh1nJVlA==
X-Received: by 2002:a05:6000:4283:b0:4ef:dfb5:d641 with SMTP id ffacd0b85a97d-4effb79715emr41995439f8f.4.1798669867143;
        Wed, 30 Dec 2026 14:31:07 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm20249956f8f.22.2026.12.30.14.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:06 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:43 +0100
Subject: [PATCH v2 08/15] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-clk-ccf-range-fixups-v2-8-bfa55375deb0@baylibre.com>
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
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3650; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=V9IUkH7bJBReHThLFG8aWrzrzlh4mQ32kpY4ZzDErBE=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZIxh++ETjy568gMG8lT716kecjkbdpYpSNp/lcre
 2WxfXZIRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACayeAXD/7BLh3/f4Zddd4BJ
 eP733DpBBn05bYMk7xd9N6YFvijYkszI8NC/YF7QwlBz0ZRpE+pi3y7W7ngUnLOtUesbvxBDp2I
 DMwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143109_942300_2E7D1B3C 
X-CRM114-Status: GOOD (  18.63  )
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

clk_change_rate() has its own copy of the parent switch sequence of
__clk_set_parent(). This copy has no error handling. If the hardware
refuses the switch, the framework continues as if the clock has the new
parent.

Use __clk_set_parent() in clk_change_rate(). When the clock has
set_rate_and_parent(), __clk_set_parent() can now program the rate
together with the parent.

If the hardware refuses the switch, the clock tree now keeps the old
parent, as the hardware does. clk_change_rate() still does not report
the error.

Fixes: 3fa2252b7a78 ("clk: Add set_rate_and_parent() op")
Cc: <stable+noautosel@kernel.org> # incomplete without the error report that follows
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 34 +++++++++++++++++-----------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 5f1c2a8ca3dd..4a854d00e8c4 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2235,8 +2235,16 @@ static void __clk_set_parent_after(struct clk_core *core,
 	}
 }
 
+/*
+ * Switch a clock to a new parent. If the hardware refuses, put the tree
+ * back on the old parent.
+ *
+ * If rate_change is true, the switch is part of a rate change and
+ * core->new_rate is valid. The clock then gets its new rate together with
+ * its new parent if it has set_rate_and_parent().
+ */
 static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
-			    u8 p_index)
+			    u8 p_index, bool rate_change)
 {
 	unsigned long flags;
 	int ret = 0;
@@ -2247,7 +2255,10 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
 	trace_clk_set_parent(core, parent);
 
 	/* change clock input source */
-	if (parent && core->ops->set_parent)
+	if (parent && rate_change && core->ops->set_rate_and_parent)
+		ret = core->ops->set_rate_and_parent(core->hw, core->new_rate,
+						     parent->rate, p_index);
+	else if (parent && core->ops->set_parent)
 		ret = core->ops->set_parent(core->hw, p_index);
 
 	trace_clk_set_parent_complete(core, parent);
@@ -2484,7 +2495,6 @@ static void clk_change_rate(struct clk_core *core)
 	unsigned long old_rate;
 	unsigned long best_parent_rate = 0;
 	bool skip_set_rate = false;
-	struct clk_core *old_parent;
 	struct clk_core *parent = NULL;
 
 	old_rate = core->rate;
@@ -2506,20 +2516,10 @@ static void clk_change_rate(struct clk_core *core)
 	}
 
 	if (core->new_parent && core->new_parent != core->parent) {
-		old_parent = __clk_set_parent_before(core, core->new_parent);
-		trace_clk_set_parent(core, core->new_parent);
-
-		if (core->ops->set_rate_and_parent) {
+		__clk_set_parent(core, core->new_parent, core->new_parent_index,
+				 true);
+		if (core->ops->set_rate_and_parent)
 			skip_set_rate = true;
-			core->ops->set_rate_and_parent(core->hw, core->new_rate,
-					best_parent_rate,
-					core->new_parent_index);
-		} else if (core->ops->set_parent) {
-			core->ops->set_parent(core->hw, core->new_parent_index);
-		}
-
-		trace_clk_set_parent_complete(core, core->new_parent);
-		__clk_set_parent_after(core, core->new_parent, old_parent);
 	}
 
 	if (core->flags & CLK_OPS_PARENT_ENABLE)
@@ -3053,7 +3053,7 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 		goto runtime_put;
 
 	/* do the re-parent */
-	ret = __clk_set_parent(core, parent, p_index);
+	ret = __clk_set_parent(core, parent, p_index, false);
 
 	/* propagate rate an accuracy recalculation accordingly */
 	if (ret) {

-- 
2.53.0


