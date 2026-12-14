Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A41606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jMHRGVPG;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Pm83rRhO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Yyfk8X7hQAsUD9G+4fe4CzUE4boCyIRsCV8/4Z21Gnc=; b=jMHRGVPGfJxIDp
	WP4l6HPiVBbY5EgTp8PwZeczQIIeGIYhXc1lBg58p4fMBoOMJRb4SuyFV7Y4G4yZgswk8ONndi42k
	yzDPulcz0I9oBNlvxUpW/hl44wv+J84Nn31YoKbI+cCIZVoyq2+jDkQlHOria5Zk21k2Sx0b8F5B6
	A0TIqwIFeoIP0DkzHr74a8v7rJj2IEV5ea+9lsZwVK9HAUqNmFWewqSaJlGAuAZ2R8vFXBs8ZZBET
	+joJeUSX/wnXjqnUzUx4vusMZBImtCgcQKp30xH6am1MQji+qZNARVLd2OUN5sUbWntRiXpqVKGMu
	OysZE9bZklBG6Dj6HSBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8zw-00000008CSW-1KNa;
	Mon, 14 Dec 2026 16:34:00 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8zt-00000008CS5-2ArG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:33:58 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4a357b1c649so2123395f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 08:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797266035; x=1797870835; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yyfk8X7hQAsUD9G+4fe4CzUE4boCyIRsCV8/4Z21Gnc=;
        b=Pm83rRhOt2sLJAMRzw2RTQJ3BB8j+YUky4g7FD8gN25Grw0RAqz76oZyR+CPRcjx8h
         vJmAzFgBL+qQf48twJdMQPqieHdihV6Jz4KleKfDCjcTG4o2EqE++Uxxp/AzyfQ0Ta9T
         JvT61bT5jvMchRd5foOg5p6dV0nL7ZIprlJKBSdfJy64wsWKQsMqr1DqJ/RYCjZ+Kuno
         tPNoUJyl1lwtLjKH6Jcaevu97eGynLp/TzmopETVpnzN07W4xF3/6a0YA32GL5cXabyz
         IUv94RnRdatXhje62j37qXE49oZiX79WxPY7JD4tpbcU+zEU4upFWpVEDHoAT07V218b
         T5tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266035; x=1797870835;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yyfk8X7hQAsUD9G+4fe4CzUE4boCyIRsCV8/4Z21Gnc=;
        b=bCq0/4D2dzzZVia25yt8zwT6a71pTuyALXn3z342eUOSDuWCycEvdSvQXpFY76Q9tU
         MY5klBC5G01d59WLes8l3cnXQna+3tZZOw0ivZ6FWzjpD40MeKALxTQLzMZmLpqnQyNS
         a1KEY98089NkBDceeSPnCId0DmIdZGXffIegokDLDPlG33//Zu+ZnhSZjpkGbD1TEX6p
         ADEWNomQvC6/cGvH2mkU103bgwMizN5LilMJxmG7cKh8HByyLgDd84otUUrl3KSbSmwt
         nVwwMCxGJTU4XYWCQjnWcZ3rKk7NOC4NyKo+e+2m92WPgP7cKSPXHZSoa+N/3v1D2y8y
         RBXQ==
X-Forwarded-Encrypted: i=1; AL+hErEtLRPDwfURwOq6u+7iRljuxBjuZpgYpVTHB0BfLp6QYJMoR2bfhfWJwIcP17SWwOaXBohlNyGHy4CT0IqQfBOb@lists.infradead.org
X-Gm-Message-State: AB4q+uG487KcDxSoS5S9A6mZM8KSuMF+bEJmUjKtzIqvRVOZJTBsgHoo
	xFh3JH8jPrkEoLaOIo3+PqwSgUO67wMRlanBSlC9IWETXtal55UT/hMiLI17uh47L7U=
X-Gm-Gg: AZFdTZd60U4ltfBtG2y6z5CZmVXEOF5ff97F2CyyXodLFTFSkaby9qzyzS0+XDw+V18
	DoJ6vTPtctxedVVaE84LhczbssiKKq/V84b8aZIdloGLzlFSn2JvRDqj2MuohvR0DokAU57HzBv
	rJhwsGhFd17GQDkuYsm1P7lIU5fLpzpVB+yMyYITxInWJj2eai7EiGdqsbt7kJJPT+/5lU+JBQu
	rHneAjJym8q+USKUJqA3wih7sxQ7/rN7wb6c9oeb/y6q/4ZMoN6BkELjXx+HMavZO+xC8kjF7ZO
	QqqV0aComk0Tx6tyk7r7fDPWbiKBEPpLVhNGLmREUtba6ff4B8Y4RWxzkA5FDYsxs52BQRd81bv
	OatvSup5Q8edAscyNyud6exhVt+IUYU9IHd8nu1beeT1KYPfNPpCFPriEkfkhIBreZZ+kaJSUQN
	TEwrr3hiCdi1UIASzMDHnsYz3Rb+JtSjvxDiTvriddB+uq6iM/8mdLv+jAoy01myalghtjCdvLY
	RR+BvOy40HLwlE15G+IPo0lmivZRvNFlVTuacyIhrU0k9TKpnVQMqnVmEt9EVH3vLR84MGITCNj
	s4t20hg00vE4wOnOFxOmfytAC9zvtmUiTK1zq8PBiHwI6cW4b7ivd/RyV1lV
X-Received: by 2002:adf:f948:0:b0:4e0:79db:232d with SMTP id ffacd0b85a97d-4e4e7eb20ecmr9949122f8f.37.1797266034687;
        Mon, 14 Dec 2026 08:33:54 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm11048805f8f.37.2026.12.14.08.33.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:33:54 -0800 (PST)
Message-ID: <45b969aa-be32-41c5-aec8-fad767fcf46c@linaro.org>
Date: Mon, 14 Dec 2026 18:33:51 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] arm64: dts: exynos: gs101: raise critical trips
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Peter Griffin <peter.griffin@linaro.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Juan Yescas <jyescas@google.com>,
 kernel-team@android.com, linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261214-b4-gs101-critical-trips-v4-1-83e9ff755291@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261214-b4-gs101-critical-trips-v4-1-83e9ff755291@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_083357_568069_FC4E761E 
X-CRM114-Status: UNSURE (   4.36  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

