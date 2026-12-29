Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DEB606A682
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 01:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mvr0g5QB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUrWa5gm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=; b=Mvr0g5QBfoKsIe
	DqGkWa4OTgmx3xS6cHhuYR9ysy5/MlPX/WVpFu2uA3U2I1dy+lcuUrxZTLYFs8GG+S7Q61S7vbrTN
	h1tHwFtWM40ERAAD617r3tFgZzc2jph0IKhgZyZonLHKcLYS0kBOu7xUwRU5rPqtY+V/zywMB8nJt
	OeQ39rxBVaXbEN+F2E7ySLd14D2pGJZfTxYF2usHd3aURG1wdSSyTQQfndwJo4uMFzQq62cWMG0Q9
	nFXwg+RE0f+JCCdw3tQjTwTscu8z5DvuDXSFUasGxx3Rbg9EJWVqEKWnMM+lQuemdHKq0aarwle+n
	HEO6Vx6rZqKz8NgFaY+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLbU-00000003EDS-3Drf;
	Tue, 29 Dec 2026 01:02:16 +0000
Received: from mail-oo1-xc2f.google.com ([2607:f8b0:4864:20::c2f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLb6-00000003DuN-3m6O
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 01:01:54 +0000
Received: by mail-oo1-xc2f.google.com with SMTP id 006d021491bc7-7321702c4f9so3211059eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 17:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506112; x=1799110912; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=;
        b=fUrWa5gm3wc+zMwvqRqyvOIGnWoyHbwCykD4+afbp8tNzvvDT1O1pj+1381mU9RfAJ
         1QirmmbznzAlIkqB+A8bp0CbC9/yt+RSV7fdZvuMGP/qT4BEmwsxBmFlCYtHa2rON/5v
         GLaiZC7WubTsylYVHiWeFgv4j7C8KSLgTKBTxgztadXrMO98DxGc+lj7rDDkQQGRnXIR
         vSU9zbjU4kbrPboX1PJXJ4p0oY+7/9gFYiRb5k0lD+bzf9PUKq0XVI7N801xwBWYnOK0
         t8ehWPkcn9XB8Op2BqF3cW3iSzeEWtYL2EAmSG4hcmt4AitDiHx4RXCxGLO8fGSoAZxj
         UrzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506112; x=1799110912;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=;
        b=bRnSip2PvQi6lcc1m6lGB5AXkR3ArNG/6fuz2CcTMhw+ukkv+S7QRzzbyQuUa1b8jC
         YUwMEr/AhzYOc3FPGLrn42hLXyPMxpGYljac2uVqxApM9nafynq9qM+gWLVuWaqH9g2N
         pSMSKZziBk/8j0kCLnBtG5HGHbe6yaazK69aruS9X5Ro29SFOJr/lcssU51I3HXJnLrQ
         Jptbh+PCOjQg4uqmpLCmgMv0BaHOo7JDdAGe9XsPlakwrhfEQcEExijVC6HEtfgZ4uYJ
         1qQ+OHkwcNq6Y7+aaBuGOHM3Qo0fKsbE5OkiqfvsU4imfNsr0TzKynKEGBFkbdcZE64Q
         rmvQ==
X-Forwarded-Encrypted: i=1; AL+hErE3dmvSuVjk2Em9T67FSJWgV5xLxLRVnaL4sJu0l7RZzdU8FYD/3E+E1mUwDC4GgK0oJu4oaWI4wISFLBDPWMWV@lists.infradead.org
X-Gm-Message-State: AB4q+uGyMNXGf+llL6A3+dwPcCMixlHnvnr7jQMHh9VYYDZac1BoRnly
	a8mQkCyCrjWQC5THUrGu8VI1WvrR7ClG/tfy5F9zXUOMLWb50c6ZcAEWDL4nnA==
X-Gm-Gg: AZFdTZfdwvOb98lylEZ0YvigYkIEy/pdaZi2KehsEknHM3ut5sUA/Y6/ecrpP/gnF5z
	lwaDCdN9OBHPoUYfdRB0TDb3Ghz71QuwUK2kaovKQrTak4ltlsl7IGH7XyJ3OhbDoj2DI8fP5rM
	tcRJm3CDY3J2jmzuBkfsahoyz7z/Zf6NnyiBMHA311a4f1exoGVxoMLyEdquzU2Ma/6QYDt4jHj
	Hq/NI387CldBdOUDpQN78TwjanIFFDkBYfs4MWMmgtBTzFMJePd7kSx9PYN0pW40WpMJvT69CE9
	xW1sAwrtUZJEcRxEOMQzztZXIrAn8xL6SbtMWaLlzPdIxfcZJRiLgZxLJjubUlgZ1+zv3cDNDIJ
	d3BWDWKEj72zWRpabJV8crk4oBGZ+xuGLgWYkRFng3tK6tWQX97wdF+4wXwCDfn6hCHIUxH05Wx
	Nz337ucp/KZibHjUF4R9ykPKQqIu2yukSNEAGOBiuzun0eVMEsKCK8pl7dNTEedzetzApUCp3BQ
	QHJqRTrla8ZQlYJ8p4yNkQVBuLHYjsHnypnqoiptyXy9UQN4t1bcFoqc7Noyxv2JdV1CyxPAXJ3
	a7Iw5KprfRjpa4dcFsn4s2wPoBsf1lv0rkYobl/vykCIrmQr6nVpN64aWcCXVtt/LEu8ey9kf03
	z2F9CU5o+fIt1R8kOZ7ApGp6cbhzLhYgzbzjjO6G1YPFd2uuQeIJ5LBzgwNL7446LtJ/KM4hqHQ
	dBMsVa/pWwvfvG70dJJQJ5NqlKaIlumbzg/ZiD/7m0UWO3OT2+FDzJuWGi+H9YlkASb+hD/3rIB
	OG1vZdtJ/OV7M4SCEtFqxE9T0Q=
X-Received: by 2002:a05:6820:f012:b0:71e:6d0d:f9a3 with SMTP id 006d021491bc7-73ac319589dmr12554297eaf.12.1798506112117;
        Mon, 28 Dec 2026 17:01:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:22 -0700
Subject: [PATCH v6 15/25] i2c: rk3x: Restore dividers only for a prepared
 clock increase
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-15-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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
X-CRM114-CacheID: sfid-20261228_170152_991096_40B0E061 
X-CRM114-Status: GOOD (  20.34  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

Reject a zero input rate before calculating timings. Reserve each
validated change and track the input rate covered by the dividers.
Only a matching ABORT can undo an increase programmed in PRE.

If another notifier compensates for a faster parent, POST can report
the original input rate. Recalculate the dividers if the result differs
from the rate covered by PRE. Keep an enclosing change's dividers in
place across nested notifications.

Fixes: 249051f49907 ("i2c: rk3x: handle dynamic clock rate changes correctly")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Doug Anderson <dianders@chromium.org>
Cc: Max Schwarz <max.schwarz@online.de>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Cc: linux-rockchip@lists.infradead.org
---
 drivers/i2c/busses/i2c-rk3x.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3x.c
index 9ec3beced9f9..972378aa4ab1 100644
--- a/drivers/i2c/busses/i2c-rk3x.c
+++ b/drivers/i2c/busses/i2c-rk3x.c
@@ -179,6 +179,8 @@ struct rk3x_i2c_soc_data {
  * @clk: function clk for rk3399 or function & Bus clks for others
  * @pclk: Bus clk for rk3399
  * @clk_rate_nb: i2c clk rate change notify
+ * @clk_guard: clock change that reserved the divider settings
+ * @divider_rate: input rate covered by the dividers after PRE
  * @irq: irq number
  * @t: I2C known timing information
  * @lock: spinlock for the i2c bus
@@ -202,6 +204,8 @@ struct rk3x_i2c {
 	struct clk *clk;
 	struct clk *pclk;
 	struct notifier_block clk_rate_nb;
+	struct clk_notifier_guard clk_guard;
+	unsigned long divider_rate;
 	int irq;
 
 	/* Settings */
@@ -932,6 +936,9 @@ static int rk3x_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
+		if (!ndata->new_rate || clk_notifier_is_prepared(&i2c->clk_guard, ndata))
+			return NOTIFY_STOP;
+
 		/*
 		 * Try the calculation (but don't store the result) ahead of
 		 * time to see if we need to block the clock change.  Timings
@@ -941,19 +948,28 @@ static int rk3x_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 						&calc) != 0)
 			return NOTIFY_STOP;
 
-		/* scale up */
+		if (!clk_notifier_prepare(&i2c->clk_guard, ndata))
+			return NOTIFY_STOP;
+
+		i2c->divider_rate = max(ndata->old_rate, ndata->new_rate);
 		if (ndata->new_rate > ndata->old_rate)
 			rk3x_i2c_adapt_div(i2c, ndata->new_rate);
 
 		return NOTIFY_OK;
 	case POST_RATE_CHANGE:
-		/* scale down */
-		if (ndata->new_rate < ndata->old_rate)
+		if (clk_notifier_complete(&i2c->clk_guard, ndata)) {
+			if (ndata->new_rate == i2c->divider_rate)
+				return NOTIFY_OK;
+		} else if (clk_notifier_is_prepared(&i2c->clk_guard, ndata) ||
+			   ndata->new_rate >= ndata->old_rate) {
+			return NOTIFY_OK;
+		}
+		if (ndata->new_rate)
 			rk3x_i2c_adapt_div(i2c, ndata->new_rate);
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
+		if (clk_notifier_complete(&i2c->clk_guard, ndata) &&
+		    ndata->old_rate && i2c->divider_rate > ndata->old_rate)
 			rk3x_i2c_adapt_div(i2c, ndata->old_rate);
 		return NOTIFY_OK;
 	default:

-- 
2.53.0


