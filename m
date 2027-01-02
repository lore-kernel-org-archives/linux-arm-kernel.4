Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2124606A684
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 14:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fjNHrtvE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uSR0XkwJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iznORQnPh0l896eMOyHL5zzVDDxHPwKyq3qm16tzgNQ=; b=fjNHrtvEDGUOk8
	qs5ggtsdqyvB6KaG4bhOk7SQu4SpdrpNR8C4aLhNTu3j9h5+VMg6+Mqp3b9cuSF3e9XrAsHx8UhKz
	arfp/GFCko0LwfuMjg+7oQWiz/QWcXxOGdGmmypOcwZjHMW7skss38znnoCUQJEOWOH6hRlC25DtK
	myJnzQB3kOx5sLAo9G3C67GlZuY+ORnhA3XOnniLhMDWneKuOEh6WAppSDOhJSjvR9zb77psz+5OM
	0LHq0dzmUumyAF7rYMGSKSPfy42EW/ah6ZhNZy2/9J939Mw9d/MCnVsqv9HVWh0NFaWDc3UN48yz4
	RtzcrSYKHKd+1Dj76Yfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzjv-00000002b23-2yTV;
	Sat, 02 Jan 2027 14:05:47 +0000
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzjt-00000002b0s-1oDF
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 14:05:46 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f776e574d7so92839305ad.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 06:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898744; x=1799503544; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iznORQnPh0l896eMOyHL5zzVDDxHPwKyq3qm16tzgNQ=;
        b=uSR0XkwJfg/8cjFq8cFumrxc5bSfpmqqiB38ZcOjnsMUjEGl8xfKjk9vkhycUFnZGL
         yYG+xzOilg+tiqM1vp/byYmobbIaP3jhG8rqSBNcxdx2tdDPvqkmGgT4fnDJJcEuT0Al
         nWXebeWd5z02WLK/+Aov1b3Rwkv81R2k3/UggN6QPwFRR0YxVGXmUFxCH6SrqHAfCV92
         KSpvDuU5yZBAQjLW8lkv4u61jmrKa+9sbvJQg69ArMg4PbgKL6txILF1uH4uStGia7uu
         1Z0onSsXjVdOQ62P0JjNvFt9vqXqHCV+nf12H3qQ1/ViUJGVEHc87yXhq+IcDOdQg6hh
         qdbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898744; x=1799503544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iznORQnPh0l896eMOyHL5zzVDDxHPwKyq3qm16tzgNQ=;
        b=IX9llnDbrc8LRZa7QFS1K0ZKDbjjHfxQLZQrcbXuPa+99qirS2tqCW6otO/TcL7eNn
         qngPBH3XzDVy30XmsY22Zoa3mCyypJqFsaw61FOZiGMArRT4srj2AdAPFqIm6AcXcACh
         f1KXvz5U5yMY4uba/bMvNwzIDzlzJ4Ok0iNjPxZe58m6DldydxoEt0CY5oLUJISF4BOW
         DNrfCaPTtnjCasr4AjIzJ8XRqPZHeEtGcv8FTqyh7OstsKP+F+MeyeVFoS3fLrNoqUj6
         UPKQyAsdTAxXCqM6YRDIsivseg8WpjjcVpBXQwRt9M2zWJ2qEZlEFWtMuJCAqBGcOJKI
         IUIQ==
X-Forwarded-Encrypted: i=1; AL+hErESvwHkLWhpqqP7fF4jc/u0ndkzt4O0QHWVqKUwGRVffpHt/b5CtrLRA5YR+4clrsMbJIGT96wMJokL0gkXuaF1@lists.infradead.org
X-Gm-Message-State: AB4q+uFKZZkhpe1vWm1/HiUIJ37YpE1BrQ0ZxmandjXK9dR6SxHlb44C
	MX556RDTZz6kEXJuCpZ+rURThT+pOZbUyvyQPbkFsjmnToVXNqtngUbY
X-Gm-Gg: AZFdTZfBOPpuPIUAL/b+B7HoHn8tXmEO8uQpOOyqf4C5rZQcb9Giv9sfl6ScaXSoDWv
	2ousa9EP+ZBU14zyh7HgkenWLUNXasmzeO7XJlXaq8SwEAc3Y3md8tXeNOyXn4RAkHiMSoOuIRp
	5ubOPsVsEF3WmsXAFRMK62isNq8q71hlkm5L1UVwfkhFk5XZ6DJ9GfPrk+7RtReYjaIgv0dD3Zg
	MIldu1u6V8GnIQfAsrHuwfuWLTZ4oKG4zsEAqkCk/dJrxWv3CSUFxdOlP6XS5MYAqdQhH7Tlr56
	jXitQlo93/Q77eVfZRpR3tQoiaGR8A8hxpGQhCUIRjojw0k0UM2rDCTnNzMF1wFznIhZ39O0x6g
	WqB2jVFhRKYyjt7Pf3wuaHRA6A6UH4tKAxmsT+aU3DA2x9E0sejMxKjlMHzAuClHA1bugSz5dqH
	+wprcRPOO7eb3gpxy0wrHt6vI1vOkAixENSzhcR9qx4Zd3TjHC4e/kBEhhoTcT8xF4v1qKuV7ok
	zZHozmJjyxTeIpfKqFqKvUKtsp8ImnavsHoNDys/qs5ukvLH7vcUN0dmMTCuzUPLKB/s5014Cjw
	7VSPkU2RRQRe+aLn2wJpCqbsk2Z8gTxkoACFtA/1ICWX5vITGApVxuQYiL9Xxzc3wcNFVlABM0R
	OTZMWDkJNCCAfnbUXlkHz3Ip6dsou/9B1kUpbBPTGYL0Pz4rD
X-Received: by 2002:a17:902:fc86:b0:2cc:6018:f030 with SMTP id d9443c01a7336-2f77210e8f7mr278465355ad.14.1798898744403;
        Sat, 02 Jan 2027 06:05:44 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:44 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 4/7] reset: bcmbca-pmb: Add BCM47622 support
Date: Sat,  2 Jan 2027 22:03:59 +0800
Message-ID: <20270102140417.1204477-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_060545_479872_95BA8F4A 
X-CRM114-Status: GOOD (  14.82  )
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

Add the PVTMON acquisition reset of the BCM47622.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/reset/reset-bcmbca-pmb.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/reset/reset-bcmbca-pmb.c b/drivers/reset/reset-bcmbca-pmb.c
index 80159b92de88..c5f64d88e03b 100644
--- a/drivers/reset/reset-bcmbca-pmb.c
+++ b/drivers/reset/reset-bcmbca-pmb.c
@@ -16,6 +16,7 @@
 #include <linux/reset-controller.h>
 #include <linux/string_choices.h>
 
+#include <dt-bindings/reset/brcm,bcm47622-pmb.h>
 #include <dt-bindings/reset/brcm,bcm6846-pmb.h>
 
 struct bcmbca_pmb_reset_block {
@@ -110,6 +111,28 @@ static const struct bcmbca_pmb_reset_variant bcm6846_pmb_variant = {
 	.num_groups = ARRAY_SIZE(bcm6846_pmb_reset_groups),
 };
 
+static const struct bcmbca_pmb_reset_block bcm47622_pvtmon_reset = {
+	.bus = 0,
+	.device = 2,
+	.offset = 17,
+	.mask = BIT(0),
+	.deassert_value = BIT(0),
+};
+
+static const struct bcmbca_pmb_reset_group bcm47622_pmb_reset_groups[] = {
+	[BCM47622_RESET_PVTMON] = {
+		.name = "PVTMON",
+		.blocks = &bcm47622_pvtmon_reset,
+		.num_blocks = 1,
+		.assert_hold_us = 1000,
+	},
+};
+
+static const struct bcmbca_pmb_reset_variant bcm47622_pmb_variant = {
+	.groups = bcm47622_pmb_reset_groups,
+	.num_groups = ARRAY_SIZE(bcm47622_pmb_reset_groups),
+};
+
 /* Best effort: never restart a partially reset group. */
 static void bcmbca_pmb_reset_cleanup(struct bcmbca_pmb_reset *rst,
 				     const struct bcmbca_pmb_reset_group *group)
@@ -208,6 +231,7 @@ static int bcmbca_pmb_reset_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_reset_of_match[] = {
+	{ .compatible = "brcm,bcm47622-pmb-reset", .data = &bcm47622_pmb_variant },
 	{ .compatible = "brcm,bcm6846-pmb-reset", .data = &bcm6846_pmb_variant },
 	{ }
 };
-- 
2.98.0


