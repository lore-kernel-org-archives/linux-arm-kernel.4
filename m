Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A23606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 03:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k8cmY34P;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XVdQC5Ez
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To
	:From:Subject:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bDXGKpKhaKiPit83rVQhH9n/2Q+cc1Z+/BzNht3ds5o=; b=k8cmY34P89PSEu
	qslqL22s60Cv4DuQlCibWbFPz5ucd2UB1t4yE7lqE5wBeOlME1xBqzXcDTBSspIJU/xcBC3koERjD
	as2FGxjz2vcjHMQVidxDLeFZHtN5iC7lZMnICbOab0+MiGYF+gmsB0CJRWiD3QfL/GbObEHbNENVB
	lso++hSKzyypvWIl+G+Fb2akqEsuwvgotzuaBUzRL18/Ruo7/VYsfdz4SwW90j/VJNfR4htZs1QCh
	jMTEN2FjM5qRaEgIVH1qrjHoP2XDIez6H1eMeyn86GjcrGDOGyyTt0BdQUITWrTcsxb5QGICEy5G5
	o4OLqa9b0rScy6SFkltQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhetV-00000000QFb-3hD8;
	Sun, 27 Dec 2026 03:26:01 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhetT-00000000QFD-0TQU
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 03:26:00 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4efce145bdbso2602463f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 19:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798341957; x=1798946757; darn=lists.infradead.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bDXGKpKhaKiPit83rVQhH9n/2Q+cc1Z+/BzNht3ds5o=;
        b=XVdQC5EzsLHYXkPW6xsFBOdRWYTVSR6DLbCyFubAWh9nVVHKxzm4kKl0w0Mfnqm8NL
         6+JdaSBOehb91z2l4f6cez9lCQKFXjcpYM+7MflKZJOc350/C6v09rPStHg3bSh4l9mT
         /0+rU4lx3WPjdC8R+5xj9R5NByGvchCkxGx9N2P1IocyT28uPQjT8ZLdxQPYVCetC9vS
         he02CBoVW+h0IVXqIw5nNi149A/iLWhLQDmNGozqvPzt5cvfMkHFkvpFPLzRhyvZ0j8P
         6PKPcPGfE/PdjvpN4oY9g+TB02dbJUUKQXrNXjNan0AkqcKIqrAi6S2fOapJ9pM/hfyI
         hhng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798341957; x=1798946757;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bDXGKpKhaKiPit83rVQhH9n/2Q+cc1Z+/BzNht3ds5o=;
        b=oKg8sHxthPcrKul+UH4gj1PH6FH5lK8dBjI+az7hjBWMx7dK+oUFT/bExVwfsqyqxv
         k3zOiIrzF3GBw8ZmqF+OoflVlOcCY1hzqGKM/TFsfpfet0GBNK9HOeg9PzrbQgcsf2R+
         SmQ+xh2gsqrH2sVzWOsaghCQNy3Qmf/PO5IV34bvxZYuVyMWwu2mhiz+asWnRLG9moB6
         92a+9pCr/oHL1UUjAAhjlq5iLZrAFxWfDxuJufk5qY24A1mjq0nAfyGHBemWvxMTPW9x
         789noVm2ldTOSpk3xhu+hhsKym6a4xeAc5CsvMVeCQePmivbfZ3CWq6aHFS0YJ45jYnR
         paXQ==
X-Gm-Message-State: AB4q+uG1J23NPSddLwBQC/sV7NvaJeIkqj9XvU4YeQdPLjF2Mb0sBcpG
	9WAkw6mBChXNhsZC4Ml9GhCCA3KL3A85CB6PEEbRyP5RirQSXPiV9G+Tv6aMP3w+v6k=
X-Gm-Gg: AZFdTZeALQcPI7iWNql3oFsYGra1ezPeYsCb7MZ+YgZJiYi0rzNb1Hw4gdtwC2099TL
	aKMB54HPJ9ZpsQNjWoOkEWkxjbwU3z1zcWprk/8vhkN4gUDFe4atRW1tYEJKXTJoqh4p/Zf5MRu
	WPf6Ne7r5ixzlDAU/SJ2OsKyMs0UOaKLWfMrNstiySWOGejB2PGKzu4tNaPbtPpI5F/KxfQ/3hO
	EvZnetq7+iXBjYZ72h5kbL8v/+5C8RSq8GREwwmPd3WeVXrVMpnADQUIj1wkoOoP001ynihYX9W
	ho8S6R6YNMrvsYSG2zpehYYfY7CPKU7jTm0CtRggedSMYo19JwRGTfa+EcuDv0/lUIWgWwyDlFp
	fUyKB3xVcidzXK987RdZ72lmHvdKIamopqh9HzL5qPR7LLE+kgWtXgBbATlVJn+99VnJLA/jXQ4
	DuMcnchF53O19GyZejExR4nXtqwfrBUM0VXSB36jmxtgO6fXqkRvNgkFC4ApjsbH6DrwwOOh1YR
	yxN8gFrE6GqzLZmJ5+3b/OzwgWRcUUGHAeAWLVw0nkqkiuoh+V7D5eR24XDXUpcYj4q8yCVku7Q
	pMa/9w2YCb8N1lZNUwAUEAgEKteSw7hGScYWXWNvtFDJSZIRwQjVpEwqqREHTOxLRe0BGvAmfVG
	GHkUmvFD2AWz7a31BW6ojUkpmo9tHAa3gx1DbxKiYHyiwTRBU3vEaG8v8zYxiaMg8DUpqbjJpBL
	PPqWnWHgo0RyDIAf7YVXjXS3q0CzzfdEvoxhhr6aedOhjjJVLlLBBjh842l8d7Xl8Ju+8GO4mhB
	m3je75ZGPDO4SPMcKcfwZ6VkNjTSgGJ7+Of5zBGk/Lq/w==
X-Received: by 2002:a5d:5d87:0:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4f00dc04243mr27766737f8f.37.1798341956209;
        Sat, 26 Dec 2026 19:25:56 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm43983257f8f.37.2026.12.26.19.25.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 19:25:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 27 Dec 2026 03:25:53 +0000
Message-Id: <DNV70OBKD5MR.3RJ0WZEGCM98Y@linaro.org>
Subject: Re: [PATCH v3] clk: samsung: exynos850: keep APM RTC PCLK always on
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>, "Sam
 Protsenko" <joe.skb7@gmail.com>, "Krzysztof Kozlowski" <krzk@kernel.org>,
 "Sylwester Nawrocki" <s.nawrocki@samsung.com>, "Chanwoo Choi"
 <cw00.choi@samsung.com>, "Peter Griffin" <peter.griffin@linaro.org>, "Alim
 Akhtar" <alim.akhtar@samsung.com>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>, "Jerome Brunet"
 <jbrunet+clk@baylibre.com>
Cc: <linux-arm-kernel@lists.infradead.org>,
 <linux-samsung-soc@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.21.0
References: <20261224-clk-exynos850-rtc-pclk-v3-1-3100b968f26c@gmail.com>
In-Reply-To: <20261224-clk-exynos850-rtc-pclk-v3-1-3100b968f26c@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_192559_184828_2D7062AC 
X-CRM114-Status: GOOD (  14.52  )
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 24, 2026 at 1:17 PM GMT, Adil H=C3=BCsrev Tepe wrote:
> gout_rtc_pclk has a consumer the kernel cannot see: the APM (ACPM)
> firmware. In the handler it runs for a coprocessor MIF/power request --
> i.e. whenever WLBT, GNSS, CP or CHUB powers up -- the APM reads the RTC
> tick counter (RTC CURTICCNT) over APB before it issues the PMU grant.
> (The APM emits no log over any channel, so this was found by tracing the
> firmware image statically, not from a device-side report.)
>
> The s3c-rtc driver gates gout_rtc_pclk after probe. With the gate off
> that APB read never completes, the APM microcontroller stalls with no
> fault reported, and the SoC warm-resets roughly one second after any
> coprocessor power-up -- deterministically.
>
> Mark the clock CLK_IS_CRITICAL, as is already done for the APM I3C PCLK
> and the APM PMU ALIVE PCLK; holding the gate on removes the reset.
>
> Fixes: 579839a918d7 ("clk: samsung: exynos850: Implement CMU_APM domain")
> Signed-off-by: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>

Thank for getting to the real cause of these issues. I was seeing this
problem when I started to play with Abox (audio driver) and without
this change after ABOX initialisation the ACPM dies with timeouts.

If this patch will be merged like this then:
Reviewed-and-tested-by: Alexey Klimov <alexey.klimov@linaro.org>

I see that there is a discussion that it should be claimed by APM/ACPM
device.

Best regards,
Alexey

