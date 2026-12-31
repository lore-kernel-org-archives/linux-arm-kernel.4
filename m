Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C158606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 20:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oxg6G3t7;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=joDCxHZj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q9auhw2UdMDlUNoHt6zkIyEKB19DE7dqZF41j5AbTW8=; b=oxg6G3t7aGI9y1
	omulKvfsb0a/onKEO9eW6To3eJDglmmCz7GlbaVfm496yPSqyTn2Qoz5V5DdHOfeq2W9QapyZQd3p
	SmoObZ1Jz+59UsgjSqTLvC2i6Nbzyn+3kzgSZ4Y3A2Yj/Jg5Il3UagOtp8peDWP5SsXjFM8axIimW
	MxgFD3dagxV+o+Ag2cFsOFauH59inighwlpWyr31ggQmne6JrpfSxsnyQedmAK/Xbgga5Wcs4GpuO
	/xdVg7v6MMxhy2veG7LxzEvODdew+Qmf1Qh6Tovqlm4UzQf0wjL1se6NrH7fZ0QfvJwOjnpgLKyJ0
	VhcXYdwRPpovHRDTsMag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjN8T-00000000WtL-30zb;
	Thu, 31 Dec 2026 20:52:33 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjN8F-00000000Wnv-21nT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 20:52:20 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4f157907a7dso3261257f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 12:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798750337; x=1799355137; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q9auhw2UdMDlUNoHt6zkIyEKB19DE7dqZF41j5AbTW8=;
        b=joDCxHZju2nsuBCH+hIgpecUaec2HiiAm7gqYgtbSxqPrzj4f+vwTQX0mRZg2h2047
         RE+5uHIUyx8cE4MdjrozFQP4ERddlKXZjcn07rmRZOTqhgaNrOgviAjYBug7uKPojmx3
         CJyOzCezIpMVyVIPZPQveXhROcNp8/Asmtmz8/jMWqXY7u/x45su4FbOWG1KU4ft12Ps
         8hwlFJfbRRCu/E0gSnILI6G1G/ODS9i6/Ni144D4G1Q5hd/JyOypcng6lEtg1p8ffIOB
         /Bv6UNOPfSodOm32jLGVsxA3TtqBtVsmDfqjFK/F5+bztsXea/vXLlNNNjethZVUwuV1
         105A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750337; x=1799355137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q9auhw2UdMDlUNoHt6zkIyEKB19DE7dqZF41j5AbTW8=;
        b=zMZPmt67YuRhIZUygvty2OlfkLGrmDte4UZjPAf2wjkhmuUUgAFJViwjMCY16gj0zj
         DSmeZDWcZfKatOii6MtTuTUdsFiSmbqekFJ0HJE0MuYHRNNTAOW7IGDsiHhCBedBu+Mc
         icbg3VVQ6qooahjWxcAriiCovG33EsuOn08I8ZJE9U+O6uCGEwun5mjNKd5hDYa6qqFh
         70FZios5FuS64zSRMQR/OnaXjSAo+oDDIpF56avxns3csXPSc8MYpp4oXVZDV6rUXYZw
         wZVl8092K6+bMl2sg6GKNZ8iCcKTN8Tk5+MnGGzJFm/Gm8E3OLV/E7xWrsmtnDBrMWwy
         ap8g==
X-Forwarded-Encrypted: i=1; AL+hErHWLG0wClOJbxXOv9Pvth0wyhfxT8yrVeisb8qb47Q9s9hVlRW0G2fPI07iYsrZfAPjHKsWqfQeva6hG1cu6O0d@lists.infradead.org
X-Gm-Message-State: AB4q+uG7AJG4G8PKretwiXwc4cNIi7NsXumjuRk6u2lsHU88k7I07mfG
	dT7n9QuXnBlVpsZ6k2X0XnXdueKhatITt0MuIm8hVWQ9Tl0k6qNhiX2b50Qgf3i5+n8=
X-Gm-Gg: AZFdTZfXyPT7zfumnM9ovjizjfn8gYtIX/4Qzk85/6sksp6Dj6iUsVPaBciovB848cO
	rJYDwoZp109+z08QH2t+PXjU7VqwYhvNB8lsMdktF5G9pq6uz0WqeKIHVAyyXkH2wu/zvH+C6p3
	JGOAUqsNZmE3QJQJT9W0gLfE/MAPip5NKqtas9sb7Xs/TBLl7Q2yB94ijw+rNxyl7GTfSswZ1Vz
	W1c6/UOBNsmrhu3l2DKKjCrDvGpBXMDeCEn80qFzjAU+I408AXypYr1e4Eg7B78COxco1mYgVvs
	bJJdJfTdSFG7ZdZng+nN5zubgJRH7MZY3hy18guPilc5SYQXz5aXOz1nGmgAMRgQb/Vx0Egku9z
	zYHFdSj7azTmQF0FctyfasmV44SqJkd2xciVsOHq7LYiqOY8kI+bE/nLy4ltNzI2lNz7XC18yVE
	aJrdIccH2LxdoqPA6L2/t2z0lD0CuS/9n+QdcZc3KPVCjDF/h12vCrho4Pwc1U0is26dxEjKtuZ
	mYtLzcL+Ev3SQPijgw0LJDiosOmmdm+o7pYlsQ8rEZjbEnBNQ0SmO+4VeMrSqPv5AYdghxYlav3
	3j9zEJSVhQ/4UEYetXDIizo2jxylsyLJs8tAXOo4FQWFPSF9tGgE7cFP2BemklQ/4NK4b0YqDJn
	7rvR/lLC7+ftCwn1F4mOinxE5bvjHchUsGKSOSDlQBgns+vaeYl9idtSlFJQTsvQSuGMghBC+S4
	62w7cahlHx6SauqYD9cwCxmuG9aOyQG0YRQAvGymk=
X-Received: by 2002:a05:6000:1883:b0:4ef:f89e:1d2a with SMTP id ffacd0b85a97d-4effb7b5f1fmr46213407f8f.7.1798750337654;
        Thu, 31 Dec 2026 12:52:17 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm70883289f8f.6.2026.12.31.12.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:52:17 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
X-Google-Original-From: Robert Marko <robimarko@gmail.com>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	adrian.hunter@intel.com,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v4 4/4] arm64: dts: microchip: ev23x71a: enable eMMC
Date: Thu, 31 Dec 2026 21:51:18 +0100
Message-ID: <20261231205203.1472700-5-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231205203.1472700-1-robimarko@gmail.com>
References: <20261231205203.1472700-1-robimarko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_125219_537943_AC827615 
X-CRM114-Status: UNSURE (   9.23  )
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

From: Robert Marko <robert.marko@sartura.hr>

Enable the non-removable eMMC connected to SDMMC0.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
Reviewed-by: Aubin Constans <aubin.constans@microchip.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea@tuxon.dev>
---
Changes in v4:
* Remove disable-wp, which does not apply to eMMC.

Changes in v3:
* Add no-sd and no-sdio to skip SD and SDIO probing on the eMMC bus.
* Add Reviewed-by tags from Aubin Constans and Claudiu Beznea.

Changes in v2:
* Remove the unnecessary maximum-frequency property.
* Expand the commit description.

 arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts b/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts
index c0ed3013e877b..b15a1f0e84044 100644
--- a/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts
+++ b/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts
@@ -476,6 +476,17 @@ flash@0 {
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
+	status = "okay";
+};
+
 &serdes {
 	status = "okay";
 };
-- 
2.98.0


