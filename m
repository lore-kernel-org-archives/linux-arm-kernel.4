Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DCF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 18:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CC1tstGz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NO2PFmK5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X5/Db0zAbIIg0ghqh4VK6BRq4us/tSQuvxQbrDuhigg=; b=CC1tstGzTkCSWb
	IGsTubkH94DLEzsxoNs2Aezd6l41CzVgkn7ftmH0hVLhlJ6hWbiT5cFr3nTWMTqXO7jiO1lYweg3u
	dEtKx6WwmeeGNDItQC7i+Ee9GsqUunHeutDOPQDmWB1ucTcsqRPBoYwf3+NlFy2jdTiBSU8ZB2GwF
	I70Mv+A5CuQI2xrOpFGUp71pKg7fulzs3OL7MRGlVIWhPk27tCDN05knR2o5GZ2T7gmSaRXSMg3Ur
	iy03X7kL/EXvjk3whjnyC7faL8YJaaA7rXo8zc9GuV7bJtWEIJ7JffHEhNE1tX4Mnpi+HEI6KAHsf
	Tp1Fdy1ElX1cE/0l5UQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbM1C-0000000Cw5K-2nVm;
	Wed, 09 Dec 2026 18:03:54 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbM19-0000000Cw3r-0yf4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 18:03:52 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso888515f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 10:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839429; x=1797444229; darn=lists.infradead.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X5/Db0zAbIIg0ghqh4VK6BRq4us/tSQuvxQbrDuhigg=;
        b=NO2PFmK51uAsZwOQycFXQTDsODdK9+xgm1w3XYCt14grp25iMqNBvvq6hvMeJDWTRq
         i/ETgMvYHMhssoE9vZbRgbubE9uBa28iU1a7diUeJg9KQb7h8zDfMLsLdw9fN/zLyNLV
         kgCyzUI7hhEwkf4UAI/oE1imzN0gLextCDN0dOLrTQqYUNFjDaOUoQZXbTpDRzNuveUM
         r3ZyCx4eAAhhJ32v84AzCm4PcgoOcP/suwbT2AYJFBHXHTSbIyHJIKu55j80hwIoVWTU
         nk2+0GJ9GaVW66SrTy0TirEi622asTohY+4yztuJ0CY/Zg+8xgByJPtt6/phzqiqy8f0
         Wyfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839429; x=1797444229;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X5/Db0zAbIIg0ghqh4VK6BRq4us/tSQuvxQbrDuhigg=;
        b=LFXMqT0x6rytroDV3u1W1VrZnLDHQImCG54z4PGlG2QPGXQaKg5LxXu/lJ8sOgxw86
         H80B9iAJzT7RToIlpRfg3DhJmDYxZ5HkNE2wBeZIWsWkWwul7UooL/zMNNvWSJo4EKxs
         Um5d5J1Fs4DIhHIqsOHL6I0MOYYTbGRXDI4geynB4mgBqxTVukXO3M6OTsZ4w66TVKcE
         7AYD16ih/6OLF0/sBCQx+/ep6hYc02GYUEyCn+e7uRp/k/DlVORKjVUeT+m0BWlbrztE
         nHhBd79p5jQMEO6Ja2tQbkikd9Z2Rm6HTAnA9hZQSU9ded+qtjvnc+kBSvIS3TXspIEr
         bcsw==
X-Forwarded-Encrypted: i=1; AL+hErHdIkBaRxFa1sGJnumjKNZdbenbnuFPGCzHiVzgWABOOWj8to/UcJemKjBCWgXJLXweFErypKvnVPeOTBq1W/Na@lists.infradead.org
X-Gm-Message-State: AB4q+uHDpdz0qDXyd06CjBSw4cS9C96IaLqdjnBsIFkvmXmLRGqhX16m
	z01q5D1i83qtPkSSYMZtFEn0WAaN8kbcw+EUvZ9UDhSMUKW5XglpPUmz
X-Gm-Gg: AZFdTZcDpGhhBLXcdTbHO5gAxG458vfmHB8ohL3V/g5IBoYFiWegldQsGeoIlcR0Ji4
	I7/v2yIKgdB11LqOimeUs8RIFmGRiZFkR5XMmJVNUYYMUt1iX3y5qvRKS4kTHbbF6F4k8EaQLgn
	SeCFNSAR7Tw6jqYoX4lgwYIhLNFlyNTMWLpgUY7VV7t2MLQg6pCFJP+GIdxmIdYQNUPwoq52UHk
	liyL6rga65tipSUdCb+7WR/9JeA783HvGbQ3gj3fBE9sUXBg+P0p7YPfdR0RSma8eN+/b92DuGG
	Vkm4KvmY9AwBT+XAEms6IANrqtIBi1gSYvh6enaodRpGo7T+zI1foW6l0AEq8DShaORTlSIWAzg
	u5HqlIqoRr3NuviejqEaWmlMXsd6W2EnlJZmWENm74bzO63nTK5Xx+87x7mggy9HKsBlkK4BguP
	J1lltDZOUo5c/eqSLXpsiqpAlpd4T1f4ND+wK+LrTwN47/gPEt1xmIOX6qzfye1+zoc5d3NOnT8
	KBj8+jLox09OugkeH1EUAxeb8nmM76oa5W8sP6Dr5gPG555+vcywf5/9MO2XEA51xKuB8pDSNO4
	7uUASZi/DtsdJFj26BePwFpCRZaknA/PvI7jAgzX6/r2mgOHYaYDd5oI
X-Received: by 2002:a05:6000:4718:b0:48e:6264:c373 with SMTP id ffacd0b85a97d-4e048b6ec66mr6863310f8f.14.1796839428860;
        Wed, 09 Dec 2026 10:03:48 -0800 (PST)
Received: from localhost ([188.66.38.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca733asm7783885f8f.4.2026.12.09.10.03.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 10:03:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 21:03:43 +0300
Message-Id: <DNGEEZNYTZ5P.3C3PUCBS9BGZW@gmail.com>
Cc: "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>, "Matthias Brugger"
 <matthias.bgg@gmail.com>, "Lee Jones" <lee@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>,
 <linux-clk@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <mfd@lists.linux.dev>, <devicetree@vger.kernel.org>
Subject: Re: [PATCH 06/19] clk: mediatek: Add MT6895 topckgen clock support
From: "Alexander Letuchiy" <asalde.le1@gmail.com>
To: "Roman Vivchar" <rva333@protonmail.com>, "Alexander Letuchiy"
 <asalde.le1@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
 <20261207-clk-mt6895-v1-6-50b3bea13c96@gmail.com>
 <TcXydNskgLTHSg_s1LIe78tB_3JPNeyYOABzwlMuredpg7vsKnZoqctairBglM8L6JJ-dDgHoFO78GlIAILPjqBG3DjTEN2Ps4fdCGY7ras=@protonmail.com>
In-Reply-To: <TcXydNskgLTHSg_s1LIe78tB_3JPNeyYOABzwlMuredpg7vsKnZoqctairBglM8L6JJ-dDgHoFO78GlIAILPjqBG3DjTEN2Ps4fdCGY7ras=@protonmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_100351_284522_07F83748 
X-CRM114-Status: GOOD (  10.93  )
X-Spam-Score: -1.9 (-)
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

Hi Roman,

On Wed Dec 9, 2026, Roman wrote:
> Is tck_26m_mx9_ck a true clock or downstream leftover which can be
> replaced with clk26m?

It's a leftover, the vendor driver just defines it as clk26m with a 1:1
factor. I removed the other aliases like that but missed this one. Will
switch to clk26m in v2 and drop the ID.

> Where is ulposc provided?

Only in the SoC dtsi as a fixed-clock, and that isn't part of this
series. It's an internal oscillator, so I'll register it in topckgen
like MT8192 does and remove it from the dts.

> These look identical. Rename array to something like seninf_parents and
> simply use it for seninf1 and seninf2 (and other clocks too, where
> applicable).

Sure, will merge these and the other duplicates (camtg*, apll_i2s* and
so on).

Best regards,
Alexander

