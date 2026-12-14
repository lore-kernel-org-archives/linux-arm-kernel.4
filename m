Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DF9606A331
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:32:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wVLHtqam;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QId15AVW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=soKKBGA5MFRglaRBhLwEcQtS4Zm75JxYe4GqU+EhvLs=; b=wVLHtqamJJq8A2
	QFJ2nG4zCZB6RnRp8WyG96BKHM/cs3XRImPaoGN+yK93FaBznN2n9jrmtfUN3SMCRcQh/IJbNai0P
	jYKs221h+hll3CWImSiHbowK1plXJ3j1rhIIgEsmkOoS7tSEBoIMvCdrXXZh8b6UGAHKst1IVExGJ
	cr8d0D/fOA/FN6JkfCzgHTOLZeI58GbiqBK4U5/Y0SRCH4A/Hkpv6JIRXV8Iw6vxE0Obu45Nk/CnR
	au2Dq4w0XUtQVkcTzrQreV5zCiWPnCbhhswUdeXV7NXfnD+sDc+03hdR10kIHrz+OmAHl7avaHrBg
	O9bmL8adSWYTmT4695vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd82E-000000084EL-42v9;
	Mon, 14 Dec 2026 15:32:19 +0000
Received: from mail-yw1-x112e.google.com ([2607:f8b0:4864:20::112e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd82C-000000084CH-2wCq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:32:18 +0000
Received: by mail-yw1-x112e.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so24028347b3.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 07:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797262335; x=1797867135; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=soKKBGA5MFRglaRBhLwEcQtS4Zm75JxYe4GqU+EhvLs=;
        b=QId15AVWvHydlG0rJvZzd/dvB6l/Bz/sZQVosaZe7ZcLnnUkVbwcSzEEYleksbkfs7
         8IyZ4Gvy2D8/M5n0nzVtpUc4MCVORaS4YCiga1T4T5BeZccETRiMvoo0hTlFc3F/dMht
         FbjiEwRgtSTJVEaCPSjKusneS2bfLooippd7UndjM4UYvjEWyt2308w9E5axFKWgxLAt
         W3j1HcJJDdDi63g6Hl0pSOL/tSPD2Yd7HbVv0kr6y5yMy8MbqIJwJ1wUReh4SidbQalN
         2kOIV7c4kn+rTKmJU/S3vr7RVdfZ2CLBjeNj1XT2jhzZ2GfmsoSETne44wnplQglEl0X
         Me+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262335; x=1797867135;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=soKKBGA5MFRglaRBhLwEcQtS4Zm75JxYe4GqU+EhvLs=;
        b=BETspJeY+Rq+lcd+7odNDVuBZmY/4OXZcIVfJYRm7N66XDpqFs+flf0LmtCGKmx9Hg
         mLOtuy8+uckseDUuhp9JiTOSWVrxLgvlukjesbc3fQM35oGe6H0QD1DN5wzup5ZXNxX9
         mlUy/Ot9tFhZcfEjTLk4kEsinqpFw2g8eIebOhPcTiCMKvYtFrQygydNMQrp+Iwpijw0
         uS/G6d7b2l+C8EDtZPb4km5k+hTmOSl5dOXezZhPbTNhXAAYz9AfODW9+qB/ZWNIKwnn
         zezeIoO36zmLNDJdSQ01d7s1vpum4vgX1VICGmqPVlDvQSTqRgFIucwMwpPPvAfjQYzc
         /2vQ==
X-Forwarded-Encrypted: i=1; AL+hErFpSVuHYSJN+aGbuMngBODPIyvr2hfdB6SU1fbdPc0HXMiP7nM17mBE9i7bPOW72h9brNcYEXRjSw/U0rkAxxqW@lists.infradead.org
X-Gm-Message-State: AB4q+uG39G2NywBI8hc/RVBhbqYtN1v+uGPU1atxvIJajUYVHBBX+jdI
	oJuU7Eueday6ZC8bqp0QKEJFZ4iC0VxzgF3kv9Go726id5RuF3bP1XglycOcgphxsqo=
X-Gm-Gg: AZFdTZcbQIZHxIiPT9hwmpLIOB9RcQ9Zqf4MAQuLOXPmixOmoAl4T/VR3kM5FT1Z1cp
	uD8Lw9dYvesScH8YXikeGC2JdY+q05i4wP54559yAXB3jJOtcWRy2h5f2ATFCdhi/ibBDaW850z
	Hb9psecmugKLpL8HUVR0oO5zcH4/RQZlqfa3YfiWorWeEmOkGovft9ARfsFlkeKbUrEObciZxKa
	aFAWOca/Dx8TRs4NsQid5VIgwnZ0TReChpA7ryYnWQ9BmHLlE856mXWc9w7T7L8ujjj4+V9qrn9
	nKF8+ExyEcj+XzSRH4Rcrd7ZtFJkydfIbegrkdkvL0t1VjK+jw9jdLsgnkujQw17sXlEhS6lrgW
	P8ygpd+lyLfk1k2udJr5qA97Ab+LAQztV3ZND8NwRLX4061UiO6e/po4J7zfFhqX180GA2q3lhX
	6VugE5D5KxE8RXl/SHDWYK5b5cCasf4joIfNr2Db4NY/qIyB/a0vyLUP/vMorKZDrECYT4ZV699
	5Nw5ONdOoeLhtcmnDA+95IssUgdmOo4OBrBmETrow+X1ICKBsdud8zJ8Di9/ipin/I955jIXiUc
	cmShMSqJjjP5vJKGmEzQKAaE8jDfm7uK
X-Received: by 2002:a05:690c:e3c2:b0:8b4:cd96:e2e1 with SMTP id 00721157ae682-8b7724be622mr35224727b3.3.1797262335529;
        Mon, 14 Dec 2026 07:32:15 -0800 (PST)
Received: from [10.0.0.41] ([2001:1308:2636:dc00:b270:c094:9396:69b2])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b848b3dsm26515837b3.35.2026.12.14.07.32.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:32:15 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 14 Dec 2026 11:32:10 -0400
Subject: [PATCH v2 1/2] arm64: dts: amlogic: meson-sm1: Fix the NPU
 interrupt
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-vim3l-npu-dts-v2-1-5d6f92845a08@baylibre.com>
References: <20261214-vim3l-npu-dts-v2-0-5d6f92845a08@baylibre.com>
In-Reply-To: <20261214-vim3l-npu-dts-v2-0-5d6f92845a08@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_073216_757805_9C114901 
X-CRM114-Status: GOOD (  10.25  )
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

On SM1 the NPU interrupt is SPI 186, as confirmed in the Khadas VIM3L
vendor device tree (mesonsm1.dtsi in khadas-vims-5.15.y).

Override the interrupts property accordingly. This fixes interrupts on
the SM1 NPU and allows NPU jobs to run to completion on Khadas VIM3L.

Fixes: 18b542e544d3 ("arm64: dts: Add DT node for the VIPNano-QI on the A311D")
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/meson-sm1.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi b/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
index 8f5b850b1774..dae336d5f820 100644
--- a/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
@@ -587,5 +587,6 @@ &usb {
 };
 
 &npu {
+	interrupts = <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>;
 	power-domains = <&pwrc PWRC_SM1_NNA_ID>;
 };

-- 
2.56.1


