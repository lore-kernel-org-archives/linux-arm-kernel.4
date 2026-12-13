Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96D7606A689
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1HYC11AU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ev8aKZ1+BmtZjh//Ay5jgqu2QkLr/Ka7xMgrWdwT0Uc=; b=1HYC11AUMZnxZA
	nJZbhlOwEUPC0FL/I0SvrD7Al4nBHT1BeheHVGT27uXtLVSuhXId5sgDAnQxl5z/qJ+cokXw39006
	nKG8FdbUWfdcPloj1QcOMPfFZkR2X2wX4pmvcZymPSy9FZj7F+1fJwMocsahwL6ENAwfF6f6oRQVC
	zhws4M0r0A49Spqz/292m5cYq/pxuCEoXrRTz6d6CII8Vgg8xCWcQnbp82Cs0MFOdvrrMy9DkpD9O
	1FD6P+3y/MuzuJLq27TwSzJYy2cnmQRmdS0dxQ9p0bltEW7pNYOMkdze+zODsRfINeP2NXtN6mSfr
	6V31oeE+hCoQ1E53SyaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRZ-00000004VMj-0xpU;
	Sun, 13 Dec 2026 10:04:37 +0000
Received: from mail-wr1-f46.google.com ([209.85.221.46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRQ-00000004VAO-3LUF
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:30 +0000
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1464848f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 02:04:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156267; x=1797761067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ev8aKZ1+BmtZjh//Ay5jgqu2QkLr/Ka7xMgrWdwT0Uc=;
        b=TMJk/LDO5NlVz9vrsvunoYbX5R6VetqUjnKzjjkrBUGfSZSL4kD6fa2gPzoikxH9PD
         DQWHyxhAKBvh3FrjZduvRHjfLiSN5soSJlV8o+iRZBP8CLzlnKCwtTYyP3Ak5fFW42r0
         2T65oC+FVP42mX8f6FABtF79gY1TVFEUvGA4VY30PYJb3gkhOZHaR/nZ1yvZVTvFY5BZ
         MqPbpisTy1590s7pAOoT4l24x8RXGbWEm3W2f8z0WaMQlTnqpn5qNle1iIEvdEg5qd47
         Meyk+qs6GNtf0U+K7vHH4patWmksD3CxZ1gpu2W2Q/wAO+Rvf4pQ9F4+P3gIpKl8esZv
         R8Hg==
X-Forwarded-Encrypted: i=1; AL+hErEmdrDv6T0Th78GsAECR/SjL4DZXX/vtmQfkJ+ZeG45cHG7MqMI1Q+9URp6WjgS3pwuzBYEdRKJ6pE6lwu/52qb@lists.infradead.org
X-Gm-Message-State: APuU4Z9bK8JxMeHbduOeDlYhNzjgDI1oz8yzts7GSi3NfhyUKDeMzscD
	HQgXI5RqEa5wnBHuO5Z3q32W23GiKfb9V/PUJAlrA1/K/0n0DGg4wanD
X-Gm-Gg: AZFdTZeWBQHw/SI0vNjakIrajyhA19mM6nrbCKGVPyLvM36CJ2Kf2hshtkTIhdEybSb
	XlTIXw6f5rBbsfPT/XBRzo06j7JpcU8mFIa64bwNQXNV2Mg8Ij3d6m3T2rRHT4mtb/hXfEphnRz
	ETltMWG2RjG5aU9tVbDKUbVlZwBLFSWfc6Lc451Rc7QvEP/uuve78xYI5qT6rkpaE6uQKQj9d6Q
	Jxdwd2m7C1lV/P0pgg2ehWbHmFt55/oDbOENKmjnfcfGiRlvq34v61TYkXr4xlCtC0ZHd1fLK5s
	WXJIQR2UsCFsFJ2OzWPlbQuRz2kbaoMn8mkqUMfTrxycl8m01uHQAKzNBuLKOLmcbTi0p1B73Ea
	JYfN3M1T2aNaTEY2y5aUCDMKznhqoFcbwnek3ifTRrbri/dLXT6HjrGoL3BeelqHQMuBDIT08LZ
	9mDFs8waV/Uoifon2SnOFJL5bkaKU9umMSM7RU/LOy00/1Ja/LE4OhqbLFbE317kLChp3Xx37Fr
	VecWAjYv4XREpH7u4Ezc6VaAFL/TuBpsLb8+Fb23kvf5hyXos9NJcOTzq5rciQTe2sC1ZOpObCY
	uy0rDTt5/sxCTfTVSI3vtOnq/zBL8mQEt2HfzSefail+2qOTqTBBXv2uUB5YpchyaEo6I2xBBL4
	+XHDnKnzVXpPJAUpjhw0ObGCa
X-Received: by 2002:a05:600c:b90:b0:4bc:29f5:f2b9 with SMTP id 5b1f17b1804b1-4bc368a49a1mr52692125e9.15.1797156266632;
        Sun, 13 Dec 2026 02:04:26 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:26 -0800 (PST)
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
Subject: [RFC PATCH 01/22] firmware: meson_sm: add the HDMI TX encoder routing command
Date: Sun, 13 Dec 2026 10:04:00 +0000
Message-ID: <20261213100421.907799-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020428_833964_6331EA8D 
X-CRM114-Status: GOOD (  11.50  )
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

On the T7, the selection of the video encoder that feeds the HDMI
transmitter is made by a secure monitor call; the Amlogic vendor
kernel does it this way. The firmware names the call for HDCP. Add it
to the GXBB command table, which the T7 also uses, so display drivers
reach it through meson_sm_call() rather than with a raw SMC call.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/firmware/meson/meson_sm.c       | 1 +
 include/linux/firmware/meson/meson_sm.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/firmware/meson/meson_sm.c b/drivers/firmware/meson/meson_sm.c
index 36ef089f7146..c47918ae1495 100644
--- a/drivers/firmware/meson/meson_sm.c
+++ b/drivers/firmware/meson/meson_sm.c
@@ -49,6 +49,7 @@ static const struct meson_sm_chip gxbb_chip = {
 		CMD(SM_A1_PWRC_SET,		0x82000093),
 		CMD(SM_A1_PWRC_GET,		0x82000095),
 		CMD(SM_LOAD_VIDEO_FW,		0xb200000f),
+		CMD(SM_HDCPTX_IOOPR,		0x820000ab),
 		{ /* sentinel */ },
 	},
 };
diff --git a/include/linux/firmware/meson/meson_sm.h b/include/linux/firmware/meson/meson_sm.h
index 3b90b49d0552..cf48453a1bb0 100644
--- a/include/linux/firmware/meson/meson_sm.h
+++ b/include/linux/firmware/meson/meson_sm.h
@@ -16,6 +16,7 @@ enum {
 	SM_A1_PWRC_SET,
 	SM_A1_PWRC_GET,
 	SM_LOAD_VIDEO_FW,
+	SM_HDCPTX_IOOPR,
 };
 
 struct meson_sm_firmware;
-- 
2.56.1


