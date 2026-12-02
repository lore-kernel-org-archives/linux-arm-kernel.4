Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D97606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E3NVqzfQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+MQNjay
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z+zkYtf69u3q8RTVbJ4LgW20NwluExEcchqrjbsePos=; b=E3NVqzfQkcjQ5J
	VxTISSlkL2W3wsSawpjyTvzZEjyzOnvx2Kq2je0Wb51apnUIRe6AJWnFNlHyl7/esiJOXSksjXHj+
	+0+0nSUZQX8pzu2G0FLcbVAmv0UrvzuQ/MAn4oPXUODvJU786bWKuwLx1leiU0yqGrtpHtt0gG1is
	4+43IjCOAzlkXC0z3f6QcVBEYQTnw+Ey8h3TFXAfs4HsxWPlVcLKp1kaArFR0Mx/YMYuma4cFblL8
	GvkVPNtJo1dR7aUuRNiQcMtHpiqemBHucjx/qU0eEEwEm01OTke0hotWpAA0R1fJLLQ48ybp/LyxX
	7j8hlmI/GJFYwhH6lQ+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgXO-0000000Ao6f-1V1X;
	Wed, 02 Dec 2026 09:22:06 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgXL-0000000Anyq-191d
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:22:04 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-48e3b22e971so6550314f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 01:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796203319; x=1796808119; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z+zkYtf69u3q8RTVbJ4LgW20NwluExEcchqrjbsePos=;
        b=i+MQNjayTpfmV9NBbW9SWQ8luFcKKzoTktIkRL+zuiQvpTmLkzHiivGqIiLBinWgva
         jjhffMSXxFh4QEgcXnaHbABuhV9Ztg1tk1lXa+VDk1R0JFg/2J79zDs1Kdb7pK7N9Wkp
         GI+b4hIqIIbsLnyTZcNfWr1hxPDE2kKifqiiAsfcDkndbBX5BKW50221XVXCI/ZtK+Qe
         a/e1ysrXadM8gxZGq0Oxss1WkLFnko7vOz4DTa9b8O8C246mYwvbe4mHrP4S08sR9RrC
         fZiE2IcJZ6e+rh4bCHFkpzQIiAYJxch0OG26Jlf9Ay0KxUX26RehzRFQIX+L2eKZDDbB
         vP3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203320; x=1796808120;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z+zkYtf69u3q8RTVbJ4LgW20NwluExEcchqrjbsePos=;
        b=1YGpV8vJagdkubeNctvQJFdUma7jtxIF9CGkUiWAe46Sv/ySjlchdCgwvR1+UPlhZM
         /mA9oglRzkiqzi7t2DR17G61Y96aOH6YiUUuNhwygfhvvED3wzmYJAaPJlCCoIfVx4yG
         yfDwTjFx/1wLbF8ctD8zyFRJLr9bN8sAKbNCEP1f/RqTs/f+lFrR6GX+AdR+/58TPvJP
         kCsbAVvLEMX6D5blVhvyUA6pCmbdvipg9iH/iE435/570blbX19wPE7D2/R7+zb3kgWo
         FBOo+wCV+gMNBdpnseLuFlKRaIlXtCOT8x6bRBTRrS7aJ/zV5b1wpanAccKO3ppRDuom
         uv+Q==
X-Forwarded-Encrypted: i=1; AL+hErEbStN00HcKdUJ5O8chSQCd/53jVT3DEbxbp3d8cR8d4RQhYbLI+D/ubhf7ryBN7yn+t6pMo2+WtxQDMxlg+7bn@lists.infradead.org
X-Gm-Message-State: APuU4Z/g82K+ADyfwVxflzaFlorMBjMGWjMwmslTua+WvIEmQo0TLcM9
	PWTOtNS4XjMeKuwcFg+FYfblwCZivA56cFMVZUmz8FbMa+AsOIJaXm/R
X-Gm-Gg: AZFdTZcUcE+WnM6Fcmq6aVMFRxGfczAyM7XB8Ly8AFS5bq68rlvY6bP2q8hQuWi2A5/
	eMFdkLjlR52cb0sgsP67uc9d4oD77+7vBo8s4pmwRBRN3oC7ffkQ9Zw/by4DjGsLtWBwSSaD5oE
	xR5unbwqhv1wKFRhI9iMFM5FwEqx3AZyt2hlWBrihLwkFxqB+aEmebCd9E8nwQDqWdN9NrltUes
	C7DUignm7wba9wbO8O+gQGYbBCY6MTfnG3NCMo7K+xgA4vKBm1ttMOYf9IEdd8UhLEoZCxMWVA0
	o0DnW4h0cMJK4ptAXYW0086t7Z1Bn4rUtliIVINvm2ero2b8h3jAEdZ/XlNZjLrd9QghioLlQqO
	GaPTYkPGJu/v6XU/pwZLW+AMiBSrFRmit2Efe0qeJifucCVuSEUDCMWVU5ABgmbgIdVVy3m8AjO
	0JHqPHh8F7dGZMA4yqdFClJHE4PqBifYnqBJl3u2RtpyZXM8fl+ih9S503uz2EugALTLQ2bYIOq
	m+4hpMHH2TkPO8oNVe3BWJh5ixpmQXmOh+iAzqdM4PtbUh4WbKIqSzUGgt4Hx+0VqSMgCAIar9t
	px4D+JmgIxRJITXQX5FNKdQu3+lbpHWOkfo+RIEwcz3MDqVyQi66fQfTrcPWVezVE50EMVKCjtT
	tPUmiqlpkTeCZYpCG
X-Received: by 2002:a05:6000:310f:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4cdce7d10c3mr468141f8f.9.1796203319585;
        Wed, 02 Dec 2026 01:21:59 -0800 (PST)
Received: from [192.168.15.3] (83.8.143.7.ipv4.supernova.orange.pl. [83.8.143.7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3c4dsm64109381f8f.46.2026.12.02.01.21.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:21:59 -0800 (PST)
Message-ID: <93d0f8f0-7a0f-49d6-a956-b66d75c4167d@gmail.com>
Date: Wed, 2 Dec 2026 10:21:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 15/22] ARM: dts: BCM5301X: WZR-900DHP: specify switch
To: Rosen Penev <rosenp@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Hauke Mehrtens <hauke@hauke-m.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261121002603.25254-1-rosenp@gmail.com>
 <20261121002603.25254-16-rosenp@gmail.com>
Content-Language: en-US
From: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
In-Reply-To: <20261121002603.25254-16-rosenp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_012203_355985_41D47A90 
X-CRM114-Status: GOOD (  17.18  )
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
> Use port 5 (gmac0) as the CPU port. No MAC address is described for the
> board, so gmac2 would get the SPROM fallback et2macaddr, which these
> boards do not set, while gmac0 gets et0macaddr.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>   .../broadcom/bcm47081-buffalo-wzr-900dhp.dts  | 38 +++++++++++++++++++
>   1 file changed, 38 insertions(+)
> 
> diff --git a/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts b/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
> index 7655e4ff2d1c..6cb27ea2dd94 100644
> --- a/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
> +++ b/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
> @@ -107,3 +107,41 @@ button-restart {
>   &usb3_phy {
>   	status = "okay";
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
> +		};
> +
> +		port@5 {
> +			label = "cpu";
> +		};

This is incorrect, please see commit 2cb156debfa4 ("ARM: dts: BCM5301X: drop pointless "cpu" labels from switch CPU ports").


> +
> +		port@7 {
> +			status = "disabled";
> +		};
> +
> +		port@8 {
> +			status = "disabled";
> +		};

Same issue as in my reply to PATCH 1/22.


> +	};
> +};


