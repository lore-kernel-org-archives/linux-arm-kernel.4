Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290BD606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 11:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PBMmjacR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Ucdkm84h;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=i6aZN0yo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZbQn5LUzJLsc3x3q9ENhGHvfbLyK5NLoftTFPwrQrmE=; b=PBMmjacRw1xlSt
	+JvAiY4lPuHzdYdF3PiWD61M1nWL6XKUqwBcth9hc3dlRMKsWZpVHNkDPKTBWx+ynvz6OEy43weUg
	9kz3IJHmH3V1nits33XJWB/M36BBv8uDN0kYIaZgkNyybSkCdKYJIJxEkmnFE+2v3ZVad7vpiRUg/
	VMIvJsE8tz+YPVOKwgC1po5st8V6+IBeEDiNOM8blV2efbuGo/5GCXSDFKux+K+23JvSz4MbSmFSH
	ONRxsDO2sMR9m1zEiHWGec6rQOuhnvphL2/3R/j29qB9PTXCSEvF83xHFg9hWXQYevrLdjwX/MoMh
	3bF3fXHaqDN2//4Rjvhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVfl-00000003tcT-05Bz;
	Tue, 29 Dec 2026 11:47:21 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVfX-00000003tTS-00oL
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 29 Dec 2026 11:47:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=ZbQn5LUzJLsc3x3q9ENhGHvfbLyK5NLoftTFPwrQrmE=; b=Ucdkm84hCku0BqnMWxiLfwi46Q
	HlhM55F2HQ3EfmcaNs5WuijF3GaWn5xUN4fip0jzfANXwQVKBVB+GcpQlw1rSbni2+HXgOoI4D7dh
	NXT76gY7pwQQ6jxW8aT16Y7PF1ZAtpd9pr09jJJ1s/aJig+mHzamj6Ht+NuCEK6gkEme/d+giqDg8
	vbtzZ2UVx59zdWlO+pgcHH57/r1u8uL8YNqQORuvMV+9lYHZIz6iLd2rI3nSHLQQLlxEvSwiYj+Lo
	+XARPhuLzYtR8H8eyHqxcFEnRkKqL9Fdk2ss/B2bzJsVoSRLgu+N52h0DyfhSlnKKnT94Lyiwx1cO
	pPWMVTBQ==;
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVfT-0000000Fa5Z-1Hty
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 11:47:05 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso54428695e9.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 03:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544821; x=1799149621; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZbQn5LUzJLsc3x3q9ENhGHvfbLyK5NLoftTFPwrQrmE=;
        b=i6aZN0yoeEXPveXc1G4gLIWmL15kkt61ek6trmK4l9n4Km1WOxWgHt3qDNRBzuS6sc
         vkq53zTmPRLZUNoZK4TLQazgWrfhArhEM9zieWFwaedAgRZbbXupnCx43KjPqYGh19B6
         RdEdrCaXVPMkP8GFBjNI7ZRFwe6t8hh6Z4BswxsWI4fgulpwAArkXT3/0nljXHiAA7oA
         EbX9ioE354FE1Yo/tKGdd5EIrdE26zf3RjLtcnG/0LJnr1LnZE+rpubnSgarREkQqh6a
         2Z3ENscyYXtG4h/LagH5gagn2oZSIRpoR3hg3xEn5pM202TNq0xJ0ECOJIh5OdpC7EXX
         Kg4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544821; x=1799149621;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZbQn5LUzJLsc3x3q9ENhGHvfbLyK5NLoftTFPwrQrmE=;
        b=joVlR0/D/El/VGlxXB5dAm6kiA63NZq4Vfk0eg5rfKyV/0Z910N87wHJqeJZVtf2JG
         GqoyBGDEqLzvqjaUjK78v3VZZvNT9LdVwzal9UOxpiOR1hgPo1+bFepnDCsYsd4sp1le
         ZCcyDTUU3KAiQ19u/qrGZdJSXIN1lckK3oedqvRtwe2T4BYt+7ioyEuj+U6N4AOHzmga
         kZZO+a9x0lwYViK5BmRoTu+ddEhDZAM9+wP4dzu44KYbINTXHDp2MgldmsgHOKECBHJ1
         rmJWF9Mr9pyqA06hrMczPob29nGs09R0oTvb6zLyUOdBgdSkxatfvq42EzLQ0xAf2M0D
         HH3Q==
X-Forwarded-Encrypted: i=1; AL+hErHfuva0TKQmQAmiSdfQzykAMdPQNfL8eJ4SjmDVUmQgIQAV6UCTqPlm+m/e4WFLYLNrfvJeYpYlOxDq6kikE4Xb@lists.infradead.org
X-Gm-Message-State: AB4q+uF9nOF/SDqeXb0FgsJFY4v2aKli50r36JAdj4rmur5L9sQw0Jgz
	NOsAOBU9NyrJtboBNgBjD/CAHUFJ0phLIgh4z1GO/QbhXfJJtrFjXBH8F6tZQJJAHzo=
X-Gm-Gg: AZFdTZfCWZYHZNdICncocXHAsUPNyGbGQWZN4ws62JdIYyY4XMGOq5OV+JuwyzBmPMa
	1UuFg/zK1c2PVAfX4WyyVmRqKPb4VAhBcnO2IPYuBtaN04YWcd9c3/VemMrIAyzzvcBmIxamtwO
	pTyzM3ih0vd0sTGzaRphOyocowdl0elnVjaiCYkq/6c/PE9jF51d/mvbalTWWBxuXRS9JBqZh+k
	Kx+0FIsCngCPCzrNpJV8cCsQwk8aBzVjzsCrBxHIQBu0nQk6j0cJE+mazm9OyESznmvyLQjGonZ
	Kp0+oENp7F8soZTBUvQJwAcA3Qj0XuM7D8fsyWH0I6ELbwD29HUUAZV9oLtqCgBxJq+GVOQb6b6
	Gwq3KZcY8tAbIqpRnpJF89ifhhUJiagzDpBg7pdybEA0pIct7Gt+uDjRkntR7M5lCUYHexWiWre
	3TyxsfkEyY+olCrujpj6b+gj5pSLWvKZC3IWgAjOfdsDTHScBI+rC2nCMkalIIORyRIcZylZZQF
	FLdYwm6DnBnHonoP3K49+gVdaP+IGsqV4VxapFr2lk8WyT2twcZ8YtbWnaDlZsbe0Gv/o87dfsb
	9qqK8U4Gsg/hH/BPcBZXeD2C0tATmJ1Cxcz06YQWQNMo9NISHmlS7na1g+C0eHkpXNJ6KqO+Tzn
	Vp9ihIx1vcNF0YkoXa0qTEZd0TTv3gj9jJc8Vm+J6JcjMJLF34i2+S0/71Q==
X-Received: by 2002:a05:600c:3e85:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bdcf8d67e4mr359829765e9.21.1798544821636;
        Tue, 29 Dec 2026 03:47:01 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm52680858f8f.54.2026.12.29.03.47.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:47:01 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Tue, 29 Dec 2026 12:46:50 +0100
Subject: [PATCH 2/4] ASoC: meson: axg-toddr: Add S7 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-upstream-s7-audio-asoc-v1-2-b92dba53f52e@baylibre.com>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
In-Reply-To: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Jiebing Chen <jiebing.chen@amlogic.com>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_114703_787638_1F9D458F 
X-CRM114-Status: GOOD (  13.90  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On S7, the capture FIFO (TODDR) selects its input with CTRL1[30:26],
not CTRL1[31:28] as on SM1. With the SM1 data, only input 0 (TDMIN A)
is selected correctly: SPDIF in, for instance, captures nothing.

Add S7 data with the input mux on the whole new field. The inputs above
15 are reserved, so the SM1 input list is kept; the rest of the FIFO
works as on SM1.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 sound/soc/meson/axg-toddr.c | 56 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/sound/soc/meson/axg-toddr.c b/sound/soc/meson/axg-toddr.c
index 03512da4092b..0093ab03c41e 100644
--- a/sound/soc/meson/axg-toddr.c
+++ b/sound/soc/meson/axg-toddr.c
@@ -25,6 +25,7 @@
 #define CTRL0_TODDR_LSB_POS		GENMASK(7, 3)
 #define CTRL1_TODDR_FORCE_FINISH	BIT(25)
 #define CTRL1_SEL_SHIFT			28
+#define CTRL1_S7_SEL_SHIFT		26
 
 #define TODDR_MSB_POS	31
 
@@ -325,6 +326,58 @@ static const struct axg_fifo_match_data sm1_toddr_match_data = {
 	.dai_drv		= &g12a_toddr_dai_drv
 };
 
+static const unsigned int s7_toddr_sel_values[] = {
+	0, 1, 2,  3,  4,  5,  6,  7,
+	8, 9, 10, 11, 12, 13, 14, 15
+};
+
+static SOC_VALUE_ENUM_SINGLE_DECL(s7_toddr_sel_enum, FIFO_CTRL1,
+				  CTRL1_S7_SEL_SHIFT, 0x1f,
+				  sm1_toddr_sel_texts, s7_toddr_sel_values);
+
+static const struct snd_kcontrol_new s7_toddr_in_mux =
+	SOC_DAPM_ENUM("Input Source", s7_toddr_sel_enum);
+
+static const struct snd_soc_dapm_widget s7_toddr_dapm_widgets[] = {
+	SND_SOC_DAPM_MUX("SRC SEL", SND_SOC_NOPM, 0, 0, &s7_toddr_in_mux),
+	SND_SOC_DAPM_AIF_IN("IN 0",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 1",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 2",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 3",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 4",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 5",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 6",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 7",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 8",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 9",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 10", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 11", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 12", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 13", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 14", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 15", NULL, 0, SND_SOC_NOPM, 0, 0),
+};
+
+static const struct snd_soc_component_driver s7_toddr_component_drv = {
+	.dapm_widgets		= s7_toddr_dapm_widgets,
+	.num_dapm_widgets	= ARRAY_SIZE(s7_toddr_dapm_widgets),
+	.dapm_routes		= sm1_toddr_dapm_routes,
+	.num_dapm_routes	= ARRAY_SIZE(sm1_toddr_dapm_routes),
+	.open			= axg_fifo_pcm_open,
+	.close			= axg_fifo_pcm_close,
+	.hw_params		= g12a_fifo_pcm_hw_params,
+	.hw_free		= axg_fifo_pcm_hw_free,
+	.pointer		= axg_fifo_pcm_pointer,
+	.trigger		= axg_fifo_pcm_trigger,
+	.legacy_dai_naming	= 1,
+};
+
+static const struct axg_fifo_match_data s7_toddr_match_data = {
+	.field_threshold	= REG_FIELD(FIFO_CTRL1, 12, 23),
+	.component_drv		= &s7_toddr_component_drv,
+	.dai_drv		= &g12a_toddr_dai_drv
+};
+
 static const struct of_device_id axg_toddr_of_match[] = {
 	{
 		.compatible = "amlogic,axg-toddr",
@@ -335,6 +388,9 @@ static const struct of_device_id axg_toddr_of_match[] = {
 	}, {
 		.compatible = "amlogic,sm1-toddr",
 		.data = &sm1_toddr_match_data,
+	}, {
+		.compatible = "amlogic,s7-toddr",
+		.data = &s7_toddr_match_data,
 	}, {}
 };
 MODULE_DEVICE_TABLE(of, axg_toddr_of_match);

-- 
2.56.1


