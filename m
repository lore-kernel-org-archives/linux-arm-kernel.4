Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B80606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 16:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4dncF1TD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1ALOKfYbw3aF2ZzJhPAifb6pqliqp6hfULOgQXLUM1w=; b=4dncF1TDOlpghaG6egNv6XJoKW
	nPsIaTwo1yPEke/VA+s+0FP6J90Am2yrDpxGCSvnN5TQj3yKH9hgMMhCDciedsQtMyL6mMoZXoNHG
	dkAhbnu8dZqxmZMP4aMeIa8TsiiIOJJXpCzsg1xl57A7HOsmNBk2J19wAXEOvZGimcmYMvgssixwf
	twqUQ9OMsJPnBWAbUORDeU08+PEw611tZJcUfCW944fVVRvE/2tNB5R3RY6kabrJX2lNN95uq6Cdz
	1d6SUsAOnKWVNBsTlZDv16NqftnoEkGLIIGuJuWTu/aYXhAt7LtwoaGRDOc//RI5UfQxTwNxuM0U+
	6UznnXVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrco-0000000EKBR-14Dd;
	Wed, 16 Dec 2026 16:13:06 +0000
Received: from mail-wm1-f50.google.com ([209.85.128.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrcl-0000000EK9i-2RHB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 16:13:05 +0000
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so16197605e9.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:13:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437581; x=1798042381;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ALOKfYbw3aF2ZzJhPAifb6pqliqp6hfULOgQXLUM1w=;
        b=WCj4qhX79aH+bwcSmjqxG7GGrBeD8vbQwhyxSjjDbHQkI7K1mg9rnSNjqzTvcDxB7W
         Vn0tGCJvX96NnqvOqBOkDWGcYpodMjYe/BLe2jFIl8N/DhcBmyFdaZsZrgFy++CSTB8A
         PRRH19dayVBCpiBy2J4N8x28S0c84aa09nEjWFVXk9B2I+xVPn8jkntLkJjST3Pa5zCm
         en9aPZeyvS11RJpAzdsrORVU+ueNmBZjQkQJj8HRMi/bAb5othYQgqom73xkA8jdkSC+
         uE3z3+l7J3v4yZSpGfNVFNX3q4+r1N+rY2prw15mYmmyCKvniO/uSdoAOfvO2u4nwSW5
         Qcjw==
X-Forwarded-Encrypted: i=1; AL+hErHyQ5c90USd2zewq21WgSudLkszTZ+i+HYGURJyXoXjNfVKq0Be9QKUtvmhf0Q+pZFQPzIOHRV7jgileVoMSC+F@lists.infradead.org
X-Gm-Message-State: AB4q+uHR6DrzBxdIR0QqloKzFObHCAwh639AzRYzJW5Xp9XKGxWDiWHt
	8xMX9xP++lp1Dzzmlk9g9QKDX+vQLcm16pHQ7COvSDvDpETeFw4JPmgc
X-Gm-Gg: AZFdTZessgQecZTA8XEQdsIj1BCKj9EscrXf29L+DEx+pLvzTMiHqTpGL0P66DHuamK
	ihjxa0r+IdVZZ9oSlToiWJwSrbuOjjuytE7dFg6n02ZTzIUKULL9dXdHJ4QaoDWdfaGEBGN1n/W
	zo02GVldzQtT4Cl0pMwU1G6/HlXiIQLJVwm0B0OrxRD+DzdPE3h9zJ9UVwYuWZwgYr6w47bVRyZ
	1WsNWDjore4lIkUIW70lDDMYp9lSjv1g/W4Ust1+rqOvKOXgUbNjuCGVM5WdkxYtpExmmQkNsRL
	SPEiOCNyZSqnd+h3me3GNoR6f/zIsXxAa3zoJwpQBmw6Ghbzn6AZNODHRi/FNhL604668zl2VEx
	MQrgmk8KdUh26Vy7LCVFgURw1hK5rC1d7JKyXdc95pYvXr1iLenU9dd60qB5/ZSbTs+ZRF37qgk
	0dyqW2oMdjKE2dT7fts+kes4fh8Q7yvTL0EhOa11fcaAcR2FE/RVHBo+4hXSzbrFaQYlD/d06ql
	Cvk+hAY7xF8nIY0X2xsIX2L7aqIelaycm7gTxobqxIm6b2NKiswQaXBmFLnLFBS/bMOt72Xzwgp
	oIqw3nc1rBOH9nnZH3wfDtfFOdvk1kQMGpX/62WL9pMJxQJNhusCa6ja/MrpUZJbUtVYOmG58Xe
	RwmGOVuQVhCkpLBV5AeZWUIWWnoeC3Yqz/ILCm1157YMSlFU=
X-Received: by 2002:a05:600c:3b8c:b0:4bd:9511:486f with SMTP id 5b1f17b1804b1-4bd95114e9emr35146355e9.9.1797437581432;
        Wed, 16 Dec 2026 08:13:01 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm146677675e9.0.2026.12.16.08.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:13:00 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 0/3] soc: amlogic: clk-measure: make the T7 measurer work
Date: Wed, 16 Dec 2026 16:12:55 +0000
Message-ID: <20261216161258.1715473-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_081303_840886_EBFADE6B 
X-CRM114-Status: UNSURE (   9.79  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the T7, every clock in /sys/kernel/debug/meson-clk-msr reads 0 Hz.
The clock measurer registers sit behind a bus clock gate (bit 30 of
SYS_CLK_EN0_REG0). No driver claims that gate, so it is switched off
at the end of boot as an unused clock.

This series lets the binding give the T7 measurer its bus clock,
enables the clock in the driver when the device tree gives one, and
adds it to the T7 node. Other SoCs are not affected: only the T7 is
known to have this gate.

Tested on the Khadas VIM4: the measurer reads the system clock at
166.66 MHz and the Mali clock at 799.94 MHz.

Lucas Tanure (3):
  dt-bindings: soc: amlogic: clk-measure: add the T7 bus clock
  soc: amlogic: clk-measure: enable the bus clock
  arm64: dts: amlogic: t7: add the clock measurer bus clock

 .../soc/amlogic/amlogic,meson-gx-clk-measure.yaml | 15 +++++++++++++++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi       |  1 +
 drivers/soc/amlogic/meson-clk-measure.c           |  7 +++++++
 3 files changed, 23 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1


