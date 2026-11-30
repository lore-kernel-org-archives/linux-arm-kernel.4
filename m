Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A15606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 07:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y2pGjj2J;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eKYPeHNb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kcpbbNJ8DrGCm4CYbxo2vR/GqSLKJMvbrtWvVcy+RLM=; b=y2pGjj2JjPSipo
	Q4l2SAvs6KQhCOs0DY8yAgPtisUDTT66RJ3JlmhNrwSE/Tn8uNXKjNZpYT76Mb0Y48BEYSEjd4jlC
	WGSC2Uqeqm11DJ9Vg3+wZTVljUZSfcO8RmHpTwSONo+1020bOl41A28p2hQtiCKROKi5OTifQheoa
	4cmAoekRgCRVkda7mLOkGvrzMmqxPlR4x1BsZYJgBzCcyDmKaYRJpnLmtER3Bznwn5dffyvC6wjqS
	aPSpv0Jl6HkNwFE89eXjWJIm5if2oEgXY/d6rowEDCwwHSN9bdGI+zj3wdYwgpKQMKEEBi/e2Msyi
	a4isQp265vwXdRVHy4zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvoi-00000003Zqn-1Xeh;
	Mon, 30 Nov 2026 07:28:52 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvoe-00000003Zpn-3tjk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 07:28:51 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 089B01A1888;
	Mon, 30 Nov 2026 07:28:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C5CAA6007C;
	Mon, 30 Nov 2026 07:28:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C8D0011EA00D3;
	Mon, 30 Nov 2026 08:28:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796023720; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=kcpbbNJ8DrGCm4CYbxo2vR/GqSLKJMvbrtWvVcy+RLM=;
	b=eKYPeHNbdLxqTchBJ2fOdRfna28JmoNebq+nvKGMXLqr65qPm2a7FxXGj/8DodWMrNkrQI
	pfFqWsNU4SWTvVqHw8sIv8f+rxdS4NbaD8Y+LmD7AUCskkFTvHI5OI06fOa+F6WyHud+2H
	mfzxQmDB+vjtGAK1z1HxryjMXTjBJjuDezUnzuyNVdRN0L3tB7Xvit6G1u4IhnH435+85L
	8R/A8x3Gt6uHtWrY4nueGyDw8tg5BYRPzb1hH8oJo4mvaWfh39m2fbv2J3+S3DOObozQMd
	NVB6Q0NkMvoRUJqYY7S5PwfCXqyvXutapcrEtZFEpx7rXicp+4+5Rs9Tele8qA==
Message-ID: <58ec600e-0295-41a7-b2cd-88bb6d8c7f1f@bootlin.com>
Date: Mon, 30 Nov 2026 08:28:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 13/13] arm64: dts: synaptics: add SL2610 family RDK
 boards
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
References: <20261115102401.3520-1-jszhang@kernel.org>
 <20261115102401.3520-14-jszhang@kernel.org>
 <0828126f-54fd-43af-94ee-35d1047378db@bootlin.com> <awzzwBi7pYStA1DA@xhacker>
From: Richard GENOUD <richard.genoud@bootlin.com>
Content-Language: en-US, fr
Organization: Bootlin
In-Reply-To: <awzzwBi7pYStA1DA@xhacker>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_232849_157560_7D0B3A5C 
X-CRM114-Status: GOOD (  16.54  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le 30/11/2026 à 04:55, Jisheng Zhang a écrit :
> On Thu, Nov 26, 2026 at 09:16:45AM +0100, Richard GENOUD wrote:
>> Le 15/11/2026 à 11:23, Jisheng Zhang a écrit :
>>> Add device trees for the SL2611, SL2613, SL2615, SL2617 and SL2619
>>> reference development kits. Share their common console, memory, pin
>>> configuration and regulator descriptions and enable the populated
>>> peripherals.
>>>
>>> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
>>> ---
> 
> <...>
> 
>>> +
>>> +&sm_uart0 {
>>> +	status = "okay";
>> This will be needed at early boot, so please add:
>> 	bootph-all;
> 
> AIUI, this is uboot only, I didn't see any linux kernel code to parse
> and handle this property. What's more, only some imx and renesas
> board dts added it after greping all arm64 and riscv dts. So I will
> not add it.
I guess you missed all TI k3 boards, as well as Freescale's and stm32mp2 :
git grep bootph- -- arch/arm64/boot/dts/ | wc -l
1224

Moreover, the DTS is not for Linux only to use. So, IHMO, not adding a 
property just because Linux doesn't use it doesn't stand.

> 
> BTW: I will send out a v3 this night. Spilit this series into
> smaller as maintainers suggested.
Could you add me in Cc in your next series?

> 
> Thanks
> 
Regards,
Richard

-- 
Richard Genoud, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

