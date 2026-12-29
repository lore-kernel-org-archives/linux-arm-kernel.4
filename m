Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BB3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 11:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=psbJB1hC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=iGTKdShC;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nwZLbliL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=21OTBwmFGBDowCtzk3qFwOVLwnqg8x0kxsEEL2P0RrU=; b=psbJB1hCKZ7fLsSwCOUx2U/7sJ
	6USHz1YC4H4C8y3l3T8HvOD+/8bOUanEao9W+jsR1blOVSasGsz3I3PwZbiGNLkbIC75qBVGJbIyz
	uO0NeGGHeKwZ0zXNhRocGa4sYbwc3LW3Bkw6CDDEJ2zzGnJ1FiB+0b4hoBGAqs94+8hviHVAEbNup
	Fy0iQ+Y8yOUX0sAY/9+QHytk+E0CCDPGOksnwxJ2nUrzcCm+UaWq/S0j9d2HY/HBqXhVAjsbdc4Hj
	B9OpaarZXHzbIjbelg2RmXEGvVpz1irnjtRWgcThbJe+5abGaoprP8hbWUJgPXMMSalKcYXefL5zB
	PPjtqHVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVcp-00000003sOP-2Luj;
	Tue, 29 Dec 2026 11:44:19 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVcn-00000003sLQ-1oYb
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 29 Dec 2026 11:44:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-Id:Date:Subject:From:Sender:Reply-To:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=21OTBwmFGBDowCtzk3qFwOVLwnqg8x0kxsEEL2P0RrU=; b=iGTKdShCpv/lP+PT6N+4kIU5o+
	x7fdHxpLYVooDdxIMNBE10rHZUkJZONYQVB0u2u7LJ2Qm/boWmbqsRjTr1HjblNhfjDtkVQ9xZsAp
	XgQrqjQ6Vt+cvQ37zVyV8FCE4b8iM6/s4W5tFrgO+Q0NZQnQDXiFG0qKvldP9iptmdCKXoSp6xJ8D
	LRTaVKpsgeAaH5k+zL8V75P2g/sKTP9EYCa6u34oZGHbZEg3umrmyzdnPHAMpjhJk8LyC2IDG9qF6
	jVjjJNmUUBm3FE5XxskE83r5Fx6OzRBX2hbXD4QAjC1bjORsi5BokYQ7umQxfmFfYDnZtuSDUh/QI
	1yNBRBdg==;
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVcf-0000000FZhY-3kWq
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 11:44:16 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso43614925e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 03:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544647; x=1799149447; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=21OTBwmFGBDowCtzk3qFwOVLwnqg8x0kxsEEL2P0RrU=;
        b=nwZLbliLhbKyN/ggvlXrhsaw3E0UHdw4SYouziNmKdDy08d5hFF5PVmPMOXFSWSz0N
         5C1kBauyubp8deTjO8+Bm89wmD9yuNnrbR1I113FEiwvwCTTB+It7VW83FXZEAAQfnQ/
         4fGGTOLV3a8779ttmnPEuuCAYNuwnv9+XfSrDI+ro9vBY5By/nz5/S8fvxVeFrUISqWU
         du4qKWqXCDUyoFY/98E6EnblO/JEgclJDQ0VeGy6abPZycFsrAGDS0Gh5QA+F4sOxi5i
         CJftDOsior0/JVmzD/4+Q751Q4TZUnNbIg3poo0deVvU2A2zLU5iXi8zeRdkLZT3DXZt
         vykw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544647; x=1799149447;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=21OTBwmFGBDowCtzk3qFwOVLwnqg8x0kxsEEL2P0RrU=;
        b=ee7pBKl2dQya2IfcACFaezezaAwYZfYMI8C/kWRnWuWJtv2+H4nBWl7ZrXPTOSEjH2
         7OydCaGyq1Wcdd2gd4MKcqHsrCP6gOuuGm0eXLCa8S2odm6TY+aIEioMNuvZEvx9S8r3
         rM8ylw3JXA3GSYQKZNjXGy4cEa2viD6BRYh2fnkk2yiwJ2q8Vwmh+jCGZycuLARL46vJ
         7PEC5MmMb89YBinBaIAxP5XsNTkZ5YeGfkaMMjQwfnoof3GqOsmDhlpvNjiVWygY14ND
         DsyUhM7tMqHSfnG1bKuYSkmAS+12MAljWCV1jMKbGX5pL7t+CSG2iYDov3C5KU15eTyv
         ttIA==
X-Forwarded-Encrypted: i=1; AL+hErEN7UoTBkV0S4nNeE5u0zf1P0+ilv1TuQ5zHmTlLKdmBOO0yPq4yrZl0/IeFdLy+bMZlD3GVe+kAvMMC0RCVlwP@lists.infradead.org
X-Gm-Message-State: AB4q+uFz0pAmHdBbacL7FTnwDdr00j3dwDTG/h4mMYPu+Kn48OLuBujj
	4HkYulbr3L6dZQcnqwvSl4FbhmPUYVheQl38hQm0inHP192yt/I/6AZY/vX1xW7C8Bw=
X-Gm-Gg: AZFdTZdetV/73qisqioMNwo1uouIAcDHm+Pnevmqmznxz2rbAZJT6l9hXnA4oX0EWk1
	xo0r13d+pQJ0SO7AFsvaLCHcT1w2znmlSlLucfEDbx0uP5gKlfFPNx5m+XTIki697kYlaM+CFi+
	msnm7yzEZel25jVlhEMliok6LHbIzrZAAXbw3636UMs2zMGNZCAxwZViC/pPBwyne0RIIMpqeaY
	WJNOsSfn98qpQDVDxEbzY4pk+qVpZDfA6iKKwq0m/XOL21oBXwkg2aNL4NY7W8+ZS1+Y6uxMk+m
	Fn2SnyIrNoWC2gGKhQEk01bEFRto5EqWEofqQnTfPuJ3XVz0eZrJGcU1VTYYRbdF5kuv/MtpiYP
	XjAcezguI7EdF/rIh0FbByT47thIv8kgwbIbKXIxyQY1QxPvKWcwu4bP1fRliAKtJDlIzC5d3m1
	k3eql8sz3hL6AbTAiEaCoBjVYEZOoula2wpBE/Q/XiwisMr3eIucoKcUo+xxVm1lNzzcucwtX18
	gmDHhqatBEnoXtaOBdSfgsFLzpbFwICVCPsGIHTpFpV6xodLBjdRX88McE+6lCJ5mzyrJe2VQi/
	tcu/f77gDE9Cxw69vnlgIfgCqSrZCmBKZRqbj7FTYsw8RMD6+XwhfmuLklupCJXLv+Yi1Xj4h03
	z8aM7sEJSiCC87RLvCnYQMKY+2UfQzrm4m5KOWl7EYVoxknZn1ECksHRUj0TOEqOqNzcmK81NAU
	CWXys=
X-Received: by 2002:a05:600d:2:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bdcf8b1a52mr267959885e9.22.1798544646899;
        Tue, 29 Dec 2026 03:44:06 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm775495545e9.9.2026.12.29.03.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:44:06 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH 0/2] Add Amlogic S7 audio clock controller
Date: Tue, 29 Dec 2026 12:44:03 +0100
Message-Id: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQqDMBBG4avIrB0wEWLxKsWFJn/r1KIloyKId
 zfV5bd4bydFFCjV2U4Rq6hMY4LJM/J9O77BEpLJFtYZaxxrxe0SZGL/Hdh1D4cAW/gSlJJfxEu
 2a/dsbuvSfeDn/4OO4wTvrD6+cAAAAA==
X-Change-ID: 20261216-s7-audio-clk-6b86ede20c3e
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Chuan Liu <chuan.liu@amlogic.com>, Jian Hu <jian.hu@amlogic.com>, 
 Jiebing Chen <jiebing.chen@amlogic.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_114413_275466_081448F8 
X-CRM114-Status: UNSURE (   8.65  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the audio clock controller of the Amlogic S7 SoC
family (S905Y5, S805X3).

It derives from the S4 one, without the clocks of the blocks S7 lacks
(PDM, eARC RX and a few others) and without the audio top clock
selection: its gates run from the bus clock, as on AXG and G12A.

---
Carlo Caione (2):
      dt-bindings: clock: meson: Add S7 audio clock controller
      clk: amlogic: axg-audio: Add S7 support

 .../bindings/clock/amlogic,axg-audio-clkc.yaml     |   3 +
 drivers/clk/meson/axg-audio.c                      | 134 +++++++++++++++++++++
 2 files changed, 137 insertions(+)
---
base-commit: a4b9f7723cd96be08908ebf3928efe5c3a835884
change-id: 20261216-s7-audio-clk-6b86ede20c3e

Best regards,
--  
Carlo Caione <ccaione@baylibre.com>


