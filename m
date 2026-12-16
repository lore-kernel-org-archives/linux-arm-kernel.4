Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E749C606A69A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 01:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4vhmfKOa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wFQyfjSr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=; b=4vhmfKOaEJD5QT
	5pYnX4YAB1V3ghXpgPzHFNQy9eRWBoHGazlUSfG/HM4mfwOB0smKb/KcEE6vMfXmWhOD1c5t4K1Pv
	Dpn6R7KZyYIu3DE7wYUwoBEKQoMbb4tSQNAQfcIl7wAsE1ufhRZc+8Hhxa5hiS9s8ivrnHGbc3EXe
	+hliS75WFZAOlmwyjZggOHKMF4m0qEm57it5OnJ6KLccdg3LFxUKMbSqEyFlMVCV11nSHE0Qyao9y
	6wqLHt7gElhjg1T1lUdVfHyp2d9hUPgbetdWzIyuWmPzmfGNqP6g8PvEh4Fjv2st1DgVowiqV2N2R
	hqUPUVrCKYGhs9pxt6kA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddZl-0000000C1O0-3A5e;
	Wed, 16 Dec 2026 01:13:01 +0000
Received: from mail-oi1-x22f.google.com ([2607:f8b0:4864:20::22f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddZb-0000000C1Fd-44dx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 01:12:53 +0000
Received: by mail-oi1-x22f.google.com with SMTP id 5614622812f47-4a451915d8aso825994b6e.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 17:12:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383571; x=1797988371; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
        b=wFQyfjSrexFYXvp0B/857+zMcgpHZQkofSEVPhDnDnsDRcN+3TZEVfLx2w5N9Fyw+D
         f+H9aUPDHddJVcLOqkMKuXcnisEoL17Tt5hbVvbH4oWQWqcdQqSUCmjvhOtZH0Drk+wx
         cYnkCCD027fE27s7yE3Y4eNTiblLCChsEEWq7YT0CUUmkAiWiFjd1XwwFm2booW0+AZW
         QPO5lZcwUoxl3CKJ4S2oiMJON79EdOpL+XgFXIT0J6VGGTQ1SSfMF8d+3qn6auIMpqlq
         qup76R0tdPtkefRzn1tgyXoh7AZd6jSzIlthSPfHOnucKiTVvSFwOnkHF1JKqzoaH73B
         8aXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383571; x=1797988371;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wh1O87Q53nPXjgubz1lPAZOoqRS+nUPBxgZ3ioOR5Y=;
        b=n5VGoZWD2H+utT9J2MtVMKHYPxiQhLr/AnfpvykgqA+pf1YBsoapxPVVgYvtzVHNIE
         b0sGFGh7p7meHlhRFluuPAgsCiGgV9kDYkthXR9hMx3z18QHU2hsSxAmRIEht/vbbTnU
         GJVaRr1+1lDn6gzsJB3w91lJN1DhLyoVxbIhl5C6ZmWLN0rTd//SLR+cwY19lzgZcSZo
         rPUuguLrbX+mbxcH8HGxBj8+JmO8Tc9NPf4RJmCZRAFJq7zl7F511QqNwJoXr1+J/zeG
         MruJC6/vB/1mIR+lxSpBtOELyqO3dOloQWR8OKOPExXRoXkEjX7QZANCM6Qo9Z93+9Es
         ZRKw==
X-Forwarded-Encrypted: i=1; AL+hErFjqbgBeyG2QcIOVY54A9it/cb6cNQDtY/WqkSc5/i84EWTYsYNkHN27OdrRXjNUB5xp01jdnDCLpNy+H3sRxcU@lists.infradead.org
X-Gm-Message-State: AB4q+uFVEUaZyYoVKcDxcBDHG+Lzo6Chwtv6XIGZT3yhEdmbmY8ZMGT4
	tloGK+etGBPVW9mMwq+dutGXPFfWKs9++vw5RngmmJtyNE5a7C2Dnu3i
X-Gm-Gg: AZFdTZfnlsPxfPMUondXicy+qdZADL7HOwMlOKO+pPswoULKy6VLJPf27z9gtxlCNW4
	aTAkzdf/YUKQ37EAgOKqCvVZxqePGb0rPI4CSUNp2bav0lqPwRDDtNpNxOPdtOHEVUtWQOwI1A9
	x1IuVxURFT8DMrXnekSlmVrR6fbDn/1dj404A4jx30UmVWhUs7XCT9l7U9QZJAmqD0VgFdrPCyI
	8xsVVsZWxFDHFSklTquHDqgjEmZbs2ZFHHJqsaRs+nHhkCp8djmfM352/EB/nrFAlZ+mSduIVPQ
	GImGhmM9eonvlX7Df8kwQlUa9tgrJNA5uoa7K+BwTNfdxEz3CFd/fnwI13l5br/VaAFYd9EhLSN
	a8QL7//0JWJGcqzsNLu1WUtFxe3A/kgQuGXVhhIeQr3aJasf+OTvg56iThBtkScazhBOTaa9GgO
	xC81nItLfdrIo18Yh4M01erln3Md38PWcuiBq4bM/V5WEspPbB+vj/yBVooA/gGEnx/mbsFyydR
	QgGrXcZR8tGjUzLygw3lRrpZsHtjq+OLpBnfetpzsOSTHi65juECyPdOn5blRZ3vj1YWraiZxQY
	xld0oX5+sTgyL8n964tnSpJhyPOYqIqdV4DxethD4s1GuFZKF2KLo1wZHNmzDpAVoa68EU7K5bp
	U7F/bEe1Trx9CI6kV+cp4Ly8J/5arWiHmdOYZELY/dNQ9hS243pwtRedDnxK/1N+iNRb14C09gi
	k/C6N9fHWDHci8w18AaKWOSgtE3NZJf2Q3UCVZYXyoNjAYodl/LtTDhSlXVPlouZIPE6OlwbBhB
	KX3
X-Received: by 2002:a05:6808:518a:b0:580:5039:81da with SMTP id 5614622812f47-5824260c053mr553249b6e.13.1797383570912;
        Tue, 15 Dec 2026 17:12:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:24 -0700
Subject: [PATCH v4 13/20] i2c: rk3x: Restore dividers only for a prepared
 clock increase
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-13-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_171252_045162_5CABA5B2 
X-CRM114-Status: GOOD (  18.11  )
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


