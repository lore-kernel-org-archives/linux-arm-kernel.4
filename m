Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FFB606A683
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 00:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ht9Oc6l9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TLFJIY7Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=; b=Ht9Oc6l9PgLhN1
	u1os1/JqSc8Ro3OEeU5M9p6MKES1toQMhIBS/qo8Pgf3DQ3YcwPPVgRxp9sxWksLXoWNFf3oILi2S
	veAwQGJtRnVh0u8CvERWns0vpZ+TaaILSZUKMepyo+YNDc9qhWXxpzLx5jB4BOvDdqO2cw9/5C/ec
	S9dLZPKFOmG9zRB2jlRVFzzHWIB71exQ8MMV8+IZIbqYhtu6MOoPnOgrxrLW4WBgYJPgIAhU2PtNj
	dBqNumRPq9DYZOu4AHq0e1ZaPH6V3yzeEx5M1Mv8Hm2a16rW9U0wUTnMbJ7hk1eJzQzrT7yfF8jBC
	PkqdRAwMQw9oS3QhCE+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4RU-00000006iab-0N9f;
	Thu, 31 Dec 2026 00:54:56 +0000
Received: from mail-oi1-x22d.google.com ([2607:f8b0:4864:20::22d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4Qv-00000006i9d-0CFY
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 00:54:22 +0000
Received: by mail-oi1-x22d.google.com with SMTP id 5614622812f47-585faccec3dso4480944b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 16:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678460; x=1799283260; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=;
        b=TLFJIY7QYNTMtKQOcmedTo92jJX4wgrp67lWNQtvry6GPiN8n3+GIpr8UcTUqpqv9r
         QaA2OH4brSkEFOXVlA/NrtrDYpvRB55wmsssK5ogc3lA9REBW02KLeWiL6w9MTwUDAIu
         5uuXysUh6xR3eQXYNQx6OAOjflhSBdhejYNcbiMdyk6pX9ttOv0TZDLlIStlzr3k9jW2
         NGehpowVoTQhB0z+GBoR05kWvlYTsqjWDA0CBmTBBKTPAlHOWX6myLtQAs65lHo8oSJS
         fC6UmAaxaXGhXpo6vSzXEEYKz9/Lwd9eXe2GCwhUh/kjcLp3QpMmWh1YQHihMSH1pL6p
         jORA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678460; x=1799283260;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YURPeo2G/jv6S3bOB4vCGyLfiEEtqd47JZ5WFKidfEI=;
        b=Tfs7GUR7Qc0Yl7kqlCTUEgUWwupVfGEE1OXIZ6Wn5I6+mIxGSTs2WJE3HfVQA5+3YP
         BnmRg97erb2YsrGNPip0XHS7z/vFKhtJN+uYXp3P0J9NSAHGq8J33EFcKH8kV7L0QJJn
         FHgCL3vmxA9xlMcPgkWrYTIVSZjQV8xseNKXX7BFAdayqS1nuOXzDE7y1DYdsIRdla+Y
         XOQ5txTr1JiJcUY9FpRE4T3qcKzstcpuLhxdDC5um7kSt8WS1Qe+HdarplR8cmcTf6Fd
         lYV0p6uEnN/c36HpanFXVNuR9/T8N5xJ983EAi8IgenRyXgT/nB8aGD6lXkkTPtxeDCN
         YNDQ==
X-Forwarded-Encrypted: i=1; AL+hErHiRc/sOuhuNp7Y2tA3f9F0Dsz4NP1w5U6cXDaZViJ6T5Ys3qJdi05zyJnDAaUHBQg8IfXCJYdCqvrZiJdAE+bD@lists.infradead.org
X-Gm-Message-State: AB4q+uEaFGfdKtqhLzWBSYKdQZeJYV0GnT4KYr8MFeJr7LlQ4gRzNioN
	J0mGn3ncAMvrg6hxbzVdQ6aTMXVW7MANI+bJ7rWK76lHCMthyyob01RwtICXwQ==
X-Gm-Gg: AZFdTZdW9+VqdR3bQeNkvBuNA5QUr8SxwRso8EtLHOJFWV89Ryh9iIzkNivIDMbdi2B
	Lj04bvo5YWDpqbp9hMq5viFI40E3CzDTmB1n/aQ9dvuc2HaK+9Xo58oWSDMv/sC3Z9WM0rwBd2s
	4x5BorLYV4zuCXVJa891P520NxO47iMWo6ESA0wyM0mVm+s1gllG7NcYKl8t9QxmGPGrqWqhrKs
	Htg5HIQyWfbVSULLaA83e3jdc/THeqZKW/sYvL05YC/lqWvou1lRwxo+BX1+IB+H4wWY9sVJiWW
	sKfpMDDb8EH8eQKFrySnX2qMkHfI2BTooaccybfECnZgivdWCD3vfmTAYeebq1zt3c/7XfmMUq0
	fyh3uDKAiC3fhCJgXiA0HAfzjG1pTadub8SsUscR3OeEriGTeYb92YECI1bfC5qsFSzdyesaOub
	r2o2/ake9Co/RdJg2+AehJm+7b8vKzTcLzWIZ3naYO/ll+adhpdShl8IiwJ1dXGgtjLvRwkdnM9
	YZybbBHTGGoNe9/g6PttWlexPxoTWxH0sog3WLt1PoLpxpaMXPQzrlmFUy0idwnaTFsQiajh3+U
	LCRyqR9eHgUCGllvmBxEmoTG89yZi6iuPgt5QGpYxDU0EV7LEoz1G5MNQ5sIXvmjo7vMHC7ss13
	TQuOcUCvdTxmye/zO0CsU7WEiIAuEJ5Z0hgfK29XOaFcL2Z2aDa2QjWO43zgZ+tiuVRcCLEhhF+
	/SIqv++S6rV+gS004HcdiC8PLrDkTBJMRW8+IV/TbkGvnR176HfLvrNK471a5vESm/0cH3yjIdK
	EI=
X-Received: by 2002:a05:6809:22d3:20b0:58b:eb53:cb79 with SMTP id 5614622812f47-58beb53d310mr12461324b6e.66.1798678460277;
        Wed, 30 Dec 2026 16:54:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:42 -0700
Subject: [PATCH v7 15/25] i2c: rk3x: Restore dividers only for a prepared
 clock increase
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-15-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
X-CRM114-CacheID: sfid-20261230_165421_379552_519E357C 
X-CRM114-Status: GOOD (  19.78  )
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


