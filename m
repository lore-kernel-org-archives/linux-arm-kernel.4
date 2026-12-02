Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE92606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 23:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3R85tZqu;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hy71vrX+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kNr2mPSCQfeUHbUI6A1b6Bq2UUlTIfVmnE/xWCchA4o=; b=3R85tZqumPhbHm
	kUxRW2svDmyXWIYPB134+ceRAFTmtxaAdJ6B9gTE4TDIlS8/KM0AzXOsKVFa7Om1AeUCRH3crBcGu
	XUSS+dqJrSSs+bjAzC2iDXncHFZMuwAB+MLQdwBEWtUgdIDVJuSHVF9vGB+PjV2iVyfRatAa8pNXU
	AfvV7aKMFHcF33oqjWc85iTwhwSc97xAiXIJxZ1Frzvtrvh0luTfJ6365C/6SXQlIZsnbM4BRE+pX
	NWIk8ZejxNMd8TX3jrIZo6fGoKSOsWnEv9QClSPm1eq07lJ9GSk1gfkL2k5zYPa7yX46hZOUHSvPD
	pTCPnfLNwKuBd9rQhXYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtgc-0000000CzOU-2zpj;
	Wed, 02 Dec 2026 23:24:30 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtgZ-0000000CzO6-0Bw1
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 23:24:29 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-cdb75699c7cso5279984a12.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 15:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796253866; x=1796858666; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kNr2mPSCQfeUHbUI6A1b6Bq2UUlTIfVmnE/xWCchA4o=;
        b=hy71vrX+URWqMq5UVcWLHRSSv0MqqQUpmzKvneM3i0xfATCnbqgvF7/eKZpEiLvNjw
         kHI/x4nB0KiyNaqNXczOn1qJ3id2WxdSE/UHhZy2atUd2+jSHGgluixu/l+cGuAUsMkN
         s6AhcCs8kAdO0KYiglNCjUDjIXhU8oWiQXOSbhW7PNsqZxAMMxkfpFS+8kjGSZR2JTd4
         vlA0dY/E9HxPethxptDZdLlSdblPY2ZglCaDmxzYGYdygwsks4f+pH2oH5GHQvyLsSLh
         5DzggvTjuwKlHnJXAHC6s5/OCIHL1J1mz2ec6mgNnhP4pQfI4Zzd6esymt6vYHc50GcH
         56dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796253866; x=1796858666;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNr2mPSCQfeUHbUI6A1b6Bq2UUlTIfVmnE/xWCchA4o=;
        b=NNkyDrGnYgUSZzqu4wxTrpr8UWnOitS150tMX0/9nqCbWWbFjb+wLAFMI0h60iJXcW
         cAkK+9PAXzlQHvSGU8FpvaTtvThGQizhjuJLdHnGBs2IrthvIa8JEx6ob+LyKXrolL2i
         f2IaAs2kVAUIODOKTZ9eZnZWDg1J/PssUWzL+CI6RAEk3D+I4Npxb9xQsRNiFMAc/iwc
         m60k36r4Uslc2p5FycccbyrAKGmAGvGJ2Wvwib4kQcfHOU9DS0DrB/Ald82zsSWkNqZH
         z1opzif9JszgvXaOlLMt60tfGtZeISkpi9tdp1bNsHdPE9VPxAv4TDOvWCKzFoPflqsM
         aFFg==
X-Forwarded-Encrypted: i=1; AL+hErEQjCG9EPc9KxK/hf+TOPgFEl1kpD3Dfpf0Aze8KWwD3YKjMmS9uN7rH2m3adZW/La/dadQqQPn2LspXK+1ZWgK@lists.infradead.org
X-Gm-Message-State: APuU4Z8PPMlrImj0PS2x2dbSWHUMwkRsWE1QVXdgX5DEJSgnF+OPtCwO
	ACWY6l8qV3sk8vhFybUR9irLT17x0B4v8i3KHfuq7qHpvBqDzO33u2AIhvYWETX+1VY=
X-Gm-Gg: AZFdTZd+zFMPIEkIHGnb025s6Dl5O/3PywUO9nDrLueXA4Mq6LbJlx7zoZA7p0huGY3
	kKFOMzeIZwE/T8qx/IdGjSmQpuopBMqbwWvmB0haiMSEzcgXzgLBBiVectXfjU8Zct1JU1Hpt5n
	Jupw04p3bpySOENCe4dqr2VPwaeaDx8DIdaTuIdwsIbJXv4C1DS/zAucwIGWzEarC+4mXGrG4Kw
	w8SidPkKP9mBeHfFq0jmYTYgpqCqaXgg+UzTjnuZbi3ZIGuWznzSnYkshwVIO9bj4w8iOEAVboq
	Wsrcc8iQER8FGbKBjf6by3pf+YcLRkzc0j9BE2Ala0b4PcuB/eu62tvteA/Do4lEWLdq+wXne14
	/+pMWE8RBjknXig9mMA9YhP4E45m5/cJa4vKazHDSMo7gdwd6wKcY2dCVn5TfelvNUlJ38SjZkP
	45p045kL6OCCtBOrQWrRyOe5d85lq1rdQp+xYwjPWL98IE7nYtTCW7DzSnqJDUDmCtYWySjJ0RZ
	qy8R8KTr0Yq33Z3Akvm4syA1LXuWDlpuEaJpU/cW6sxavMu3GOCKJU+zhfRFF+w3oA5OvdQyiFp
	s40viU4X8SM99V+jsAnu3QvGag==
X-Received: by 2002:a17:90a:ec88:b0:3b3:b0f4:1bed with SMTP id 98e67ed59e1d1-3b41c8d4855mr39816587a91.19.1796253866069;
        Wed, 02 Dec 2026 15:24:26 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5c78561fesm1294394a91.8.2026.12.02.15.24.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:24:25 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>, Roger Quadros <rogerq@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Paul Walmsley <paul@pwsan.com>, Russell King <linux@armlinux.org.uk>, 
 Andreas Kemnade <andreas@kemnade.info>
Cc: Sicelo <absicsz@gmail.com>, linux-omap@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
References: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
Subject: Re: (subset) [PATCH v2 0/3] ARM: OMAP2+: Convert OMAP3 I2C to
 ti-sysc
Message-Id: <179625386502.703815.14219477543642588260.b4-ty@b4>
Date: Wed, 02 Dec 2026 15:24:25 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_152427_563112_DD808D27 
X-CRM114-Status: GOOD (  13.07  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 10 Nov 2026 21:56:02 +0100, Andreas Kemnade wrote:
> During suspend on OMAP3, I2C suspend oopses. This is a longer standing issue,
> in the past I mostly tested runtime suspendidle behaviour on that platform
> (including uart autosuspend). A change in the I2C driver fixes some corner
> cases in pm for ti-sysc based systems, but breaks systems using the deprecated
> ti,hwmods property.
> To avoid that maintainance overhead, convert the i2c definition
> First fix the I2C quirk needed for these older chips. OMAP2 stuff
> is not touched due to its planned removal.
> After OMAP2 is removed, arch/arm/mach-omap2/i2c.c can be removed, too.
> I may try to check again if there is some safe fix in omap_device.c
> but changing things there has a very high chance of unexpected side
> effects.
> 
> [...]

Applied, thanks!

[2/3] ARM: dts: ti/omap: describe omap3 i2c via ti-sysc
      commit: efcd493d813c3eefa7a769382b3406b658636a89
[3/3] ARM: OMAP2+: remove i2c from OMAP3 hwmods list
      (no commit info)

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>


