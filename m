Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E2D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W0aWdoZG;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IU9PcMbR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iqaHzaexDEn7uu1cbhh2B4R0XJu70vLuGaaQU59tnXw=; b=W0aWdoZG/7NIHY
	tIuNjQAEZ80bpv/+KiaLS0EmiybSSCVwD3qNKmTCCbIMVMIMpKxWzQHL+vP8PohHnPXfb704qRHPx
	hz8UeQyQozG2Za7pVVKP9+FeiypecWXS0I/nmZ+ZQyAumr0gnXd9EHiX8SHEzNbLQws5r+RkgUhCR
	7lkAqncrm+STKUOKDKNTrcCxc/cCYobl6aVXAPEkpJr3ZO+1rnmUpAvzLANvbQ9IVvox6t6BFxzFO
	I2P1GNppT/L6Quym+Y/huCNzSgi4O6R3Y63bOb9ycN/8+vU57LoS5/BDoht5oE7Xk4PppW35XeCkA
	i8L93wwSzFj5pOa2rhMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn02-0000000DWrZ-2zA3;
	Wed, 16 Dec 2026 11:16:46 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmzw-0000000DWfJ-2daa
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:16:41 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4a32576da88so1209913f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419798; x=1798024598; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iqaHzaexDEn7uu1cbhh2B4R0XJu70vLuGaaQU59tnXw=;
        b=IU9PcMbR4q287V/nIylVUqNZpxpaEegPtl9Cmsowx3ZNnxIvoiFakqbHG8y6Ykky/S
         OJj3aRyJLVSVXpACCr9s5TI6FQ3E3jWXYwswkjFlHYjcITgfwTCGgErbUNNy6QYq/In5
         KCd6CPPn7GvhKq0nIyhZk53SXKWf4pUb8d4fGItqwb3O532kMeUMlb6s3JrKNEP+LBVL
         6cOxjkNGmRyCi68wx4ufm1tJbLDgd7W0A0rlwvRqqPDpaliU3bz6C4SQyLHmqkD+aAfk
         y5ggeZ7B7CAkmYZMJwAXUle9C5/8VQ/FAm51AAFObZAMQiyf12adok+SZUb6hTTgX4qk
         Wykw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419798; x=1798024598;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iqaHzaexDEn7uu1cbhh2B4R0XJu70vLuGaaQU59tnXw=;
        b=KlTyvk2o3JgEGdcY4G9nGN1pRXDE+7RaEzosNqJGXBpjEKjoYHt1mDdmC5X3bHu1Wx
         okBC75oI+/ChKpHq4z6R7jse/bZ7pobSEwMHeEIcyyzXc+5acpu9PLc3Kd9Sy/I2YKog
         lWMESZvtlK0sfOuCqSghy/KnUDfLu23h56GmP62laThZ6k5K8ToiAA6cBGRkCD+V8Nb0
         u/nO7Q+O/gJ0/L3aKggGCh4bjqacNX4cFQWOuSdDmnZTg52W3RfOTng4YK4zfe0i615t
         vPyJ+OiX0DSFGrDhyVskNkJjeODc10Qdtql9PBefd+ssLKq6Uzoc/111Ks29MTMBaIfz
         jR4w==
X-Forwarded-Encrypted: i=1; AL+hErFR1VpKDnszp99KS4hqcr2hj1nLGqvNajJJPgYqbKg6BShnD/q20FVDbvTOSZyK2kL7dA6JQf4whTg8S2qUk1wJ@lists.infradead.org
X-Gm-Message-State: AB4q+uEzZlB9GPsrBEa6q30Vm7/gkPR9ajetTdTDTgOJ0NOaB4RiLjOe
	5hbUqYju7/71qkVy0CWvoHD54Ozc5GZ/7X6SIzPBa2p9EGfrO3/2Y6Kt5wHdwQ4JzXs=
X-Gm-Gg: AZFdTZcNb0cQI3EePsqwLq20gazimVqgP6hLUzYsX94h0Bo9NIhrbmOKKvfNjS9vRkj
	6nvEGZKrllJOEkQhsRFqp9YseonJedWA5MPacrt7YCd9dqr7LvaRqpeWJKA23aUs5EKSI7iGQed
	gcv4gP1ff42aMWBvI3HmGg2t8B3fs7zWYuEs4vbhQbTVwJPXOdmezBgWt2x936mOnvZqUNVJCfZ
	s3chz0zTKxjGX3eZMhLLRpbC0PqyoRzGT2JV/Z4gEiCrrh2fJxb6lm90bHAtVkCrQwRWEWiCuMo
	Tyl1HRj3Uad5wr22ZK4Aypzo5INZccHXTLYrZaWNHL++KoEKBzjl2SOaHr9IGDiNpMRcMRnYbZY
	rYOKJGwjXMP/XkA9xwxknqTKmc8Qx6w0zJa8g7ugGwEhayn5GIctbU2KZ3Lh4TKIt6uvkWZbyCn
	92TAa/6+2mDoVtOXu0i7jmuQ/mhypkO7oyMwOLL7PWzEIxJoS/51vilSvpGjox1mpIi0C63uMlw
	WTpOqGkhXCO7FMcWd6YDCWTgwkxwW6t1d/N8aQdvMqDXIt3dTUY4MJhdb/MJTM9fXXw5uLLEx4u
	BqNTU4HRqkBq6rkD9iYuNHcb/b1W24YvFmF2+ddNET4wGPAv
X-Received: by 2002:a5d:64c4:0:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4ea7a791e04mr3275780f8f.6.1797419798538;
        Wed, 16 Dec 2026 03:16:38 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:38 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:25 +0100
Subject: [PATCH v6 7/7] arm64: dts: amlogic: gx: add AUDIN node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-audin-v6-7-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3120; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=X7Zh74NXo3niJ8L4QUD72uqNubbsMRjqTfQmienAoyY=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxTw7qt+cEIxyNV1pF2B2eu3bDXtFZth/Oy9mGVqve
 Xr3gxjbjlIWBjEuBlkxRRaW6fd+F5SqPTROOFkAM4eVCWQIAxenAEyES4Hhf+idK/Jfc3lmvj+l
 ZlbDIZWXX2j2eFb5BY2zIoISXV5KBowM21x5Fjy9ustKJnVRotkapVTlc0YtoXw90z2v77VwcbF
 hAgA=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_031640_771382_2ECF8D15 
X-CRM114-Status: GOOD (  11.16  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AUDIN provides audio input support to Amlogic GXBB/GXL SoCs.

What's missing after this to get capture support working is to connect a
capture capable codec to the SoC. For example to test these changes an
NXP SGTL5000 chip has been connected to an OdroidC2 (GXBB) board using a
custom hat board.

The following additions/overlay are required on top of
'amlogic/meson-gxbb-odroidc2.dts' to make that hat board to work:

    #include <dt-bindings/sound/meson-audin.h>

    &sound {
            audio-routing = "AUDIN I2S Formatter", "AIU I2S Encoder Capture";

            dai-link-1 {
                    codec-1 {
                            sound-dai = <&sgtl5000>;
                    };
            };

            dai-link-3 {
                    sound-dai = <&audin AUDIN_FIFO_0>;
            };
    };

    &audin {
            status = "okay";
    };

Then, from userspace:

    $ amixer sset 'AUDIN FIFO0 SRC SEL' 'I2S'
    $ arecord -l  # find the "FIFO Capture" device
    $ arecord -D hw:0,<N> -f S16_LE -r 48000 -c 2 /tmp/in.wav

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/meson-gx.dtsi   | 9 +++++++++
 arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi | 5 +++++
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi  | 6 ++++++
 3 files changed, 20 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
index c1d8e81d95cb..76ce1a561ab8 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
@@ -436,6 +436,15 @@ watchdog@98d0 {
 				reg = <0x0 0x098d0 0x0 0x10>;
 				clocks = <&xtal>;
 			};
+
+			audin: audio-controller@a000 {
+				compatible = "amlogic,gxbb-audin";
+				reg = <0x0 0xa000 0x0 0x400>;
+				interrupts = <GIC_SPI 7 IRQ_TYPE_EDGE_RISING>;
+				sound-name-prefix = "AUDIN";
+				#sound-dai-cells = <1>;
+				status = "disabled";
+			};
 		};
 
 		gic: interrupt-controller@c4301000 {
diff --git a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
index 5c2fe9dc4f80..4dee8ac71dae 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
@@ -84,6 +84,11 @@ &aiu {
 	resets = <&reset RESET_AIU>;
 };
 
+&audin {
+	clocks = <&clkc CLKID_I2S_SPDIF>;
+	resets = <&reset RESET_AUDIN>;
+};
+
 &aobus {
 	pinctrl_aobus: pinctrl@14 {
 		compatible = "amlogic,meson-gxbb-aobus-pinctrl";
diff --git a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
index f257fe3860f7..5b7c1addd30e 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
@@ -100,6 +100,12 @@ &aiu {
 	resets = <&reset RESET_AIU>;
 };
 
+&audin {
+	compatible = "amlogic,gxl-audin", "amlogic,gxbb-audin";
+	clocks = <&clkc CLKID_I2S_SPDIF>;
+	resets = <&reset RESET_AUDIN>;
+};
+
 &apb {
 	usb2_phy0: phy@78000 {
 		compatible = "amlogic,meson-gxl-usb2-phy";

-- 
2.47.3


