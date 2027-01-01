Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D138606A697
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 18:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eF8LHF13;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.master header.b=kR3ISTu8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=v0Pzsdgj7dKTXhl6R6iRsH7KlD4p9cnZtJBRC8zSevQ=; b=eF8LHF13IDPb4nAX5aSoMf1g1h
	x5Nr1yefulum3vVwgQn91lgfmKcWBnVqhyYP6e9cvDlfd4Lz8+bUO1MmgS0HRAU/xHxtVWkV+XI/v
	n/6oItkLEYgzRpkLgUl9xMI7q0L/eWa5QoizawXWnQzz9FTTTgQZ9dz01/pSI2yI215UXwBZVYlHE
	X+G109zVtCRgL8YoF0fjub4clRv2NhVFIPq8bt/n44i48n+QIqzZ3aru+qnrHfqbY370rLBhWAipe
	kMU5hAMQimSjltfYksGTSTAjhTWi4dCuOiHiX2NmXNvh+U5XpqvVBND2v2ZklcfcR2vq0qa/E5a+G
	81wW4/NA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjhLh-00000001no6-12P9;
	Fri, 01 Jan 2027 18:27:33 +0000
Received: from master.debian.org ([2001:41b8:202:deb:216:36ff:fe40:4001])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjhLc-00000001nn5-2RSj;
	Fri, 01 Jan 2027 18:27:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.master; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	In-Reply-To:References; bh=v0Pzsdgj7dKTXhl6R6iRsH7KlD4p9cnZtJBRC8zSevQ=; b=kR
	3ISTu8RvOjVlO5j7dYYu6DRs+PlH1HOqqQi/DQIHhWAnzLXFG7rxQCH9CWbmaNSRHeb3CCeZ9ejdy
	ze3vR/r4cTZzinvl4zbo0tnjP3n8sLWsLULC+9+EhsNj4MkqwAJiMG8R69M805DaxVAkJK6ID1uYO
	spWqX5d/qkuZcLnzrFJsoKlOv0yK91tjhYajAyLYwuf8yZYFsDsjCY15RC1A8C0NmqfVuf2kTZtQI
	2g2/Z6gYffJb+Bd33tz0ZQQNbAg3es5gMqRciGBzZBq6e9l2+MNl7wYMN6jkmeK5SuSPfYdmP8um+
	tkST1Clo3O3mZ0d5rK8g8KQPYW19UlCA==;
Received: from ukleinek by master.debian.org with local (Exim 4.96)
	(envelope-from <ukleinek@master.debian.org>)
	id 1xjhLG-000BkH-1z;
	Fri, 01 Jan 2027 18:27:06 +0000
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@debian.org>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Peter Robinson <pbrobinson@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] arm64: dts: broadcom: bcm2712-rpi-5: Add LEDs
Date: Fri,  1 Jan 2027 19:26:54 +0100
Message-ID: <20270101182655.2855295-2-ukleinek@debian.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=1479; i=ukleinek@debian.org; h=from:subject; bh=2s1BUKwEGfqkJx0972yUHYTwW8+1ntAidPR7f+7GXPY=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrN+/vP/eVAwYdN+CSAm17biCeZ3+5xmGCM6Y+3 OuTmVDYEUyJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCazfv7wAKCRCPgPtYfRL+ Tke9B/9wfVfcuvj1FXt6BgY7Ib207StBY9ezQcEV0Pg90UHnIlfM47DKTbh1QaEH89ihY/8LiSA ev0vrH7GzLhyCzrwgoDIncOFIurffcJYJNYRftB2G0KNtwA63y1EWO+rxFUpe4xfAoheoVp2Gh9 nL9Wje8GQPNDzERHPL4zNiHNdoFau2Y0ReAz8+atC0+TejNUSlFDSEvXW4E+48oCmUJM2nLRVDM rzwKZSqDa9HlnkPmYdhmHFSEztFN2SzFvdew67Iujad10FFAtHes6+2s3RfMRbocF1R+AmP3AUI HAAJO1mx13oGehZ/M60a17WQq5qncnQO6vkBPHj/47XZyLKu
X-Developer-Key: i=ukleinek@debian.org; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_102728_621214_7F34F51D 
X-CRM114-Status: UNSURE (   8.74  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.4 (-----)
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
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The rpi5 boards has two LEDs controlled by GPIO, labelled PWR and STAT
respectively. Create a gpio-leds device for them.

Signed-off-by: Uwe Kleine-König <ukleinek@debian.org>
---
Hello,

I'm a bit irritated because the vendor tree[1] claims that the GPIO for
the STAT LED (called ACT there for legacy reasons) uses GPIO_ACTIVE_LOW,
too. But I need GPIO_ACTIVE_HIGH to have it work as expected. The vendor
dtb has some override that I might not understand completely?!

Best regards
Uwe

[1] https://github.com/raspberrypi/linux/blob/664804e82bca22c2e318d8b626e5d2b235e73466/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts#L23
 .../boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi   | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
index d81498fd57db..6bd3da1a11b8 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi
@@ -71,6 +71,21 @@ power: power {
 		};
 	};
 
+	leds {
+		compatible = "gpio-leds";
+
+		led-pwr {
+			label = "PWR";
+			gpios =  <&rp1_gpio 44 GPIO_ACTIVE_LOW>;
+		};
+
+		led-stat {
+			label = "STAT";
+			gpios = <&gio_aon 9 GPIO_ACTIVE_HIGH>;
+			linux,default-trigger = "mmc0";
+		};
+	};
+
 	sd_io_1v8_reg: sd-io-1v8-reg {
 		compatible = "regulator-gpio";
 		regulator-name = "vdd-sd-io";
-- 
2.53.0


