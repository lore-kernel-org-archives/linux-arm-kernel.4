Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2D4606A332
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 22:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c0FUmu0g;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FXZ+0VYm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1AuGl8kBgf3aralUhedWZjFDBCKaXyiCnBJ/5OsQWKI=; b=c0FUmu0ghXnHpZViB4avXh5/bL
	hlsSC6i46nZFoc8/hOeOZF+VC5eZz177K5BKOO9JUSj0HOCSi1gafnObq1KaZHiSkW2Cnf3wHLIyl
	y7FmOuK8c3SN6qY9FyiwTOnAmfF5U2NgPBOTavjQwb5bTviAHxnYGRpeHEcIrgr+37ug7uzld7VfV
	BXZxri+EpvY09NlUsTXA5MwkxKxTm6QYrGblQGOoN/KB9cHCtf7aYeysMiuH7te8Z160Bx10g0IeS
	NvhI508ixySgLy5nGmuaK7KzdmkpNlChHD9CRYpofketyWi0Wnn/trLKmD09lS+rF89Ijs0r+gqp3
	u/f9iNjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEsw-0000000G4sB-3XfY;
	Thu, 03 Dec 2026 22:02:38 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEsp-0000000G4op-15A6
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 22:02:37 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso1532995e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 14:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796335349; x=1796940149; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1AuGl8kBgf3aralUhedWZjFDBCKaXyiCnBJ/5OsQWKI=;
        b=FXZ+0VYmLam8L1foXdYI7GG91tFwPOQP/xDGsDw6cct7bbpMr8mTpp1Wc5psNZc36x
         mVQ7p18R5hwe83oQ9TB8gMzbScJO3OqLKwWx0x3LjpWkMHuLoKyQZerLlkTYZK7ttLyP
         QOG9CB1esMFq9GdObFLABpRnhJ9Zb3flZJSu6IheOU+Y7DAcDxFnO/RmMpde1acZ1UnZ
         imOaWtBEjf0Kby0wfDuAujIGgB0v1BUyTmg79Oi2cg571sJ361+a1UnW7SPqlcW6X5H6
         HiCIC8LFdTNuI5cMAiVPPp+c2J7pbUzzkVdoRlBPEcMvBiIl8sfB/vNd3BBoIygac+AS
         7dWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335349; x=1796940149;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1AuGl8kBgf3aralUhedWZjFDBCKaXyiCnBJ/5OsQWKI=;
        b=iqmGhekYO/a1kZiZ8pbCJ55t6Et5kq5NuKDSkrlRXr3KU5F/C54MUoJfmnjt6Pe32k
         u9nZ+86ezh3Jcl2y0A6i8fJEN83INBxlfC979Y8emwjA/e1J6mpy8EgpoyIY6rOKev2/
         7ncx2Mj64ybSdVIiayZu84H5652/WW1t0i7h3DdTSeUR3wNQAe7EmujbDYbVUR5GsNO2
         pLM9f5WoP+YLvWJRye+jk+JmZ6tkOoR45SWNI8IJDB2d4MfHtPX6WEe+jmx8CsN9hgIt
         PTzaP0pvkc84CQV21OZKRTB7xVxXf5+svx1Vqkq2SkGR/EF2laa8XVMpKAQGaf/0fZE1
         T7cw==
X-Forwarded-Encrypted: i=1; AL+hErGOik8SJtu/DxPpqC+c4j5fZ2w3H01aBDe/eDqIDM1aw3AuegCuP0EDF5E6E2LZJ+9DH1NrkGxH8gVU2tSA8dNr@lists.infradead.org
X-Gm-Message-State: APuU4Z9CDk6BuJ+4CthlLFsvdJiUXRmI5RBSKvbbHQd6hpwDj54j3kTo
	JPhn6HR3O2GSCY6JnAlXeVokb4iwnWXG3EsLsoU8gPMDlbFUjx0nyJ1192GzlRO0YhU=
X-Gm-Gg: AZFdTZfxqN/3rS8VrNDfMMoMIVLrIIAL9kA3J2v9WqR60vFE3E+i+ccVLdO6nazNHjA
	xEWAW4yunhS9EJOzW09wXV62feChgwxPziNWzquhREgpo7tL2X7Kd/HDxxHHPaA1O7Nrr6QHpNU
	NW0M0Nrxger7V1L/cAqv4oO0yUSgmiC7NYwAmuDMVY1gqMT1X1Q2z8rKyZaJLCCSWYMwMVtp0Hj
	WsWZIv583TPvDzQjlsJlC5Iy3LgLJF8UOoK5Q+jqDyE2KXI7nn6R3YIzntJSpee7MQUD6hQBweA
	tU0yLhuNwFxgJHs5bOlUbd1PLX04BML5B3yxkZAuVo5YUeZ9xSDfN+jSWj8iqbKfbAEyi6uAL5I
	IlKG3jZgIbzuokic84oe4DL6/+zqxHRdQiUQvOQIHRgJtfujktYOJVunPmGW4DHOKdx9FY8Fsc6
	dYU0Gumcg5yDPNpd4+pieckcS3hBG3VSbT5cVIniRd0dXV/vcQjchv15bU7BmysjxGCzlpvJZ1a
	46GcSR7RDOuvys6ZJQQylZO+ttzDvPVW+AiQOfC+WrCA2ZvKriiA6+qbq9Yb5ic0KV3j8Q6lZvy
	L25RPnu+4FkulQz1ntfgT4ixRtoM215oVS4G8g==
X-Received: by 2002:a05:600d:82d3:b0:4bb:e5d9:d42 with SMTP id 5b1f17b1804b1-4bbe5d90db5mr52159745e9.35.1796335349222;
        Thu, 03 Dec 2026 14:02:29 -0800 (PST)
Received: from [192.168.1.123] ([2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0b7f47sm5394975e9.0.2026.12.03.14.02.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:02:28 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Subject: [PATCH 0/2] Enable NPU on Amlogic S905D3
Date: Thu, 03 Dec 2026 22:02:24 +0000
Message-Id: <20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AHDHFXEVc1GZsB2qUxIog3
 r3gO8A7UTSbFgQ6kXW3YktCoLoivD7P9Fa2iEAQJ74W1/Buc/PltP44boUf0vouSufHyaEirFk
 nO+6vH67rDw/nlVVfAAAA
X-Change-ID: 20261203-vim3l-npu-dts-72569d296bf0
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_140231_354798_DFF2E615 
X-CRM114-Status: UNSURE (   7.85  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Assign the correct interrupt and enable the NPU on Amlogic S905D3 found
in Khadas VIM3L. This NPU will be supported by mesa's existing
etnaviv ml driver with some minor changes:
https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47056

Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
Daniel Drake (2):
      arm64: dts: amlogic: meson-sm1: Fix the NPU interrupt
      arm64: dts: amlogic: meson-sm1-khadas-vim3l: Enable NPU

 arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts | 4 ++++
 arch/arm64/boot/dts/amlogic/meson-sm1.dtsi             | 1 +
 2 files changed, 5 insertions(+)
---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
change-id: 20261203-vim3l-npu-dts-72569d296bf0

Best regards,
-- 
Daniel Drake <ddrake@baylibre.com>


