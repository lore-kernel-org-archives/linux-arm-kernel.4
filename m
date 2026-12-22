Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B25A606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 00:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=14PjED7b;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUXgOf+X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UIRoq47ZvwqbpGeHTKlQe5p6X8R68no2SyeQk+toPs0=; b=14PjED7bmhMZcF3CU7PO4Kdvh2
	ldtLK8qWapH3WV3/ksMtnbHaVQoAaGM1GFoyii3TwK0EEbBI0vIOJH5i08aCzkFGFY39dSlQw/au4
	bESSK/wl9RQLGjE+t1emV61j6qe5Rby+XX55xA2Ysc1PIC5N+LyjotkRmcmprpFWpsG8hl5mS9Va5
	lz52rqMkWxmvvk0WenE7ywtXPFxg+xpc3eH/SbHYt7HJPTOq+tK4yRCZEqAt8gD9pgGaLDX246i6Q
	eDJ9YqAdLpgId9+TLCYX8C2tH9FnmKXxYLJpaV/2TTVak6p3Az8xp9j0P+rhszny3Eb+iSqDsncKA
	2kfJglKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfnpl-00000009OaE-03T0;
	Tue, 22 Dec 2026 00:34:29 +0000
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfnph-00000009OZr-46mN
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 00:34:27 +0000
Received: by mail-pj1-x1031.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso110102a91.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 16:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797899664; x=1798504464; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UIRoq47ZvwqbpGeHTKlQe5p6X8R68no2SyeQk+toPs0=;
        b=GUXgOf+XQ1Nv87DQXOf3WgANfLI6tevMqXEY/ONFewXJZ1yyVKPpT4nbgV5CS8zmb0
         e5VCPROY8NUaAYI79JPV04rNLtLIsLRXCU5ayEU3BMZVoyeD0mW/AQ54pusQjyY2Iq8a
         GPivdONl4CR4xxaxuqBeV3F4MRgn+b003PEXbYzUv+fWGiZ0ypyKV8/+D29RoxdpBI+p
         uRsiLOKI//+PXrZyk97jgdgvLECsKrlijcO7m3TrwTQW1PCWmmgzYLXQoD/qnyDJVRfj
         V0afAkxDw4WTYgmAtgSzuFsCEXxWeWHWDeZQ/KgrF5T2Lk1mj1i+bsXyEBdU4/rg2uDc
         cX2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797899664; x=1798504464;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UIRoq47ZvwqbpGeHTKlQe5p6X8R68no2SyeQk+toPs0=;
        b=Aj8VhWhwmQu9qLklQ4k303qIuX8gSBLRTc3+Dr7SRhm3fePcPfcBDkvImrUX/zz1nc
         J1M5Rm4pPa0NUNmW+Fevsw21/+/Mz6vqCVOOTHyu6UdkCNx8hm+/EdHQmp/mGKKtGPiM
         b8Fh4alEXhv5kZ795XvbQdRuRjHaEJwwXbMWo/1k/GSLkKHIz6FpAakNRA98wokDM/zk
         q2WG80elsKATJTFTzTPJmA9HtDmgg0/AmKLVncV+t2uDRRaWYDGmk77xGtV4d1OjJ2nx
         1SmHEkMhWymimyplVCWA6FKWIiN2/G6UoawAbEjArB9PvdFiVTmX8x0wZTNPbWD5RyeW
         5r4Q==
X-Forwarded-Encrypted: i=1; AL+hErF8tG+/OE8+rbkAL87R1Ey2Wo+UzB6hbZOeX87gxyIfKUuMB3vL6nLarJu+ZLWuWZGeZ8WiQqj2RPiGKNyFaKfa@lists.infradead.org
X-Gm-Message-State: AB4q+uHAjAQ5UlIWT5d26QzPp3HTnhKofl/tukbjX2vZk3bWuIphd0Ya
	GJTiBKAEAmUiKrcDuhCgU6ID9bala1Sv0Nl/tjDZ7WdN8BbL/p9rMX78
X-Gm-Gg: AZFdTZedpy5I22DU2BCTenRAob9+oRdbJLweVBmWX+h78MF59nwiOz9KZiz+P1idn0W
	2VoM/WfFauWkhvlLilgJFfSA9aYOuyFzL0602nEwe/rDYwOTJn1lwaB6EYBxABrJO0VD+an1nwz
	/3sRAubvEXQ2Zcc81bqB/8YkqUPyKbW1mQY7H3mNHy/ThGtBc/bluUTbWvo5ZQ/1Q99dG4ohcMQ
	qpW/AuoDD/H60wz6eCR4Akt0nta/OCWHUO822AVOOstcDhkxtN7NARRVEDXTHcsdG4zkWvpR7ij
	FolThi75whoFsOg+wv7KPnS6dEO9p1aPAtgp33v1UzHzuYSV9s12XHVx3AA3xP4YXkT1UxOY6dT
	nbsT592SpoqNME55aS+3ZUP0j/umrMcUNvxbVTB6M+3YAk+c2V+2AdSaQYCHCpfT9GscrCS9WrN
	JnF2TzX+mv+GY3kD/mN6SPtTmydLk7S6IVISpGKRenObQQJXc515O9tFZSdewoHhjZumPlNezxI
	yH9hqsbA6acWQawJWQ3709tM+OXQKctqcs6aY5r+04EY7ddpvCmPI5dkYtcskM+KV8wvTZ/URnD
	5EJuN1xMkuN+7eyA2yOVJuHh4pgMbnC5Wmfl10rJmhfKe5xyZg50IB4kS9fRf5JgO2g7n3NdJ5O
	2U9L4uTKexet5X5tDfn2bMVi1dWv197dvq7cGk3biPN/dylODHHRgexuh0fvjp5NTFEJm43kdqA
	Dz4588prJjJ6904NxseIIN7QLS98+gjcNifINsFelJGg5+euogjd1dEORJvX4=
X-Received: by 2002:a17:90b:274c:b0:3b0:9162:948e with SMTP id 98e67ed59e1d1-3bbbb4845f0mr402429a91.27.1797899664421;
        Mon, 21 Dec 2026 16:34:24 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm13637095a91.7.2026.12.21.16.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:34:22 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vivek Unune <npcomplete13@gmail.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH] ARM: dts: BCM5301X: panamera: drop cell properties from switch@0
Date: Mon, 21 Dec 2026 16:34:20 -0800
Message-ID: <20261222003420.75744-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_163426_074835_097C6DA6 
X-CRM114-Status: UNSURE (   9.44  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The BCM53125 node has no addressable children (only the ports node,
which has no unit address), so #address-cells and #size-cells are
meaningless there and are rejected by the b53 binding:

  switch@0 (brcm,bcm53125): Unevaluated properties are not allowed
  ('#address-cells', '#size-cells' were unexpected)

Fixes: 2bebdfcdcd0f ("ARM: dts: BCM5301X: Add support for Linksys EA9500")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts b/arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts
index ceaa3ed73969..48a8503a97fd 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts
@@ -143,8 +143,6 @@ mdio@200 {
 
 			switch@0 {
 				compatible = "brcm,bcm53125";
-				#address-cells = <1>;
-				#size-cells = <0>;
 				reset-gpios = <&chipcommon 10 GPIO_ACTIVE_LOW>;
 				reg = <0>;
 				dsa,member = <1 0>;
-- 
2.56.1


