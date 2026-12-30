Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15067606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 11:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zbkznxnt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gBZlGPg1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eXnwQvUt6gFBkPaMLIZTcmWg9Xfazv6hcXoZ8x9xtCw=; b=ZbkznxntlX7Dqd0V3z0xwzOWmW
	VCO3ujFu1/0Qsg2vAr4UNpacDQ5BhkHR5mUGmGMbZicc1kFkpy8sHwEk85d4tT9zMa6h68g1gK8Q7
	2ob98tl87tDQHrg4Wvfz0ZQAa2pGgXj+K/OVI8QPghDcxAyDCJ8l4srbP7vYS0ETbWVPeNZEOkTYz
	8g0bbq/nX1AZqVa8ZKQdeh1wjQvCnacxKZx7UCNXHi7fIhTXkw7niYit+ejm+NjPwshtFqmbWcJJn
	4477CZ3vYqMnb984ycBvfEHqFvKSTaAlrn+VpFR5zWxoxacsMYU8wLhcL3IQX4++ZLZSRd4keu2Du
	vuZh+JHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xis0P-00000005Wg3-3WhQ;
	Wed, 30 Dec 2026 11:38:09 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzZ-00000005W7q-2dVM
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 11:37:22 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso50847045e9.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 03:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630636; x=1799235436; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eXnwQvUt6gFBkPaMLIZTcmWg9Xfazv6hcXoZ8x9xtCw=;
        b=gBZlGPg1KOrFi+ZfSd4WSMCOGWt06oFUP73Lq59WBqj8jGza4k3cFB1HdyooHFqeMK
         nZ+2E1ch9u7eQfkvZB/4zndc8ZpYEbTp5tJNo66HmMTW2D+H4xeWnIDuCtIerNNY1quB
         yWG8M+tQBZawqe661OdCnYPR+Tu5TaHoXT5sH/quln2QJo93vjwE2m6KbeaTQGSZIf5v
         nQsNm5sP5LsYn3nKOjezNLUBxqK2d9IR69mvrfSv8Y3f16KOhaPfDcpMPdDdX4ZRfqtk
         3a9TjlutyA3xyeSXtu6dVpcPY6+li5XsDFE84aj8/p6CAcVx/wEM7UMPK4qynoe5zQab
         57+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630636; x=1799235436;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eXnwQvUt6gFBkPaMLIZTcmWg9Xfazv6hcXoZ8x9xtCw=;
        b=YDlpB6JXHUeyUvwK2v/PqpukEDiO3PPJYePLHu1QU0mKxiHa3LdkLzNZJQnRV0MTqD
         YEQyc4KGpeAlGGtLBnrSvc7TilkLY7PkuWJrkF9JPYrvH52mHxVGuhr4kMWZUkq3mNLF
         ZlvK3MgMCWe+WaOThknXIN5t3V48PkgiRWb34VV0w/pJR5/0420L2LUlTi6h/oRI0/oz
         N4pY6Usk3aT7mWUGVRhcIx0r8jV76/8yHj/sOoG0pOYSsu0XqJv+wuVoUFT71PH5MX7b
         HbELh2T+8CG8o4ttaRw/JPxV+gDI4BW3y3utchPUK8mWxD2gRZCxZZLXf2DHVhkQG1Um
         aPog==
X-Forwarded-Encrypted: i=1; AL+hErEo8rX7CtxDkG7K+onlEJPYzwhIllHp9Y47IMOv9/d5DlQI+P31Nk6PyyxhGY8rCR7UQ6zrVpRWaCXshm4CsjVn@lists.infradead.org
X-Gm-Message-State: AB4q+uHabWMqNNTfBbRglfPZrjmMaoZ4pXEsVTFjK/N5ckXAcnRIzc+d
	N1VdW6Y1z0KNOC1/pp7dG2/yqRnSJSCj0yB3xipGhrkjMVMLrc5ndtTLZ0GnpUF3jRE=
X-Gm-Gg: AZFdTZcgefNlET48vWYJHIh0Ie/leuAX9urha1/8bqscyX0dtKXV9v66ggZJjAUazIJ
	SJb2F6QK7IsyTWo0Jtk/bc5wyUUpeawFXNHhxq+Hb1xKddhiylQlcpBhno3SUdOwejCN78KH3mx
	UQLXEkMAeavFdjVe837CivsDZt5dEpg7m5VQDMdlqfhQER6K5/2z/2Yc1yeBTQgVAQZFdLea/wm
	P0ZGSXXsDIQ8EBLCXh5mFwzoMEDlWXCR7g6XMwDPZs2JfAxll5Y6ZSp03026ApSaqpggdZC6edV
	x76XBoXxny2AtkecM4RziRPmQNQrdaZJt8RMbOzhy2/v2Od0g4wjLQc/YDM5G0F1szJhG2BVQBv
	JkSdq2Zi/P6XLYvTnTUcC1eVqPujnqjgI+V3CWCCTAjLHmmG4TASs029Mm1s1fzSdUFGH03d/l8
	tyJSMoRqyCeueYq6DzmKr0jOqQJ+i45rTjtFVxxdodJ8LVLkSfMgb1UpB+fqS/fzeFYkKMWxOjm
	Z8z0zmg3sOlMmEJMjlYSiAMJg9Lv9xHVsPx80uePjaOF96FtgUuV6iQ+ySjNlKSLOJFLZ47LQZx
	OnSffsbNKtA8xCnImxNvpmqVu6LghlG0dYczSl9AxhsFSCXd8KyxZSLgLqtedaDbdJrn3yvvzRs
	2AU0QcRB6u3f+xXdoeVnGCAXxrORkQ7OllipJQpBIrYfgB91Wtv8br0J9MtUoIjCH42c0IYum
X-Received: by 2002:a05:600c:a47:b0:4bd:c30a:8d4b with SMTP id 5b1f17b1804b1-4bdcf8e4c44mr424302575e9.33.1798630635485;
        Wed, 30 Dec 2026 03:37:15 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm36901675e9.13.2026.12.30.03.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:15 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rockchip: rkcif: Guard the shared IRQ handler with runtime PM
Date: Wed, 30 Dec 2026 12:37:14 +0100
Message-ID: <20261230113714.1817191-1-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_033717_774132_209D36E1 
X-CRM114-Status: GOOD (  15.79  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On RK3566 the CIF shares its interrupt line with the VICAP IOMMU.
The handler can race with runtime suspend and access the CIF registers
without holding a runtime PM reference. Accessing an unclocked CIF
can hang the bus.

Take a runtime PM reference only if the device is already active.
This keeps the clocks on across both the DVP and MIPI handlers without
waking the CIF for another device's interrupt. Return IRQ_NONE if the
reference cannot be acquired.

Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
Tested on a BigTreeTech CB2 (RK3566) with a TC358743 bridge at
1280x720p60 using the media-next rkcif driver built against Linux 7.4
with local HDMI receiver and RGB888 capture changes.

With temporary counters at IRQ entry, one of 3343 calls observed
RPM_SUSPENDING and failed to acquire a reference. The other 3342
acquired a reference. The run included 30 start/stop cycles of eight
frames each. No call was observed in RPM_SUSPENDED.

I also repeated the test with the shared reset removed from runtime
suspend as proposed in [1]. All 3341 calls acquired a reference in
that run. Both runs completed. The counters establish an overlap with
suspend, but do not identify the cause of the earlier system hang.

[1] https://lore.kernel.org/linux-media/20261112183208.2688580-1-mehdi.djait@linux.intel.com/

This work was done with AI coding assistants: Claude Opus 5.6 and
GPT-6.3-Astra.

 drivers/media/platform/rockchip/rkcif/rkcif-dev.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-dev.c b/drivers/media/platform/rockchip/rkcif/rkcif-dev.c
index 2a57587..f98260c 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-dev.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-dev.c
@@ -171,14 +171,21 @@ static const struct v4l2_async_notifier_operations rkcif_notifier_ops = {
 
 static irqreturn_t rkcif_isr(int irq, void *ctx)
 {
+	struct device *dev = ctx;
 	irqreturn_t ret = IRQ_NONE;
 
+	/* The VICAP IOMMU can raise the shared IRQ while CIF is off. */
+	if (pm_runtime_get_if_active(dev) <= 0)
+		return IRQ_NONE;
+
 	if (rkcif_dvp_isr(irq, ctx) == IRQ_HANDLED)
 		ret = IRQ_HANDLED;
 
 	if (rkcif_mipi_isr(irq, ctx) == IRQ_HANDLED)
 		ret = IRQ_HANDLED;
 
+	pm_runtime_put(dev);
+
 	return ret;
 }
 

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa

