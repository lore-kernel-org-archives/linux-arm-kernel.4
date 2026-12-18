Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE59606A699
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 15:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BhXpKgwN;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JxGDREuj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pC66qeZrV4iAXVnLl6tZAI8Gka33YH1Q56onGp1UP7s=; b=BhXpKgwNBLNz4p
	i0nv2DhwbaHGixGFWz3IPLxeNJ55GiM7oHV6ut0p0XaFTsGOYhbw/+foZrogKywx5b5FWErqmG+qB
	056FfEtq9u10aaRT54b0ZzJk1jcCDg5hd6BFr3GoeQ1UeFTjI8ST/LvqPRvICJF4S3hPRHX99dqMg
	yJjiFNE0eGHjU6lQO9HgVgiXt4zvYM7ImtAi+CmLuYZygLaSu/32CmfsmvaoLgfUXCSRizRx5vaiW
	Q/LBD75QR6wmcrDlMAadRJzwnKFarUom0Dd577hPSAchdzwzEzz+KJugXq3g4Ds9unFfTcVsvE4Fm
	CJWcQ1MnhbQFm9F1HKbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZmH-00000002tRV-1k6V;
	Fri, 18 Dec 2026 15:21:49 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZmF-00000002tQy-0Ip2
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 15:21:48 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so17069465e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 07:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797607305; x=1798212105; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pC66qeZrV4iAXVnLl6tZAI8Gka33YH1Q56onGp1UP7s=;
        b=JxGDREujYD6F0shX2AuynoFZwHuglPug+pEXOBpGYum2vK/3Vfi+hbo9CF3A+6Hs2z
         pUfiuubzQ4A+S8rsd8iszEOanH/0BoQHytJ+steJTjzIKxEjmBsxYPBi+95jr9Bifb6H
         qoAUq7pJRz+VxZXMXIX6qBMRoA5nl+PA5jH2Se+s90gSz1zRIg/ezYA46N3Jkzsxe+4j
         zmJ2nuQ4BVzxu5SM6C4ZBCFRe9nIPVIZgigJg154/bCKUD2X0oc31/Dbmok8OebHYraD
         S5gLycdfUHC3/x4RkYL6K51OwckCDKMPsRtt/mCBcZYynTq4bse069/sC+qTOX10dU7b
         5JWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607305; x=1798212105;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pC66qeZrV4iAXVnLl6tZAI8Gka33YH1Q56onGp1UP7s=;
        b=0UreE99T90lV5td/kcGMZDkgTeGsTNUJa9QBIal6Xvzz8diVE5YNnIj4FwmFNgvmzl
         +RRfwOKwLLB3eRy55MByxxWWMQg02S9aIY86YujyGlzqKKlPa3H11NN8Vm7k7CGbM7iA
         m1yDMeoDcjcB6G69zPVNebwq//hKsYyewgk225tNjoOfsSZKN+HDB0XHBztvNVsqiHDR
         Wmto4W9aiq1HnHb+zsqH2eH6644UU5WcEikGxRGihih5xSI8sJuhhvC/b7nn14rV2omR
         GZ1JDoiUEjIIaesGqGO52iQE1fxlN7qhUFBElheriPnte8hrTenTFesRI8Wn6pdWQKqN
         1FGw==
X-Forwarded-Encrypted: i=1; AL+hErHFc/CDSnxFrWYIhRrwrfnhn1bNn1b5ktg/N8EfNPmd00zi2rT2SiLbqWyPjHKszCbiXmdZt/GWT7nk9bQOn7Rh@lists.infradead.org
X-Gm-Message-State: AB4q+uEuIscMno1nc41QbRuk/6b0cO4K1neHjp7C+V5b3ISgfskMATCY
	RrOi8kGBP5L4uExyLF7GbDxV+3ACdAz/MPcVndC4GQ9oIANtCYmJsUQEz2QPUHzjGFg=
X-Gm-Gg: AZFdTZfhWDg28S3fdMu2ttfRc6dOHSqvSheXCGuxHedkyvcQbeLMfKUVFf3It1dSj7c
	zJXRkAz67UQCvAXhfycHcgB5QCGI/ZAaNPxw7R+vxHUei2j44bsH8dkyA0ZsyPQEWOOkjP8hq2O
	yCRRRQScyeM4vSvxstntrWW2Sqg9UcCtrG8swxrpTy0ySxmg90T/RDH4f4J5prBqzghFfgqbOiI
	+sF3fsl9giyQOemkeqDBck/lNMxfqXiinKl+zWtxKy14DY2eWNUvlse9P8qrxmu8o37oGqvip4+
	BYSSBNE9WpfVkpMtB4od4Et4r/NbCePFXsUaPtlDtAErKyJ3PAAOTEek24IrJzHv63yvpd/Dt9H
	ahKdH35FmGzwtVq5fMNAnXgD57GqcsvBqeubKP6CpOE2DQJVBHXE8H8RZM175xPssRlNWYkMruu
	NgtvEca6MCpoDfGavmCUiEOOpRhBtR1ZDjWG2I1Mgr2F4TCUn/aN0/Y6oDy8oBCvrXVvMuzMk9Z
	/UQt7tWkENKARBLrGTkPDjXAXRUr/SmlM8MlSUimL0LRt6ZgR/z0OH1t06kWsFLT2MFKZtm96hZ
	CCinwhFOyeSoTzxlwmz32H7CMtafFziICRh0RxJzlZ7Sxwy0gmnrvDGnkxhW
X-Received: by 2002:a05:600c:e551:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bd9e0dabf2mr79732975e9.28.1797607305138;
        Fri, 18 Dec 2026 07:21:45 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm1731265e9.3.2026.12.18.07.21.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:21:44 -0800 (PST)
Message-ID: <6528ab06-81d4-4970-863c-726b53faaa63@linaro.org>
Date: Fri, 18 Dec 2026 17:21:42 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 6/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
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
 linux-kernel@vger.kernel.org, stable+noautosel@kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-6-46402d9fa4d8@linaro.org>
 <a5645267-475d-4a78-886b-8d4b26f6d6a1@linaro.org>
 <0d7109ec56bbbdf465c28b032f89f11e22de96a3.camel@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <0d7109ec56bbbdf465c28b032f89f11e22de96a3.camel@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_072147_143419_8434889D 
X-CRM114-Status: UNSURE (   5.61  )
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/26 3:57 PM, André Draszik wrote:
> I'd like to keep patch 7 simple with FALL[0] armed for v5.

sounds good.

