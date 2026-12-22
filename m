Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945FF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iv8nevQx;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wwtbch13
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=w1JUmB9rECv/TNb9drB8MyjHZ59MyHFyYNPZmgiOZOc=; b=iv8nevQxod20RM
	1aGMHJeWfnbTd6K+CwoS9Zk4GJcxTffHDiMTtYCVftJf0a4s8lmDqR8GOj0eEfkELbRo5fgV7XpHJ
	dyyZNOmztm8e+cmopnz/MLvnwiO0CQmL7K3WnoHmFbgkwax+QoT50jf7drlOpNB/hP195TGCxDKsr
	zeF0xY+HeJcboy7Dk5rnHbakoUemTQv3XeQjcpoBB2T4DVY45PAWa/8BzdcIhCP3yCEm62LfJavXe
	+ryj5JmD0iEPFlTpqZlbYb+OGeJOvfC7Le1eTbz76jTBBnj/s9rYBD+uAjV6K92a3Q9P7wE7k19RJ
	e3XbL0h9f6HCTeWafYUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6Ad-0000000BRuS-2CV7;
	Tue, 22 Dec 2026 20:09:15 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6AI-0000000BRj1-2Xlm
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 20:08:57 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c56b64846dbso223504666b.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 12:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970133; x=1798574933; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1JUmB9rECv/TNb9drB8MyjHZ59MyHFyYNPZmgiOZOc=;
        b=wwtbch13icJ11eEg3vvhsGr5I3j3mYIuTAtEQqxwP4FJqAnCOc58ecNbiDARkaesAG
         qEw7+v3+B2reKU4AYLRBDmwnkdCvakU3CnKrsRRvb4008+hTw7GeNOtJmch4ZhON8xSB
         fn4eP2CJ0gll5zaK/SdYFU91FRGZRJMF4ENCL5iYvRH2zkgigKxCKSLe0Z4u9CFUzNxJ
         Es0hgafcD38Mo8Oy15Bw7CvTYi/L466HruQQgpr6q5e+WN7yIdKCTcOdFvB6YO0NjOVD
         NFnJx9cI0w2JVW3pd44C0selXfwLztJNRYCE8XqupuM7RBvRfrf2nWNyoN/5jB4n++FK
         vsXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970133; x=1798574933;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1JUmB9rECv/TNb9drB8MyjHZ59MyHFyYNPZmgiOZOc=;
        b=dfeOIDDnFwrPBblvcXXO9aybx33FRzMvAzACDxohRQAZyW1xjup0XCxJnJZlKqfK+b
         eXBR+uNlmYWo0KU9bEHXq8wGFA1LC6V3MPR3HtzyDOME606a/VYgd7azA5qBFTnjJHe+
         PJp9nn86I9JPi9D6DoDfsyBnU/9mmZ/YcKHbK/lOP0NmURhoDSUz0/H+ueDIPxIC+sE4
         sU6TYgqwnbDRbGK86mnQdo2aM2Ug6UW7a4kFNtnzwSdNNqOZDUBdgNJIE6iP3o0PF63A
         A0ys7AgMuvHWtUWSEOhobR0Bz1Mcb1/wR6eINsbRfjV/ZxAnQ6nQH1ldwCnCJaFgJMYp
         wG0w==
X-Gm-Message-State: AB4q+uHsecnbFbbm/HgL2VKaT1PVdi+e77dxPjec324fpITFch/uELWj
	zZZpsDwChRbVR7A4DLN/O531dN09eSY3mBLZeh2nFJrV50doKYeHNoPzr35EPRUwUA0=
X-Gm-Gg: AZFdTZdYc69Tc8gYwjwdjrbeWGv6fT6c6qz6br6VSHNZwgaeoBMkFcnnJUR6yYav7Bz
	kh7ZO178+t41IPlxPV3XFjVjernFJTtNLoa14bLqitLR6dqCH/01lmH4zR0UM+NzEHlAvoVuGa3
	B24atBHW47UAAENc6VltRmafAAeiNcfNvUcsEbiBheVE6/M1052eW5sysE3m1Mq4NBOg32eglyZ
	fqmhv6mVyi7sAgyATJWZs2mSnw0rXAHGhIYRcpqWuKhYSo2HZr20q+XPwzvghb2G5vrTZowRGE8
	gousA5SnxTdkUHN9Sz3Rw2Wvu5O037/wC+Tsai9Dajbf7UxxJD3OQt8Z2lOwC0ac6S7tis6RPcU
	yr07d977quIFlFo3Ke5HyBBp54frzBwsMXv4MBf10cvFd2Wbw4FZLenRgGHiiJs6a96jFzh3drZ
	Fym3bYvlXnkX05telzgYU3o7p4FW106vVheRH227UM82UAjNnLQGwNTo96RbY4U8fR/pJys0Gso
	4Od/kl4ZU0ifX/HgRj1kEzkkq+6N+ecvQjMrqaS+SBOqMjCZpWxmmpJOxORJ7di61odt2f+6wxx
	ay8ho7WvWtTlbPppJptbI6vCtg0sFaxlWsJohg9NqeMJJfmj4Z6zgFl6KzOzRvKmoz9T0ty512F
	HvzBBcBHmqV1X0tgYUoSR5q7vPyd7o85FEM3iwFA=
X-Received: by 2002:a17:907:9d1a:b0:c52:75aa:9bc0 with SMTP id a640c23a62f3a-c59ea7f83cbmr241995066b.11.1797970132767;
        Tue, 22 Dec 2026 12:08:52 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:52 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 20:08:46 +0000
Subject: [PATCH 4/4] phy: phy-google-usb: fix premature runtime suspend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-lga-usbphy-rpm-v1-4-e94f1ea817d5@linaro.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
In-Reply-To: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>, Naveen Kumar <mnkumar@google.com>, 
 Joy Chakraborty <joychakr@google.com>, Roy Luo <royluo@google.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120854_724364_5B52F9EF 
X-CRM114-Status: GOOD (  12.24  )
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

gphy->dev can runtime-suspend while the USB2 or USB3 PHY is still
initialized, causing google_usb_set_orientation() to drop SYS_VBUSVALID
and TCA updates and leaving gphy->dev marked RPM_SUSPENDED while its
clocks and resets remain active.

This is because both PHYs enable clocks, deassert resets, and program
hardware in .init() until .exit(), while the driver relies solely on
external runtime PM references. phy-core holds a runtime PM reference
only across phy_power_on()..phy_power_off(), dropping it right after
phy_init() and before phy_exit(). Without a fw_devlink=rpm supplier
link holding the parent active, gphy->dev can therefore suspend between
phy_init() and phy_power_on() (during dwc3_core_soft_reset()), between
phy_power_off() and phy_exit(), or whenever a consumer suspends while
keeping the PHYs initialized without holding them powered on.

Acquire a runtime PM reference on gphy->dev in google_usb2_phy_init()
and google_usb3_phy_init() outside phy_mutex, and release it via
pm_runtime_put() in google_usb2_phy_exit() and google_usb3_phy_exit().

Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/phy-google-usb.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index c28d6f080840..b1c4af309f9b 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -138,6 +138,8 @@ static inline void google_usb_phy_rst_disable(struct google_usb_phy_instance *in
 DEFINE_FREE(inst_rst_disable, struct google_usb_phy_instance *,
 	    if (_T) google_usb_phy_rst_disable(_T))
 
+DEFINE_FREE(google_usb_phy_rpm_put, struct device *, if (_T) pm_runtime_put(_T))
+
 /*
  * combo_phy_state
  *	COMBO_PHY_IDLE: The ComboPHY has been torn down and USB3 has not completed
@@ -291,6 +293,11 @@ static int google_usb2_phy_init(struct phy *_phy)
 
 	dev_dbg(gphy->dev, "initializing usb2 phy\n");
 
+	ret = pm_runtime_resume_and_get(gphy->dev);
+	if (ret)
+		return ret;
+	struct device *rpm_dev __free(google_usb_phy_rpm_put) = gphy->dev;
+
 	guard(mutex)(&gphy->phy_mutex);
 
 	regmap_read(gphy->usb_cfg_regmap, gphy->usb2_cfg_offset + USBCS_USB2PHY_CFG21_OFFSET, &reg);
@@ -320,6 +327,7 @@ static int google_usb2_phy_init(struct phy *_phy)
 	regmap_write(gphy->usb_cfg_regmap, gphy->usb2_cfg_offset + USBCS_USB2PHY_CFG21_OFFSET, reg);
 
 	retain_and_null_ptr(clk_dev);
+	retain_and_null_ptr(rpm_dev);
 
 	return 0;
 }
@@ -341,6 +349,8 @@ static int google_usb2_phy_exit(struct phy *_phy)
 	reset_control_bulk_assert(inst->num_rsts, inst->rsts);
 	clk_bulk_disable_unprepare(inst->num_clks, inst->clks);
 
+	pm_runtime_put(gphy->dev);
+
 	return 0;
 }
 
@@ -359,10 +369,17 @@ static int google_usb3_phy_init(struct phy *_phy)
 
 	dev_dbg(gphy->dev, "initializing usb3 phy\n");
 
+	ret = pm_runtime_resume_and_get(gphy->dev);
+	if (ret)
+		return ret;
+	struct device *rpm_dev __free(google_usb_phy_rpm_put) = gphy->dev;
+
 	guard(mutex)(&gphy->phy_mutex);
 
 	if (gphy->phy_state != COMBO_PHY_IDLE) {
 		dev_warn(gphy->dev, "usb3 phy init called when combo phy state is not idle\n");
+		/* Keep the runtime PM reference for the matching .exit(). */
+		retain_and_null_ptr(rpm_dev);
 		return 0;
 	}
 
@@ -415,6 +432,7 @@ static int google_usb3_phy_init(struct phy *_phy)
 	retain_and_null_ptr(rst_dev);
 	retain_and_null_ptr(clk_dev);
 	retain_and_null_ptr(pmgt_ref_clk_req_dev);
+	retain_and_null_ptr(rpm_dev);
 
 	return 0;
 }
@@ -434,6 +452,8 @@ static int google_usb3_phy_exit(struct phy *_phy)
 
 	gphy->phy_state = COMBO_PHY_IDLE;
 
+	pm_runtime_put(gphy->dev);
+
 	return 0;
 }
 

-- 
2.98.0.rc2.307.g244b56dba8-goog


