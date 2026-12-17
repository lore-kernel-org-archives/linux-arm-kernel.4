Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC579606A336
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zsLzbmiG;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ItqBsiYb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=szyXlu+StIt7h5m99zmwHS7wOGRk3v1xyJVPkstoaB0=; b=zsLzbmiGi31qnV
	IRFYjNRlznuOMbDPiRnfQAAonyjQMk4HmHgn0fHGE22yO501RojWCQvKaqH6laTBJ0+rP9g26Aspd
	PNUQ9KEsCT3aIlWLUOrb6/rxb4zeCf/e49zBOHtsBr3r7La1wKueX5IfbNrQOKyANf30bi4y2JKps
	eUc6+HoFfldukWs8L8OxE2vzlIlAcxt+No8AvFNM1ILusu92vtwC4YtM10oxZaH0IMLYhWKi3Eavf
	YKVhun6NRzHeFenErqkwOpZgIMJjLPLwWzBPok4Syl35Wfmfi1Ti1P/STXCVmXqOqI/Vvqx71H43M
	0/nMNuWcBLJqXL8CdsxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK3G-00000000c14-0H7K;
	Thu, 17 Dec 2026 22:34:18 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK3A-00000000bwR-0SH3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:34:14 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c55abbe80d3so216114066b.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546850; x=1798151650; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szyXlu+StIt7h5m99zmwHS7wOGRk3v1xyJVPkstoaB0=;
        b=ItqBsiYbzRfCis2pycx5uyvKOAuqXMgHn0FAKm3v8yyj5AeeRp+dMKgF/6zgmrlXES
         scnAI3EqCWhcDfYZKlOyLkFT48e0kyol4zmk+Y1j6AVmEvuUSroixyCbLP0klcofEF/z
         hMgp2rYd9edOK13Gc8+t2JI5pnopR8hurV5LTpVIeqbnXnf5dP2rgzfMvY42/Mrci9ui
         +BxAIAr7LJHgKnQ+w4fXP+pSPhEBKeGiyTr8d4LJaOF7AISeb3YIY462pZFs2Hju6fOG
         Otk33yQ5lDvMxfWyoWMbnIee/Zfw5Y/dUyQLxhB1g73tFvCyRh6snJB9pTAOA3GwJWmC
         Ijcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546850; x=1798151650;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=szyXlu+StIt7h5m99zmwHS7wOGRk3v1xyJVPkstoaB0=;
        b=N2xvo1bFoL37hnd5nDi/3hH5348OKij/87PLyiiOf167VHSCGvj67IYneYwXynwWKb
         28WDpF66XavNOBGOAo0sXOz9Tz/nQtQldF6Q6fz9ev+AoK4ZvwYoRG/OlVf9d9lh8L7H
         nMPP6dXFyUWJnU1fcwrNo+hgV2qKqmj7Bloi+6U7wXnCjOgh0JyB8LScwsikwQ5as3f7
         33qB7pTS1Gm3Iw5bGo/2mtjHkaaDAH0OyzfUTdAkQMElO+QghyC+ebdmc6+veMHwBQq9
         bj1boX/NsbTsj8vcwxxNZr8P/tqatWVmj2CaWTv0pPyy6KAU1x+qy1Kf78+krXNhQ1Ln
         2Qgg==
X-Forwarded-Encrypted: i=1; AL+hErEYe1684RCMQW3c0GBqF9IUYuCb0hT97PkXL0QleJm84GiaqPvKJTT4N/XaVMWfIzht6rpUgT9YAN/nfqQgU2uW@lists.infradead.org
X-Gm-Message-State: AB4q+uEh1Bfs95Yujmiksw9Kh1V1xuN3XgvUUCsRhHG/E5QPOwQZ3GGq
	/UwH4cbmNHrn7OVbIQZTieylsOO80/5tyI0UxhHmoCb7gtlgLgSBcSN0d1pzvArUzaU=
X-Gm-Gg: AZFdTZerTmT6GCPNhMV4BotFAJENqtmJAt9/rUs45rhOZ+OwiOKlgwqwezr7sthyrBl
	cFCDeFSKQFfQrFhynzRGj9KYk2zw/4SlFvwB8j7a1u9JVD215uO5Yjt6QK0HnjNCP722/a7vFvq
	phdGmhy6mf5nAkifAo8Gy6RBvNvh8xWzmCvawAD8VPYDqDTYJ1G+rWP/BdPVtuunjq19j5hIsqQ
	s5Bp8WR7JJJi72lhJ2+smwtkdCAiBvQFgOncZumbBMeyuA9UVIhFII9nErBB3qtI/42/mns2CWC
	4t7nMWAu6W3/wVCDxKFIEJCxL11r0zrka4hxtPfKxQxTakskCXaKLliZ4MIYjZ3rgxVzquNdiOF
	4J9+mo8RJ4hWro0JVZVx6ZdyMbkAIFkECFBuimv1xw675oxnERZk2rJDWI6nhBWUaZcUCCNmCBJ
	i06PTmM22rZa3HDclfGwAVJAYAyXvDvE3yck4dYFp8meNVIJF7S8r54xyAR2hOChvPRFDfa79MB
	1mMd5D7vEJmUMd36gmWrg4e9Ed8aVwI17pTkyPBckF1vrIq7zBkYeRJthYciIoG6E4SUTaOS78x
	EppHzedA4pM4jYTeuINzaWrmIwSGAieD44uiYM95UGSYmJuDjtIf1YImoNTw2QJBH5HYAgTBzX4
	0F2qT9mh1/1iqGRDm9oNgi1DuRWdFN4ADRUZcFIQ=
X-Received: by 2002:a17:907:960b:b0:c55:f461:21f0 with SMTP id a640c23a62f3a-c56a36fb71bmr229088066b.30.1797546850135;
        Thu, 17 Dec 2026 14:34:10 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:06 +0000
Subject: [PATCH v2 05/18] iio: ABI: add power, current, voltage and energy
 attributes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-5-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_143412_176300_D11CAB87 
X-CRM114-Status: UNSURE (   9.55  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

in_powerY_scale, in_energyY_scale, the per-channel
sampling_frequency_available attributes for current, power and voltage
channels, the label attributes, and the indexed buffer scan-element
attributes for current, power and energy channels are missing from the
ABI documentation:
* Existing drivers already create the scale and label attributes
* ad74413r creates in_currentY_sampling_frequency_available
* rtq6056 and ad4695 create in_voltageY_sampling_frequency_available
* buffered multi-channel power monitors (such as rtq6056 and
  cros_ec_pwrmon) create the indexed scan-element attributes.

in_powerY_sampling_frequency_available is created by the Samsung
S2MPG10 power meter driver added later in this series.

Add them next to the entries they belong to.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 Documentation/ABI/testing/sysfs-bus-iio | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-iio b/Documentation/ABI/testing/sysfs-bus-iio
index 83eb616862ea..5af98f25b1b9 100644
--- a/Documentation/ABI/testing/sysfs-bus-iio
+++ b/Documentation/ABI/testing/sysfs-bus-iio
@@ -112,8 +112,11 @@ Description:
 		a sampling_frequency of 0 is defined to stop sampling.
 
 What:		/sys/bus/iio/devices/iio:deviceX/sampling_frequency_available
+What:		/sys/bus/iio/devices/iio:deviceX/in_currentY_sampling_frequency_available
 What:		/sys/bus/iio/devices/iio:deviceX/in_intensity_sampling_frequency_available
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_sampling_frequency_available
 What:		/sys/bus/iio/devices/iio:deviceX/in_proximity_sampling_frequency_available
+What:		/sys/bus/iio/devices/iio:deviceX/in_voltageY_sampling_frequency_available
 What:		/sys/.../iio:deviceX/buffer/sampling_frequency_available
 What:		/sys/bus/iio/devices/triggerX/sampling_frequency_available
 KernelVersion:	2.6.35
@@ -503,6 +506,8 @@ What:		/sys/bus/iio/devices/iio:deviceX/in_accel_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_accel_peak_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_anglvel_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_energy_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_energyY_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_distance_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_magn_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_magn_x_scale
@@ -1525,6 +1530,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_en
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_en
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_en
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_en
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_en
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_en
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_en
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -1544,6 +1552,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_type
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_type
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_type
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_type
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_type
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_type
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_type
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -1605,6 +1616,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_index
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_index
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_index
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_index
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_index
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_index
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_index
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -2190,6 +2204,9 @@ Description:
 		Raw counter device counters direction for channel Y.
 
 What:		/sys/bus/iio/devices/iio:deviceX/in_altcurrentY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_currentY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_energyY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_label
 What:		/sys/bus/iio/devices/iio:deviceX/in_voltageY_label
 What:		/sys/bus/iio/devices/iio:deviceX/out_altcurrentY_label
 What:		/sys/bus/iio/devices/iio:deviceX/out_voltageY_label

-- 
2.98.0.rc1.299.g237ac43ce3-goog


