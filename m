Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26EA3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sSyWayQJ;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yOIfkxz2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EQZu/oVl2bRLQjODfhErZyKCvikGdCyXAzDuBmUN8bs=; b=sSyWayQJoAGrgy
	Xizl3jJV62V9D22Blj60Q+DclW5+BSH9gS/olzRB0PwXC0Opj/RBxwsW6/aIYWpV0WDWLJDD7N1Ky
	rZsrgugSl1AR3+b7iUz3DK97YKRGvJDAxJozbr2RhaqLJ2rWJ1paYJfv8zSoex1nYXMa+VIaeHVTL
	MOYAA7X9yfOtmv9UyeCY0msG3c8EUJEgxSWYGNpfFB4qEduMzW/7TITIs79BO08bcZSEmh+cgCLZW
	g5A8GFxcZFLZITDEdT9uZClWS1NnAUg14yIEPIiay7u+4mAAQnK7leIBYj4W1XXTVjVAUdSS40KuK
	3gZO2X8aZKCxsQkpgj6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSR6-0000000Abfh-2Dez;
	Tue, 15 Dec 2026 13:19:20 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSR3-0000000AbfJ-2nr2
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 13:19:18 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c521de65d01so133289066b.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 05:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797340755; x=1797945555; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EQZu/oVl2bRLQjODfhErZyKCvikGdCyXAzDuBmUN8bs=;
        b=yOIfkxz23N/Gdr1ZsYh3/cZoqqHziGfC3eGnio1uafAwI2zCKrVtKOttCfBgMFwtcX
         W/lDCX/iSzO4X0hYlbCI+LgcQdWc9bfiQHHePOpczEigiKVmyiwM3CByUfu4WifN5kwj
         89nIZH/g8uzm1dhIgc2zywGDj20bzw2FQRA10dIon9DeqkhQDFXSre5ryLcTtSvw4hlo
         nYxIjUN3yGV+/ET5mU3rQCouuBt2i5a9P9dsd86dSpVjzDPFhHCf1UaVerJoy5M9quei
         EuzGoKgF+j24RYCe/OshdhOvx7sD8s+z79x4dK7SguLQoEsBUYF5p0QjtUJ5BWfqYgyI
         IewQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340755; x=1797945555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EQZu/oVl2bRLQjODfhErZyKCvikGdCyXAzDuBmUN8bs=;
        b=MqbkhReYNFyhT7Sdb3hngCGeP7Ba0uhHeIp6H3xalmSKVRMTK6fMO1iDJFEzwMgy+u
         Kt6+Wc2TIz9ojOVzSo49kh8q6SVucrxtgOzj85kKctYO2/4Y3LLBP3nlFDK7DkuaYySz
         W5a5VFJEPA5b/Ur4xJmm1Lzvc+wBTn4oS8pWezrHx71ByApqwQG1omDFcbzUJxGCTtNm
         OnKVKQKgeDZ3F70lbt9JRFtQBGdWtmePGPGQfwyDg5MXBHbdVtgNiFBMdUlGHmcGAmka
         P8+FGFPqkiudS5fJYmW+hOf3oj6SFrqsq2/gUVqiz+9e3cCBtyyAiXO2x0mgFi7/MjRU
         ETYQ==
X-Forwarded-Encrypted: i=1; AL+hErE1VyzNEE2ycEXGI/h1K6pPnF6f9lMkgWVvWPwyV89UWFvtemMGryXuNxaU64x0ihSTXS/ZxZoURj0SQ00XfO48@lists.infradead.org
X-Gm-Message-State: AB4q+uEM+BBSLo+ipi5pHB00+ydRkkjoURh+Vjzew+tgaGA8i0J8FAph
	z6rVDpVIwkdAFMElVnLen55cQ+iPOd0b0Ckp+XeL5zgWyMkOqYHXCZd0QH/fYcFPitY=
X-Gm-Gg: AZFdTZc09HGh9f9Hnq8LiNxcEfz1/TWw+3mYMaO2UP1QFq1scMAlp0BYhACGr7zBNb2
	Egj9a5rfdKiO6o0TpSRliJdjZGaF8gov4sF//Q5b09xi38L/bOZDspvqwrmI39EkryGt039ENnC
	BNXvuqS2j3m/Oh1trlOV+GE6qMiHSXNE0u8vrUnnETsJOMEK8TSDvVbLJRhFDjcQztcHOtFvv49
	9hjsqorCBjSfNdYyQ0d+IXXKPmhReYY069n4PevrflihgdztMpdVJPrz2+FyQgIjYyfRauJj73B
	CF1BPJtBUxV1jZYV/yCSLWgjm+IHVfZhLMoGAB5ytHq4LyjC6/VKRcwTOHG4+yPryKXrbo6sAJt
	5lCfF5nZ2GirZBaWP/9kP98onqR9Y6Q4PGd7QwTH4E/sNVMjmj9ij2d4rfPloU1j1PBuXRdIjgt
	scA4+IgzCHi4Vzz49mfyiVRnO4mpy4JGcm91gRRiLwmPrJNsDPEH0vnppwLwc5juhuh92U79FLp
	VNEmb12wzfBR4ADtsi5mDr0OlJPeS5Gexj6wE3kZp3CqXb2/OFZv42P9HXNRAkEXfLhuznxQ5wH
	xx13xKh80I8iDGeJl/+t9gyhyeHrvX9dWky8/Ao=
X-Received: by 2002:a17:906:f51d:b0:c55:c7ee:93a2 with SMTP id a640c23a62f3a-c564b2a4bf9mr194353266b.24.1797340755292;
        Tue, 15 Dec 2026 05:19:15 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fdf5sm3776142f8f.3.2026.12.15.05.19.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:19:15 -0800 (PST)
Message-ID: <aa3757dd-5c23-4da5-b30c-154218c9115c@linaro.org>
Date: Tue, 15 Dec 2026 15:19:13 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/7] arm64: dts: exynos: gs101: tune CPU thermal zones
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-1-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-1-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_051917_726388_D0D1085A 
X-CRM114-Status: UNSURE (   5.40  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The patch shall go via the Samsung tree:

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>


