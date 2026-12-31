Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA6B606A683
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 17:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4TczzFua;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=NPXsaGLf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1J+aEh3wjskMgsnxLGJziBa1+fTB7knva1ol1Y/pknE=; b=4TczzFuaNdNxvH
	pghHdfGO4BUslOqmaCpUP4PmjHUt09YB0PhaffOqc+MOs8V590DwTyy5mYtwooENvZdUAr+QPxqay
	j+z7x24oFBj4Jqm4kkfAx/TXgkRqcO0Ifk8Spmfp70/H0VglU7xzG/JjAhjvfV5jcXgYNyeZYAEBQ
	v3XY5R3FaMz9EUyq25sIZHVqTNrOMzbCZpGa0YLqMzAnEswC5FTPye055/WsEQ6D20Tx3j38V6wRk
	C1sNgCqWIT0gDf0IGE6BtS1AtSsEEv6FpoKM1yGMe1aNjgs+np93rigJ8PfTdINgSWW1k1SI4WUzf
	n+k4Nnmht7wlkDalaxgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKEJ-00000000Ms5-1ary;
	Thu, 31 Dec 2026 17:46:23 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKEC-00000000MnM-1WX2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 17:46:17 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso53946065e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 09:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798739174; x=1799343974; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1J+aEh3wjskMgsnxLGJziBa1+fTB7knva1ol1Y/pknE=;
        b=NPXsaGLfDX7hFwPIC9k3Gm7a93e11BkEwTyQkFH792zFLjypS8QktKJ+6B4lHLRYVC
         DAQwyL0S/0DO54S36ob11WYjwO5irKV0Jd8bS/kZ5s+RknRTF254LzIwsMGvlFAeQ5+M
         Eg4pPGy/9CQvhFIOl8z5+tp8TD7Z/nfmOvsIFZupGV71xOxhOg4MzCPhCVfeh0VX04vt
         ZTEgj2Py9AMMImBlcQRYOKJBFt2f33CKqOsGrtO/aDgqI227niZFKptT5ZGOqzIdIUlj
         1md94yixwKpyoCZuxyvxt+GnOkB3VSBH/qp5W4fYomNX8qpYKM5nENG3PcChLyPUdozo
         ckUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739174; x=1799343974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1J+aEh3wjskMgsnxLGJziBa1+fTB7knva1ol1Y/pknE=;
        b=bEv+LzYBWkl/dLw93p4EQ/6Ha+5ULgJwNYEo5n4BwQ6nnkFeUBwJfuzz5z2zczFwnc
         a40DLSqjciK0AJnb1hMgdloZJX2Kae107YhJ+PG1XZ3EpxdE1s4ZgTRIuctsr9pc6CCr
         O/6gwC000HlrUARVFuZnKWZS3iAmBWy4VcSgZ/Jhoer3SEODCbAfAHA4+EVHIm2t40Mh
         l2wdNMAcnqifUuhIowpMVW8uLuEfSMkSy8BFpe+ZhucmdVeENeAC1qhpD1w83LRquSzl
         67+F9KwKqvOw/KLykyNv7xJEta5aO7eG+MNHLLn1mIqfOKc/zVRSH8xscATW1J9SbDvu
         l0zg==
X-Forwarded-Encrypted: i=1; AL+hErHus7SOXNZKKUTA/gFtc/lXfjBThqLn6tJ0fozgz3FoMA3s5XWZEvOawa98tP86EQWXosZbETVPpD9awpT01W8X@lists.infradead.org
X-Gm-Message-State: AB4q+uFpCeG1wI31pkZgvnTgS+qNXcO5dCqdwPaaoWvRXSKZ0ez8PMs0
	oWA2KUGL0oSoFUedeKulw/0E8QQV6e9Rht8fO8NNxKHRHaO5LUtLIzHADhtcPtKm0bc=
X-Gm-Gg: AZFdTZe5a52EmQrri8Q+c9SDeGC9JdIp6ga5H2chzM7jVXjrd1niYjrZnSNxUGxfqSq
	854ALsNIaz6bBQIfzRwniJsWf8fBE6C3z0Ldc38bk2i7Nbfdk5wW6PrPiILykIpDYR7ier2kBhd
	6zpX0GbxIzdfjGn5xQ8Q08q92iD/ASngzs9rE9LXwHymrniOUdZftN/lrm5R92/RgD3oCXQMS3f
	s7ImcDoLVSU0Ls/KD/vv/STxE7jbS+Pn95oAQjNt9FdAjkZKlUZrkFTgj1ID0SQV0Gl1AaPgia6
	S5p91sq0Z4/toHU6OhShQiFHdyCKhuN6005kspnaZ0xUuALCk/NCSHLOHC4vdYgeFeHt5zWI69c
	8+iuglmsCOncxHcYsjsjec00zhI62zCvvFaJu+4OCACsIN4Qk0Ik8flhNSW3KBpT6eshRqXFtMU
	5Ir4BF7kl7l6+P1kwK2MYxfj49CpcHlfedJBLvmfRTEgN2SL4hwG8ywKOu98bWzv8tECAhICQTj
	GH2wiLf41Ra+fTCVdCwp0OW34cx/zF34OtJEY54kc4iCJldVdEpNxjar2bD4weTE06c5uN4J0YY
	9YvXDK0MtdgsjAh87V4w/Vgj9HoGchiSOZaH9cuy8/JKY780mlratRjU+zRB/jMeEGv60SwHkof
	sPb+4THMQ/1A6k5SFEj96nyHoqlhRBu4TJ5blIGSOi9Y5HPc1RXn3n5r7n+za8Nf+PH6t3Fp+C9
	2bR50DHI9Nw8n5LymQlQB7/WCtfN0T9uzUMm9VDsazQE4G
X-Received: by 2002:a05:600c:1d22:b0:4bd:ccd3:7281 with SMTP id 5b1f17b1804b1-4bdcf8d9ddfmr481525995e9.28.1798739174521;
        Thu, 31 Dec 2026 09:46:14 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm954853875e9.5.2026.12.31.09.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:46:14 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	adrian.hunter@intel.com,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 5/5] arm64: dts: microchip: ev23x71a: enable eMMC
Date: Thu, 31 Dec 2026 18:45:10 +0100
Message-ID: <20261231174601.1011498-6-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231174601.1011498-1-robert.marko@sartura.hr>
References: <20261231174601.1011498-1-robert.marko@sartura.hr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_094616_420884_9825CF03 
X-CRM114-Status: UNSURE (   8.70  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the non-removable eMMC connected to SDMMC0.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
Reviewed-by: Aubin Constans <aubin.constans@microchip.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea@tuxon.dev>
---
Changes in v3:
* Add no-sd and no-sdio to skip SD and SDIO probing on the eMMC bus.
* Add Reviewed-by tags from Aubin Constans and Claudiu Beznea.

Changes in v2:
* Remove the unnecessary maximum-frequency property.
* Expand the commit description.

 arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts b/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts
index c0ed3013e877b..134770a49eec3 100644
--- a/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts
+++ b/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts
@@ -476,6 +476,18 @@ flash@0 {
 	};
 };
 
+&sdmmc0 {
+	pinctrl-0 = <&emmc_sd_pins>;
+	pinctrl-names = "default";
+	bus-width = <8>;
+	mmc-ddr-1_8v;
+	non-removable;
+	no-sd;
+	no-sdio;
+	disable-wp;
+	status = "okay";
+};
+
 &serdes {
 	status = "okay";
 };
-- 
2.98.0


