Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86A7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XRpwQiIc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vXvClA53BsHS52Mp+MFIac8a2/eddMfA5VWCEb/IIq0=; b=XRpwQiIciMVFVe
	G4aYxtbp1/sEFSXqdKyIfuyaAr/plwN0kByr7P5CQXKgigrRk9KagxOh4MXZZVQAIlxSHu8UHQFkt
	KCgze2MwaYwd76ieZksUPCTI2Y96sWkzt/PbexG3jGLQ3nmazWeCa1giKOgMnJAAhhLlz7V7/oWMd
	8Y6bU76crilhIID2IVA9L5V2IxT4qp3VfgF8ddkw/vWfBeTduHwqxBWntalwGbmeJjM/WGWVHTdCY
	NnkdRHrbxbhtv63c0Fi6PI/si4zPZkoo7CYqbw+Yz8eGbPEK7A+D10M/woHMFsytdCcfZgwBaGMQm
	UwLp1hLcfLAhJHUU7JPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchiF-00000004hNF-2a19;
	Sun, 13 Dec 2026 11:25:55 +0000
Received: from mail-wr1-f51.google.com ([209.85.221.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhe-00000004gWa-0tc3
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:21 +0000
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1301722f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:25:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161116; x=1797765916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vXvClA53BsHS52Mp+MFIac8a2/eddMfA5VWCEb/IIq0=;
        b=e65yOSxUxX2JaxAo8L9SCiHS///xYOmtQfsUXM2YAmLHSW+Uxjv9zocXczeGfGRfBu
         4zyndxzdNj5/tZfRE2zjLZTLdg4rdQmjsVFY1mOqke9kkOyxB67bbdXs8A15pABFXGkU
         v8xsuNIp7XsEyQ9ps8lkiuD7LXga7B8DI1MnFZedXtYN9glAX9C8V6MXH//OROO5k/Wf
         TP8Cvu/Pn9qBAqRzqksSl9ckxFB2QI9rJ25ZHHtvMAhGlwBLOvJF6Lnm2qDvfkj7ppY2
         LYURMnL7DO+aYKpi11frFzPuVnZac28jKo62va+L0z/CsgjcgquzaGlMJWjVd501RZeg
         SJcw==
X-Forwarded-Encrypted: i=1; AL+hErFuKId07W9XZdNsrqLHY6lihBD0EE5rNVfkatYfIlIU5wlyGjPD1MgMv8qiLDplAM70TYyFgtwDXMccxek0C+Po@lists.infradead.org
X-Gm-Message-State: AB4q+uGRwShuQMP77IWmqlzW7E+iZmhatoAmABFYcx2GOZIjCYHHnDUx
	hs2IPY9S1Ss8EyBgrNRv2UaXb3+IXOlnaAK9BB50FuzXTDzWHlxAm+iE
X-Gm-Gg: AZFdTZcwb9UgtWidcvsTgNAhEXf2XF9td3U/giTSO75LG3oRg64hQtn7UsRNG96Y70T
	apJxEgnAAsXDH9ElzVDqILZumugqjlomL/9jGYsSrcFBMSFh7L0WOjTrH62O/7vwm13VELepOfH
	TDpecACbEnCZbMc5IGks6YVC7aPHxutHKIRsG6bE6NG8Bsn7qnh/cjc603wF67LMBH/xBrwOO1m
	z/Y4wyYpkK8bKPPIpPyBad6jGqTI+vST2u+DyOGYYC3SGUJFVgbWyiKT7uFWfY5190ymKJXTs3X
	iC2z6qftIyCy0lreNNT4cFRIsO4QZ3YrpBdQZQytlksHLLbjRwcv3u9e3CPBcmEaLTFfITRto2l
	Avl4dzoS4EcwtR2AZZiS8sVQGFpnq+I9Vy/mKHwuery8JHRA5hH5Fn7hka+LVtNFaEa9uK4UNn5
	HsrS1hKOxSq8+Fs1s4GA0/x54stTtd8f9SJESAyXhViBjpiE/+quiFtrMKhjUomI0ych12ABmXu
	yMj7FrEEntXxmPLJwgG7izJZ6tT+O5m2/K+Ax0QhjyMTVRelwZ6rHp7PV5rCSVywFwqfzOXfmCf
	iSrW3pIeGldXnem55BnJ7MeMHfCOF+sFluXgyIpzeapry/y4oPHHVhTyhW6FZNJiXRSxY0YPNY1
	I5pomEgnmxtomKOYD6yqgL2Kv
X-Received: by 2002:a05:6000:290c:b0:4dc:c684:7e4c with SMTP id ffacd0b85a97d-4e4e81936femr6224660f8f.45.1797161116273;
        Sun, 13 Dec 2026 03:25:16 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:15 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 06/10] arm64: dts: amlogic: khadas-vim4: enable the USB ports
Date: Sun, 13 Dec 2026 11:25:05 +0000
Message-ID: <20261213112510.961141-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032518_315264_D8A053DC 
X-CRM114-Status: GOOD (  12.27  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

None of the USB ports of the Khadas VIM4 work. The USB controllers are
not enabled on this board, and the switch that feeds 5V to the two
type-A sockets is never turned on, so a plugged device gets no power.

The type-A sockets are on usb0 (USB 2 PHY 0), behind an on-board hub,
and can only be host. The USB-C port is usb1 (USB 2 PHY 1). It can also
be a device, which is not supported yet. The board takes its power from
that port and does not supply 5V on it, so a device there needs a
powered hub.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..31868a1b4d4f 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -475,6 +475,20 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&usb0 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb1 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb2_phy0 {
+	phy-supply = <&vcc5v0_usb>;
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1


