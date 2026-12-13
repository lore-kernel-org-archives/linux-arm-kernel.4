Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AB1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 00:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wha47uh7;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=t/irW3jE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=; b=Wha47uh7Y0OQfx
	nqe0FzNVX8fLBallzg1dKMEoiLbYeGl7J2z4yoS4YGmMC1Yr4iosPmDmpvLvubYhLZu72OZuFazKk
	S2XCz6tmuISYGKau7LTJ4PeHUs6aJoX5MfRQ6k4lk+FGJJBYI5YScDfBRxVitzA0ifaRqb80YkAuF
	1QLp+lX9B9dt3vxYZsdq5uIMIbVjanR7IlGqwfKzZRcpjc/yBU+LSVDABQKKHy9fw+eKlX9JQc8/D
	LELP86Y67nQ4qAfE3hMbeBCk9ETW6cR2TrZc+F3917HAS6vSBk6a11vOW+KN2+Xme+0Bv08GwW0iO
	PpSu5DxaNEO+1PACJTTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXBD-00000003lTY-27Co;
	Sun, 13 Dec 2026 00:11:07 +0000
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXB8-00000003lSQ-2wDm
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 00:11:05 +0000
Received: by mail-yw1-x1130.google.com with SMTP id 00721157ae682-8b4d5e645d1so13216917b3.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 16:11:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797120661; cv=none;
        d=google.com; s=arc-20260327;
        b=SFwdHFI7VGAzJogWz7oZevmHb+l3mv4PVGghbE4E8F6gDx3FnJpPEU5fVOFJXwYTWi
         pPG+NtOzwqX6DHRN+TB9oWNSef2/jEHHggcPepxBgGbZOMTI8d0DD7ZETsEf83xmvkJl
         xoy+rytjERR81Jh/E+BjYUPw5E3zUxOjHm95PrDe4aJXl9s6JEdFzL5UiF7JsAlJHVbr
         dxVdq8+d7vJjDuHb7BQP4KN+exV2e0Ch2jjnRUYh8mtFWoRyg/hMde7p5uJQg4OGkTIw
         RF/AcuUtC8+ViM4Thlw2rdBQko0juimeAy6FsM2nR9zu0WPc1hqb1RDxWdMAt3ZrhmdZ
         bURQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
        fh=GPvDpiRwpjheFBA6Igoyye1EquSLjAfsUwz5qvjh9Do=;
        b=KSJbW0AiZ9ps3rr+TgVg/0Beu6A+SfpG9sCmW1nQRrew+xgST4pc9a/Hlwh1ZybDK8
         9w3wZbjDDiA0EVBqeYm4198ptqpW7SlvtHRCA7UXHbFVw3Fjh/n5chzxzojQFZdKOy0F
         bcaJtC98JGvuBUvsbLBs//muqnA+jDBS5NhmtLHwmyAZ6JT0G7sNh8JJcoo0vEFZayJR
         rhmf8KxaVXfoAf6Hw35QxdtfAkeBDlG2fIxLcYIaOvMHvWQEOXrqsyLVKXdf0ytAVkYs
         5LCNZI2tZBXNF4S4zQcLh7hD7KlmQc/0BHBrbMrfx4WvSQR2BsEMBYCDbwOWtiL8ZYjO
         cRGA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797120661; x=1797725461; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
        b=t/irW3jEbZJQ2u3Cw7+wLmSimQ+XEDP7ZM2sqwz4BvTvyxbWOR7AKqrarcLlo+ndAF
         9txf+b3YzmCulP1aevxcZlf9kK+siEMQ6S3K9klupwucKAu72a91edcq7C+heqDx+M5F
         UK4U7+Fi79yk1DuWFl5zq8dW1ui/YvheLvNh7Xr+XfuhtSDOipbg9IqUihz+IpUWfPLy
         T4eurTgVMfudJPOVLDwXlwrjJvnn8IICsrnPjDbDlNSnDWCSAWhp9Hp/VPpHffnHB7mm
         W53OfwJfAi/X3xnCWhXlbpxXfFty2fnZPAiT8eCxZAQyIh7wt54Y5gQLz3ka6/pJLJcv
         M0qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120661; x=1797725461;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
        b=Aa7Ffmxggx9AgbzIOPuS3LFft0fLepzosC1RTmyYUac/aY+f33NaMO/fEEO8Dzlns9
         kMhDdp8K+w70RH4GgB5rpBREbsxqRQVX4znldJgYIOMiN9/FoRZnUJWVEUxhQeipe5QP
         fh8hS0yM68/ftI6NlCWMS0BKzjb8ztza2ErmMy5A/PdlQHMcvQEIolgFRtCm4GTs1iqI
         ssEbadE8rWm4xys97ye+LDJNm1SUIiST1fYtN8lb0wgU+wpvU7oSsPH+yUmKJZyrpBpU
         gxzDrSFAru36VW67pUaD+WbOrEKWLmBqQ4L/sL6HhPALS3csTLNPEAR/BmeC2Ec5W5GX
         +V3g==
X-Forwarded-Encrypted: i=1; AL+hErGEuWuYZ4KRKCBjJoTf4r9Ep/p1ojUL35t9HLKTzy4AS/VOsm30Ihq+fi61aDCsqhhJT+usjOsiFszdLNcYLn3C@lists.infradead.org
X-Gm-Message-State: AB4q+uH/VZDIWzC1+V4+y7wMENd5CEBIYlA0MUN2pQp2+ugJzqTsVYGD
	Rynfm6tuopzQh4JhC30JIxTxicpg2Mx9KApAytNO3SEHXu18PDCp8E803OvwaGoXEZiAmtKLkKY
	rk9WeQXYly/ei86LVAc7n59u3Sl3oyjqjcg==
X-Gm-Gg: AZFdTZdvZ6BPL8pz4G7ttaUD1Gp4UuRTkN6RWFgz3/LcKaaL2kapIgrHk65zAt6jFgH
	pGDN6MRwRn2KXAypr1Uxcamh4SSVvH4g3llUndpnGKfL2PEgr6Td8iakcDvFfL8CGiUrfa3txER
	g8an3Ep59loinlZ8JRx7uVZ4mSrvRv5zp3pJ3BcNIjcllUoqJr3hHVEQUyzMGCtEy4yAmm+rmVp
	pgklvBQHHZM8Bu+5dOdg731n2t5J6bFm6ZK79PCo4c2RuVdqQgwAO4oNXLIK5Sh5iVZ+IkoQCpV
	rD0KVkOLEKRstKjOC6lINU9e+TjV2VoCJZkjp9whxtDQ1OjeFj2bi5ahS+Q436uEX9k8DQkv6ER
	+luOzWAWeEO5DvEAQqmUAaOCdDujvwpJOPiTxElesxExqPWbQ/uIwk7qwiFE0lgWPZsTT6w==
X-Received: by 2002:a05:690c:6d81:b0:8b1:368b:391f with SMTP id
 00721157ae682-8b772760955mr11136917b3.61.1797120660667; Sat, 12 Dec 2026
 16:11:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr> <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 01:10:50 +0100
X-Gm-Features: Aa3M54pH6cKjaepHrXYnZrWUbFekFUpT-h89r_ytCVZsFn7RqKchrjKqAjqiEbQ
Message-ID: <CAFBinCD0DrA_pb8gGDSdNKDHDbXfUYG1eo0Si70pdFY7tfbaoQ@mail.gmail.com>
Subject: Re: [PATCH v6 05/13] phy: amlogic: meson-hdmi-tx: Add GXBB, GXL, GXM
 and G12A support
To: linux-kernel-dev@aliel.fr
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_161103_721641_70325B09 
X-CRM114-Status: GOOD (  18.87  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ronald,

thanks for your great work!

On Tue, Dec 1, 2026 at 9:13=E2=80=AFPM Ronald Claveau via B4 Relay
<devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
>
> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>
> Extend the Meson8 HDMI TX PHY driver for the HDMI TX PHY found on
> Amlogic GXBB, GXL, GXM and G12A SoCs. The PHY is controlled through
> the HHI_HDMI_PHY_CNTL0..5 registers of the same HHI system controller,
> but differs in the analog settings, in the CNTL1 enable bits
> (FIFO enable and FIFO write enable on GXBB and newer) and in the
> presence of CNTL3 to CNTL5. On Meson8, the PHY node is a child of the
> HHI syscon, so the regmap is still obtained from the parent syscon.
> GXBB, GXL, GXM and G12A are instead probed as auxiliary devices
> created by the meson-gx-hhi-sysctrl driver.
>
> To support this, move the Meson8 hardcoded values into per-SoC match
> data (register init values, rate table and maximum TMDS character
> rate). The TMDS clock is now only requested on Meson8, the only SoC
> where it is needed.
A while back Neil has shared a diagram with me which explains the
whole video clock hierarchy. I'm not sure if I can share it, but in my
words:
- HDMI PLL is the root of all clocks relevant for video signals
- the HDMI pixel clock is derived from it (via OD1, OD2, OD3, VID_PLL,
VCLK, ...)
- ENCP HDMI feeds video data to the HDMI controller
- HDMI controller creates TMDS packets
- at the same time HDMI PLL OD2 is the TMDS clock which feeds the HDMI PHY
- HDMI PHY receives the TMDS packets from the HDMI controller and
sends it out over the wire

So my understanding is that HDMI PHY's TMDS input is still present on
the newer SoCs.
That doesn't mean that we have to use it at all: even on Meson8/8b/8m2
we can omit requesting/enabling it since it's implicitly requested and
enabled through the HDMI pixel clock tree.


Best regards,
Martin

