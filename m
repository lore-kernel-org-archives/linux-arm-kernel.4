Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB96606A331
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 15:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fgxXK99F;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XHh4clBo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8ECsGyyHzIkHQtt8gXUCKBm9gHmDLnx8ILMtfI/HYdQ=; b=fgxXK99F9403oB
	sEPCydzR+fLiPOU4HF97UhgenzozByJ3z+cFlKoSHLnJNxw4mrQKVafMwUPa60/gQ01OuRAbldZKU
	65cREGIRB2kT1IKA5nJhz7IXFqZD3AxpV/kczPm+3nEehctPwPXpKLWPhrw8YLeJ+YWOrWl3afDdJ
	MC7GNQ7Z4sXKSkV5DbQLzgsZl82BWwv5T1CPBLhc9cHe8QD44pMjiOM991kJUhn7UQ1r4FgADcAMC
	SQw1KBFKqT6iyiv+RB+pQExqh9ywI8wmBuU8ox3MdOGbHPW6H4pluJg2VJO+yWi2fbSCn1VOopSEs
	xrFGUQSaJghT7h53Rirw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUhy-0000000B32F-1vRU;
	Tue, 15 Dec 2026 15:44:54 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUha-0000000B2mC-3pUt
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 15:44:32 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c55ca0025c1so167174366b.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 07:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349468; x=1797954268; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ECsGyyHzIkHQtt8gXUCKBm9gHmDLnx8ILMtfI/HYdQ=;
        b=XHh4clBoVV0hcSHVkUdJopmc23rpahO3peJYbzA4o5/jvp8OjtbMnBGEXVtnhfwq4v
         BzShEYqMMz4KSNB1cGTnCvl/fpft6+beWbaafW0FxOGya7zJtKsByXybATlpOCOy5Ne2
         sIR81mUW3euvKgI8drVI0Sozq0VosTzdn6Zt04BObo3WMKlHkWdqg6YhTn6yGMRONbaC
         GPqZxwPQwvs12wUbrOpQiHOH3p2EcoLHDeKJKn3/xQWb0BXordKd6zj1RraH4UwyaT5w
         xCNzBr8pxMrFUZ1TByBtYhUTYr/DtCAD77tK3EmgnKUM4Cwp976S6nguIhOv4zGlVqOd
         wrJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349468; x=1797954268;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ECsGyyHzIkHQtt8gXUCKBm9gHmDLnx8ILMtfI/HYdQ=;
        b=INRbPuCHkann/VAhFhqbnwoUhG+ckvJqE2qQKf+9BvQgzylz46/luVzGZayRvq2l0Z
         z57oPfPkTVwfo/pAPJa1dtvMRCr8bwnQKSo5NKSt0+Hn0h//1StuCmejJYUZN36Z5IYe
         F0PFZVZd6rfvT3Vl+K9bnRKGqsDbu2Q4yIDo3WrcDsKKn9+rDNacfOfP0vcsWgnUP+iK
         aHCmzKzuXj2Z9xEyU5je4BbX8u5GeA615VP8LYhhRgQZ5D52M/wfHRhy8hyHIuiESLzf
         acSpEZaDHfpNQ1xuo5rpxQmxL+rznjkTq5u8yMNrs2uivCktZ1Pi0ZyDlculon18587E
         kV4Q==
X-Forwarded-Encrypted: i=1; AL+hErFm4JxcOouFXZUwB0IaT0h6XcSDTZWZYqN612Wm/5WtPnXJOS6LiL0udy9vYnuPbT+z4DfhuhjQDlj3Yxq9KWSk@lists.infradead.org
X-Gm-Message-State: AB4q+uEQZgcabWmOA3y2vTjGWy+SlhofEp3EgxfR4Kp7Knry5Yn3scGu
	beTxWykoElKSUcn5iNBydbMMmKAQ2u3q4UsIqrBXDrVzmdrYPH4PgSJ43eOumASHDOk=
X-Gm-Gg: AZFdTZem2gULoi2B+WxWYHz3yzF9C2ulSQKb+qoWBL4ctLEKkW/nNMzVfrTNSRY589p
	jdzNE2DT89R24sYvY3vIEcAa4QRt8zHHMlBqqSiG+zNl3qyuqdgAbMtEAY3TvanAIurrDHxq6e9
	3UcoHKsMQ5UThdA9ji2RcXTl4RrD5f8jpyrbkN4zgHfwr77rSGF0YOJwKgwtiZJxvg9F8xES+8Q
	taRuMqBM2YdkJvHIaCtGPXlcvEShfIfZhYWuUuwTZLEUD19MUZ61gCHiCJmxWCDfStMF53s/YmQ
	WeGOi8KFtVUyA836mffRoUq4seKu+GCILoQIcB//iKFZTy44O0Lvym5LE0utHKcuSp5CI9n27ls
	nZULxWsvlz9U++HFUVsd1yEW3CTU89Z5iMRiHxYYEl9dYePXg4AeQZAUviylN4SpyrXh2SpSAnw
	/mZhDOtjTL7Fhj/eqVf/z+IPuq/BHYBLPafohDAXYpYZLKJIhxH3Q4KQRFatQGrbCZ2tkmObW/d
	KeAd9jDRTmksL4iPUDO3mgMGk862VWprO0f35mi6i/SZA/p1wNWtVL1fI2tWXGghfYkX64wC9Ut
	MNWe4XJtXfHGm8xQF2OjPozWTUhlxj/so0JMTsIsKtLZJZXAlu9niatJ8i6kd8VtZZCcVPB72uF
	JORTmKVb70RjIDthRRZflEXJGmRq2nylbb3Py/+w=
X-Received: by 2002:a17:907:c389:b0:c52:5860:b90a with SMTP id a640c23a62f3a-c55f39d6a90mr771888166b.49.1797349468495;
        Tue, 15 Dec 2026 07:44:28 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:28 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:16 +0000
Subject: [PATCH 06/11] iio: ABI: add power, current and energy attributes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-s2mpg1x-odpm-v1-6-4e28d6b77caf@linaro.org>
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
X-CRM114-CacheID: sfid-20261215_074431_150647_98740C3E 
X-CRM114-Status: UNSURE (   9.54  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

in_powerY_scale, in_energyY_scale,
in_currentY_sampling_frequency_available, the label attributes, and the
indexed buffer scan-element attributes for current, power and energy
channels are missing from the ABI documentation. Existing drivers create
the scale and label attributes, ad74413r creates
in_currentY_sampling_frequency_available, and buffered multi-channel
power monitors create the indexed scan-element attributes too.

Add them next to the entries they belong to.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 Documentation/ABI/testing/sysfs-bus-iio | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-iio b/Documentation/ABI/testing/sysfs-bus-iio
index 83eb616862ea..3652afe64ebb 100644
--- a/Documentation/ABI/testing/sysfs-bus-iio
+++ b/Documentation/ABI/testing/sysfs-bus-iio
@@ -112,6 +112,7 @@ Description:
 		a sampling_frequency of 0 is defined to stop sampling.
 
 What:		/sys/bus/iio/devices/iio:deviceX/sampling_frequency_available
+What:		/sys/bus/iio/devices/iio:deviceX/in_currentY_sampling_frequency_available
 What:		/sys/bus/iio/devices/iio:deviceX/in_intensity_sampling_frequency_available
 What:		/sys/bus/iio/devices/iio:deviceX/in_proximity_sampling_frequency_available
 What:		/sys/.../iio:deviceX/buffer/sampling_frequency_available
@@ -503,6 +504,8 @@ What:		/sys/bus/iio/devices/iio:deviceX/in_accel_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_accel_peak_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_anglvel_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_energy_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_energyY_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_distance_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_magn_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_magn_x_scale
@@ -1525,6 +1528,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_en
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_en
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_en
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_en
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_en
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_en
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_en
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -1544,6 +1550,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_type
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_type
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_type
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_type
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_type
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_type
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_type
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -1605,6 +1614,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_index
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_index
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_index
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_index
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_index
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_index
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_index
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -2190,6 +2202,9 @@ Description:
 		Raw counter device counters direction for channel Y.
 
 What:		/sys/bus/iio/devices/iio:deviceX/in_altcurrentY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_currentY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_energyY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_label
 What:		/sys/bus/iio/devices/iio:deviceX/in_voltageY_label
 What:		/sys/bus/iio/devices/iio:deviceX/out_altcurrentY_label
 What:		/sys/bus/iio/devices/iio:deviceX/out_voltageY_label

-- 
2.56.1.987.g2ec0ab4260-goog


