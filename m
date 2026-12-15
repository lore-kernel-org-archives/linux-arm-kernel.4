Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E9D606A321
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 23:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z5MuAJcs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4lOubShrO8WbFVpO27vIYKUop98mK90amIvf6w4iXhg=; b=Z5MuAJcsfxllaN
	7wxbDEvDg+/XEjYeqjyew4z7C2OvAttiaq3ctpKCD0vly/b1Xd15dgdmQyjVpVRETUBNyPpevUu8q
	j5mfZxLCUedyQLvsBlwGxRs9CambHAniKKu3CoppomsAkKVBWqUaiwC+Fmqu1EIIS6bYPBRVy1fVh
	qF3qWoyfpkkG+HHy6Gv2qBPVfAQuXGmtXkavirGB99ycpXM6s29EKVekDdIeyVDwUDrz2xTnrJdm+
	BX47fLlKdeIUVFv+KJ58NaHgoqbxFfHXJ3J6xj555vvdflkKlCMMlHLpl2FJn1T8TH1sPsg0d5Lcb
	TXxOjl1lXw4BbLwTrSDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVu-0000000BnAJ-0san;
	Tue, 15 Dec 2026 23:00:54 +0000
Received: from mail-wm1-f50.google.com ([209.85.128.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVn-0000000BmzM-0ARU
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 23:00:48 +0000
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso11742175e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 15:00:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375645; x=1797980445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4lOubShrO8WbFVpO27vIYKUop98mK90amIvf6w4iXhg=;
        b=mIdE7DxKl/Hr8msnAj+veeLoqoz7SynHqbKWrate0MYB/ktcRGkQSIBg4dBGwcfmpe
         MNVe5pXHuZjNtAKgvvxlWvbjtSI8g4RpXcZp0q39s4fDUcvAFMruDlQ80n7n6t1YGzgU
         1TqN6b80I9yk3GTYIySbWEmeZ2LklYy0VZLFro/QMBRG3cw7hF1FYX4kDer2Ol67kZpy
         4sW5gsIZ97m9UtS9O2Rzb5uUqSJsd0SBKT+uhJGCVW1pZYvAKnJUCoz7c/XbyjNP//cn
         VYMMP8m8VEmgsvUeOBeOl4RN/pCw67oEG7Yrf5v+I9Yd/lKq+kekKSgs8DAIa96NAsA4
         TJCA==
X-Forwarded-Encrypted: i=1; AL+hErH504sFNzoZcPhg/fOETOle3srUs6Kt3Nx2lbbq9dPmF4Xy9cQR6xfAdfSXzJNeeXvjnXoo5IAtrl65BVm1ZMHS@lists.infradead.org
X-Gm-Message-State: AB4q+uF4tCu0EIPPc81xq15tpJs84GPJKNdqSbj5ho6uqsc6TFtuW8qN
	63Yf97Tw5EhcYzcqS7615b5g7Wp5Ez2d3Z9wgzuKHIMKDJXdsWHbaXub
X-Gm-Gg: AZFdTZeYNMfdFrR2mbtlpGfzuJy58Z20GT23hjkJg7oYgEVyIilRtB6jtqC41KHp9B5
	S+46TRS78MO4kUwqRUt6BXBpfUwszW99UxEI+ayTzW35n20pX5IZQBakabXerAc6mCX4y7+S2XW
	Xj5nPvUwi5KPqRw1IomwWulxrnq5LQo95U62zq9JLjikfNX4obQ4hwqPzOsxg8ySjIb+TfZjFh9
	Y1yWn3XJyU6B8mtP9vWgQghVrRlqqy/n3HGnL0PcEwTysIdma2b5+0d/4lKbJPcsRp0mpCnwBv+
	DAjLGjKWzWr8Ce4CeGynZ2uJnZShTxEfzJ4TKAOIXLWm5Iv0E97fzQmQXyqy0jpXvOQ0tvfhifB
	10L+hh0uu1SbeKUEv4jgr266ZMajXZxyODnqAdgybcVORcaFY9f+qT5tpRUUW0xoxGvpfVTBKne
	moKvq5hXepp/FxYwp7lZsQt0brJJ+91HEMxCRjkZKm5kyX0x1NOgE8KwEMh0GMM9fO9xJ9L0Ci9
	QDb8pepy/yE6+1sVSdiOKUUsyEtaXCk8La/vLX55KnWu8mmt8nGOcnKlPr7OTYsARbgYu4cVYbv
	ioqz7iKDO94+jL1HSatPuCW7a2O2l6ur4xHQdXhwkDNjDCQ5nm3rsoVvxRj3UCZVdQ1USqQDzpN
	hn6Jwe2d8xud8XSdmFdB8lPlN
X-Received: by 2002:a05:600c:c0c6:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bd92d06f8fmr11036925e9.6.1797375645361;
        Tue, 15 Dec 2026 15:00:45 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:44 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 3/7] phy: amlogic: phy-meson-axg-pcie: add T7 support
Date: Tue, 15 Dec 2026 23:00:33 +0000
Message-ID: <20261215230037.460215-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_150047_102809_7C157F6A 
X-CRM114-Status: GOOD (  13.86  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver always asks for an analog PHY, which T7 does not have, so it
cannot probe on T7. Treat the analog PHY as optional and match the T7
compatible.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/phy/amlogic/phy-meson-axg-pcie.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/amlogic/phy-meson-axg-pcie.c b/drivers/phy/amlogic/phy-meson-axg-pcie.c
index 63d2ffe2fee7..f880d7bd796f 100644
--- a/drivers/phy/amlogic/phy-meson-axg-pcie.c
+++ b/drivers/phy/amlogic/phy-meson-axg-pcie.c
@@ -148,7 +148,7 @@ static int phy_axg_pcie_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->reset))
 		return PTR_ERR(priv->reset);
 
-	priv->analog = devm_phy_get(dev, "analog");
+	priv->analog = devm_phy_optional_get(dev, "analog");
 	if (IS_ERR(priv->analog))
 		return PTR_ERR(priv->analog);
 
@@ -168,6 +168,9 @@ static const struct of_device_id phy_axg_pcie_of_match[] = {
 	{
 		.compatible = "amlogic,axg-pcie-phy",
 	},
+	{
+		.compatible = "amlogic,t7-pcie-phy",
+	},
 	{ },
 };
 MODULE_DEVICE_TABLE(of, phy_axg_pcie_of_match);
-- 
2.56.1


