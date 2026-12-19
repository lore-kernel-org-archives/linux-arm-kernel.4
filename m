Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDEA606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 06:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2SoT6aRm;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GSBRsGa7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ANQnqLYJ6lwx/Vvls3e8zREVISpmmRaynlBj8G2fGcQ=; b=2SoT6aRmKjMc75UjF0eqfycSrH
	QD9yeyk8BkklW9Sxgii3GOBRu7yVEBsYK/3airnNYOGr0l+r4vIhPqcbNT7rYYTdm1Q+R3T8zHJ7v
	92mSPhoac1bRGUAgWFCN12tYtUOOqXk+oIOSOGE2IeL746SJRJ2lE8SIZWSEfrDhpYFfkBZt9qIit
	qBDYuCEa4++yD0KDbsFsXbyeTU6VcFDp6GGyyrjzPYzEO03I61IBuffvTl2mGXXMe7q5vNf25YYi6
	uAUV84T4QF1o7wa85lLglCLrYGFACMT/LzMUnn49gRHTZqAcC6sfyebv7oOrclylMKASGUd8w06Zu
	YwG/NuVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenpo-00000004Cj5-0YIk;
	Sat, 19 Dec 2026 06:22:24 +0000
Received: from mail-pf1-x448.google.com ([2607:f8b0:4864:20::448])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenox-00000004CR9-1dWe
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 06:21:37 +0000
Received: by mail-pf1-x448.google.com with SMTP id d2e1a72fcca58-8e6cea06b1fso2232547b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 22:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661290; x=1798266090; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ANQnqLYJ6lwx/Vvls3e8zREVISpmmRaynlBj8G2fGcQ=;
        b=GSBRsGa7TQpHAzLYuO/ccH6Ij5Vjl0VY1144qf4bF1xLAgtXwGZfB5ITaf7uMA0KR1
         hj2gYDzVY8CRrGQnn245DknAv5wP6beQrAAuK3wMHLqeXMZ1peBQhscbV6vY+TijaZt7
         E4PkCh2TZhPrue5vhKEaUV2fsC/bhYZXnLuG22yuMFyzLTutzAyy3HTN4GXjvsr87/Y4
         COwOF3t6yz9ZTdlgRu9BaA0U1bUtEkW5wZngwA+kXE2KazATeZB36cyK1Lqzuqa42Wnz
         pw0jTOdaZBw4y6c89Gpae+yrgKlc1ZDNCkD7GDZ1owhikG3+g+D9ibeEhUJRS5vJcxNq
         S/FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661290; x=1798266090;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ANQnqLYJ6lwx/Vvls3e8zREVISpmmRaynlBj8G2fGcQ=;
        b=FRcgSbIaBDdOvLfZqJ1xmBqx+4dT5L+YMJ4hTvfrSKhj8H9vk8yp4nUpoxD2rxBR9X
         oHl/Q0chh6oylteQPkV4L7ec3DjXcViYgs1AlCqtNlSS7tG5PaSTL0DeOQmrzfyu5Cyu
         MZmk52rLFMWW7CpLFwPZGf/JbMp9l/iJ1vQw7Lzz5WaoS1TAUuvSs1UcBen9rDugtNqB
         nZIAesq7K8nd8EiedUkywq9QZhxN1jJL1iRHME0546+SyGzEOsd+LK1BlMvuLDp7j8kG
         6Wf7sDGv7UcgFt5J99hIZWMV46TsEaq1ywAFZO7k2XpQQ0oF61nFiwdVDOPmRF3B1rJ+
         +dHw==
X-Forwarded-Encrypted: i=1; AL+hErFqQDmupERxZ9U97kEOYoqXi18yQxe3idSuWIIwz/hBjeLsqR/cR05XHcEWt+UUdqaeT5Uio3ccMa0Vzm3Jtejr@lists.infradead.org
X-Gm-Message-State: AB4q+uGfOm97104/9TTK4ltYObmlUMRWmfNZ2yTrHxVqwEFw9pUzz/GD
	Txr4usiRcuWoNB1b+x9/64hd62+V5tQcVyTR4H+6OZbcjuIxkqdu2CRZtAEptj1spCyFSQCTNF7
	u1/fTnPJUQhheJMJ8mg==
X-Received: from pfbi17-n2.prod.google.com ([2002:a05:6a00:a511:20b0:89f:d3bc:a1ad])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:28c5:b0:8e2:de49:804d with SMTP id d2e1a72fcca58-8f2460a2d55mr606344b3a.31.1797661289568;
 Fri, 18 Dec 2026 22:21:29 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:20 +0000
In-Reply-To: <20261219062115.3928958-9-rdbabiera@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261219062115.3928958-9-rdbabiera@google.com>
X-Developer-Key: i=rdbabiera@google.com; a=openpgp; fpr=0B74D21BCA57BD40083A73A0DB00FC8CD80B20A1
X-Developer-Signature: v=1; a=openpgp-sha256; l=2610; i=rdbabiera@google.com;
 h=from:subject; bh=/ciwnCP/qKzPz9hSQzP2h8lW2WzVDZPg12N9cbyEbRQ=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlGIDmzNq5B/bbW7gv8fmlSrm+d3FT5H1S0+yq1Pbx
 IvWF9U6SlkYxLgYZMUUWbhLLkmfCt/rwGFVvABmDisTyBAGLk4BmMjVawz/A3fPCzc+9oi5j7n/
 oLXRbg9ttwf7qiJfrvOcVnbPzGVlMCPDT/5ZR/bd/W1++I/SAsW99tt43YXEC1PrlDO0zcIjP7p wAwA=
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-13-rdbabiera@google.com>
Subject: [PATCH 4/7] usb: dwc3: Split out and export dwc3_enable_usb3_susphy()
From: RD Babiera <rdbabiera@google.com>
To: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, 
	mathias.nyman@intel.com, vkoul@kernel.org, peter.griffin@linaro.org
Cc: andre.draszik@linaro.org, tudor.ambarus@linaro.org, 
	neil.armstrong@linaro.org, mani@kernel.org, badhri@google.com, 
	linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_222131_725688_8F06E9FB 
X-CRM114-Status: GOOD (  13.04  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

A glue driver may need to control the usb3 phy suspend without
touching the usb2 phy, for example to keep the usb3 phy out of suspend
across a soft reset. Split the usb3 part out of dwc3_enable_susphy()
and export it.

Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: RD Babiera <rdbabiera@google.com>
---
 drivers/usb/dwc3/core.c | 22 +++++++++++++++++++++-
 drivers/usb/dwc3/glue.h | 10 ++++++++++
 2 files changed, 31 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 504f266f1af4..f9bd11cb851e 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -125,7 +125,7 @@ static int dwc3_get_dr_mode(struct dwc3 *dwc)
 	return 0;
 }
 
-static void __dwc3_enable_susphy(struct dwc3 *dwc, bool enable)
+static void __dwc3_enable_usb3_susphy(struct dwc3 *dwc, bool enable)
 {
 	u32 reg;
 	int i;
@@ -141,6 +141,20 @@ static void __dwc3_enable_susphy(struct dwc3 *dwc, bool enable)
 
 		dwc3_writel(dwc, DWC3_GUSB3PIPECTL(i), reg);
 	}
+}
+
+void dwc3_enable_usb3_susphy(struct dwc3 *dwc, bool enable)
+{
+	guard(spinlock_irqsave)(&dwc->lock);
+
+	__dwc3_enable_usb3_susphy(dwc, enable);
+}
+EXPORT_SYMBOL_GPL(dwc3_enable_usb3_susphy);
+
+static void dwc3_enable_usb2_susphy(struct dwc3 *dwc, bool enable)
+{
+	u32 reg;
+	int i;
 
 	for (i = 0; i < dwc->num_usb2_ports; i++) {
 		reg = dwc3_readl(dwc, DWC3_GUSB2PHYCFG(i));
@@ -153,6 +167,12 @@ static void __dwc3_enable_susphy(struct dwc3 *dwc, bool enable)
 	}
 }
 
+static void __dwc3_enable_susphy(struct dwc3 *dwc, bool enable)
+{
+	__dwc3_enable_usb3_susphy(dwc, enable);
+	dwc3_enable_usb2_susphy(dwc, enable);
+}
+
 void dwc3_enable_susphy(struct dwc3 *dwc, bool enable)
 {
 	guard(spinlock_irqsave)(&dwc->lock);
diff --git a/drivers/usb/dwc3/glue.h b/drivers/usb/dwc3/glue.h
index a3c8d339f050..73c60525e74c 100644
--- a/drivers/usb/dwc3/glue.h
+++ b/drivers/usb/dwc3/glue.h
@@ -163,6 +163,16 @@ void dwc3_gadget_exit(struct dwc3 *dwc);
  */
 void dwc3_enable_susphy(struct dwc3 *dwc, bool enable);
 
+/**
+ * dwc3_enable_usb3_susphy - Control SUSPHY for all USB3 ports
+ * @dwc: Pointer to DWC3 controller context
+ * @enable: True to enable SUSPHY, false to disable
+ *
+ * Enables or disables the USB3 PHY SUSPEND for all available ports.
+ * It takes dwc->lock internally.
+ */
+void dwc3_enable_usb3_susphy(struct dwc3 *dwc, bool enable);
+
 /**
  * dwc3_set_prtcap - Set the USB controller PRTCAP mode
  * @dwc: Pointer to DWC3 controller context
-- 
2.98.0.rc1.299.g237ac43ce3-goog


