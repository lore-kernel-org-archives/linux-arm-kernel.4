Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF26A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NDtNIQGk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJVyxmYQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vXq0Y9tbP81Y+ADHCgEH7u8i+/3rqocH02W/HeS6jTk=; b=NDtNIQGkbTFj+B
	Yj/ahybNIg7lhuzd1AozSvZs3PQX/7Z8l1sSLFptKvnKnEvTYtkjbBKfh7jkydqaNIc56XkV9CyAU
	vzODf8b6EpE3Nox4+HTUIQ5hCl3QgCO/jHrEhtgH8S7RQijUxtjLcSbXCkBjxERG68xCrQZJSHMNI
	UZrAY0SiDSyMbxLvZlvSpCbbtaCrOCBwEOxocmxRD0oW5iOuuWDsfFw+5jpKQkRZu4kM+pAR4G1xf
	FgboHfrpM5MG5JUYh1fFkG6yEqzK9BG1GMgk00cwId7fw4jdyFPyzvhc1pgCjbVl0mWK3TpsLY9M1
	cWwSPF7L+HWAo2H1EOtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgQf-0000000AnCd-496y;
	Wed, 02 Dec 2026 09:15:10 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgQc-0000000AnBm-0NbX
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:15:08 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso11346015e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 01:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202903; x=1796807703; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vXq0Y9tbP81Y+ADHCgEH7u8i+/3rqocH02W/HeS6jTk=;
        b=DJVyxmYQzB4YklXVJugRhTA2E4kBBgD9QSWxUKUwQt7RZ+GlhROF041CBsUSzL8IET
         j9PgDTP1yrO5SFHV+njbIsUeqIEjj3FEBjv5aYvWj9DucDD0wTiXpc14qK6CGYQh3SB0
         1SDh5YFqwyW/MQnuQ6G5sMlH85MSKTMenk0WPZfFnkyJxTt7SBRK+sh3bQq+wzQpOJQy
         zD4lfbnBXcQAsOuXU7ngHKJXOdi1NnhjciwiTPKn7gIrXCZO1pOArtZ/uMo4yFF9jN14
         mnCzPQ7QxK2SOWhTM/tHc/C4So7ZFXqaix0MirWwKK3fDtoTwwuF6Ey/c2arZRGyL5Bd
         Pspg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202903; x=1796807703;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vXq0Y9tbP81Y+ADHCgEH7u8i+/3rqocH02W/HeS6jTk=;
        b=rfHBiCpjgb9TAQJ7T9eD0+aQAoc2Kc0NFz9zh8ynW6w+MDC/2go7w0KSUEmr+19EAX
         Pj3bYAUbCHseIMrFC4DHlHbBW0RPNrmDAMX38wjp6nnsHf9DDnSGaNG8G0twVmYkkSv1
         BxDJw9isLR1/7UjqVlK3UyOYd/LobswPKWTaUKF41A3aye+4ML1qhjYqTZKOr0lNEV0e
         5+ixZwPHjoSFv1NRT1N/BGj41vON3vE+8FaR0rc2GdIzyEJ2N8iXnIe4fMqi/IVz1ky3
         zk9c89MioEa1A2+lQAboT42ISVlDuM+gzo8v0PhDaQbhnQZfJR0fKKBDGrEtEr2ru/lv
         WGsQ==
X-Forwarded-Encrypted: i=1; AL+hErEwuluIZMh+6yxz3wkwQ3MA1BVkoqIaHPLeBzuNkdOZwSHxzAphvhp7djBDaKrjztVctWVYMgdK+cdivT195beD@lists.infradead.org
X-Gm-Message-State: APuU4Z+bLOKtvljgPUJ6o4CG2DvhqyUh16ARtaH4nXfwXMCZ+s6DyLsE
	cnUORA+GYZQMnJJQZkhklmFP8Ti3KcQcK4YUR//vpYJjK2O/X35mWoKZ
X-Gm-Gg: AZFdTZcZ9YQ+brQWQONGpvMO6XF1rVaeSyyEppWO4DcCMq0S3fyhsxAJUa6KIve9GCB
	G8HltzdHwGcZ8KVGAds1Y1H7fH9zTiC7jkvCUWFabQARlOljXdKBB3ShkK17QyDWMnqsfcPnWLE
	Rq9N5ydrWUppFDcAj1aL3RAtj7bnOqTMg2j61YHaLh118gAK8KfSWi2gj+m9gqkqKybtsohN4gh
	mD1TXlOC0ljZSQqEXyJ/qziRGP2rlMuokDO32a/eI181m9vzgXkRVDGgYuY734bLtjvn1ucB0b+
	ryy27ETFQvFvhn1bh7Dwc899QISttzfrHLg4UvzjJOTeZDB0O6VM5UcqHAsR5VIxUhmtUL3fVzB
	x/xVF7qDZBEn80x+I0p9DSiwXU7ucQJCdCCiTjuDeppiJSPkRj2WM+iPBdiBNYF41afoWidbejQ
	9nLDEXMMRlYCIsaX6jelA5NMw43Znb1MOMnbROWFA3vzIovifVoyzBKUh5aoFg9yRJRLsA4ww/7
	kUMCxbhl/UnX0pjCKTHhhme9UyncW9ZiG+4fb4Uzz/eugIoxB6J4bRmfI/27QPBXu9DtXcb/q5C
	wX0Dav8mxztnA4KAx0D8IUhI6HlS4NjuDeR68J2nWKnnSCUyPi8WJ+9Gxv/W6nacM7jSfPADRY2
	LwgWs1OLihNUS3O0=
X-Received: by 2002:a05:600c:64c7:b0:4bb:872a:f500 with SMTP id 5b1f17b1804b1-4bb887c2697mr772153095e9.3.1796202903178;
        Wed, 02 Dec 2026 01:15:03 -0800 (PST)
Received: from [192.168.15.3] (83.8.143.7.ipv4.supernova.orange.pl. [83.8.143.7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba6a0d65fsm604287515e9.3.2026.12.02.01.15.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:15:02 -0800 (PST)
Message-ID: <35b78c18-a89b-4489-b69c-e1ffd8b96fdc@gmail.com>
Date: Wed, 2 Dec 2026 10:15:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 01/22] ARM: dts: BCM5301X: AC56U: specify switch
To: Rosen Penev <rosenp@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Hauke Mehrtens <hauke@hauke-m.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261121002603.25254-1-rosenp@gmail.com>
 <20261121002603.25254-2-rosenp@gmail.com>
Content-Language: en-US
From: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
In-Reply-To: <20261121002603.25254-2-rosenp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_011506_151558_D9A44801 
X-CRM114-Status: GOOD (  16.17  )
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

W dniu 21.11.2026 o 01:25, Rosen Penev pisze:
> Add labels to clarify which port is what.
> 
> Also set WAN MAC from nvram, which is offset by 1. Set in dts to avoid
> having to handle this in userspace.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>   .../dts/broadcom/bcm4708-asus-rt-ac56u.dts    | 37 +++++++++++++++++++
>   1 file changed, 37 insertions(+)
> 
> diff --git a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts b/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> index 708599f8c4be..574fc4f76e75 100644
> --- a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> +++ b/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> @@ -106,3 +106,40 @@ &gmac2 {
>   	nvmem-cells = <&et0macaddr 0>;
>   	nvmem-cell-names = "mac-address";
>   };
> +
> +&srab {
> +	status = "okay";
> +
> +	ports {
> +		port@0 {
> +			label = "lan1";
> +		};
> +
> +		port@1 {
> +			label = "lan2";
> +		};
> +
> +		port@2 {
> +			label = "lan3";
> +		};
> +
> +		port@3 {
> +			label = "lan4";
> +		};
> +
> +		port@4 {
> +			label = "wan";
> +
> +			nvmem-cells = <&et0macaddr 1>;
> +			nvmem-cell-names = "mac-address";
> +		};
> +
> +		port@5 {
> +			status = "disabled";
> +		};
> +
> +		port@7 {
> +			status = "disabled";
> +		};

I bet you did this to make Linux use port 8 (that's what we did for
other devices). It's incorrect though as port 5 and 7 are most likely
usable as well. You shouldn't disable those.


> +	};
> +};


