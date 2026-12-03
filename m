Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E281606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pjBy/UB1;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l9UC8Clf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D6WxORlu+CGIdOB2+C2VL4q9pSXBkmiLLiC/rnM+rvM=; b=pjBy/UB1Xm4xML
	fqBe51OqBq22qnD9R9VO4ZcftZWKhT8SzcVrT5sM7Jacqt2623MmvsWhJaU0/olTW6LyLxrUz3ayS
	roQnKYz4h3E6IE8ksZFCNWbTrlhNXonTAU9nFSq5wZ1X7k6apR7wNjKmtOj/BumtE4ERqn/1XrubH
	fpXCQD43GIBcqN1rVy1TG5cBKMZfUmvzsh/fXHo6wC1SxNGEjpcS7kAw7ZIWK3udmBoa+w8UktwDA
	nk2yzfW12eZA8s6nWnDtPGfA2K79R2fD1G5LHlgbL7qzZfN9/x+mbd9MRIUpQgBdtnQYb07W3JezX
	V4yFJR++a7dzEqy+YMbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ33U-0000000DyeS-0dZi;
	Thu, 03 Dec 2026 09:24:44 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ33O-0000000Dycm-1Qdo
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 09:24:40 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c4322d310e7so1426634766b.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 01:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796289876; x=1796894676; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D6WxORlu+CGIdOB2+C2VL4q9pSXBkmiLLiC/rnM+rvM=;
        b=l9UC8ClfhnZTmIGKTbWVTdYF6HnqoKzWCPK5ZvftAsl2VyGDwhPSEJIrLaDzxYwhu2
         5kYFZvQHLiyx7dNPXNzJ1hAoWFJfPQiM4F1Hn/dWioBBkuLQ2p17aLGFMWc5YpTY+B5G
         In0kXEPnjnm9sWR8jmeknDOgKgjZPH72/J4V/BpeMaQQ8lM+niIh/khqA/yhsKCs4MlY
         6iFgl4e67iOzPGxaxxucrId5IdjMU/etN26+6iM+/XCFYuRrGYOoLOSUFoZGtHQnCtkx
         KT7en2KKbrRyPLSc3VWn4kWw9DwbgN21JJFrUCPTIHSFQdSXlTf0Ic45L+XnchoqlVZE
         7zzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289876; x=1796894676;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D6WxORlu+CGIdOB2+C2VL4q9pSXBkmiLLiC/rnM+rvM=;
        b=wJ/SXHyjW9Osa64eXNLWarFthQ14MFdUFsUD10Ut5PeJG5ZMPrEKa4q/4+BQyrTZ3o
         RH4ozwBqTQTIVq0RJJe5e+/O29SAJtmFVvMUI8IRoMzU+C1kAOGldLkDoe8YKf1kNCLE
         VnU5su72zRTqipRjaRtT5fFH9jdcV1fudWOA+GctVcvc3KrPrUmDsTdEryD1a1gZG9v8
         eFpfZVhA5aPdOlIN6wtYBq0/cQEstSOfu/VvCWUck1XTOUi6uOBHgOCinUYmEb9Dl+2x
         dWRBLscQHd9M/sLjaiCrTruwTBkPm/9FtUN7HgGvA1MES7UeJZvLLuveGWKy/c/5xve3
         JBcQ==
X-Forwarded-Encrypted: i=1; AL+hErHKTP2wpyqh4qFP+UHR5YJpqGsSE7ITtFTaQ7ydY4qgzIeSSE6PxXd/BsC7SZAlMRrb6Fs2rZzIZbtzurXuRZPf@lists.infradead.org
X-Gm-Message-State: APuU4Z8n0T5jMFYl/oqyz4UyZN1cBq0tJ2mOYBVL4EYWnK83DKL/dCtD
	4IwvdtQ1OL2c7H20O0PI78PM+QBa0Wn+L7My2xNJywPge3kjAPzNsSIsfJr8SEO78Zk=
X-Gm-Gg: AZFdTZe6DRui6aXHvSl3ldLa4RdypvhEJhzyw2IAN7IJGBlPjwsMDRWeqTyK0UwFjt3
	1lY8r9nEyOF8t0jz3vb9MG9B0MJNkOk6MQ9Fu4QOol3Z3/mSCbs2o3EfShna8Gp/akSzBIB4mC6
	1TYlWOMXO/rEqMfVMj5oCoteDoXDYrgpOQ9YWeRRczmsDUjFAWQFXKto4q0kVay+i9/UyFy0dm4
	LsDB984Zo+gU6j5AA9/IeZLKgSZYtrR2E/p0aIn76X1kMr4JxWPLbX/zIoSyM21zsrxshQNVwfV
	QlshVhoKciSVjKU4IU9Hhp34uaDqqEtHZhTLHpkWwo7Nyc3tKNG6Om13+b9cS030x1qIV9p8s5Y
	fL++UXmKXE/WXt6K+yn1ekYLQCwO3e+i4Krge+R2HQ3ERUQqv/xhAvPYYeayljOfGVwjpK8kWFn
	gY6IZjRrqdhvw02jkpQVuI4X01yR3LmsFkYTkl7eyx/uNEy1zMucEdQIDFPPv1dMXrvVQQGdWgC
	5zqqBAdegaEH+k6KP1v+M7lbHKyUSW+lb2HVmW4wkltFLsiBloWjhfHR/G4rBaFjGlPq2eeaI6Z
	36yjcXu1YkD5X/Mestb/7RllIgklQXGWUjMTyZ252dSiJQL3
X-Received: by 2002:a17:907:d8f:b0:c52:4f3a:bb15 with SMTP id a640c23a62f3a-c524f3abf8emr60257366b.19.1796289876676;
        Thu, 03 Dec 2026 01:24:36 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5248eebe17sm53033666b.74.2026.12.03.01.24.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:24:36 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Jiebing Chen <jiebing.chen@amlogic.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 jian.xu@amlogic.com, shuai.li@amlogic.com, zhe.wang@amlogic.com, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
References: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
Subject: Re: [PATCH v9 0/2] Add Amlogic S4 audio clock controller support.
Message-Id: <179628987325.3767986.4052177753363299532.b4-ty@b4>
Date: Thu, 03 Dec 2026 10:24:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=303; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=AKNfx16hXc5eXnomkHvLi7OtoqRNCeu7/aeXLmGLoLQ=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCpsGZVaqTLnDvffFgvT2ralUhB8PCu0+vOZnE3t/WO
 S3/j9H9jlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAEwk243hf4lHdfFdU38Nk9yn
 1zoKNws93sIhWKpucyo0Ja34X0WNNCPD5t9/T3AZfHzClbf1nrAZ97kDV3yqxYyvL9F3exAlXXG
 SHQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_012438_405165_2F9636FB 
X-CRM114-Status: UNSURE (   6.85  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied to clk/linux.git (clk-amlogic), thanks!

[1/2] clk: meson: axg_audio: add S4 support
      https://git.kernel.org/clk/linux/c/3b9e50f9b381
[2/2] dt-bindings: clock: meson: Add audio power domain for S4 soc
      https://git.kernel.org/clk/linux/c/1012408f2833

Best regards,
--
Jerome


