Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141C8606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 01:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dTCWlbfN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zL/hoJga
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/9zYfrDMyHO+QjS5ZY9MMqB+06g2D9a1hyfG6rqJDtI=; b=dTCWlbfN69n3dj
	4mygq2NdlrVaDYhshlIqB29prqSZypdeWzsbuWnBzL1T6fnZe0M7kLuNkvPMPTMy/CGXLTyZzasCm
	0OxDQQqyddvG1wTbg9wwv1z9IM+H6uQvlkP2fGeN2G1nMKTOjHL0gcePfD1q5rQwbVdvcbVkrtPv5
	dA6BJnxdEo4H8a0YdmatxhlMxMAtxLhKvTL+sGsMvMC1fMdfnuf46/CXacPKzGOD3aKQYLtytoWQK
	w7p6ZcRQ3tdBMEMclpM2HNqzXthmcVrR5X1k6xrHllgFjEtu/OF7W8y7QO5dR53BY4tXiixX3gJR1
	LTQew0pNNCgqLeNXYqZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXhO-0000000EIO0-3D6r;
	Thu, 24 Dec 2026 01:32:54 +0000
Received: from mail-oo1-xc30.google.com ([2607:f8b0:4864:20::c30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXg8-0000000EHFM-30uM
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:39 +0000
Received: by mail-oo1-xc30.google.com with SMTP id 006d021491bc7-71e022635e7so1413095eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 17:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075895; x=1798680695; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/9zYfrDMyHO+QjS5ZY9MMqB+06g2D9a1hyfG6rqJDtI=;
        b=zL/hoJgagPadsFbYapUqP05RLyANoeh/S7RtEDMWJDEXlbtpILxXQO1GGKpkW/vsNq
         2+XDNvKz0BPDndflcT6sCs2x4famGptEVF6GNSUvWNlIj5yVNWKG+piS4Mad3VLnNl7w
         eWZY0os2ENFlsKiX5hOXVzBEwoRTLxfLBW4LqViV8ZrlAe/fsAwBMsHoL3GiLmwTVani
         y6OSatX2toTaHavQwmmbvubr0pRczcNZwJgtYNMFHK3aI5Ejsh2sOQt4oLUzUg/8hvl7
         +FCpxyQaNTbiwp+I2i7rubCF2MUbq2sUQuKZIh4MIFPsdYLVUKgHzUzt95ogREmB+Xhn
         jC+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075895; x=1798680695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/9zYfrDMyHO+QjS5ZY9MMqB+06g2D9a1hyfG6rqJDtI=;
        b=yPo/Ydpu2/IFlqsAiZzmdCTXpcuoRk33A4EP4b+yzlJKNU0X8fJbPRs6G5MVM/m3b8
         GG8QLPZXMXbF29Ve/aeuYIQP7rw0y+gN66g5OuS+jODZPrK0vrINBQYTUZdv5XC3CzWR
         gPceplGxmuIEE+bHUR0gV9QVST4dema3Th8nxoISS51YFVcDII51l7yp64eozK9LLvz5
         WZXtW8JOTvUhL/95szCBKDt8fYyyO5TtRhwe7XiP3cEJ4ypihQmJ2a77rKHxoOfuBLim
         /+phOTse/F1pvNzXGzL8CzgXXKCWkHaLZQMTXupteaZbX/WzNrq6Bd/UFzfFN1hC8bS1
         cwsw==
X-Forwarded-Encrypted: i=1; AL+hErHsjtB1q7dF/2NNAPA53N0hhoituj6vmiAdx4Dc6/OkFGLUtkSCzbG0hVIjQCdhwt+O8xVxFIVC+KQhPqiftRc0@lists.infradead.org
X-Gm-Message-State: AB4q+uFFOCMw+5U40Ntir+ze27SiORPLNuGvDH7E37Zut3DbNjxuPUvC
	UxKFBfw+38iW7e8Qx6c5CklhxKta95QG9UGZn01bEURbapQOhVY1QThn
X-Gm-Gg: AZFdTZfeWKaZarIei+0Qg8GQT+sPQRmDmb5nNOJ3DSiQ5amzx32q1Kw7ZM5k/1ho0U2
	RlSjp9hi/s9fCT+GxLbC55wBJorTZSQdrvDApNW5koNQ8i91LKuuizZim/qRJ+B4ei40+bWsDaN
	565eS2xzpOViXggn3dLa5y8eDSv3lkfcWEXnAdPDYpYrqMZVOJwbPP0Tn9JyrsMoQB+fbSI/gkS
	WY3AKBg9F/ApNVGvqxtEsp2nsxVoW9NScx4cdrSFAea0i8dLtsLJFGQ7fOnQGsqIHxTFx2asg1b
	4xdmR8S6+VirMlXFNsen8Fw2hfJp0WKutDH1RvUv6lTp8lcre7C3ps359sdfTAtpMsEKRsaJFsX
	r5IdKNa8L4pgi+h/DAuLEYzwLs/8Y4/8je3+IShf309t9gGZbZuCh4LVPz+sCorqiYU5CaMO0ag
	9M6SWYNGAmZE+tKRL10YmgUi8wYRBfESQ4yN/hNApoLPLfZopQ6bd3nsovaZiPfmidxiNJdGSdz
	ubNwFKUN0XO67Q6jj+AvratnkIVBfryz8BmlbxQ8vtCnkuuyt13en355bjs3mZSZdbOQwLxU52N
	/ITC39Omg/CJh3Mje5lmr4/LrRtnscs+ahuWce2Keac26Bd+Gu3KV5TzVQOE8v6AR2lgHs5Q0Ky
	BHY6bpEFolCvTqLcN5jDHD1mzQlUIXnksUGcZ0chrB27j6Y7YcvdyhvzP/Sx4u0q4BTd9EOAU84
	GS+D8xgXlQn3JD
X-Received: by 2002:a05:6820:1391:b0:71a:e389:9270 with SMTP id 006d021491bc7-73ac82668b5mr5599096eaf.79.1798075895444;
        Wed, 23 Dec 2026 17:31:35 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:34 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 10/12] clocksource/drivers/timer-ti-dm: Release the systimer clocks on errors
Date: Thu, 24 Dec 2026 01:30:26 +0000
Message-ID: <20261224013057.3518964-24-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173136_758364_FA81A80E 
X-CRM114-Status: GOOD (  14.28  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dmtimer_systimer_init_clock() does not put the clock when it cannot be
enabled or has no rate. When this happens for the interface clock,
dmtimer_systimer_setup() also returns with the functional clock enabled
and referenced.

Release both.

Fixes: 52762fbd1c47 ("clocksource/drivers/timer-ti-dm: Add clockevent and clocksource support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-ti-dm-systimer.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/clocksource/timer-ti-dm-systimer.c b/drivers/clocksource/timer-ti-dm-systimer.c
index 3804c1234522..185e97d141dc 100644
--- a/drivers/clocksource/timer-ti-dm-systimer.c
+++ b/drivers/clocksource/timer-ti-dm-systimer.c
@@ -340,12 +340,13 @@ static int __init dmtimer_systimer_init_clock(struct dmtimer_systimer *t,
 
 	error = clk_prepare_enable(clock);
 	if (error)
-		return error;
+		goto err_put;
 
 	r = clk_get_rate(clock);
 	if (!r) {
 		clk_disable_unprepare(clock);
-		return -ENODEV;
+		error = -ENODEV;
+		goto err_put;
 	}
 
 	if (is_ick)
@@ -356,6 +357,11 @@ static int __init dmtimer_systimer_init_clock(struct dmtimer_systimer *t,
 	*rate = r;
 
 	return 0;
+
+err_put:
+	clk_put(clock);
+
+	return error;
 }
 
 static int __init dmtimer_systimer_setup(struct device_node *np,
@@ -390,7 +396,7 @@ static int __init dmtimer_systimer_setup(struct device_node *np,
 
 	error = dmtimer_systimer_init_clock(t, np->parent, "ick", &rate);
 	if (error)
-		goto err_unmap;
+		goto err_fck;
 
 	if (dmtimer_systimer_revision1(t)) {
 		t->irq_stat = OMAP_TIMER_V1_STAT_OFFSET;
@@ -418,6 +424,9 @@ static int __init dmtimer_systimer_setup(struct device_node *np,
 
 	return 0;
 
+err_fck:
+	clk_disable_unprepare(t->fck);
+	clk_put(t->fck);
 err_unmap:
 	iounmap(t->base);
 
-- 
2.56.1


