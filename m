Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E37606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 15:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yBZXXG+2;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eVgVK+ia
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UNL2W+lDwX7y1vN/H/bGLacEg7GF5Vqm9aeRNRUyzZ8=; b=yBZXXG+2l7Akn7
	pSOWlGrzq/Ur2CY5wYk7ymOVVzjmz2k1hhOIodx5PoDnVhlSJ//jy+HzKjzyrmGbIb7iTIzvH/6OJ
	mhaZalb4lN39wKlOz8QHdLGZg0DCZDfKbkvwkLgFTqN2yhvOuJ/O8Dc8gTvyM9C3imyXV/ti+yhzD
	MvsT0T9LWAHZoQmpU5nMfap0m1xL2FlTnF2SvuIQOr54nugSpXKlleGewvj5Aljkh+VgWM6Zh0x+K
	mtBWmRQVGu1kYpIVfvECiKZFlD/t7SnDBA/f/iHnRhpIHyB0qGYEezoSPVWRzOT0mS4Pcp+gC5hGs
	vCMRjKfNXwBKjM7JP2Pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUhy-0000000B32s-3yej;
	Tue, 15 Dec 2026 15:44:54 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUhc-0000000B2nE-2W01
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 15:44:34 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso172068166b.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 07:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349470; x=1797954270; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UNL2W+lDwX7y1vN/H/bGLacEg7GF5Vqm9aeRNRUyzZ8=;
        b=eVgVK+ia8JMefdsv5C0aDLhrVaKHZ6R8+ZsAkZQJnJiHIZGbvh1PH6ww0gutzjYJVx
         8FoHrlJeTbWcU//4011hL/gdJlCK7+Hyd1KhBpCXuJEX/SM2yMsOXFG5wtrn8SuH/5KI
         tgNlzdbXRWeNONjvBZ8CNT6GIg944Kx3eTzZCK1x+96jtguRbgyLFZmfOqrKs7ON/FbK
         KxmeD/DSqpgsuzlbivG48+NkklOyd08IbaG32Vpnlut1OOapDacYQZFIulDQzvO644N0
         H8722tIqrCBNSSBXOSJbcBbmB27/2CxVmsbRQzmTyycdoz/QFadd2468tfyGOj7zx/UL
         5Nww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349470; x=1797954270;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UNL2W+lDwX7y1vN/H/bGLacEg7GF5Vqm9aeRNRUyzZ8=;
        b=IIP7FleKKUKmNUGIwAlxmA5lA1ZyBlBwqQDOS3TVqwhuYnZnBhkgi3XBhJOT66j1M2
         fl3L+/Cnw26PTXY8kaadBoM7+qVo0QawwprTMJdo1blEgv4gE7ra06z7uUXYua3TqfZ7
         +L1sjR3VG9TKAsYZzyPg9Yhayex2MtQi0HxDPi6EotUcq3TcmMsZ3nqW5PMDIqXlzI9w
         kLaNCa1Zi58zlLJygs1AgGksKLGCtAX+5NjRw0QbO9Dltt6RItFi2u/GMUMCOtZspIKy
         +o0P2Qq2X5uCZVlikY7R8VtzfcbbB5M8xs8gvr3JQMZzok0+gDjM/xSD71bb5LzlQ+g9
         nQlg==
X-Forwarded-Encrypted: i=1; AL+hErHoKz7oIC45Tn5rHzlvKiEMXbdofoV/naIQz+Yiu7YPqMnAMJ//fw5C8qaZ8cLIrpuqFXHYiMll5wR/4qdJi0JR@lists.infradead.org
X-Gm-Message-State: AB4q+uFqK2+BxPR+qD6OI3nKiSWlMTzFqQbERnbodJGtpVWVBMc8RqC9
	9pKTd9CAj5hiuDgx2qPeP3r3Cr7ViXsmStlN5RpgQ4GqOsj0x/jGR3URzwpEh95aYvM=
X-Gm-Gg: AZFdTZcGW23jk+qs2CGZWYuYuGwsYZ+LKP+NJcyIckz9yL/jRgogIgf1ojRp9wPYj2d
	boQ8XIYjPk4Ifg/lFiK7HXt/sKjCBXcTOkEj2c3uf45rhiiOIWRnR19PpGrCjvadlGwU9wuhlZ6
	9wtPOPdL++hssx5hYrUr2OrS4k25Q85y9j73oTG4NixOFWxjwHuBSKmyEZD95o+l6T5NtlrJ0FI
	SIP3P/hbzUZ5fuJZfCHtOA2MW/LOtAI8V7GzfHpc2T7aM3YOygJVpqsWrMIrC/XRjoDK4WsPbG7
	4vF0S4Shp11Fll+qug4719+/7fsq5w5tKgsXAfVmevhO+xsXKdS2wXU3ujnkTJMCFQXixqS1AEI
	UZaI7W57vPK5NwRU5Kn6i/f3sAkFfvndtfNIrUYdU7zKjarqs/AaJlbA841EGjD4680LFpz7SqG
	kTcQXtunRWJgsGeS9TCroVzlt/yA386qf7s8J6+hVlb5lL6LKbRDsSW9HoRexUrykGJfjqJU6Gh
	jmywQfL+9wmRwGVMuoA/M7Zsu7tJ+hdwA+dUZMBH7k/0sEOHJ28RzkzxvUUQvaZ0FkeJi8gyO5U
	rzxlV3GA7+EJxc4kGvyFlShUBvS5I/CUKmnJnoxAFFUhS6TL/GkR9Th0IWsvuYX3dO3BRlQKvoQ
	Gjsf7mgo0QKpFZU4hnt7fzJC1L6NWAhOKewmg9sI=
X-Received: by 2002:a17:907:72cb:b0:c50:4b7a:de71 with SMTP id a640c23a62f3a-c55f39a414fmr725601766b.28.1797349470223;
        Tue, 15 Dec 2026 07:44:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:29 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:19 +0000
Subject: [PATCH 09/11] arm64: dts: exynos: gs101-pixel-common: add s2mpg10
 power hwmon
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-s2mpg1x-odpm-v1-9-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_074432_704731_C12861DE 
X-CRM114-Status: GOOD (  10.24  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Expose the primary subsystem and external power meter rails of the
S2MPG10 through hwmon so standard tools like lm-sensors can read them:
vdd_mif, vdd_cpucl2, vdd_cpucl1, vdd_cpucl0, vdd_int, vdd_tpu,
vsys_pwr_modem, and vsys_pwr_rffe.

Add an iio-hwmon node referencing the power and current channels of
those rails and the voltage channels of the external rails; the fuel
gauge already exposes battery voltage through hwmon. The power, current
and voltage of a rail carry the rail's label; lm-sensors shows them with
their units.

The S2MPG11 external sense rails differ between Oriole and Raven, so
each board defines its own iio-hwmon-s2mpg11 node.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../boot/dts/exynos/google/gs101-pixel-common.dtsi | 30 ++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
index e6d6e0c90bb6..775158855fec 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
@@ -65,6 +65,36 @@ button-vol-up {
 		};
 	};
 
+	iio-hwmon-s2mpg10 {
+		compatible = "iio-hwmon";
+		io-channels = /* vdd_mif */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK1>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK1>,
+			      /* vdd_cpucl2 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK2>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK2>,
+			      /* vdd_cpucl1 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK3>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK3>,
+			      /* vdd_cpucl0 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK4>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK4>,
+			      /* vdd_int */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK5>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK5>,
+			      /* vdd_tpu */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK10>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK10>,
+			      /* vsys_pwr_modem */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_EXT2>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT2>,
+			      <&s2mpg10_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT2>,
+			      /* vsys_pwr_rffe */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_EXT3>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT3>,
+			      <&s2mpg10_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT3>;
+	};
+
 	reboot-mode {
 		compatible = "nvmem-reboot-mode";
 		nvmem-cells = <&nvmem_reboot_mode>;

-- 
2.56.1.987.g2ec0ab4260-goog


