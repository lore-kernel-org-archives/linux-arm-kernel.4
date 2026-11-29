Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB5BA606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 23:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kvcpIsPe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icthHKWG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=76M6XthHXWLp7J3iZOe8U5GTVDSzZ+2tPfq+hEyB3Ow=; b=kvcpIsPeisCON9
	dVO6FR17ZTgBXiEc8Zh5cesPEqYo0eSmkPgirmF9XCiHOH76FfO6Ausf05+qSDZ0MWj6Wauq70t/6
	Ohg7JvB4HkK9bLDmrG27koNAo5MhB7cybhOz7G6YKpFfTJhUgogyqabojRksiFBn4FQkRoO/Z8vie
	HT6hh43KiAFPZLYaCqev2KnnkwAaEkLZMW1ml0ioxs1zb9lProJIxaNnHkcZ2HngYrLs0wyfdaBVE
	jw3rZUnahXPkboai7WrY1VtSlQgvwQStFfg3PL3AojlB56Kv/OZqFrqH+oNs6Gt+x+3I0hktbChO5
	UhHiZlW2GmblIjJJqD1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXoYU-00000002e1B-1je9;
	Sun, 29 Nov 2026 23:43:38 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXoXx-00000002duc-31v3
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 23:43:10 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so84555325e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 15:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795995784; x=1796600584; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=76M6XthHXWLp7J3iZOe8U5GTVDSzZ+2tPfq+hEyB3Ow=;
        b=icthHKWGFP40TnNP0tdOEJo/t2/Ij+66eYlgkJvVBuhCbHA5IzbKpU/oKiPMyOfDpP
         YBocNpwWdFXLQRk4g+ByqdYm/tfaYhC168HiWKr+/NxIgyBPSV2frzHF/Y9rglnnXFUB
         cka2NyLEUnCeUsp+QbijSVCqj0NL9rV6YGfrfCu4tI2Tx0mv6FhcuUakfqo9113n7UiA
         hWDeQ1Y+Lq4W9Rjjty0g1/k1wT9K9h8jq643OqMMVfl+y1QEDyAExi4fCVvKizbxNT7Q
         048bHxNq9R9kcKHGxKiV+kY+uR21RXlLtRhqVUhN3qvdQgn6XPYeFIPyquUpIO9yJ4z4
         mohA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795995784; x=1796600584;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=76M6XthHXWLp7J3iZOe8U5GTVDSzZ+2tPfq+hEyB3Ow=;
        b=O13INcalgVu8JvzzqJSEKe/FJRHgG5k01EAO2GqTZf45nDSdMuOo61X4+OPqv5lwVy
         5MPrPwnsCbwaoHKaJvR/Y5axP5X9QeSLB/0HtrvSKO8HHGKdDZZYlqEeWbiavoRG8LEC
         2mkMQg3jdUNtaOpsfT9iQhbGMHOM4qp7RuTB7gh+MkWEu5yhtQOun+TrCqOplSLZuQCF
         DeKLmm3e3StELOd0CBnh6wZKHcLqnshpG3hqkSZmIazB5WeWXbHt/SBnavr4ciHeRmAa
         NNJ5KWzIDY9D3jhsujE5ESs23yBfp4hWzt8YHZKu0dy8VlRBIbFyzyEE64kKkkN62Bkn
         omNQ==
X-Forwarded-Encrypted: i=1; AL+hErGXTFiWIOaBurLtIfMg4OX9LgmdoShowYJRjD3hWalobfbY/7YeBKk9RBB+hXSV8uioKElkiANjfeL+Sbgkhank@lists.infradead.org
X-Gm-Message-State: APuU4Z8TQoruU/6EJiC92j7q4i1eHoNYuSW87AcKhZH+OmDFedZurfOH
	YqiAHxB+qYebao6PHCj9IXTBcWTT46QEotMoH/+1xbey3OETdwv4r+5x
X-Gm-Gg: AZFdTZe2V61rPHmygAwS049ZzB6Q0NpkvLORjCBz9EmE+xG0znLVNsi97DQbFXcWy1/
	fe3VM5hTkNH7o10l+kicgYx1U9KvcrwSLrA1/mRHFF90ljWTHHf6zcQTvcYMs3bH+ra9cuLAhJp
	/esbF+hzX+H45rWN0Zgf0xDlow7qWj8ORCRvVGojHoV3A1nD3WEd92aoBPWUz3ZB9QsxDCFclFQ
	6QIBzkS2aZ7pmDNEhkp22EaLq3CK6I82OB1sXbZ4JREVa1KvXrCDfnfgHHQaNFcyvZB/ZyOgSQl
	jiY7zPq+0ysFctdiEymfBeGknpv/E5SXTnrWIIu0hbw42l8kyd6AApKssaphJVS5Sf/0a8husqJ
	n0UyXUMi0x+tbU5NBJs+E0/cBCHiSG2hcAKlENeFZ/ZIUYgssl2En3DgRsEgg0XVJYRrWstEfxE
	+g++sEbeqiLyqIHgOyre+mdgvcYwsllrm4AoXvTA+EgonpVk4nzM9+ipSdheTStCf4jjc9JIr51
	CQilRlHHCnX/YZQ7kGQKW9YMHLEWKboXkam2s+S11Qh28sTslf7f3XNWNqwYiHMHzHnGEXj6PHW
	id24Lf2SQGlRmVbY/lFr
X-Received: by 2002:a05:600d:6512:20b0:4bb:be79:27 with SMTP id 5b1f17b1804b1-4bbbe79013bmr68792465e9.29.1795995783790;
        Sun, 29 Nov 2026 15:43:03 -0800 (PST)
Received: from debian ([185.57.100.179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm446591005e9.3.2026.11.29.15.43.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:43:03 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alistair Francis <alistair@alistair23.me>,
	Andreas Kemnade <andreas@kemnade.info>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 2/2] ARM: imx_v6_v7_defconfig: drop the SY7636A MFD option
Date: Sun, 29 Nov 2026 23:42:07 +0000
Message-ID: <20261129234207.138115-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129234207.138115-1-pmazzini@gmail.com>
References: <20261129234207.138115-1-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_154309_642879_D00F6C05 
X-CRM114-Status: UNSURE (   9.65  )
X-CRM114-Notice: Please train this message.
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

The SY7636A is no longer bound through an MFD.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
 arch/arm/configs/imx_v6_v7_defconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm/configs/imx_v6_v7_defconfig b/arch/arm/configs/imx_v6_v7_defconfig
index ed588add8d31..f02b5605e533 100644
--- a/arch/arm/configs/imx_v6_v7_defconfig
+++ b/arch/arm/configs/imx_v6_v7_defconfig
@@ -239,7 +239,6 @@ CONFIG_MFD_DA9062=y
 CONFIG_MFD_DA9063=y
 CONFIG_MFD_MC13XXX_SPI=y
 CONFIG_MFD_MC13XXX_I2C=y
-CONFIG_MFD_SY7636A=y
 CONFIG_MFD_RN5T618=y
 CONFIG_MFD_STMPE=y
 CONFIG_MFD_ROHM_BD71828=y
-- 
2.52.1


