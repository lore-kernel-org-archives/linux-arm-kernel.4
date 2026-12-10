Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EF760A2606
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xMc5U7lE;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JjMSfB22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=m2npIKI9dH8JvKqvycEOO4s1fZbb7xCgM7G6hn6Bdeg=; b=xMc5U7lEX13AQNQHc6lZrs1yPL
	+tb/Jr+kq118APPuiRkFcQuIBjyK1eLQxRbUb7zAC9HR/m3ghCGNyGy8OuaO2y2aNntxbIWPdLJPH
	uP033OInLxrTiJDBFmPWvnCSxcZCwbM+VyeX9PHaaVknTdpoHwDMJFCwJjAMzj2C4t282tOGdjv5Y
	vHptCqfRdjcK22GAyQrvCw+02geWeGX35qOl08xXLpvqM5phyd65ZnIWfMmH5yD2qrBvUKK0bDxf8
	I6AtHsmbAm+D/94LKJlKZYEvn70wbRtkxaqbtZbrDh8LdEV1e8fy0H/2KqWO76cJS7tBA9yEurcQN
	dJRXXRvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbs-0000000FdYL-2WqU;
	Thu, 10 Dec 2026 14:59:04 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbd-0000000FdC8-2gPh
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:58:59 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1513811f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796914727; x=1797519527; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=m2npIKI9dH8JvKqvycEOO4s1fZbb7xCgM7G6hn6Bdeg=;
        b=JjMSfB22PMJFSnKbtIcJnjBRwKhNWIrFmeWufmNakyPQc24AK4Auk09MFzfgyvLObi
         hInSYGusWGZ7CQWCOztI3Ker92Y2cRltQGZqnLsfFhe4/WAy/LN0FdKQnB2x0y2h29Dq
         uSuvwUriaVYiBWikNGc1+0UGPuDjEHmXcl+M3pX6Y6sNWADhNenWR6CYXIYMxGH+OAaL
         2CGGreLYIdmZsGrjYg2WNJ9CflSsJOXRxeilTw6FpW49QxLVQqM30+w2qD93WjQZ8ELj
         SCL1N1T7tyrCfmlnDBqianDnkJcGANC+bzfX3yaGZfWCObVYKqSxcHa/uocWm0dSOlXi
         FXHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914727; x=1797519527;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m2npIKI9dH8JvKqvycEOO4s1fZbb7xCgM7G6hn6Bdeg=;
        b=YxqiaA6baTNTsgUDqEnknkAi7IgeyMr9ZbR5pihYgBw7TYb2L03bnSIzrI3hjYoNTo
         5FC0mzVAg7DaubiUaGe/fgreZsOj1Wp3GDsQ2a9Z1Pg9H8Zs6ai1ou8dUdPDOgto3Qrd
         0k79Qy4n6rZvXobu3G+mPy49o5G0XD9OYv0OzYpKV4d4sc5QH9MmZiVlnqTzN2lr4lfP
         BITUP9ukeZ/Eu0bhqDz4HbQChxp1jZhfesR9lQPjHRTxp2lgxK9uNmx1bolzZdcE0Gu5
         BpkDItHtvfbkt7MQP4dBl8W6ozEUHkjU1MS+0Xb+H5p+pZrFiYhWpVPhZXAPR7Gl12E6
         sLiQ==
X-Gm-Message-State: AB4q+uFUQwiV1JT1zUt2SNQbo7fjX55Du4PrEeUkGT2pzwhb0X8MYCKZ
	rR/ruebpjmAZH6koe5mXUYU0yOaHYZnL66U77bO7l6bxc+zvbB7lLaPde68XPswwmIHsNaEw6Yz
	ogy02XOk=
X-Gm-Gg: AZFdTZdEHOWQN9p+XfxrhcBc33Uf7Fbl8NdePU4n2l2osEqfsgHkt7oQpvSnLaOXvNl
	7EV6njwX4RDpMQBAMZa0D+2j4HNF8J3UK7hohqA7LO9DJRbI1qIWCFCR2LpSPVWUQN2O1Vi1DdM
	K4ZR9XY3GXaycdo/SIUJIPcx5BOWF1CP5w+ofZprlKQkd/WyvgH6PIlBJGA6lhcHbTEpHb1c82E
	lLk8eHB06oJml4T2QhZBb5qUgkV6MtXTRsCqMkUl5mRGZiTjzO+fI0FYbfYs4dkKAGUTEknoZZo
	I6fHzNb/Mo20Urh14y8ZXAMf+3W81L7C4VXop3yRtD5pAiPJi8n8ZdVT6dDiwIHn8HT2IIfDd/N
	yLj6QekYMwgR7BG6pUec6POpmr0qjqV3dy5AaBLn6r1X9jGhMjd3DcxAg11I1e6YFOVqpa6UCKv
	en6k50w5WmcCvg8pcB2eEGSqdyQNtVeHRzJ8DowOwlBDxDqCs33qdMKD9rWVxpEko/nOlT6kt5f
	pG0Cs0gK0TDwgLkzwpWQHJPphCLYnozvBjVSGKgZb6mnRN/fP6ewGp8jWCpQJ0DenNopuniOt5r
	Zfg2RtOOp3Ywooq7jav5d4ORptGbtUrQxx4UsByAmPg6RYyMwSuc6fz27D8VfSOvn3Js9rGrcGJ
	niqnF/ues5En2/dcm7QC/MQ5Q0+ysJoY5//Hs
X-Received: by 2002:a5d:5f51:0:b0:4aa:d196:f329 with SMTP id ffacd0b85a97d-4e04bf2c0b1mr11477011f8f.27.1796914726921;
        Thu, 10 Dec 2026 06:58:46 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm13578901f8f.45.2026.12.10.06.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:58:46 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH v2 0/3] Describe the Amlogic S7 clock controllers
Date: Thu, 10 Dec 2026 15:58:36 +0100
Message-Id: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/22Py07DMBREfyXyGiO/81jxH6gLX/uaGpqm2E5EV
 eXfcRIkFrAcaWbOzINkTBEzGZoHSbjEHKdrFeKpIe5sr29Io6+aCCYMZ6Kj8y2XhHakuaXu8kF
 9oUGD0Mpo7NGRGrwlDPFrL309HTrP8I6ubE0/joSfc6WVw/YLq+wDZf6gZAA0QUqjhR8WsRWBz
 UjdNI6xDI3qPXTWi461lvXOaqmdMGit46B8QC6h89AHso06x1ymdN+PL3zfsIO5kP99XDhltNd
 BGW9a34F6AXu/REj4XPHktK7rN+f3eCNMAQAA
X-Change-ID: 20261028-upstream-s7-clk-dt-f5b25465e9ec
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_065849_949395_27B23492 
X-CRM114-Status: UNSURE (   8.97  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The S7 clocks come from the firmware, over SCMI, and from the PLL and
peripherals clock controllers. Add the SCMI node and the two clock
controllers to the S7 device tree.

This series depends on the S7 clock controllers series [1], which adds
the bindings and clock IDs used here. Jerome applied it to clk-amlogic.

[1] https://lore.kernel.org/all/20261120-upstream-s7-clk-v2-0-856cece3b9f2@baylibre.com/

---
Changes in v2:
- Prefix all the SCMI clock IDs with CLKID_SCMI_, so that they can't
  clash with the clock controller IDs of the same name (e.g. PWM_G to
  PWM_J are peripherals clock IDs on other Amlogic SoCs). The values
  don't change, and neither does the DTB.
- Link to v1: https://patch.msgid.link/20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com

---
Carlo Caione (3):
      arm64: dts: amlogic: s7: add the SCMI firmware node
      arm64: dts: amlogic: s7: add the PLL clock controller
      arm64: dts: amlogic: s7: add the peripherals clock controller

 arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h | 27 ++++++++
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi       | 80 +++++++++++++++++++++++
 2 files changed, 107 insertions(+)
---
base-commit: 49db8ad2807a09ca535c26eaac1b4dfe13b8db9f
change-id: 20261028-upstream-s7-clk-dt-f5b25465e9ec
prerequisite-change-id: 20261026-upstream-s7-clk-3fbe6f33652d:v2
prerequisite-patch-id: 9ce04eba818962dbb245b10f1709937eb8054600
prerequisite-patch-id: a02fe1ec065748194293c458aae0bd6f6e7f152d
prerequisite-patch-id: c04475f82637c268ace81e969b67c159a1b0ff4a
prerequisite-patch-id: 8b60ed5e40d0bda09cc368292cdd7cffc621fd8d
prerequisite-patch-id: 7e4acbe8258ab4bf7b5bfcaa0c7b764b011d8105
prerequisite-patch-id: b9efe5d77d21ce83acca108e1050c5ae1dfe9701

Best regards,
--  
Carlo Caione <ccaione@baylibre.com>


