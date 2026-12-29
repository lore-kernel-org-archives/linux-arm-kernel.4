Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7019606A6A8
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 20:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DRjxweTx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVGRaaC3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uij8G1X3ZZOEwPDHsW+0JuA9d7E03GZMUDoR2gCIhYc=; b=DRjxweTx3tj7ww
	erVI3wwxD1XgN1DKpKYoEeDBbius/rsc2rww5gyEGvWy7DdSpaU7T0wVNfjrtSfta+/vF2q568F9J
	EZgppjkMR2mLZgK+y5qfLYeXnAPe118fNyLoDAhh1qPOaIgR68fJjlqQUrSEE9QWhAgwTcwas5YG5
	6yEcZZgyPsReigFRjkyjceAV+b19qXLypEGXiKB7+vPwFJZgCaQDODVHh82m3iV+18zFUEp8ckz3w
	yQBpHTyPK37pOUZjEp1S25P26PdtIWOpWqJP3cr5YHexCOObWqvOcifSYHjLSHkw3R5M86RdYFJjw
	VGFEgtgmvrR9xjfOLjZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidmN-00000004YWz-1dEN;
	Tue, 29 Dec 2026 20:26:43 +0000
Received: from mail-qt1-x831.google.com ([2607:f8b0:4864:20::831])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidmI-00000004YUR-1HRS
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 20:26:39 +0000
Received: by mail-qt1-x831.google.com with SMTP id d75a77b69052e-55f5dd35dd8so64387621cf.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 12:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575997; x=1799180797; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uij8G1X3ZZOEwPDHsW+0JuA9d7E03GZMUDoR2gCIhYc=;
        b=KVGRaaC3nGAtU8RBI/nf4+4cz3IEEhXblRvBR5fPcH81yrFFJ6Bdu39yMWUZVzzfi/
         WaRZVyffZWGa1mBjhxixKzBEPAr4pH9VUn5pbT42KmdGuSx/tW+5wJSLe2EMerabAHWe
         P08FV7EKRamDRBFwCjiwJsqymQoRbcSxCbXDFP1TjhH7iYfZMOHKzRjD5Lx6xBFhqv+s
         ISVvYfDsAGDcq/iKAR2J9+dMCF14L13xxUWHQQtTmndHOgbInCvbcQO7gxxe+pwjLNEX
         c6gpC9ju5nDWbdrPQ2iLlf1fQZ9HZMIP3TXF0DCP/JflJIBjzasTVdUF0H0E294+zd2r
         T/0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575997; x=1799180797;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uij8G1X3ZZOEwPDHsW+0JuA9d7E03GZMUDoR2gCIhYc=;
        b=z/mgpkbTxCn+vV4MSMVsAsGdtX8/MgWB+l0Rv9XxnvqNBbch94Aj8K5BDVwZ5VI45h
         9GxHQGWXBNhOT1TS5ImhQ60L7RAuGADy6GNPYjPMDJ23dXwfPDBDuOTVlK157aONhYys
         z620sRWi6Dy5bPibQB1H8nG60sQMAgv/XZuBK+l4dD428yC+7/8TARbOuxAxOvIWMLfs
         7LfeRHFm45ZD6VNvc4N9NMTgOD3aDhH9PVGmvHVI30Yfj2BYdCynefU80faJY6DG/8ox
         u8cl/P2EmMMTEumL3HibSv3UTbxBZJM3/Vew98R9daP1jrdBMHs3AqQBeaEJ1vRATlQV
         BEUA==
X-Forwarded-Encrypted: i=1; AL+hErHnkLiwMhylxrTyQeGRLbSjRVL+fCnYSSKeNdbf1rE02MMB6kIM4w6l+tiL1kmywJuS/ee9dnz8u6vbROVRKMfF@lists.infradead.org
X-Gm-Message-State: AB4q+uFGXiuD9U+tYzobW1qpmpSd+PY2Zj5/v5TFIt8F8Wp1gRqVda3L
	Zs6ECKre32iKxwuTNZchiMKsKD8ywbu5jrO62hoQz3kwKDKqRnfc0Zjs
X-Gm-Gg: AZFdTZcGRf5G/ecIRG1FDgTU8z7OyCcSO+oIkU0H4FcsKd2ezPZJOIcIhL6ujdnWneC
	jE83JyAfPTXQMkej7WteQWCBPm2Mp+6G/ZCoYxuImZs3Vh8gkyk6+KAK40rUUIa57RCxDZFQznR
	noL7sBy+3AeoJIOQYcXIGeeRJLGiyJV32RlTNBtdS/XQowDDa5QZ+7xPCCdgsLDqA4CB4M+hUJ0
	H+CJr3ovUxpjJeAh4tfN0EPkXOQ3CXrQI52SXs4W5Mh1FNrmqGDTaaUBo8yz/IPU4paL+i82o95
	o2zuYmwWLnvtC7IsMEqwws3d6Vwu20ccGUwsnuX3YpIfLJRc8j0MGAHkGEU9dlhj591aoVrUHvB
	Y+kR/j3C6Sk37gRI/tn0DfOkqtun09O3BRe3vmCLrVLkY6oNhJeouKQbfehP/XsKYbXlr2nVEi0
	PDzf5YnisdZAr4ZTYnNYUcBdDRoQPxrBmrRuYTzgxgrBNx7rVs/oSF+EBeu1Sym8tXm5Y8/79WV
	/3Z2+R+iNacLuNozhPN4cJPFUvbeBA31viyMJSuhG+gQNdIOMicj8JveuIE3IHZbyfV+7C94ZRr
	l7Tzi5JpckvGTV5oakWDctUQwzG/nJFmBDlclAUxGi412j/gsOJkjRmOkj0oWb4gmGxZ9wHNQz0
	1Z6yMzM/aG96JFvkeIy7cC3sRFgBze0V2RvkJXPBBTc+cBpV9C6QZAw1MjFMo
X-Received: by 2002:a05:622a:4c9:b0:55d:25a1:72a9 with SMTP id d75a77b69052e-5608f46b2d3mr385996781cf.32.1798575997105;
        Tue, 29 Dec 2026 12:26:37 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:36 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Steffen Deusch <steffen@deusch.me>,
	Arjun Talekar <arjun22talekar@gmail.com>
Subject: [PATCH v2 4/6] pinctrl: samsung: Bound the gs101 wakeup mask index
Date: Tue, 29 Dec 2026 15:26:25 -0500
Message-ID: <20261229202627.735341-5-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229202627.735341-1-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_122638_376007_3309E4E5 
X-CRM114-Status: GOOD (  15.01  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

gs101_wkup_irq_set_wake() indexes eint_wake_mask_values[] with bit / 32,
but never checks the result against the three entries of the array. The
gpn banks of gs301 and gs401 are numbered from EINT 192, so
enable_irq_wake() on one of them would read and write past the end of the
array. No driver does this today.

Check the index before using it. Return success for an EINT without a mask
bit, as the vendor driver does, because there is nothing to program.

Tested-by: Steffen Deusch <steffen@deusch.me>
Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/pinctrl/samsung/pinctrl-exynos.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/samsung/pinctrl-exynos.c
index 03dbce29104f..61ecd2aac25a 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -422,6 +422,14 @@ static int gs101_wkup_irq_set_wake(struct irq_data *irqd, unsigned int on)
 	wakeup_reg = bit / BITS_PER_U32;
 	shift = bit - (wakeup_reg * BITS_PER_U32);
 
+	/* EINTs past the mask registers have no mask bit */
+	if (wakeup_reg >= ARRAY_SIZE(eint_wake_mask_values)) {
+		dev_warn_once(d->dev,
+			      "%s: EINT %u has no wakeup mask bit\n",
+			      bank->name, bit);
+		return 0;
+	}
+
 	if (!on)
 		eint_wake_mask_values[wakeup_reg] |= BIT_U32(shift);
 	else
-- 
2.98.0


