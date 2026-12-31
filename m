Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7245606A683
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 03:18:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XgybQUbY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bgm1QVss
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WHtWifr8ihEcmhLmf1wbHmYhv5s46OFhwLu7Sl34vq4=; b=XgybQUbY8SQkwHWFdfA1G6V4V0
	/3YDJOKUTqDluf+3sHZrKX+dgh0BMQZdGXTwHH+AXsDllLTUn/ZjrCoVL7ghVk1wfP3sOCQluqScH
	BnWYI+vyDe2d8CqOLO8eMKSH40fg1ZzkJOH82hNvWIqV2T7y7KMYAhJ0esVD1mvoNHH9qIJU2uAHK
	eHte+z/dchs8bp7VKYt7iOiPxasUe5mmIf3zwTYrVDQ6XeM4k20k4PeLoc38TXeDJo6tKcSs7dYH0
	rxynLVT+bTOPmcxCwx6W1Fh9QYptB39G5IOkznA2IOSlye4ELz1L0BCcCru8zyh+HU+9ad9BmIXhk
	Mm0px8vA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj6gG-00000006oYU-1jm9;
	Thu, 31 Dec 2026 03:18:20 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj6gD-00000006oXj-0ooR
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 03:18:19 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so8383337b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 19:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687096; x=1799291896; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WHtWifr8ihEcmhLmf1wbHmYhv5s46OFhwLu7Sl34vq4=;
        b=Bgm1QVssGt/QlPBXPU4X4THVQV+er7LptIemMI/AKotgeeHcZalQ7rdnreos9rKuwC
         LRRQ4xpINfyOvv8aAGpBw/kB8d6XLkX5GbSRdWvVUnEa8oGxf4lJ41L1EYSBms4Tl76W
         BQrV4ZF2yVgcNae2UhTj7wEV9ibrpxlIfmLCAUGw7jiC1+PGUpnQ4pM9vQMCUAwu1vit
         BTro8Cco696uT0XlqHnE23Dod3RT20NytbkiOOhWqkMxZkTl0Jpn0XpsGZxaEMVt2Jyd
         VHxBvhgNB/2n7f5k5wePfqoJnNcEfZN1AX+Nzq6NB6HAq5LXAFf78koJP2lI89PbERS9
         dH3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687096; x=1799291896;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WHtWifr8ihEcmhLmf1wbHmYhv5s46OFhwLu7Sl34vq4=;
        b=I0TDXDASq8sVJLEHHcKukM2Pwgou31LuO/Keu2ZJ9Vzl7Bd38PxBDRNuciNb7AaDTs
         6m4zyIlo0W43MY9OggHWNtLx2RfqVEdy5/THUhfIJpoGp7gvHaT/0Z1p18TvCBvfQOYo
         kajWljjYOIDmqG15gaIwql/Hj+Nk2FRqxe5780o+TdF27mReYEoVpxl2VidUikxgftUB
         onauWTqlTqNLtV7PU1Lg6FEOX5PuegjC6eoMMCiuER9ceMdZoOtxUY6ZPdN9MlrroLpD
         Kz3yLoGpX5gYmeNmcHkXNJpx9pEH1KL8SdFRH59AZQGHsJk6Lw09ZJ5qgnDiBDG7K9Gk
         Eg7g==
X-Forwarded-Encrypted: i=1; AL+hErEam+g1GIepiSGpGt6TCuJQfuvDexazysgb1jqOsvoKmu+cmcw9whF2/SK3Ix6G4CnY5Ep+1nAAs2lVcujnio34@lists.infradead.org
X-Gm-Message-State: AB4q+uGf9+fUV9dfEC5RD3Ys656d1ylzb/IldUgtMq+/JQD14dEMCRBF
	yIOGAgeFQFj12LTZVd1BjrRbz4LvZU+EHnWXzLf640TLGaEw08mrUdP/
X-Gm-Gg: AZFdTZcwP437J5ZqwPSsM9tUaM04YQDCxbWKs6uSBp1j5JQbdYWhAIPkKez4roE6reV
	njBn01RyB0+89DuitUqLWUCqmSFftdsKZ8ymcATQrKEEr1c8chXxDDimafCpogM2GDIejF++cc7
	u37nsjFJyRWwDdhS2l3sO0r1+OWEy//7DZd0QbREL7C0YLgVwR1BfX9YRW1DQOZ50nRwrrGEQi8
	MfV9C0DYECStvyPT5KpdOlRNpwAK+aavGFxsOOYMlzGDrvIlWLfyynOGtR4mkMskEJK71myt2Vp
	4KPiTvVBrteHoENhljbtQd4F8G4LhCQ+7iiiqJIpfxDwDWwz7s0JnOiqurtbTKQ6avrMS717bM/
	kAVxu3vLVnQc4GAHZE/p3YfQMP/S+AMBJW8xrYYd9rIO4LKnDtBpHT0z8ztz0i4zYhfDCKkhlW9
	aUmBtBi2I6QKCB/y3oOcePFWndQrzcGV5Zm9IYd4ptI9Vb/yOjd+fwYreKfdxZ4UsGrJQB7VYNf
	+1NNc75n95mxfVoKB7VC5Q5o4nVQ5dELivGaYhnQStx8q5DdDveGdiVpCt9jg3N4tMh/orXzXab
	4dQv0e4rH/6XfG449W2YtiiYh3QjIstpmi+bhB50YcEoa2IYmj/fvtUuTj9o7h7KQZ5Oo+nXw72
	EqaRLkpb1hnzJEjlpj518TH9aZuJnY7YIW8TbjCv8Ajh7efkD740x98xhAIA3q6GvbQ==
X-Received: by 2002:a17:90b:4ad2:b0:3bd:c18:3c57 with SMTP id 98e67ed59e1d1-3bd0c183da1mr1116803a91.10.1798687096183;
        Wed, 30 Dec 2026 19:18:16 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcf781cd61sm5108586a91.16.2026.12.30.19.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:18:15 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Hsieh Hung-En <hungen3108@gmail.com>,
	Bob Hui <bg9oxa@163.com>,
	Binbin Zhou <zhoubinbin@loongson.cn>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Romain Perier <romain.perier@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	John Keeping <john@keeping.me.uk>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-sound@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 0/2] ASoC: rockchip: Fix audio sample rate support  
Date: Thu, 31 Dec 2026 10:17:03 +0700
Message-ID: <20261231031705.261930-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_191817_264002_3F83B1E8 
X-CRM114-Status: GOOD (  13.85  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

The ES8388 audio codec on the ArmSoM Sige5 board currently supports
only 48 kHz for direct playback and capture through the ALSA hardware
PCM device.

This happens because the device tree specifies a fixed MCLK frequency,
which, combined with mclk-fs, adds a PCM constraint limiting the sample
rate to 48 kHz. In addition, the ES8328 codec driver rejects SYSCLK
frequencies outside its predefined MCLK ratio tables even in consumer
mode.

This series fixes both issues by removing the fixed MCLK frequency from
the Sige5 device tree and allowing arbitrary SYSCLK frequencies in
ES8328 consumer mode.

There are currently 19 Rockchip DTS/DTSI files referencing the ES8328/
ES8388 codec compatibles. The same issue may also affect other boards,
such as rk3588s-roc-pc and rk3588s-orangepi-5-pro.

However, I do not have access to the hardware for these boards, so I
cannot confirm which ones are actually affected. The issue has been
verified on the ArmSoM Sige5 board.

Tested on the ArmSoM Sige5 board with aplay and arecord using the ALSA
hardware PCM device (S16_LE, S24_LE, and S32_LE, 8 kHz - 192 kHz). Most
rates matched the requested values. As expected, 24 kHz, 64 kHz, and
176.4 kHz were negotiated to 22.05 kHz, 48 kHz, and 192 kHz,
respectively, due to the intersection of the SAI and codec
SNDRV_PCM_RATE_* masks.

Link v1 : 
https://lore.kernel.org/all/20261230095312.164558-1-phucduc.bui@gmail.com/
Changes since v1:
 - Reordered the patches based on Sashiko's review.
 - Updated the Fixes tag in the ES8328 codec patch.

Best regards, 
Phuc

bui duc phuc (2):
  ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode
  arm64: dts: rockchip: Remove fixed MCLK frequency from Sige5

 arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts | 1 -
 sound/soc/codecs/es8328.c                            | 6 +++++-
 2 files changed, 5 insertions(+), 2 deletions(-)

-- 
2.43.0


