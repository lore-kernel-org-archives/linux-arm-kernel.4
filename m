Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73AE2606A6A9
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NvO3grTm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g2sQ2Wm8A2FYTNE4lFSgE7wT/WUZMC7czp4JwlBS9/k=; b=NvO3grTm7Ohn5B
	vQUUWBd1iXjgxj8gMI05OKQAk3QftDJRfofQVizpOoN4EFZHSUVXOL0g/UA61lSon/qgHPw60ySZv
	xUacNirWOdMNvGWqfck1q2hV8gL0VURnGDOd2y2AEssVBoMLFZW9SHzX9dLzBrrG/c2nwPH0p4YE0
	CyTVHMYATViSEeMC1JiWztIPQBDPZqiFQJ3TfpwaDNWLYW/m1aemtc0RcwWP0Xm0tezBaNfvxVWBJ
	pYjR+qR8KBkw4VFIuRxCEjhGdYOTIugwC/gCBzSQEYUkQ/1F8b47y1uFwxN0VRr5Q3vGpKqdy6CG7
	fCsDwzIZ3d8Gj60Wx0oA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgSA-00000004WG1-3u4j;
	Sun, 13 Dec 2026 10:05:14 +0000
Received: from mail-wm1-f54.google.com ([209.85.128.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRX-00000004VIy-3XBI
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:36 +0000
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so3828845e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 02:04:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156274; x=1797761074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g2sQ2Wm8A2FYTNE4lFSgE7wT/WUZMC7czp4JwlBS9/k=;
        b=soXJgqgiBJjDsNrlTaLQvuJJCahZsm/8Z7qXdUEKxyxhyYHMAj4OlWCKcSk9ReV2je
         lYz+nhi18meL9YVFGrbX4ymNvYrHYnB0B90C8FMzPS993iJBsGDGdjj103L8QAcqFfPx
         ZTKHYDCmQrlO5km8TASvs05t+KVTXe9WhWYHGXluSMFYqTSWKWzWGJKa/GJDGocunpGD
         16cos5pAJzWrBkg0I8Iktf4jjxAJ9XFHxT69rSD5yj+Grc/eGgn3hE4W35xnL1c0QKDB
         TS4WJZr4yQu/RwvAed4TvkACMNvIBEKbYqiMrf81fSj3vfYAg/nRWyokVUyT1bpAHMn5
         N4BQ==
X-Forwarded-Encrypted: i=1; AL+hErGR8ek0f5AijN/9l+0kBjE9vR2U7tyB/CLFkCIj23tP4/6JBJ/DS8iBhyynqfjsJb1K+JlGkAtG4eJ/6Hp6MAzO@lists.infradead.org
X-Gm-Message-State: APuU4Z98N3Aq2g1oYwhzvp7NF3p22VxjPBBsmxk7nNcTum0LFK6Ievtg
	MnIKyySaKUcVMHOypdKN3qip6s3grLHkHsPR3ucLxwSRNZXFHce4krZV
X-Gm-Gg: AZFdTZewNcu9CednpjtW9NOCMLLAfNUHaI5quEI9ZqT33pmQAv/YldGYVrTPMRoCmFV
	EGGnM3oZmap2m2duT73AM8Evw/3yHJFgEnfFRR+4uFStVAcgn4rOjwWYAJTL/NrjRW35hcEU3eF
	SJyQIvhnoHm/5o5C74ckvO1rXVzeETmFK2Ki7k0wLpTus9QmeJ+dMgzk55rNHn8/M4/+AjLqUua
	8y4EUpCi85KfHYMfPlPXUyzk112gum5RoNuS4Y5A7+VjP6abOKHyFxk3zVz5AW/dGgxwPXqtNzX
	z69WVIb3EsGnpdXQkMytvHX8Hsx4EpgSeYXREyC2Lp/rVlw/F3sMkJy/7m/nsOE1iyeVS7OAc9+
	Tp+0RWJKiEU0Lgjsz/5d/0oAOf96wlfefUVHIxpyKj1ddSY7rxOtLF1Oiyq8LKMfNnHn8hYtTQV
	XHfYR88qxZCyFkXFi1gHfyPMiJNh2Iwn4yZlna+ok3I30N7j43+00lkfy4rYk3jaHK3K3CQYlz7
	go9MwiH16SlRqoVfsIaEl2xdPZPVWwBsYqWo9jXq87h2XPphQ3/skslwU6/KCB38ncjn08TnGB+
	D1NRzSe6BajPVfIym192Ge21H6/obbl0gwHtWNkTNMZr1BPL0OYJ+s6/tQaUh89dirI9aU945qj
	tMkAHV/mZ2oLAsiH2qh8oY7MF
X-Received: by 2002:a05:600c:4504:b0:4b7:6b96:e431 with SMTP id 5b1f17b1804b1-4bc34d6d8famr66628665e9.28.1797156274110;
        Sun, 13 Dec 2026 02:04:34 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:33 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 08/22] clk: meson: pll: allow a delay between enable and reset release
Date: Sun, 13 Dec 2026 10:04:07 +0000
Message-ID: <20261213100421.907799-9-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020435_888731_785A5A71 
X-CRM114-Status: GOOD (  13.79  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some PLLs only lock when their reset stays held for a short time after
the enable bit is set. The common PLL code sets the enable bit and
releases the reset at once, so such a PLL does not lock and enabling it
fails.

Let a PLL ask for a delay between the two steps. PLLs that do not ask
for one work as before.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/clk-pll.c | 3 +++
 drivers/clk/meson/clk-pll.h | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index 29b5222983df..05b056f27a8f 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -391,6 +391,9 @@ static int meson_clk_pll_enable(struct clk_hw *hw)
 	/* Enable the pll */
 	meson_parm_write(clk->map, &pll->en, 1);
 
+	if (pll->rst_delay_us)
+		udelay(pll->rst_delay_us);
+
 	/* Take the pll out reset */
 	meson_clk_pll_reset(clk, pll, false);
 
diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
index 8384b75ae38d..1c2954345b0e 100644
--- a/drivers/clk/meson/clk-pll.h
+++ b/drivers/clk/meson/clk-pll.h
@@ -45,6 +45,7 @@ struct meson_clk_pll_data {
 	const struct pll_params_table *table;
 	const struct pll_mult_range *range;
 	unsigned int frac_max;
+	unsigned int rst_delay_us;
 	u8 flags;
 };
 
-- 
2.56.1


