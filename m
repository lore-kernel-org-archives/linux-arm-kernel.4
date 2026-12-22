Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1AA606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 23:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nDCnOGT7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXBlsc4S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=; b=nDCnOGT7xpuZYM
	foLrlDbRYlycflJXgKy9Tg3JHvDN1B4f9Yaeqe6GV2uucBKvcrb+mxtPfxbsrfhkezLb8/fYUvDUF
	HadbfVzPleU7ujcy6NQbk+po1DQWkFR/t1ATi0LSJFix5Mc81kiGOEvJsyYuWr4277BhdbstiCrSS
	YPiYh9ggeVi2q6l2rzCtburr64IO9LLbBu7lLwwFfEsKbUpafu2+iRWxssIhgqionR8vLBstRsD4p
	eYAWjrRVTGt0QOvNi2VW+02l4g7lSzeoiMYk1b/r6b/8ZrojAQ46IVGG/JLALzNTZw/lkyBVyZlC0
	Nda5yZjclSowJ4M2U3XQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg9Zv-0000000BnsQ-0mAZ;
	Tue, 22 Dec 2026 23:47:35 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg9Zr-0000000Bnrj-2XkV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 23:47:33 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bdc2ff310eso1123615e9.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 15:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983249; x=1798588049; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=FXBlsc4S1rRRPkBdBSofmzTyLeF5FXKgkEitpq9RtJPouY2RGp4q6MGcEjQCVN6Qdh
         QMHpyOpxPgbaxJq/NI4j/GK1ZEi10dwQRsNlJSHxxrHN9vgm+CvGwOrSL+TpIDjNO1FY
         mj9WsiX8M9al2UijW8O89Atsse32FS6wYhTdZrO4mqEe4dBci8fKHbqDfIXRuCIOrubx
         DidwUdlZXsW+RpZ/z4vYXcEJRc2lx9nJhXQzzLpk9pbvIqvMUYsuXaP1h7t25sXAsKFC
         /KbTeh0H1/EImr91lnJvY5Rq5A+frpLA2zHi1C9a38UWfyT3rcUeA0A4MJWQylRPHSMZ
         cM8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983249; x=1798588049;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=2hn6oyhnGwVSodn7ldlBG1lOcEZdQ3e9iG1sdpOmgZ85hIzN0b4f6BQQYxm2tHK9/w
         xgEYJs4aJuzZnkb2V8M6q9NoFZ2NOkIJYU7szbkmCeEl/xcyRKjJN/sdRbCcI520LpHV
         iiYFnQj5c1on2TiMD8my/T0zHfEYcXm+xD0Jl++dArZv5oZpsYPdQ27h5auZHrZDnCmn
         y4Va42ZWVCRezNOW7vimXJ6vpMWMjF+Nd9bbL3AWZOTJUyAiVtcjEm2q6C6A1f17nyqV
         JfA24z2ILiggPqLMftKGxMRulVl/90NkawqnEm29QZhxdfTC4rk+aWZOmb0+Pfzjd8Yj
         8/Yg==
X-Forwarded-Encrypted: i=1; AL+hErHZEaXQ1g2mXgjhKkMw2UyTDTWBwKknOG5IupI8c5d0flryOTwpQSKf9KS+inAILx4tmS0q3Sr5lXKFz4RDB/Rk@lists.infradead.org
X-Gm-Message-State: AB4q+uFVBtq9h6ryUsY7a7fcgC8HmjSLZAAP4mX1r+mKJljlKbmdxruU
	nqOQP8myVSh7HGtAAqEp4Xd//2ZP6CR6k5EoiKji36VoMZ0vl0aM5cjT
X-Gm-Gg: AZFdTZdKomCKtmxiipIUHGhfrCbkW5MBTUbJP5t1IncnPxIA8o7Hg3yN/8UAeerKwAz
	Iv2YB3lz8sjiWqaWjZBL3N+zscvPZcRQuI41596ZyyPW9Byi2XLCMLt/Q6AFoTszo8USmMSY12L
	JdemumqaidGE19vTvKzvnjOXi+8Kr+Bq+HIaRJFYO5dNdTPN5eaSUi6otFxmiFzr7p4h2thxsuB
	bTfv8R/zhbxJrBcUOWm9dSEo7uir64Snlsca87YsmCODNEPJMKQ2DVmNa3hSs969LBYG0O/91L8
	y13kjFlUw1nmPw/2i4fOyUb77x4260x9r6Xm3RBFnYkTrRWv33BCQ1lKz2Rg2GXkZMx68ZT72NZ
	yRDIR0QbEJCMRQ1TRigUTe2EhP2hvp2InL/yQkV20mdZsx1pt4iV+7TCLKtJcjg1CJP6jW05YXT
	POrm/Dfnnf40AOncTrdsgQYS7u5arGS90F8qodom+zTVS+8N6WS3ijVZxM+3zP4t49Hec8SIYos
	FjZK+mT+Y6Nfz5ioyzY6OZ/rj3F0WDtNtOwh7UPn2chwUpmYDZtQwmUp+2rLaT6Uz85J7NfEKHx
	Kgof5dr8M/OMgnpv6Q5AtEVZnkDm4Ba38GBhWJjUCPCyOSg88N5RLoaWyWTYSdv+ONrNSBD13CN
	hc6imR//JYT/W0+DM7ZhtEgEYyMR61er+B/k=
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr45476535e9.1.1797983249311;
        Tue, 22 Dec 2026 15:47:29 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm327424765e9.6.2026.12.22.15.47.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 15:47:28 -0800 (PST)
Message-ID: <ccbd5541-f262-4da5-8ff5-0907f39978f9@gmail.com>
Date: Wed, 23 Dec 2026 01:47:24 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 20/21] arm64: dts: qcom: Add initial Camano dtsi
To: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Jassi Brar <jassisinghbrar@gmail.com>, Srinivas Kandagatla
 <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>,
 Guru Das Srinagesh <linux@gurudas.dev>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Krzysztof Kozlowski
 <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
 linux-mmc@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_154731_691369_90D47413 
X-CRM114-Status: UNSURE (   8.47  )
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Retested on a Motorola Edge 50 Pro (SM7550) with this series and the
clk v3 series on next-20261221, using a board file for this phone that
is not posted yet.

Boots to the root filesystem on UFS (HS gear 3, 2 lanes), USB2 gadget
at high speed, cpufreq, 28 thermal zones, ADSP and CDSP start at boot,
modem and WPSS start and stop, suspend to RAM with RTC wake. No
deferred probes. Not tested: display, GPU, audio, camera, Wi-Fi, modem
data, UFS inline crypto.

Tested-by: Andrei-Lucian Bogza <«redacted:secret-source»lucianbogza@gmail.com> # Motorola Edge 50 Pro

My earlier tag was meant for the dtsi and the driver patches. I did not
test the OnePlus Nord CE 4 board file (21/21)

