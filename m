Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB60D60A380A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 02:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IZxCmpMA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YcFL/J71
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=; b=IZxCmpMAS9X4Li
	H0uiPr+wceL7q96GqtRWhhhlcUrahpQ4+td6VLBZ1MDi5q38XNw3tSG/zI58GJsxmgr7mchtY2/yS
	1N4RY6+XYPauT9mXVZTpt3scblnI7DOKJzxwZrdS9aRmsHbFVQyC/aUoUsSDHuRl8hr9mBPmWsAER
	dhVUtr2ZyTmsimTIU5W4FFqtLcVF7HOSN2PicDej7rsOHwO4Kh1noYC6Ef2lFeBkpXtgXSmmsivfR
	6ccBr+sevvwI+tI8CZsO7ImyqCiB4XEixxTFwvqrACICc6f0XQxyUOLPW6vVjECPBJf8YLXnQo+6g
	GUp1qcOooLqK/DR9Blhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvdU-0000000613R-1u9C;
	Mon, 14 Dec 2026 02:17:56 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvdI-000000060tY-3UUq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 02:17:46 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-843b6f8e2c7so3166302a34.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 18:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214664; x=1797819464; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
        b=YcFL/J71L3gOSTvCxdCjJj2uWrVf8bd7f9Iw//uuKD3oWPaVa7jI1SWfFUlIqVbphO
         O0qlgRa3FyI0fDMsHmDvabY6jFKn9ew29OaQKkp1ONfNPHJDm/TwvsHzNCPo0RuHlIcX
         oRtGZ5XnPEgrPZFm3iaZSsc7QCO4h/QX5D3T+9Wohj8VptJOloSdgZklTRPLih4KDm6E
         yglKmEsuh+muEpsRga5FzpEwrwEPkDpyK6c53pxB3hqPPwU6UeEqmDpMlTzXt8tHyhX0
         2CeiJKxScVk5IBW+7UvG48kLoqVJjZsmSVnMd2zzKir8SyG7HEoWEIM+YWuwpR0aplEp
         PDjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214664; x=1797819464;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
        b=Rqq4cAx3reSvBmcaCmbvxPk/iMrBHA/H21JErLmdY6TX7yy5gzuDp8s1W+/Dcs/PQ6
         Jq4/kFcTkdGa8osRHFf9HtJb5pxNHyIikA8e6zZf0JltFBf30Gp2O4+CNqset+NKj++y
         CbYL4JYkYunwDJ/0up+Boxin0Le1GfAwTRs5+dNuGCmL4sYoUVgFwDO1Gwdv8R6fMKhG
         jewZvd5+ZfYpDClkSZ27IQOWe1S3hYd6qylhm7xY7btLlX89SaYkbzHlkyKxrayhi+W4
         r4E/XhkcpWAjz9Nxa5cR+NmVeBJeLSijdTAjb3Lt9dRGKW6iz8OEKHW90aU7HVOVDkPa
         7b+A==
X-Forwarded-Encrypted: i=1; AL+hErFGKvy34w7cxSSBB+xmtYaXk5DlK6RQnPz3IlfSQMy+x3NQbtP4uMZALS1wMQWj6hg8rwEpIRbbe8P8vwWs6s4i@lists.infradead.org
X-Gm-Message-State: APuU4Z+VcPMKNy8baj3KCRB8lyRYgsJiuuukDcmyye1DV75vvl30rE0e
	NFSiL3z0uVYbYbT96TkyD0HsmJpMvxDnJR+dHzBkfYKxYlBqm6K3/+Dv
X-Gm-Gg: AZFdTZcrqFsRls7DPd6tNV+XqIbYKFa2Ct/zlfp7ceFLCAd9NTG2Y9kofMkeQoQGH1d
	NFt3NPbZYN4wUYR2YCKfwbIDsgBLa+1tYgvPnEs3/0smbIQnqnTrTOimcCF1YvkZo9HDq6GxhIO
	8QgmtmVdrzUV3P6CKm9tdyheDOOaT297tCz2gZKPQn/SRm8+5o16pWO2eL8FafWeSOCTWa2wzI9
	0FZk6MsxZLvr1S3aNiUtGJjV13vV4w/ACQJnooRceYdpKWH99JRodldCROMshLaS4wF5waPDDUY
	s4yboyiUCdfZMTI8wXX121HFhEi5EvVEFkHKyMuw/u94NT9NoDE1O0IK5sFWqT6ZQYsR3t/wu0B
	ALN87LuNqwfJSIGqVt6+KO9+FSb+TPOAFJ50jXXPYxwCHfDarfi9BmlNSKYZpX478O+kLfusQv5
	90rpdfpUYWlqCEC5jEO3V5n/zAEi155Egtg7lTA8iGLg7WnVdbRtQIn0fGV7KChTpbivFvHdH//
	U/FZkSSdWISrFKB0p2+pWA9NsUORc2uHbCLQlRxqQKafV/ePpJWhPoQ3dfk6mugVcMofJ3XEwng
	F5DqWBBod1o6r9dcdwtATOU6RwL8KwrUIpeVMXMgZwfGbbdpea6eRvzwqr71Z6UOFgUSknE0zkJ
	rigs/KySCLNtURBs1l8tWYlcin33YfU+Z3RVHFggO/7WxQGUgnjSbeEm/ab0XJe9FxSadl3psMF
	HlkKjqLmDhqlQPq8WPiYZyPHA2H3inKqNOok8WX8q7KoSj3+ZPifPTTwzQG6CPUbYcFHoPvQLCr
	V4=
X-Received: by 2002:a05:6820:2016:b0:71b:7deb:6531 with SMTP id 006d021491bc7-71c623939famr5296834eaf.22.1797214663706;
        Sun, 13 Dec 2026 18:17:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:12 -0700
Subject: [PATCH v3 13/19] i2c: rk3x: Restore dividers only for a prepared
 clock increase
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-13-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Andi Shyti <andi.shyti@kernel.org>, Wolfram Sang <wsa@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Doug Anderson <dianders@chromium.org>, 
 Max Schwarz <max.schwarz@online.de>, linux-arm-kernel@lists.infradead.org, 
 linux-i2c@vger.kernel.org, linux-rockchip@lists.infradead.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_181744_933066_13209DA9 
X-CRM114-Status: GOOD (  17.63  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a clock rate increase is vetoed before the controller programs
its dividers, ABORT still enables the peripheral clock and rewrites
the tuning and divider registers. An earlier notifier may have vetoed
the change, or this driver may have rejected the proposed timings.

Record the change only after validating the timings and before
programming the new dividers. Restore the old settings only for its
matching ABORT. Keep an enclosing change's dividers in place across
nested notifications.

Fixes: 249051f49907 ("i2c: rk3x: handle dynamic clock rate changes correctly")
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Doug Anderson <dianders@chromium.org>
Cc: Max Schwarz <max.schwarz@online.de>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Cc: linux-rockchip@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/i2c/busses/i2c-rk3x.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3x.c
index 9ec3beced9f9..7adeba691168 100644
--- a/drivers/i2c/busses/i2c-rk3x.c
+++ b/drivers/i2c/busses/i2c-rk3x.c
@@ -179,6 +179,7 @@ struct rk3x_i2c_soc_data {
  * @clk: function clk for rk3399 or function & Bus clks for others
  * @pclk: Bus clk for rk3399
  * @clk_rate_nb: i2c clk rate change notify
+ * @clk_guard: clock change that installed temporary dividers
  * @irq: irq number
  * @t: I2C known timing information
  * @lock: spinlock for the i2c bus
@@ -202,6 +203,7 @@ struct rk3x_i2c {
 	struct clk *clk;
 	struct clk *pclk;
 	struct notifier_block clk_rate_nb;
+	struct clk_notifier_guard clk_guard;
 	int irq;
 
 	/* Settings */
@@ -932,6 +934,9 @@ static int rk3x_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
+		if (clk_notifier_is_prepared(&i2c->clk_guard, ndata))
+			return NOTIFY_STOP;
+
 		/*
 		 * Try the calculation (but don't store the result) ahead of
 		 * time to see if we need to block the clock change.  Timings
@@ -942,18 +947,24 @@ static int rk3x_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 			return NOTIFY_STOP;
 
 		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
+		if (ndata->new_rate > ndata->old_rate) {
+			if (!clk_notifier_prepare(&i2c->clk_guard, ndata))
+				return NOTIFY_STOP;
 			rk3x_i2c_adapt_div(i2c, ndata->new_rate);
+		}
 
 		return NOTIFY_OK;
 	case POST_RATE_CHANGE:
+		clk_notifier_complete(&i2c->clk_guard, ndata);
+		if (clk_notifier_is_prepared(&i2c->clk_guard, ndata))
+			return NOTIFY_OK;
+
 		/* scale down */
 		if (ndata->new_rate < ndata->old_rate)
 			rk3x_i2c_adapt_div(i2c, ndata->new_rate);
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
+		if (clk_notifier_complete(&i2c->clk_guard, ndata))
 			rk3x_i2c_adapt_div(i2c, ndata->old_rate);
 		return NOTIFY_OK;
 	default:

-- 
2.53.0


