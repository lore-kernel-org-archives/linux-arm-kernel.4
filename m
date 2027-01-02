Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA3E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 09:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wiGiYkuM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lrF4hG08
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PDMFgB5rvrTisfi9phHJbkU/vHvFjYw7NdU/33TYLiI=; b=wiGiYkuMCTiqIa
	ajgD79ATMLuwfANhcYXIEjmGpzSQ+Kk3dcaZ5oJS6r5w97U2Osjkq8imUXk1nb99MaJBT9Eefwn6O
	qc1BB39JUOpoywkSvR0QzsZMpuTm5yfY/K9HCyMh49G+5AsYmUCfzYqEm4pl95iFKbizmXcbLkyba
	fmnK8ASD6a5IX66sZ7Gavz/ura2EMS3mFsVMFgQiSMQe5daay47ZdiZLWJ+l3XYj/wmrzpMESoU5i
	r34M3x721oR/jDjF64sdP7ing9LFXh+9OiWwUEhxbg1PJM6YBtEl3usoGRF/msYtQ/+MYtf9TDK0K
	NZ4izepgZG6R8zhROH+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvo7-00000002IxJ-2tqn;
	Sat, 02 Jan 2027 09:53:51 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvo4-00000002Itq-2LRL
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 09:53:49 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so6518058f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 01:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883626; x=1799488426; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PDMFgB5rvrTisfi9phHJbkU/vHvFjYw7NdU/33TYLiI=;
        b=lrF4hG08re7uhrBCi1gMuzKOE/VnV2bvbFDG7v2zzoyEQUXfSM7H/5OmzP/VTAwYh3
         oHJlzDlbHQEX+UYXHdfL3hf8Iqbwy6h0iMW5gyIIpzq5J4x0u5Hg2kiCEbSB31xWGBkO
         MMHFfRhNir57ROrrpJTdv9654E4ahEeCOyr1hmED7ScGxuwzEYXfqvPP8X4Qo++hzOtG
         TdDxYHFE1VcZJDlO5bCUb7gBvV/t87p0rXBrH3Xau+WPk0+9YHg1X6IJIXX1cUr2v9dA
         mTHcofZ6YiU1Mh1vC2xqHK8mP6eGNkadMW3z0mrWE/bnMABdCeWpG6S3nAY1YmFFpUaV
         hXJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883626; x=1799488426;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PDMFgB5rvrTisfi9phHJbkU/vHvFjYw7NdU/33TYLiI=;
        b=WaQ2iHilk1QCml1CDLTFFGmfyons3xKhvNXxqgqq2+yYXzLNPc+uYer5iEgRfPQyDc
         O+9OWSzZyRZBvzmaghysU+KJOe2PhtKr+wzEuNZtNzsbVvo9ALHRJRoaKT6SdBvSiIOt
         dUHN6PSF8MFyShVHFex40BE4AlNEA7cj+m3e6laXLSicTeg1pU3WrfWHaFoiNUNoxw7g
         beWLqTQtuzfLdE+5eHAV+cxhhqnIJzvKbUcsfqmRfUze3Ou8Z/PSxOTvK5jhtXqRRHqg
         vqKD6Fdo0UiOZHceH2FFtg92exwqjcDTOSNH1omFJnBrRyS+jyTBboChTdQ8cUeqqpVZ
         7EkA==
X-Gm-Message-State: AB4q+uGW7xYQPOhU/x7AMwqUh/HCfDuNMHoFlm7/GkjZFfnCVNpDbhqy
	eOSGmNzdfinha39ROMdkjaJXSXk5aNopga0PbbeDe/7m1FlpoA63aD25
X-Gm-Gg: AZFdTZfv9oeS8WndG7VBiLs0k4ui2U7cneiKRBBLFPkTw6i+/k/sOD0jkryZ6NtquUU
	4DRY6UvXTPULy4dShFyNhMGPMhQkdBbWhz0JwJvogjZ+Nva9Hysl/6BvPfWq4AJfIM717LHusvo
	SSxFBzXAZ4DtuNtNOuAgTjZR1dCpi46a7SkIvgVwR8nR00thkOGddvqENwaQ243B/huT2GUwvhv
	sutcgLs7p/VMdWF0BNVNu6RTZeyZsTkOe2Ps0KF55TgOZ+K0CzgHFuN1ugB2gDUeqXdquoT+JqD
	gzUOkWMzFX3EOQMURTBfR8yc7aTwpaODJ/l8GJLnJ3Te6iaTII3c6LbJWMgXYq2/UP6zkPtaf6X
	Rj+Vzp4t+9DYODV3rRFsr2A3aBxdsm6kYgeoSu3IhZeTV8pC8PGS2iWX8NDPVAI6FEBPg6tgHqZ
	PkZCQr8ndIkG+WrmA9rM3J/4b0CpRoss1Hi690L8DDtkvtZCiuOqFvfh1rlFG29X5UgsKwwlLuZ
	zI3gBWD2S5COqpFL/zCI01GW9ye0sUyWYGSgIvEqChobYp9D2HQ900ILKU5vweLkFtJJzPzzAia
	IsgdHdTRt5WFWeqDL/R8dbOE2ESOnT0WZUug4AcwdJS+WYz8RSIdJ663cS0s
X-Received: by 2002:a5d:64c3:0:b0:4ed:8e9c:3788 with SMTP id ffacd0b85a97d-4f00def1e9dmr49530177f8f.53.1798883626520;
        Sat, 02 Jan 2027 01:53:46 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:46 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Sat, 02 Jan 2027 12:51:32 +0300
Subject: [PATCH v3 6/6] ARM: dts: zte: Declare the HSIC controller node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-zx29usb-v3-6-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
In-Reply-To: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2009;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=0u6DquQPYygrHCGzLJmEk0w/rf3s+ri4YoKfy8dAcP0=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMi1sflDYJOHPyjifnlH2iAUALLJDZeMTIRVh
 jaM7GA9mSmJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjItRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiL4fg//fRRkd7sjInSoc1jLgCj6oEiKLqVzRUW
 i9p78t8ds7v/E0OdiaOWMRNHLgOhGM6/KBjxrSPtKSJca0iG8BNKQlEMeM6Lo1mXMZBpH9Ul3++
 EsI6hXMO/s2iWrItDCEVtgNLIVUzETOuXETysIH2jAcqYCHVcer2Wxvc9E0D+CSRjp0gHQh4h9o
 P3WGIgrEpycZlaoatAZ+qH8tFo+1Fy57QmvwG8lZLp0HHIIjOqHaQcjlUNU49qjwcfm1FVsN3hj
 LyR/UEsqfQAUuEgjDwFyCoZxp+lbs2Y9M/+IyHhmWAnRbXo5CbNBRiAF0UKL7sdolthJozM9nAg
 zoC1QEirOlALZNFLZO4BJkBZj4egdoSB1zdOIqs16JSV3IGjkwdK6Lo8uuDheKURgIEU5NBLQ7+
 9Fz0O6kIp2dFTEaOlhWmNQErgDPIW0ud7E++VpSjs+jtL8KVgcMbI7Zvbo6Zdq+vsSqccQHiY1q
 8c2wmgSvhVGXxqBbDx0ew/oumc+Oa4++d7sJ7IqDN9UgUElcGkRo0LBp4LbxLG7S632y4zthpvI
 cAl21pc++BIMLFr/MlJZlmqXpjEvLecSNm4Jmkh1TUUIxFEjpPt+ZoNYSnVbHGB/ucWw9piaIBp
 9/2OrJdKRcN7EFk4uotBSZMuHv2594CPfCwnjOFdhaUrSuAasYuk=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_015348_643000_6F8F7FE9 
X-CRM114-Status: GOOD (  15.50  )
X-Spam-Score: 1.2 (+)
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is for documentation purposes. I have not seen any board yet that
actually connects anything to it. On newer boards it seems to be removed
entirely.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>

---

Version 3:
* Add a zte,zx297520v3-usb .compatible. I could make different
compatibles for USB and HSIC, but I have no reason to believe that the
controllers are any different.

* Update the comment explaining the possible role of HSIC based on
findings in ZTE's U-Boot dump. In U-Boot, the code is commented out, but
it roughly matches binary code in the Boot ROM.
---
 arch/arm/boot/dts/zte/zx297520v3.dtsi | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/arm/boot/dts/zte/zx297520v3.dtsi b/arch/arm/boot/dts/zte/zx297520v3.dtsi
index 16c6e0dfb062..b7a3f978cee3 100644
--- a/arch/arm/boot/dts/zte/zx297520v3.dtsi
+++ b/arch/arm/boot/dts/zte/zx297520v3.dtsi
@@ -201,5 +201,28 @@ usb: usb@1500000 {
 
 			status = "disabled";
 		};
+
+		/* The HSIC controller exists primarily on older hardware. I haven't seen actual use
+		 * of it on any board. Commented out code in ZTE's U-Boot dump suggests that it is
+		 * used in peripheral mode like the regular USB controller. I.e. the zx297520v3
+		 * board is a daughter board of a larger device.
+		 *
+		 * Boards might also use this in host mode to talk to a peripheral connected to it.
+		 * So dr_mode isn't set here on purpose.
+		 */
+		hsic: usb@1600000 {
+			compatible = "zte,zx297520v3-usb", "snps,dwc2";
+			reg = <0x01600000 0x40000>;
+			interrupts = <GIC_SPI 44 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&topcrm ZX297520V3_HSIC_WCLK>, <&topcrm ZX297520V3_HSIC_PCLK>;
+			clock-names = "otg", "utmi";
+			resets = <&topcrm ZX297520V3_HSIC_RESET>;
+			reset-names = "dwc2";
+			power-domains = <&socsys ZX297520V3_PD_USB>;
+			phys = <&topcrm ZX297520V3_HSIC_PHY>;
+			phy-names = "usb2-phy";
+
+			status = "disabled";
+		};
 	};
 };

-- 
2.56.1


