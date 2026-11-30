Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B14A606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 06:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gYsVSRp+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYkMI4qK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qTrL4/9jM8t7yAmF2IG8ye/8M/WX8AYVFJWYbaSsj7w=; b=gYsVSRp+GwUn8s
	DfvPqW1orxgWCkA2e7FNntVWVGZcadi96dvO1+kLt5BfJGJ+AUFcZam+rjmqstCBDHQejfwZjxD2G
	S1FViSuEX/U5lq923BjWb3Lx+JVuT14gq9XdEbQhHy0UgdnshQc3FGMsJnkS99B/g2EMnbXjud6kK
	PNJ75ZQW083Yc4x6CE4wF9hjQT08RmbGh3+jEyUo/Zfw1Kfm2vfRxjDXH+OxLn2u1RJ+E1oLUp9AJ
	gWmI6vYOIkQHfie8oX8bMVOhHxy+iHAsQG0GDDKokAgccEyyxiYqRIaLgRE4SA16Z8jBsaZTBLKz8
	gCMP5DFSyWUfc+i9ehMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXv0Q-00000003RZW-1swu;
	Mon, 30 Nov 2026 06:36:54 +0000
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXv08-00000003RNf-2mUe
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 06:36:42 +0000
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8a9f9473029so7582931b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 22:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020596; x=1796625396; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qTrL4/9jM8t7yAmF2IG8ye/8M/WX8AYVFJWYbaSsj7w=;
        b=tYkMI4qKqIWcPMoZi9pRi7s9Ah8aDs2fPAKQeXAhHnwncjZ0YXGKSsLHNBlLtMJiTF
         5lyKmPRN5hXHSOs9jfL8A3uwilPmMJQPXdkT0RFg7bJU3NX9ami8UGer5UBZpJONqnDj
         RnSusiY+ilEwR0QZNpXHeuC6cmLPnA4OnuUtaMEVzwRNQjhOkMzjwrTsukAPAApsXZUG
         Oa/PV5yqM3aNPH9gCpihMwVvyr9ztEjWIlMygXGHqngyMr4JyWdm7qWEReolwzuVuQBN
         5ctzU0k2t5qP9TVQNun/TUx7EIdZE2zAd1zDN4dJ88IR/SUQ9dVRTz9KVt7eX2bviY1h
         6xaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020596; x=1796625396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qTrL4/9jM8t7yAmF2IG8ye/8M/WX8AYVFJWYbaSsj7w=;
        b=e/MzCkDkwOc+Se7O7NjnL9D7bSRIc4UZ5rVcDMUYEkymooa00wOaYyTb+tLErvWOv5
         yJ7Pw6YN0MeoB+Ufzzq39lmnERHJriV21xSp4R8vkpHfWWTUHYC47wMO8e1tZspLI0sH
         Xn1QpsbWduQ5OSkcRPf0yy8wF6Jxa1VvWROZaOjGF8/FjusMUTtLATCt1XR91hZ6rp9a
         C4bPpK9ofCsUJ2czppMARzGbWLdOpP/v2iFM/vJxm/T/CExGWEfcRmYN643C/lFGD6bW
         s0FtBreXsHwyxIHHDvm4BBKfwRpOWXlLV23MbMSbPDqgQOlXpDvtZ13XPxnn+VfJa56Z
         sKEQ==
X-Forwarded-Encrypted: i=1; AL+hErFtHN0RIzhAgPUo5GsI3y9hiqjmC1BfyawNR6QkVLwA6y2zXc8Mjt2ilWHVYzifnDPNztb6L5/JtPvRHGCrCLqP@lists.infradead.org
X-Gm-Message-State: APuU4Z+Y79UOaZFBokGng3dWTZpzzI+IpTgr0Jd4FXYHd5qyqT+hOOME
	ttH+WUbENOGr8z1cHbd28DidSjkMz/MCsG53zkwnwdAQ2s/JcANiKOzs
X-Gm-Gg: AZFdTZe10jxTDdqahfGj1b3AkPs3LwUh6zN1kBhwsazRkoUOSXxX4kxGmotS2KZQcuc
	pbews62COUvBs1rh7LvSIUV8QTxX42tFdN/G/Px+sLk3FrtnlkF54fdhrhUxkiwn25PEZM3kNgq
	u/qXg+NHJwwLknxn0+OrQjC0dGLe4y0WCZcVxGcVwvbin0X8vQjTy+KiOaYr8n6I2U2EviKwFgM
	lBypmsgOsJnTazl9k9D1RWvErtiWBvgRMgi1d06efDVKrfjtuhPDlzeNcoRO0+LYDci3ETx6M+d
	5tw/kRbeQ7lrc+yyvKvu08XpVSrzzBJUJzTeIjC54NFqkNDOObpX7sL3ddy/jX3Z3BEO7brWuc/
	M5o9KYyZJR67iUJMiwuKbRW2GGDx8Z3DHrLnksDcMhDieWDLv++Vmz3BODGDPhpcbKrbBG/bNQd
	impFUIjKJKIha6Sd+pm8Lw3Hx62Qi+a2n6qHU8NmVGE9G9Vp5IGEU8inXzlpqFFFx0iJzbVbtIN
	rzBsVwhgXafP/l9oZWECEq+pOVhJigiitcGeuLOVWVKdHspkTM0dNYXfrF/DaKlifTEgyzLODgw
	6U0EwQxDtcTL6AWispT5wdy7K6Y=
X-Received: by 2002:a05:6a21:7d05:b0:3e2:13d6:812c with SMTP id adf61e73a8af0-4014c94a647mr34096636637.32.1796020595631;
        Sun, 29 Nov 2026 22:36:35 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c14fsm17025929b3a.15.2026.11.29.22.36.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:35 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Vladimir Oltean <olteanv@gmail.com>,
	Rhys Tumelty <rhys@tumelty.co.uk>,
	Inochi Amaoto <inochiama@gmail.com>,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	Manikandan K Pillai <mpillai@cadence.com>,
	"vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>,
	Hans Zhang <18255117159@163.com>,
	Yao Zi <me@ziyao.cc>
Cc: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-ide@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	Yixun Lan <dlan@gentoo.org>,
	Longbin Li <looong.bin@gmail.com>
Subject: [PATCH v6 2/8] phy: core: Add common helper for get phy phandle by index
Date: Mon, 30 Nov 2026 14:36:01 +0800
Message-ID: <20261130063607.294823-3-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130063607.294823-1-inochiama@gmail.com>
References: <20261130063607.294823-1-inochiama@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_223636_758749_01CE52C2 
X-CRM114-Status: GOOD (  17.86  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two phy helpers use index to get phy phandle of a device node,
add a common function for the future reuse.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/phy/phy-core.c | 57 ++++++++++++++++++++++++------------------
 1 file changed, 33 insertions(+), 24 deletions(-)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index b7550ca37e66..efbd7e139dce 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -697,38 +697,55 @@ static struct phy *_of_phy_get(struct device_node *np, int index)
 	return phy;
 }
 
+/**
+ * _of_phy_get_by_index() - lookup and obtain a reference to a phy using a
+ * device_node by index.
+ * @np: device_node for which to get the phy
+ * @index: index of the phy from device's point of view
+ *
+ * Returns: the phy device, after getting a refcount to it; or
+ * -ENODEV if there is no such phy. The caller is responsible for
+ * calling of_phy_put() to release that count.
+ */
+static struct phy *_of_phy_get_by_index(struct device_node *np, int index)
+{
+	struct phy *phy;
+
+	phy = _of_phy_get(np, index);
+	if (IS_ERR(phy))
+		return phy;
+
+	if (!try_module_get(phy->ops->owner)) {
+		phy = ERR_PTR(-EPROBE_DEFER);
+		return phy;
+	}
+
+	get_device(&phy->dev);
+
+	return phy;
+}
+
 /**
  * of_phy_get() - lookup and obtain a reference to a phy using a device_node.
  * @np: device_node for which to get the phy
  * @con_id: name of the phy from device's point of view
  *
- * Returns: the phy driver, after getting a refcount to it; or
+ * Returns: the phy device, after getting a refcount to it; or
  * -ENODEV if there is no such phy. The caller is responsible for
  * calling of_phy_put() to release that count.
  */
 struct phy *of_phy_get(struct device_node *np, const char *con_id)
 {
-	struct phy *phy = NULL;
+	struct phy *phy;
 	int index = 0;
 
 	if (con_id)
 		index = of_property_match_string(np, "phy-names", con_id);
 
 	mutex_lock(&phy_provider_mutex);
-
-	phy = _of_phy_get(np, index);
-	if (IS_ERR(phy))
-		goto out_unlock;
-
-	if (!try_module_get(phy->ops->owner)) {
-		phy = ERR_PTR(-EPROBE_DEFER);
-		goto out_unlock;
-	}
-
-	get_device(&phy->dev);
-
-out_unlock:
+	phy = _of_phy_get_by_index(np, index);
 	mutex_unlock(&phy_provider_mutex);
+
 	return phy;
 }
 EXPORT_SYMBOL_GPL(of_phy_get);
@@ -1001,20 +1018,12 @@ struct phy *devm_of_phy_get_by_index(struct device *dev, struct device_node *np,
 		return ERR_PTR(-ENOMEM);
 
 	mutex_lock(&phy_provider_mutex);
-	phy = _of_phy_get(np, index);
+	phy = _of_phy_get_by_index(np, index);
 	if (IS_ERR(phy)) {
 		devres_free(ptr);
 		goto out_unlock;
 	}
 
-	if (!try_module_get(phy->ops->owner)) {
-		devres_free(ptr);
-		phy = ERR_PTR(-EPROBE_DEFER);
-		goto out_unlock;
-	}
-
-	get_device(&phy->dev);
-
 	*ptr = phy;
 	devres_add(dev, ptr);
 
-- 
2.56.1


