Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0FA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 02:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MQyM63s8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s5b15ryk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:Cc:To:From:
	Message-ID:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FkAsap3ZSf8A6VaYrWEH7Jlfft1qp3L6LuatG8QF6jE=; b=MQyM63s8Ml/EUwy4go/b8oOhSB
	NJrWWqImarsg7avW7HoKPRfhXlD0d2wjkWZxN59h1ZaJpYHv2d/77fgvsU2jCBcKGyugLo+sK7Sa+
	DXZbX8Ki7tgAUNI7WzQTGtzxwTMnBCk1fEVuHwxa9UBliURRdgPlvG7gz7TQvieNSTQKh+eq65Thy
	mu2FvmLIewJzU+nKHJ7bSRWr7gA1pHXXnMfpMXQWFztyv/lXvrr9VsH3PH9KCuujUgRkhud1NVNZ7
	FThrLeo/L8JwY6mib5onCGTzdwiLMDrPpJ5CmKFSMeuQde3TyHKzuYaYhS+eFHVjEL1XVFKHA7l/B
	FLcJiJ1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDdo-00000006Ks6-4Azd;
	Tue, 01 Dec 2026 02:30:49 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDdi-00000006Kqz-17jL
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 02:30:47 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38699cf08dfso15429987eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 18:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092241; x=1796697041; darn=lists.infradead.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FkAsap3ZSf8A6VaYrWEH7Jlfft1qp3L6LuatG8QF6jE=;
        b=s5b15ryk67/xg8AEbeerKAtmDq6votjxXhh00e8svok11Ia9rRwwymuGos9sZv3Quo
         wwnJ9DJXIgzDcgTwSFWo/T5HzytFv2vxE0/ppMui0Fx6KvHcO8liX9N7TjtbgACRWCJv
         njJd/YSFw9tBHolPfI1wsTl5COeTg0HjdJcPDb3s6Oz3LWXA5DwgCv0w1gxr6B6RfGWd
         jOcU24GCeu1xxlpdIcfQ6pzGDk1LMtr4kycT/JsOuy9Hz+xB5Cu2SXRiRHlyehtNYmYQ
         wd64DRM3Yq1gntdNj3XEE5nNlp59UghifUHSO3DiPbNJ8qqnpzXvR7X2T/qwYEAiEOJF
         Ge3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092241; x=1796697041;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FkAsap3ZSf8A6VaYrWEH7Jlfft1qp3L6LuatG8QF6jE=;
        b=WDEpLrxwSE4dWqBpr5m0cC2aNilw+ubR/zs69mqVyXvcQ1/tRqtGG9GeSqG/90ugaB
         VZ8wAVxHSRLrGXdTu3xnaTbWSC6wz91RyTecqkqII8qj1joUGwZzYN2m1PRLJkAn3tiQ
         jFfzlcVbIvAGNlI4KdQuYyVjimmy84+OZM2gJ5YUaWBGXukAybUiYDS2hyyFIO2I3Jna
         ksvcuSXExncXf5vaSXW92fDj6dP31hXNx18yuqytZDW5ovpLAorUh5X+XJbnecmJlXgt
         JCqgztQxo0zdVefllQQGBIUvVJdX1WWMs34NvfW3NI/nE3RwcpNOFeM5jLA5YZtTbrGp
         yAeg==
X-Forwarded-Encrypted: i=1; AL+hErEnOn2PF64UAzNerHGy6L86RWiUBZhwoIKpKteCAKCcGF9C5AyRibaIMX5+fkXFfZ5CSBwqEpy3HP0JWyR9QNXa@lists.infradead.org
X-Gm-Message-State: APuU4Z+UWXxu0+0Ijy2UIXLOFM6FYns7DhD/AvE6kaUjAcrBgULNDpOC
	RQvD9hAYGL7y2ThGCDgshfvtb4pHoee3Bhs05tYwKgJZOb3Vgy0HIclk
X-Gm-Gg: AZFdTZfd8RDA42d72tx9v4TTCesiS43XiQRYdcq5pJF0l1LM4RmRyUMCVFjRHP7Hh88
	y91RbLrIQoCKO6u4P6A8mowmq/yVv8WUCBUBmMUda2JFi+PQlKk/GTtALCFuIeUKF5Wt6K4l4uo
	U7BDUmrrEgBKcVmJUwHK95cJVcyIECq2nmlofotZtbXepd8xXeGKkDTCJE4v02/hn3EBSsHHrGe
	7sZGYnrp8o5lKSCIlOkzUCEBKCCQZppqsqOSe0C09JIYnvo1QTHntkMxwzmPNvhhR9l8ZUj+4nI
	3bl6l41w7bX6/LoRVXZ+NSHk0WZI6x/JR0iIgJO9wCRIBmnGqKZUGNtCqO1q3sfIzkY9ddzTeMQ
	FwjxAwAv2o+3c0Jrrt/PfRrpk0Z9eTAGbRtrjKk4Bb34DpS1yCzbyaS0b6d07coM5fNhBL2Pk6b
	1+yeVewnDolDZI0LUwVRHbFm1nUYycBaErfH5zlmXfyyvI7fGWo86D75kAjios5GCaiutpbg6Nj
	O2h5rj1eeueqldFrOM7Mv5WZXZyvbtYpPh9MjU8iK2/ZUyVNpsbpx4nqYXS4RlTwvOyhQ/69Fpi
	KqugffKnLtnaskWKWoI9XAGwwR0CgMGEKpH70/pdfPUhbRhu244OBMaEGPuXlCOqzv75
X-Received: by 2002:a05:7300:8807:b0:369:5583:bf4c with SMTP id 5a478bee46e88-3856ff5bb62mr35992877eec.28.1796092241004;
        Mon, 30 Nov 2026 18:30:41 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm96714881eec.7.2026.11.30.18.30.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:30:40 -0800 (PST)
Date: Mon, 30 Nov 2026 18:30:39 -0800
Message-ID: <325f9e8691d99808ca84e9b1d30a6718@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: Russell King <linux@armlinux.org.uk>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Mark Brown <broonie@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	patches@opensource.cirrus.com,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] ARM: s3c: crag6410-module: software node conversion and cleanups
In-Reply-To: <20261027-crag6410-module-swnode-v1-0-2f885799b6ad@gmail.com>
References: <20261027-crag6410-module-swnode-v1-0-2f885799b6ad@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_183043_553471_084980B6 
X-CRM114-Status: GOOD (  13.55  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Tue, Oct 27, 2026 at 02:29:54PM -0700, Dmitry Torokhov wrote:
> Convert extension module definitions for the Samsung S3C6410 Cragganmore
> board to use software nodes and property entries instead of GPIO lookup
> tables. This also fixes GPIO chip label errors, corrects the WM5102 LDO
> enable GPIO lookup name, and drops the custom WM8958 device name that
> broke regulator supply matching.
>
> Additionally, remove the unused CODEC_GPIO_BASE definition and switch
> codec platform data to dynamic GPIO base allocation, drop the empty
> wm0010 platform data, and configure the S3C_EINT(4) falling edge trigger
> type for wm0010 in board setup code in preparation for dropping
> platform data in the codec driver.

Gentle ping on this series. It still applies cleanly to next-20261130
and has no dependencies on other series; please let me know if it needs
a resend or any changes.

Thanks.

-- 
Dmitry

