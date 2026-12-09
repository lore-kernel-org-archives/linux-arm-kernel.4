Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA033606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 02:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qlBoIIBs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TO01IGnl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Lp8S/7AAEn//zr9/EXv4nd1NBE8uVjCmH4mRTMZN9wY=; b=qlBoIIBs4ZgnC5ZqBkum0oX+GR
	mpTaOlLWWLdSRDhsn9aUapplMAljsYO6QHBFy0PTDrtaPlBnLEJyBBPUw5Cxfhzk1+ebsTd0P1m2b
	a7H1+D0iyqI4lM2Z41sb5+CGKot+MRHsDzkhaiXAmRsCpRm/eTGoCMK4ygA+UHDqokq88iKjk8nmS
	IvQl+DCrqb1LVyq8cm7kSkWEhVggueE6yggaucAow3vGKqen/Jo0/bcFpxoM7OfgVljeLkHFu/yeb
	eqkJzAFtj0OBOJd9KMqkoMb+wzRJ5tZzl1GrOSO+igap/X058gf3bKj+sZzGsbZzRBhxeZRtkmmDR
	0VFVeYwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7lq-0000000Al4Y-3ENE;
	Wed, 09 Dec 2026 02:51:06 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7lk-0000000Al3l-1O6o
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 02:51:02 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f0458cc9easo4823885ad.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 18:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784659; x=1797389459; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lp8S/7AAEn//zr9/EXv4nd1NBE8uVjCmH4mRTMZN9wY=;
        b=TO01IGnlybp0rFBDG8seLZCnDGFQuwpXOX1wX5xHBkOshek3hbtMri2G1LhrTBEj8Z
         yHPwl4U2IorL3M5BWsYiRfgxER88vrsA8Hbu8u64j26lYGXlLkONRoPBeuRp0OUwG+tp
         8lKaHS4SEfxTrsdD6GSVNTI8ti2tSO9ObkuW7E/HmwnCIK0/+lTVb1lLGINceK+4lPC0
         33ZUfI3uEW/Fqgwt/X+xDOL2FuaBmiquEF0maqozHvNCjI4VR87nOTCyLqVe1/eqYTkz
         vCJFfx96tG7mPGpGKSVlww+y2Tq0Z4pKpElbWEp+rskRdTD+JIrztM/Bqh6LU1ybWeEr
         okFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784659; x=1797389459;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lp8S/7AAEn//zr9/EXv4nd1NBE8uVjCmH4mRTMZN9wY=;
        b=yVWdPlXjUoskm2cGnSxMs6b3YhamDfq9cvcIRHBpjLYPXtqi3b1REsfbeun0N8zX71
         +zSiOM5Po/gpx1Ts1oA2lEpXDji6j1yMVnRldkAJcixW3V7IkMyohLVKTK6W4VcbNdmn
         rB5jnFtkw3hW9T6pNkMlRnwqd3/NkmKc9ejbex1N6Z3w7v84gWmJdLBvYMYoUgDmvkmM
         0DxhOcVEZi7jPwvZDIYIqOp6fiYPNnF8HHfSGUbB1OEzXN6jJqq/SXr2EnJ2OzmzYGdB
         Jm4tecW9GZAN9ojDkB+tJlmXFEjJpVvGE7oW7Ugq2X9adl9512G1ts4f2ttOPcCytyRy
         1DAw==
X-Forwarded-Encrypted: i=1; AL+hErF7Zx7Hpj88AqfA0a35tbzVj7geasxyCAT2WhSRHcmkY0RFjfHyCHDTocfYFyVIjncw0b+Ut6qLuyg/W5ZSyW04@lists.infradead.org
X-Gm-Message-State: AB4q+uHlAgpH0Rkk/4ekiAgR4K638QiHoCkrZ1c5SQDsIH6OLR6zQKzd
	5tDDKedyl3EWozDTBv5otphREAOQyVe9iHH+ZAFR+ePvj/VmBkpBEOJx
X-Gm-Gg: AZFdTZc7EPvduMzFt6zruqWcugXDs3VOXDxAvVt8QhpTTzeF7v816xGAMxYtYo+yokV
	VqPoTyAiFO0PxbRgsUQAUilxp1wXCjIVlcAH51G954VDCqHfno/J3+hGy4w/CFvHCFo/7Ef5jFK
	koCkXydT1rWRruK5c/wGascf5sOsZBeFEELlJJrkOSHYa9F6TFeKQ9mVYTk2DMLnwab1hvdMcH6
	RIV5jpJc85xXet1nNuNcWzZNrY3LdPM7jLao8DS0prVB2UH/WdU1Gxb4ptlfSt//pdNAr5q0FSV
	TUwkDnx9P2WUHLGh5wy5BYujmwpttAj+HHO4y9rByj0ugGn1cyHOrhtWR4/LGicaROcx/4lB2Td
	WOS2BSbfioUzHn/ZfktjMUlc9pbVvGaN8jVdoUhpfcaLjIKqQ07zmmyxCK56kX2rpr6/hYbaL44
	VpPYhSbwK9K4oSwqLdPFacSrWZCCJyjGVsisZ0u8K314ddU1YEwcQJpp84x0jGJdi3r7IM1xt+t
	bMoOdtYXkbHdcXKv0obqDApSLPRoq9LdZpGfmquzTpN8yvRHHd/AFTkzxeeSWxI9PkTwJpVdfpQ
	YbFqpCim4qT/2QANnKNnd68eKeU4yfwrJ0mZYRu0
X-Received: by 2002:a17:90b:5383:b0:3b5:3606:510d with SMTP id 98e67ed59e1d1-3b86f0ef678mr1770353a91.4.1796784658815;
        Tue, 08 Dec 2026 18:50:58 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.160.121])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b870ade415sm1541566a91.14.2026.12.08.18.50.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:50:58 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Liu Ying <victor.liu@nxp.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH] drm/imx/dc: use raw spinlock for interrupt regmap
Date: Wed,  9 Dec 2026 10:50:46 +0800
Message-ID: <20261209025046.221514-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_185100_369354_37CFC600 
X-CRM114-Status: UNSURE (   9.61  )
X-CRM114-Notice: Please train this message.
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

dc_ic_irq_handler() is installed as a chained interrupt handler with
irq_set_chained_handler_and_data(). Chained handlers run in hardirq
context. It reads interrupt status and enable registers through a
fast_io regmap.

Regmap implements fast_io with spinlock_t by default. On PREEMPT_RT,
spinlock_t is sleeping, so regmap_read() can sleep in this atomic
context.

Set .use_raw_spinlock so regmap uses a raw spinlock. The protected
accesses are MMIO register reads and are atomic-safe. Behavior is
unchanged without PREEMPT_RT.

Fixes: 37571feb6c08 ("drm/imx: Add i.MX8qxp Display Controller interrupt controller")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/gpu/drm/imx/dc/dc-ic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/imx/dc/dc-ic.c b/drivers/gpu/drm/imx/dc/dc-ic.c
index 64f058a466e4..5357eed4cf3d 100644
--- a/drivers/gpu/drm/imx/dc/dc-ic.c
+++ b/drivers/gpu/drm/imx/dc/dc-ic.c
@@ -79,6 +79,7 @@ static const struct regmap_config dc_ic_regmap_config = {
 	.reg_stride = 4,
 	.val_bits = 32,
 	.fast_io = true,
+	.use_raw_spinlock = true,
 	.wr_table = &dc_ic_regmap_write_table,
 	.rd_table = &dc_ic_regmap_read_table,
 	.volatile_table = &dc_ic_regmap_volatile_table,
-- 
2.43.0


