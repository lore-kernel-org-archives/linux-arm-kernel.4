Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C35CF608EC82
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 17:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xD9pbheR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nu3VvqWouPow698hFmdoyXlhE/cbTwXF9kJ8gNJk8p8=; b=xD9pbheRmw+ves2mFwMxkK4GiL
	AH24am4eYmAiYWTQ1AonBhRaw9JjI71XDv2JBdUiWV3BOZ3kjjCvFuAg2hUMJ64PhveEMrT/jlUCf
	MvmZW48t7jomgbCAaATet/SdD4qH7SmW+sChofNh0xm/UgMkzWubsqpU927l5CimP8Q2eisNbge8q
	8yaQGzDYS2URR8gNXbddwU8SSAehFWvvf5k2vMtaIjglSV769OehYrt/hAF/hgu3s2UduG5QYPu8e
	faBIkUtH6vvD1VuHDJYh1/zUJyHqoj0LOi71aSy8YhmiCUBnAVRlodIO3K4LH6kZ1t6JuVOFBXu1s
	5+2L/fyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWQ-00000008qLP-2fNB;
	Mon, 21 Dec 2026 17:50:06 +0000
Received: from mail-wm1-f41.google.com ([209.85.128.41])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWM-00000008qGP-2IRl
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 17:50:05 +0000
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso167045e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 09:50:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875400; x=1798480200;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nu3VvqWouPow698hFmdoyXlhE/cbTwXF9kJ8gNJk8p8=;
        b=MmYLYHJfud1B6der2ZGNKlhDKurbdix5OjyL95ZX8jDPVc+FiZKW8cb1qB3BH412Dr
         1/v2R7NYlZAwYv+3hBOKuYZwHl871a4m9knwbchHlfmpIKYl6I9zTobyEZOvRqEUkvmG
         GOx89m2U4LwRJmfZiaUnFhEcvQWpHMZLJMe4Bcu8nvbKQkFC92T/q/YBvWVc4mmAyrpx
         vHWSYvSSGltoocKZNPkEDSs/sMd7N1ELICYsBmbE9OMy/76O4NYCXsGEKeJhSAc14ojo
         7ogdmQsDY4KTD/B7gh5dBQ8qJfJlDyi1DbuMXo6mm1m5mA/ELsL2uiOpLM/UCPx6Q1ca
         JKJw==
X-Forwarded-Encrypted: i=1; AL+hErHB/dBUqSdjWrJHx6apc7rr2yXIDmqR2fYQuSgDaSB4UcnmZUXmW0upCuXo6dfyWTSvGwPRJYG+2OiGjqs1VQxL@lists.infradead.org
X-Gm-Message-State: AB4q+uFVjwbi8YuDjVn350YCjSxJQHmz0YUXI6ibUVvY41vWSv4fTcaK
	j+jV/jKEzCmHi9fFyTOIsimcTeD9gWb5fsZgVX1qbyp1tR4D+xeZ5pjp
X-Gm-Gg: AZFdTZcmD+RdXROTzEKj0N54LCJc8TCOb6n8I45XBgEuuQw/KiNJfISWczMJgadVjjN
	+kqtFPQFAtyh5I9O8IMjXdJ0Uyc9BOn18zzaLZIcTB28W5dtW1egts+G6yZGILqoumbZHn2TgiG
	M2xlnxbUQdZJcNvbRqE6cHh/QIQR91wd/ri45IkXzyKMTI2NdrQ9A74eOD3l17MLlkAPhN4f5Ud
	hHNzvNzPpSLnftfaORopIW1fx78Se/L+0AjTaQtI07SD+tsODE3Q0xuhoKflQ9rSEZDSadQqwtJ
	qdb16NZ4XhhYeWbbrrFVD589DF2joDsRJAT4ddoqUGcVWkmah4f9eqHBxt5oQ+DpPJH/g42ntpi
	olC3leNOGrVf8SerepGuH7pX4Qj1Eb0+lZtE7JYy2No+8j712BBe1KHUro2sXUiUlYvFzPhEDuM
	gMGlv0h6CEWkOf+k41bEycqpkDwvPNtjyi211JsDQVvHysP8fX+7DZ5eN+aXT/A3jenWuKQOt+V
	YtUz/b/Fm2eJXopic/q99RgBrS31Fi7rTEQOVmkTNQrt0nEAzRESqOo+JFpd2UCTCz1Xrb7uRdU
	Qs9xGwlguZiyWe9262NxSzsLFTEu2AqgMTjxXkbCmrGoxaOgxovYdBeCAU5sD8qge8d/fgVC43d
	RKDoJXQ0b1r5jQ6PjhyAKp9nozKmt73j2MpKfVBQGekEBFnrbAOfURRGN6wF28xb4OjU=
X-Received: by 2002:a05:600c:a09:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bdb2552adamr139396045e9.13.1797875400574;
        Mon, 21 Dec 2026 09:50:00 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm13643536f8f.58.2026.12.21.09.49.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:49:59 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	Chuan Liu <chuan.liu@amlogic.com>
Subject: [PATCH v2 0/3] arm64: dts: amlogic: t7: add the Mali GPU
Date: Mon, 21 Dec 2026 17:49:55 +0000
Message-ID: <20261221174958.478862-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_095002_604538_C84596AF 
X-CRM114-Status: UNSURE (   8.07  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Amlogic T7 has a Mali-G52 GPU, like the G12A. Panfrost runs it
with the G12A power-up sequence, so the T7 compatible falls back to
the G12A one, and no driver change is needed.

Tested on a Khadas VIM4 on next-20261215, with the T7 display RFC [1]
and the PWM clock fix [2], as the GPU supply is a PWM regulator.
Panfrost probes, and devfreq gets the same clock parents and rates as
in v1.

Changes in v2:
- 1/3: add the Acked-by from Conor.
- 2/3: use rounded OPP frequencies, as the cpufreq tables do (Chuan
  Liu).
- Link to v1: https://lore.kernel.org/all/20261215103611.49320-1-tanure@linux.com/

[1] https://lore.kernel.org/all/20261213100421.907799-1-tanure@linux.com/
[2] https://lore.kernel.org/all/20261202115324.269132-1-tanure@linux.com/

Lucas Tanure (3):
  dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
  arm64: dts: amlogic: t7: add the Mali GPU
  arm64: dts: amlogic: t7: khadas-vim4: enable the GPU

 .../bindings/gpu/arm,mali-bifrost.yaml        |  4 ++
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |  5 ++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi   | 64 +++++++++++++++++++
 3 files changed, 73 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1


