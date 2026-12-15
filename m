Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8570C606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:36:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xy4qo1fA;
	dkim=pass (2048-bit key) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=aIeHVfgV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9rLrRDjsWhXM30qk7QrEv6sbEzTQXa8bWrloTWPleKU=; b=xy4qo1fA4iyxME
	keWhpN1NU9/6TcDKL1Gt/43WKcEHayGE2ASzTMGH987HN970L8FcxmdG34RZqthWoACy3hRntPTK7
	7XSjo5bnfiMTLivXGboQGNgNEDffGDAduAYKfeKG0Buqd3vBlH4GAi3n7DiZTRHhnf6cUU8i1Roty
	2MdaH5r6VeVgmF5X8kQjyxsNQI0mksAXIt2SmSzljQw+AO56fUPMkbGe56LQ7CFpWHuUjrxQafI85
	SkNsi9zCWwHnJF+GcX9OcB8WnRb/dCui574TMD/V8iiCb6vLO6+aH0oea5pJjTybLpCoNL6C8RfWB
	nsAnYGqyeBEO3CzVRt/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRlV-0000000AVrI-1sA9;
	Tue, 15 Dec 2026 12:36:21 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRlS-0000000AVpj-3mFV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:36:20 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c55ee895fc8so105305366b.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1797338176; x=1797942976; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9rLrRDjsWhXM30qk7QrEv6sbEzTQXa8bWrloTWPleKU=;
        b=aIeHVfgVFJLvqwQV0NmviMXvGqz0aGX/L4RTX+T66ROkD7crq+lTMjRcRpYJdInT7b
         gBvUXLyslJb/hH3RPDclHxTSsLkniHOANXsoFrHHKSGn5zTbPKeUpkfIAq1QKJyU9JsR
         5+xIh7h2NT4aaw/8LPutJ8ocowmus7T5GvRjvPH6bdSbO5kPU6N0zR/UieX/jjMGsKG2
         /h9VtMN0/mSSCWKpHnOTgURDZq5iqmQwNnNsC6+3j4+/OI4NYCWZ8GgeN3HTgqqmflX/
         DvzJb3xrlLDukt0Ef9kmmcgEHVp27HDf+PKLyDwQovArauVPJGEy7UoYcDHxC/5o+S7e
         fgvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338176; x=1797942976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9rLrRDjsWhXM30qk7QrEv6sbEzTQXa8bWrloTWPleKU=;
        b=amlK2jee817BnEuPJD/mle/e7Fm9Z+hUEB7c5Hp1UyJd8FB/IRSp5kFHEy/YQhTRee
         NyrKlZlmafIQk5MMuNhI/dZ4jPcOmowxt1E1PVD86bSgqPX0qqtLULd+vu++qMzsAmjD
         Mu/WbnKBVXu4MRFunrUTXBiFyrpFDyTHEGD5yu24SOOCMWMoy6R6/ZCi/v7+xEqIMIfO
         VmEs1HG+Z1goE2lqtoxs+PrSo7u6r7rfIAQEo3s4ur8uzpAZlRAmeNPF8G1qEKAbxHHl
         RBAtoQULecBqtKi5/NW+AIG2oAjRiHIGovLzZEzushphxqP4teRfW8AyJ/UUZQ4MF9BR
         8U9w==
X-Forwarded-Encrypted: i=1; AL+hErGXTjvDeRSrDwb3O3FPlhdI4SSHUC2KeATN9ErMkkv5b8KD9ZbbyTUAIZJMZmU8qHJiYR+tiWhy28O/Z25IBMHU@lists.infradead.org
X-Gm-Message-State: APuU4Z9lLxPbAJFkf00+9pWL6OdcIsIW2PJv7rx0Bmi7ydIZkB1e9unX
	Dr8MeooA7MTPJcDqNMK/cP1W67OY46ZQV0EKjpa64Eb3XRZoH3/f8Zev+Gqd1tFo1g==
X-Gm-Gg: AZFdTZfGNyDxUilau9BPk4FQ/o+Bq3ECeaCwICASdlnHMrYdmLS47gnWeDoN5oGERzf
	X1Az7nNljxiWs4sqiTD3tR2YAxmEmIiUY4qf6SZ/QbcxQJClFSeolajkN8ciT2kr47fTt1P45Bu
	Kypgcw5a4Q90zF76FRNGlio/OHKQEwQ2u9TrgGL2xy0KHsDL4As4/70lkjCb0ldZ3lf7q61twDk
	UeB9BRT2FgKX+YLWHoWB3iXCQhI9AtowXeyC9Ii+dDJPyXGEsM5YQmiv0RytU8H4S02n4UdGXV/
	0N6j33Zl8KEltZzvyi8y4YFed6BnLz4g9+I1gpphYUM7fqN4xRDmwBvURhoYN4RmBxh9+jX6WF/
	BmOcRWBMHyQ3lK3bkTesl+gR0qHcEsX9hAbh3K7roS6PaTLSapo79kBjaavPpW5DYjGbO/ZNOTJ
	zyUwymj3Yt1TE+DA8DheviS5f6v2F7RZEVB6EJKdfzSUW3Gd/mwcSARRjdZjfFR6v+mkrUvpdjU
	mt+FNjXyTMhkYGluNrzVGEJ2RPlPf0oCDpRb2+TN7nCKcZp7LlWRpzYdlOatn5DRI4BIIIU3k4U
	p3DiPTOAQBosvboaJ2INfl/joFL45lwtUgY+7Fyi9c5+MnMwcRbH0lltibXM+ZhkmGqQDz1rKo0
	e7yeWo9w6yMb0mQDkFmXvftfJ/7trXSqfuiZJBCT+MQkav/LhHgVh0V6LqbD0Zo7Tq6CkFcLDsz
	M1r54cc8lK50SAqBa+EiL2Xw==
X-Received: by 2002:a17:907:6091:b0:c55:7351:eedb with SMTP id a640c23a62f3a-c55f384cf92mr689233966b.22.1797338176307;
        Tue, 15 Dec 2026 04:36:16 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:708b:b0b8:18f7:2be9? (2a02-a466-4d7a-0-708b-b0b8-18f7-2be9.fixed6.kpn.net. [2a02:a466:4d7a:0:708b:b0b8:18f7:2be9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee46sm54009466b.44.2026.12.15.04.36.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:36:15 -0800 (PST)
Message-ID: <2fad34e7-5731-434f-aca0-2c7811d9418d@pardini.net>
Date: Tue, 15 Dec 2026 13:36:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/4] arm64: dts: rockchip: add HDMI RX audio on RK3588
To: Igor Paunovic <royalnet026@gmail.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, kernel@collabora.com,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20260721064115.64809-1-royalnet026@gmail.com>
 <20260721064115.64809-4-royalnet026@gmail.com>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <20260721064115.64809-4-royalnet026@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_043618_984635_3D73230F 
X-CRM114-Status: GOOD (  12.16  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21/07/2026 08:41, Igor Paunovic wrote:
> Add a shared simple-audio-card routing the receiver I2S DAI to
> i2s7_8ch, the receive-only I2S interface dedicated to HDMI RX, with
> the receiver as bitclock and frame master.

Tested on a Mekotronics R58X-Pro (RK3588), on 7.4-rc6 with this patch
and a board DT that enables &hdmi_receiver_sound and &i2s7_8ch. The
board's HDMI0 output is looped back into its HDMI input (3840x2160@30,
default EDID). A 440 Hz / 1 kHz L/R tone played on HDMI0 comes back
on the "RK3588 HDMI-IN" card with the right frequencies and level, at
48 kHz and 44.1 kHz; 60s at 48 kHz without xruns or dropouts.

Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)

About the cold-start issue from your v3 testing note (EIO until a
video stream has been started once): the driver sets AUDIO_ENABLE but
never resets the audio domain, while the vendor driver writes
AUDIO_SWRESETREQ right after it. Doing the same in
hdmirx_audio_setup() fixes it here: capture works right after boot
and after each replug, without any video stream. I'm sending that as
a separate fix to linux-media eventually.

Heiko: the binding (ee6a964dca65) and the driver (d667a3c4d003) are
in mainline since v7.4-rc1, so 3/4 and 4/4 left behind, do you need
anything else for those? Sorry for pestering, let me know.

Thanks,
Ricardo

