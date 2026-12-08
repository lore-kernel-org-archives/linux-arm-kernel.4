Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91172606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 09:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ms+UOJ/B;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gkLHZXxL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+YV6tTTJy9gk9CqNAvS3DSaBMRH1VzM/wzQbUX958C8=; b=Ms+UOJ/BLAdSiepWc1Y0LTLgbn
	JEA+m1+dru+omTqtdCMqjeOaSY5fm8XKWv/quek5RvmuasvAyhHlxN942iDAscPVKeDQlHRjshWn2
	4GFoz3P/YaJmYZNv5jffndkq/lm7vVr8RrB8WJ0Gmx2atN2nAMzrLfNTW83AqYc+2cyiunSEhzGbx
	NektWEzEm+NzUICeUHGtqtmO9PZS8UDUVeaqoFdfUVa2rAyhVIZAqHj/uL55FxJRLgWmI2n5Rdmzg
	keHnfQOuIjYVM7felGm8h10Bm2Gp9/fruBRVHOmMBSIfwky0kgBEOP9isX1KEA3PaElErFQivCNzO
	HpbBNpQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarn3-00000008f2F-2tw2;
	Tue, 08 Dec 2026 09:47:17 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarmt-00000008ezU-2fF4
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 09:47:16 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so3537815e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 01:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796723225; x=1797328025; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+YV6tTTJy9gk9CqNAvS3DSaBMRH1VzM/wzQbUX958C8=;
        b=gkLHZXxLcBbx8InQE0R/tAI0oJy9Zbb5J5f/Gl9o4MXKkFXgK7bvMs7T8IitgQjseq
         l5KotUja3UbhWQEhwPRb/G0kFFttK0Cu5vcM3Fu6vJ6+Xos89it7kkr/A7YMBdKJTp3Y
         NXXYNCpKwuG9OUaK7DZvo/a95SoD3wil9K9F4kcQNBl//snxYIf+lIzMRN508r6CG9xC
         j99zJQ56nqpOKSVV4qemT0yXYP10v2Dy+sEjXpr+9eUgUZ2kLZjcnd47PviZEWnZfHpc
         kypfOApqGEOqnugPLnp2oSeHvgYq4gadknhJ0vQ22CZhD7cyS4jVEk+6Z5ZqyqLXpOyC
         OxiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723225; x=1797328025;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+YV6tTTJy9gk9CqNAvS3DSaBMRH1VzM/wzQbUX958C8=;
        b=txCNwEnJBlknJyLuKhtaIE6h1YnpayUiGVJkImIejty/WntC45GqkE/ahjf53JP2jl
         4w48OukxmPgnnhlOiSiAOFwyZgxJf2HHi73eGh/EiTypBEARq2yrPECSEeiJH+3qiSR+
         KjOaOCDl4d/hQQkiuxwS4qQyIIOf5K1Pu0jwFYHAiAnrtrVhVdUT7HACJyr8Ti2X1w9Y
         e6klIgHJCDFy/CkN6+FXohDEScinpv9Xl8daw35UUpcIfM0bddFRLmdbrK6U9M0L8rqu
         MoOcvz+72/YDPsugJ5H5Zp2PeIOAjldqgVYiNezl0Qnx01Q+y8RHgwqN5L2d4ajzL8lu
         VPOA==
X-Gm-Message-State: APuU4Z8W75zaUKZ96SxdzRcbnzifBocZeK2wOJUP/6IiMJlHxB1PyLMP
	4j+ed5TzMeLT8b1iRHeqzy8UiSuJ/WSVzmeOs8N3c563Hrtri8pM9ka6n41gdP8SEygvdmI9atz
	Gpj3N6QA=
X-Gm-Gg: AZFdTZfyMkrfXgqIDJ2uISropeGiN4z9KaCmNvgiMeo4sK2MOUQPY7RTYvvW74e4rE0
	W+z8aBbRBOcCdJKQHluOTEsYuELSd0ypAYGRzYRYmw3Fpm077VCyWHp4/BhHV7OSTQX/Ki6/yO4
	aWozt8SJ9bVcdfZk/DYd429jZ9JPP7ULgEmnm2LFNhGQe4WJAuErSEwiyz3X/N8zFxFqfCJBvph
	ehFfxjQEcuRRYNw0+6PstBEPpjguCmT8Od9Gfd2q1qPi5yln2QgUiMT8dHFkn2L8e5pvTlsC3f7
	TealI9Av8n03/wZ8ila+nW0YC97rY+GYWEwZNY8yakMgjEIHpn1BQI4L3akmaAN985GITnWHKRo
	942e429qrAP/qeWqjb8z3M7rf1bUJifc3TTxaWDzTQ4nsXFbDLE3ZiW5CWRfPKbj+8CwR8Z5K3B
	kozp/OpZYLkd2wECDlIQbRmT5ZhnXdMP6RkFu3Kzec231ewllZWK6sr3JJ8K187dDTv75P0hG3Q
	RWr6KErkyNUKlEKPMPADJV7G4L+mWWP//ETeV1LlYOnHwtQxJhSqo8F63Nt3p4tI7l5ztSPbNPc
	JEuJovKUscibmXQEwWrE1MC+D0UpDAEwQPqliOTnS/8c5/AheXERWfhQuMRhH1XzeyCoiNPxCjI
	HC+tolVmojg==
X-Received: by 2002:a05:600c:8b56:b0:4bb:6a78:7c42 with SMTP id 5b1f17b1804b1-4bc06ba0276mr44843265e9.1.1796723225053;
        Tue, 08 Dec 2026 01:47:05 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf4d26sm22726205e9.1.2026.12.08.01.47.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:47:04 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Nishanth Menon <nm@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Forsch <alexander.forsch@bytesatwork.ch>,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH 0/2] arm64: dts: ti: Add support for bytesatwork byteENGINE AM625
Date: Tue,  8 Dec 2026 10:46:50 +0100
Message-ID: <20261208094652.524712-1-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_014707_949117_3E723A82 
X-CRM114-Status: GOOD (  10.19  )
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds Device Tree bindings and board support for the
bytesatwork byteENGINE AM625 System-on-Module (SoM) and the
byteDEVKIT carrier board.

The byteENGINE AM625 SoM is based on the TI AM6254 SoC and features
LPDDR4 RAM, eMMC, SPI NOR flash, and RGMII Ethernet PHYs. The
byteDEVKIT carrier board exposes interfaces such as Ethernet, USB,
CAN, UART, I2C, and an OLDI/LVDS display interface.

Note: The display node references the "youritech,et050wv05" panel
compatible, whose binding patch has already been acked by Conor Dooley
and is queued via drm-misc.

Frank Obergfell (2):
  dt-bindings: arm: ti: Add byteENGINE K3 am625
  arm64: dts: ti: Add support for K3-am625 byteENGINE on byteDEVKIT

 .../devicetree/bindings/arm/ti/k3.yaml        |   7 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/ti/Makefile               |   1 +
 .../arm64/boot/dts/ti/k3-am625-bytedevkit.dts | 351 ++++++++++++++++++
 .../boot/dts/ti/k3-am625-byteengine.dtsi      | 322 ++++++++++++++++
 5 files changed, 683 insertions(+)
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-bytedevkit.dts
 create mode 100644 arch/arm64/boot/dts/ti/k3-am625-byteengine.dtsi

-- 
2.47.3


