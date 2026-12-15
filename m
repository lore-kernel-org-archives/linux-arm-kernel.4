Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 563CB606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 05:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NvtI3w4M;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oF00bW2K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u7VDhc/hAPkVsN66DW4ufNVLqKISMapG1IazI0W1doU=; b=NvtI3w4MxPU6Df
	Fl5Jnyty0lwUfi3fN5SXx7+bpo/DKpUXJKgoUTzUwETmAxP9bqZeKjlRuqQXr9pZHFqBlQglwgrnt
	+sI4r2CusaIYnCoXDkQu/36ZKmd1Cz4fGqBZ+9Do/y8UPAgSeMfL/zwDPseXu8DkSJTZebFwLQlwH
	GSR7OdpqwwOnlb4AroRaZAqwQGSh54EWnxvHeLjYEF9LglXOJLZzl0oAeEnppAMzWseX5gAfbwmIg
	Gp/64LimQ24Jsm2WywK+gPgor/r3jTHZEzb/F1LzlwVFpV7ExqLPIrrxCh/cPyF3mHWCpN/ELT8pG
	7N2rrcfQyPefppdZpV4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLPG-00000009h3w-2a42;
	Tue, 15 Dec 2026 05:48:58 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLPD-00000009h3Y-2tPs
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 05:48:57 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b931543721so162843a91.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 21:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797313734; x=1797918534; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u7VDhc/hAPkVsN66DW4ufNVLqKISMapG1IazI0W1doU=;
        b=oF00bW2KOgRsZJtmpL9LZ6wf+NVsiA3b23VFeZVyp9tFuQZdjUDu7UYPYrNE5u/4pF
         FF+ZB+V71tOTQmLF4NMJRDMlCxjJjXLZRmFJdLGS+yMaMdRYebQdRIfXQ9R1OQwGBXox
         AXC04nDeJP42q+H81i8pgR7rUy6Rd0blDojcyx3MmHDCfaPJnh5+QMSWRKDZIV8k2wtT
         Yta3Beg/G6N0ewE2rFXAGxXc2Yu4q/gZZq396/hswNErppdBJhMJUhmePP5xSXweOTK5
         CzyPd+ASZMgK9MGYdfvPbEw9NNJuvUj9s4mrNkr2W1T3SYtJ1BrNewuFBVOgiht4Zph9
         KLMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797313734; x=1797918534;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u7VDhc/hAPkVsN66DW4ufNVLqKISMapG1IazI0W1doU=;
        b=zCq9buATUgWNGKrim7JwcdKqLjIboDmtCvMLc+lHnDOSL01vgxD+M2tcPGtDRS+Oxx
         uxIJLow/M4B5h9eEJTC722DyY9lIyFbrPw2wQYijyYE/rKd1oJDpZAdGkd6YaObXs81g
         PRm/r7pfdaRWWOm25IOFzBuHjif0k+E2KlDLIu4xKS6nm1o107KVuc7jo/9do98HIMCu
         kOWYMg2S4b8dXEpsL9Hajdd9i5n9Jxya3Nd4d0vKehZtwLhJj06+LdabszYqlYXc/eV7
         PTPSi6eIIzVobig7QbzcM3qCeu0XmOJGrBu54T6xumzddTF4ci6iVwqQyOHoyX5z+owC
         Ennw==
X-Forwarded-Encrypted: i=1; AL+hErEqTlfOc2s1yyDX7FxTNUCNXMyxWVaGWaW1+hm/P0iogcwIv1UxG+ysqMeuToJuhVJzCWWmBQOxZUrRsbjTQTtE@lists.infradead.org
X-Gm-Message-State: AB4q+uEDZytk8d2D3i45Tk/PXHtZt3R4VjnsO7PruoDQeuBgYxyioNsj
	ExV/oj1ITdW7zNCXv89jNrRy4tccEF6iNTq+7UMeYuJRgm3m3hT1UiJE
X-Gm-Gg: AZFdTZfLwK6tblofAagx3l4fYdECHxFiRKn+naJuSk8yPyH2hlJKZUBqp8z7e9gEJt8
	r/bnbuGfmSz+WOZ/HVHVd/r9P1gIQf7Xq0t/2CikG1FWGoC6jOdnfzHpQPqtEOB4vLmpRwe4Xpv
	Z5WJKluu01mhO5rgHvIg40ys2qpXYhewdlUBH+T34RJIRbLEMi3aZE8EVTMfj7dh7N3bL/BdiR5
	HE/g+87Mvcb2wkLDKNZN5LF7Q/eE/f1XNVE/X15k5UTPUNJ/tZrrwMcQxqaI9WhKT86kIu4b6+J
	hhP1TDn2ePCVyhIymweItq2IVRULc1zZJFdyqsFFOmaAxj5GQpejJ0GqudOE7nxJViArKJzssuM
	jBXdQgHYfk5coLifvW9yqFIJuouZNwHmNag/tVa/m97lHLw+QG3XT1VmwLdxo1srTQQ33178ug+
	h3d+sy5uOgq+ZxKp+MFOAoRAWmqhnvT4evJExJkLE7Anv8OwpqQg1zQzsnSQ89VRbO/Bg6H+0YL
	KthXJcS3Na8RfzxS2gm52K7MFYlktkydW7RXDy65sGrZ8x4yHNEclsZ1CzAUq1zzxnv4eIXdizo
	TrRiWr6kJ5cP2yoX743o2yOM/AzMd+Hd0pZe+enwV55bnYYv7Y7qmLAjFVSNxo8DfJbdd31ywQE
	1bzKKPjzRC+L3qNtKlGjPzqriGLTbpok=
X-Received: by 2002:a17:90b:1dc1:b0:3b5:776f:b4e8 with SMTP id 98e67ed59e1d1-3b931377806mr1244302a91.65.1797313734016;
        Mon, 14 Dec 2026 21:48:54 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm1487343a91.17.2026.12.14.21.48.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 21:48:53 -0800 (PST)
Message-ID: <eccdeb0a-bf8f-4320-aa4f-80c1653ba03c@gmail.com>
Date: Tue, 15 Dec 2026 13:48:48 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] arm64: dts: nuvoton: ma35d1: Add LXT crystal and
 clock-names
To: Miquel Raynal <miquel.raynal@bootlin.com>,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>,
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org,
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
 stable@vger.kernel.org
References: <20261210-perso-ma35d1-upstream-dts-v4-0-67e778368c77@bootlin.com>
 <20261210-perso-ma35d1-upstream-dts-v4-1-67e778368c77@bootlin.com>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <20261210-perso-ma35d1-upstream-dts-v4-1-67e778368c77@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_214855_771360_F3DF664F 
X-CRM114-Status: GOOD (  11.17  )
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> The clock controller takes its two crystal oscillator inputs from the
> board: HXT and LXT. The LXT crystal is not described at all: add the
> fixed clock node for it and reference both inputs from the clock
> controller node, with their respective clock-names.
>
> Fixes: b69af0984732 ("arm64: dts: nuvoton: Add initial ma35d1 device tree")
> Cc: stable@vger.kernel.org
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
> ---
>   arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts | 6 ++++++
>   arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts | 6 ++++++
>   arch/arm64/boot/dts/nuvoton/ma35d1.dtsi         | 3 ++-
>   3 files changed, 14 insertions(+), 1 deletion(-)
>

Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>

Best regard,
Jacky Huang


