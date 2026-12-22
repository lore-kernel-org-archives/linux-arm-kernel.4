Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C836606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 21:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3dH8uBmf;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=InMLxhu+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:
	Subject:Cc:To:From:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9ZwevVLUBE2CU2lt0LtueYR2WrQPR4hmcnEFejO7xHo=; b=3dH8uBmfYQT2Sk
	I1TywQrT4aeDUwqggpXFT2xM+uFRMusc+ssV5UXuw31GKZsxHeBTLwaL+onkEXKvPehmB1ZYysWOv
	BYazWlUKvAQi6CzvFB7Pw+btFitStLcMuhovPnzRjz3PDHgibviVGGxda4T28StOexBJ9MBSVgNK9
	Ntjl1Ks9KP8YllDhnb28L9ixAkoK3gfRphwWqCTj53bSK1BF6wQNpTwLkemFsBAYRtmn0uhNxF+U1
	OyaL99kkA3FAMSnkKkI5UuaFPoSbNyaBlnymJDQGw4nhy+pHSUrvsJxV5pJTWBOT7iZ53Ym2bPy12
	rKNMyu9phpds5DIDuu8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7Rs-0000000BcSR-0Ezd;
	Tue, 22 Dec 2026 21:31:08 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg7Rp-0000000BcS5-2fmy
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 21:31:06 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4f13c94e364so334521f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 13:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797975063; x=1798579863; darn=lists.infradead.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9ZwevVLUBE2CU2lt0LtueYR2WrQPR4hmcnEFejO7xHo=;
        b=InMLxhu+Ga7LAZ60dFI24eGX4GrHeeWQIXfHfSMld8u4CRHWj5I8tsBMYoW1khe6fP
         Pn7fMGYha9yCUvzcOgi0P4SyIMjlYyDIAar8BuUf2cJDl3oYGCQeBENdr4LpiTbplG1Y
         5qbeRpkx0HWaspfSvSCQ9gYZ5NDT1SBof8qtICLv2CpRUOln/6Q0kKiNOCLz0XXZfpXf
         EinA5kP3QzyuAi2Kcmo4d5ZDt5bTGufrQvY5kvMh+YgxO9CUu4NcLxfTdXMzu3+FyOQc
         8/g7ebSXsLv6hc7Q9CUrNY0gAvxta4WFlbOnTggDjad46eAlOqdeUDHxdeczfJo7kOK/
         IzDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975063; x=1798579863;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ZwevVLUBE2CU2lt0LtueYR2WrQPR4hmcnEFejO7xHo=;
        b=Ptz+u53lFkeXzsjc1YP0uZy03iBTMrAQMG6TASb2l+oMVYEf3eY9QTgzljKfuNmuhV
         vhgSW8t5KM+DmqhzAaSmB1sy9F8ZcOyjNcF+QTINcg/hantXhPdbjeil+tRjpVOwEWJV
         3uvjFS3Xc136DSfkI6cZxSnxivy01oAMegXLA7fBdYt/YwMohpQ9+2Z5yTw5CW69sv+R
         ai5vcdYDqvY+Xgj+Lz/+ye/k6yNfvl5pLX88hjhU/oei02vCxIK0BJdIocABFXEH1m6Z
         W3Hx8JI9IKEGygbJcNbY79vjFC/UZtd6g20xqQ/tMsPYUa3Bg7FH+BeNHPErYj8RDD0z
         7U/w==
X-Gm-Message-State: AB4q+uER5UNxJR6Sr9chBehZFNE7fXnu3TBgvtoz4WNWVa7yD4V4VOqh
	2WlcdSUCXwLJ7Jl9fluP4Y6CHdVc294F9Qi5aakRMGC0zCZoXW8Gbip86+uTogOBG1Y=
X-Gm-Gg: AZFdTZc7szjEMTdZnz89ylwIfS1vpTozb03swQm90rUVLw31UQ91bzB8zPw85N8vEen
	31w5onasA9PW3efCFiqEVQv/c503TmPyevyg+p6HoAw8dm0JFJdlGejNLw6sjj43CKLjGiKZyov
	tviuncSw5Lr33H5GN8PYqCFRx7ebvZq6XPZ/Lqaqg0tZTpI6tLwPkmenX3xoBlSGxcPVTNPgEQi
	YHPX5DHJFPK5GxrjCWYxXBNrW4gIJ/5IyFLVbHiXM1QtEOkWyPmHNUiPNgDeyo/vVNMR0f4w46L
	WjDheKs57lHORIWHHGZJ6LzjO8OUR4R86dJxMUtjVOyEU6BpQVaEwA0Eltc+pVxbrB+8VxiKMXW
	P5DWXUzUOADlfWppJLvSKiS5asPvsEiQ3H5lWb64LEPjHYLtke2ox+QZk6eorpaDumf3E47DwlV
	Qjd9vWZUIhTZVBA3PAu/8C8tv6SlTXIDzAVznkM9EvUM0TjV4wD/jO+5mg4Lw1ZGbfBy7KADsFu
	C1IXYTsaR9CGdFs4aVmY86RY8NC3YxsZVXBCj0zzoi2zB+kBiVZQxzHPiTckoQz8zn74giALW7+
	XnViGe7mil5FwF8RAy+RZ0Wj8kuJi16eVBQZPeTkL3weIrAVYdP9O2AkVT9qd6Q9wiKeaSx9s3p
	bFs9BfwIp9AXIkgbRiMLaG5g34jTF1lblvlDDKGgLhAD6zHjPalbvIS/cV453VbZkO5l5fTIxNl
	3vkwr0yPOcffWxpUXIsI56MhugChajcHKKOYeihDAi0NZlPktkQcSxZtrgcKaaMf4rd1P0GqzKB
	WAaSmLTa6sUyjMRBrnutkfqJ3Vja6rXRZySV6HVCVWocGios1Oae1m9gd6lPhyOssw=
X-Received: by 2002:a05:6000:144d:b0:4ef:69d9:46b5 with SMTP id ffacd0b85a97d-4effbcba456mr6046445f8f.18.1797975063290;
        Tue, 22 Dec 2026 13:31:03 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm21526312f8f.58.2026.12.22.13.31.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:31:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 21:31:00 +0000
Message-Id: <DNRKYRZNTI68.IAQUFTSOUNUQ@linaro.org>
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>, "Thomas
 Turner" <tturner@lineageos.org>
Cc: <linux-arm-kernel@lists.infradead.org>,
 <linux-samsung-soc@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Sam Protsenko" <joe.skb7@gmail.com>,
 "Krzysztof Kozlowski" <krzk@kernel.org>, "Sylwester Nawrocki"
 <s.nawrocki@samsung.com>, "Chanwoo Choi" <cw00.choi@samsung.com>, "Peter
 Griffin" <peter.griffin@linaro.org>, "Alim Akhtar"
 <alim.akhtar@samsung.com>, "Stephen Boyd" <sboyd@kernel.org>, "Brian
 Masney" <bmasney+clk@redhat.com>, "Jerome Brunet"
 <jbrunet+clk@baylibre.com>
Subject: Re: [PATCH] clk: samsung: exynos850: keep APM RTC PCLK always on
X-Mailer: aerc 0.21.0
References: <20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com>
 <DNL8NDTLARJN.2DZ1YYGP5MCD6@linaro.org>
 <20261216200820.3705962-2-tadilhusrev@gmail.com>
In-Reply-To: <20261216200820.3705962-2-tadilhusrev@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_133105_727207_8CBA202C 
X-CRM114-Status: GOOD (  22.25  )
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,NEW_PRODUCTS,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(adding Thomas to "To" list)

On Wed Dec 16, 2026 at 8:08 PM GMT, Adil H=C3=BCsrev Tepe wrote:
> Hi Alexey,
>
> On Tue, 15 Dec 2026 10:35:54 +0000, Alexey Klimov wrote:
>> Well, I don't see any data that confirms that APM is Cortex-M based.
>> It looks like Cortex-M though.
>
> Agreed -- I don't have a documentary source for the core type either, jus=
t
> the look of the firmware. I'll drop the specific claim and call it "the A=
PM
> microcontroller" in v2 so the comment doesn't assert something I can't ba=
ck
> up.
>
>> How to reproduce this?
>> Or did you manage to pull ACPM logs somehow?
>
> It's deterministic on the XCover5 (SM-G525F):
>
>   - Leave gout_rtc_pclk gated (the stock state once rtc-s3c has probed an=
d
>     disabled its unused pclk). Then power up any of the APM's coprocessor
>     peers -- WLBT (easiest: bring up the Wi-Fi stack), GNSS, CP or CHUB -=
-
>     and the whole SoC warm-resets about a second later, every time.
>   - With gout_rtc_pclk marked CLK_IS_CRITICAL (this patch) it's gone: the
>     coprocessors power up and stay up, and the 1 s reset never happens.

Nice findings. I am too far to bringup smth from that list now on
WinLink board but I think Thomas already was playing with Wifi on A21s.

Thomas, have you observed/reproduced this? (there is also v2 of this
patch on the list)

> I couldn't get the APM to emit a log over any channel, so for the "why" I
> traced it statically in the ACPM firmware image instead. The routine the =
APM
> runs for a coprocessor MIF/power-grant request does an APB read of the RT=
C
> CURTICCNT register before it issues the PMU grant. With gout_rtc_pclk gat=
ed
> that APB access has no clock and never completes; the APM spins there wit=
h no
> fault reported and its watchdog warm-resets the SoC ~1 s later -- which l=
ines
> up exactly with the behaviour above. (That 1 s reset is in fact what I'd
> first misread as a coprocessor-side fault.)
>
> I'm happy to share the exact image offset / the register access off-list =
if
> that's useful for confirmation, or to fold a trimmed version of the above
> into the commit message for v2.

Yes, that would be interesting and useful.

Best regards,
Alexey

