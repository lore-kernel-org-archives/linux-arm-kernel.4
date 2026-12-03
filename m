Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31EE606A332
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 22:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=POqRmSMf;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fSeAePHC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vAG/RkFMp1W/xsQgTBOp9obcmns+Kigmfd3WnXp458A=; b=POqRmSMfcj1BW/
	/fHdOx8VUatfqI5iKidTkTNH17Wt3qrryHMTsmQPiWycYlp+m7XS/uVNCQiMW70ufavfEXYvac2ag
	ECJsgzZqsRT2MgkAoo0RNRRu8L5NdYmYoisK0CNDvKpbN2aQbrFv46mzKI/2EDA7/upoZFeKEJXnC
	ITfgOP2omChdv/awA8PHfnxIpKMZEN5j9/UQf5x+3RO1OcOri8tXBiL80Odk7mpXITDm/g6PPPTVi
	h6jy+PzcBXaFArSVvddAZziS8rLYscwh3dkj9hWeH61+398M8Wf7peHiZuxRtIpl/FIl2HCMEJAiF
	QxTw79NfA+KQ3I75OYmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEsz-0000000G4us-2421;
	Thu, 03 Dec 2026 22:02:41 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEss-0000000G4pj-1N6j
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 22:02:39 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so2574425e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 14:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796335352; x=1796940152; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vAG/RkFMp1W/xsQgTBOp9obcmns+Kigmfd3WnXp458A=;
        b=fSeAePHC/cwmkaX4CzkYs9BCPNQqcITivTQp+/50miYAf0e9Me0L7xOyDDZzUrw0OL
         O6fCiTh4tcuFCvNtMex4XQl/fvQDsO4wXf2fOrKcP7stzDokhCPhahHbLQE8QDO+s7xz
         nb0tvXjZ/ZWOZqb1DmuVwyftV2251wOrs3L9vLpibH5W/lCG9hhWa+calRy/GGdeVeEm
         i3iFV5BLc2H7t9gIaNxjBvcQbPvpzH9aPiuP0SSjrnQBsRhC2oRv2mcrGW2icsIr0eJB
         aazLZaqQ0XQB7vCSMCxQxrR+SFfOjuvO2GsVjKvlNl58UfV+AQTRMM6DOvOu8QNDv3gx
         dFeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335352; x=1796940152;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vAG/RkFMp1W/xsQgTBOp9obcmns+Kigmfd3WnXp458A=;
        b=nFGGd1pARjZ3V4RA6qUukYgjvq7yFCCQf3MGdKnqLgjT5GopaioROJGuBJOfvd2sv5
         qo/ynhs6MdXFIoyn3mFq/HjKsDs5gILlzrw/jvSlFM5N0oAv87ijDWgKqSrNHTdzwh+n
         uNaIfyTlNfDVvcn7+u5V6hCNcWnIZXvCO3NLL5LvKYgB/P/HqxeJXhgS+Z3PmtA5UlIR
         /YnVWLKcwdKVK2AiJya67N/mMVMEAsrtAms5vPsmw5I1h6nt0Gfo/3hg/1Nvg9ZqYJhh
         nK/BOrBuUZDDdZNPadvdXwJqctQZl4jxe6UdhVphNSBFvBz7H4dtz9QnOGIBReS3dU1t
         gFmg==
X-Forwarded-Encrypted: i=1; AL+hErEEnqYA1l0AY4Y5M3LbpS3acf6nmn+UCVWhicvCf/x6AzSjuH9e2GG2TLO2uEnQmiOEw6zOgydMFPUu+ASURvvg@lists.infradead.org
X-Gm-Message-State: APuU4Z+VBaf3qUWej8YpcJDuUathFcCSz8MP4MR9o0GyRBWXH0SCc9k8
	gUuMJ7720oiGrqeweh4eFDzAI6W8yfjYV/qCbWBQzLcvJbJ0N/tmCE5F4RdQlMWL618=
X-Gm-Gg: AZFdTZdPoLWlf1Jlw5sxTtuZk0Qx9eGO5EqcbNFGHBskkYSJL6T6gaMCI4NJCihzw5V
	Yh3+wXxTWo2U+CZfSWcBoQb5h71PkzJTO4RcJ/4GOd04wLFEPv3BsXhVcDu3EcUvviTD1wqriJy
	tDcUajr6XTDapTDVjyEzFOl92EASnorBk5KvbKyJy8iCMVpTEhRl1Ogw3fGP7XRvvhj1MqHvSbd
	Y30Qd9/VdXpyncUS693itlGjtjJazvXZ+7yRE2wjYu9RcIXsDv/xFWGyDxWMRlV4T3r+Aw7BVXY
	6rLVxuiVzS/+XNSKJqQI0k9BQimMiLqfOreElYyjvNrLHRcxeNM0WkHpuJbz920oZ/LNaRDgyOd
	7SNzeDAkYm1VPyUAasZ1cMcp5XK6LxFNlGvYchPcKy30NMq1swzUy9956D8fixPnqabVqP0xPi4
	K7YnxXYnq3FZZ9RwDIeN/RdV9uGRz/MwKIvP7+vPRHpM6GNy5VlDml/RFGuqicNUt8uoSIEP/fG
	mjoZXy+WAVHUcMIC+L3k6wXxQ0BX9fua9Qf0QJODg3/G2gNNP9Ty8HPz2JzPatXcETDGrBWbs45
	GrLJeJn9zYyppqo5oMBe+j94sz8TtbbG09mqeA==
X-Received: by 2002:a05:600c:4e93:b0:4bb:818d:8d8f with SMTP id 5b1f17b1804b1-4bbeb8c4879mr62355e9.23.1796335352425;
        Thu, 03 Dec 2026 14:02:32 -0800 (PST)
Received: from [192.168.1.123] ([2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0b7f47sm5394975e9.0.2026.12.03.14.02.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:02:32 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Thu, 03 Dec 2026 22:02:26 +0000
Subject: [PATCH 2/2] arm64: dts: amlogic: meson-sm1-khadas-vim3l: Enable
 NPU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-vim3l-npu-dts-v1-2-66070d7ff83e@baylibre.com>
References: <20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com>
In-Reply-To: <20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_140234_384175_DDDDADCE 
X-CRM114-Status: UNSURE (   9.66  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the VIPPico v3 NPU of the S905D3 on the Khadas VIM3L.

Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts b/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
index 4e1e9a502666..fbf5136c5631 100644
--- a/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
+++ b/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
@@ -97,3 +97,7 @@ &usb {
 &sd_emmc_a {
 	sd-uhs-sdr50;
 };
+
+&npu {
+	status = "okay";
+};

-- 
2.56.1


