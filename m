Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65872606A339
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dLSfH9h6;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UsvVJ3c9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uJbAuAU2q5gE3IyNvCwdjdxC2m5tvA0UOT3VKa7vGpk=; b=dLSfH9h6kRU1UW
	wshyViA3N5nf5P07KpvYl0l09sjXJ27uTIA4LG6h2UUM+dcPStuRaOZ5gWnEcku1LF4S9s5kOIu1O
	T0FeiGS7+fHxR2Pg28E6kebKaHPBXNVYKXNN9t04RPcujIY7ecQzDxh1WrxbWRP6FjE7r5Dcy+lAY
	mfaoOrc7emUjikxtnQUqNer9G5lTqv58rdGPcqxv+h/utId6T4pOW30GgsJGaGtk1b8evQOGgC6E6
	xq4+yWXlkSJ/BTOtA86cmrzMy6u++ibt0NRhl88H/hbTc0cp4ixm7Klv41puIOYXrGBAi0vg8ozMv
	/dLOyYMVeOGXcXyPyGSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawMh-00000009G5V-1Zyb;
	Tue, 08 Dec 2026 14:40:23 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawMX-00000009G4N-2ep3
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:40:15 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4aa5833c263so3338614f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 06:40:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796740810; x=1797345610; darn=lists.infradead.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uJbAuAU2q5gE3IyNvCwdjdxC2m5tvA0UOT3VKa7vGpk=;
        b=UsvVJ3c9Cbn/Wg9+Yc0Bwfv6rvuS2IHhXYUueTiUknO0dSsvLN9NLb4Innz1pCcL73
         DQsvP1j2mU86PNyf8H4UyHMoWZP11eHI/1eQ/yxF8MSEN4cs76BFNB5Es0PPnQn1uyZH
         AavK2VgtgKYz/ic5HAMrLurIucEfk7rAAlQqGD+r9+Mml12gvQkpDFoiiNTF8VJAEY+l
         jWvdUUgBuN1Lk4dqaPaUN40oEgyWYr2+tqDNPB8/HEkM7mXyrW3PI7p+09xxnQ+g6yaX
         HaW3ov3lt6TuEFK/fqo7GY4q4m9Y8yQWroDNmrTy8iEiljAP5j9jY6hi6Zg7IDGZuxT1
         8fvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740810; x=1797345610;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJbAuAU2q5gE3IyNvCwdjdxC2m5tvA0UOT3VKa7vGpk=;
        b=qngZqJynY3FVwIgBcK0aI+0dSEF/LmKJ2kPvLN2DFYY9HegrueNp/4YkThv1Dcyjmf
         NgzHlA3Cqw4/z1rq6RuiKFBKhyfstEyboIH+1Q31xrNK2xhLlHlMR8TTmm1gH02f3YVG
         U1C8I9+xoYySj2vgH6ZwkEuf+ZidM+9O4xvF5GjqeE8q9hGU6jobns9bb/gZlbIsCpaR
         o721prYLlNMA37cYb/U+O4fWWLQg7w2wvsraZyBdXUmsQO9Akoeeubb61ts2zRDC+5aI
         wKdqW0KKv2l2dOswAJVybOem03pmPFksBGKXr610fpNSySmwRCE4/HouJQCkbUaTq7o5
         n48Q==
X-Forwarded-Encrypted: i=1; AL+hErHhRzj5WRtigBC6dbxX6oAVRBGseW0Pi3O4SDUspQLFbwXngze13RBmqKbyiU9IFkd0LGFJVlhowyjEfdsnt1Bc@lists.infradead.org
X-Gm-Message-State: AB4q+uEVISoW32rNnx/SDIPiE5uQXTXz4epuEXG3Fbz6gspMdlojcAjq
	i4kY7XCMAzRVD6srg4Z3+aCX+FOafYVhYmAAuEhZj9ehKZEATlA/8x1h/TSsWyk+cTg=
X-Gm-Gg: AZFdTZdreIBqnxkW2Oo+iRS0AldL9imRZQ/67SHWV1NO4YSqdRgRo2n7fgOYO1lcj90
	SDO2+4H3pCfGLDgU3IIPHZR39aFuwAnxkiuKbbLgni+dX6XHjeGvX2F2CZiZgNcAeWtpzwWIOqA
	q3xFgv5yCa8mrXLr7dezwMuJQtPiUvex6IC4bOCk9HSBu4jAGExO4+alx3bGKfS7f5xjulHF0yN
	ZNjQj2E8nH+echp7JaTKCYfbw+unjgtVHXWkAJh5xC6F2QR77TO4D7tiuH/jcl+k5V7BtAPgRoY
	aeL9dr/buRTBD0bCrbhBb0r5v40lxMOJPXZf1/aHYizclZlEy+OZThihL1dXFYY0tXJGzXSJ7Fw
	jYkKuAWXAZblpdh9huHDVoh+0H8Ga9aVVOe5DLRgCE6yUeKkjEIcgCBN1jXqDA57GZmGwqmVmwl
	vWCO15ExKtTAF56Id9FPVOEMJv+hsNk+gGK0Y/e5aLKqZz6VHQOZFK2H+wWgupTsR2lp9w3CMcW
	VHQ7tNThIXKCkPq14qvshjEW1c6KnSmSnJWpIws3vWqSgwzZ/LkRZe5DclGUv40YH9Ai4MdZ2KO
	Lvqya/cfEuzvBGLg6Gh72hTe4lJHattje2fnq5/0QoOFQNGU8mfZhfWYw5d14vKpPKWNYwwARKN
	jUZwF8g0xPwQGWsSMlTO9CkzIWJuOecN2dslWYigUWQYar5BPYWeszpUgrAF2yEwwhnvEyKTROP
	LqKytc
X-Received: by 2002:a05:6000:2b94:b0:4a6:a704:4b72 with SMTP id ffacd0b85a97d-4d1eb03039emr17267495f8f.35.1796740809578;
        Tue, 08 Dec 2026 06:40:09 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm32681115f8f.51.2026.12.08.06.40.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:40:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 14:40:08 +0000
Message-Id: <DNFFGKACNXMY.1WNINM6YF719M@linaro.org>
Cc: "Tudor Ambarus" <tudor.ambarus@linaro.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Krzysztof Kozlowski" <krzk@kernel.org>,
 "Alim Akhtar" <alim.akhtar@samsung.com>, "Peter Griffin"
 <peter.griffin@linaro.org>, "Sylwester Nawrocki" <s.nawrocki@samsung.com>,
 "Chanwoo Choi" <cw00.choi@samsung.com>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>, "Jerome Brunet"
 <jbrunet+clk@baylibre.com>, <linux-samsung-soc@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: firmware: google,gs101-acpm-ipc:
 document Exynos850 compatible
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: "Sam Protsenko" <semen.protsenko@linaro.org>, "Sam Protsenko"
 <joe.skb7@gmail.com>
X-Mailer: aerc 0.21.0
References: <20260929-exynos850-acpm-firmware-support-v3-0-473a69fc8a3d@linaro.org> <20260929-exynos850-acpm-firmware-support-v3-1-473a69fc8a3d@linaro.org> <CAPLW+4m57BbhsuVaJb382af6b9Ek-raHoftEO9m8z62Z=DEzkQ@mail.gmail.com> <CAPLW+4=gpnHSSdZ1SWaYz4L_U12vo-OTwUvEYCt=SOSexJw+Gg@mail.gmail.com>
In-Reply-To: <CAPLW+4=gpnHSSdZ1SWaYz4L_U12vo-OTwUvEYCt=SOSexJw+Gg@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_064013_911286_06F7AEA3 
X-CRM114-Status: GOOD (  22.61  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(adding Sam <joe.skb7@gmail.com> to c/c)

On Wed Oct 7, 2026 at 1:27 AM BST, Sam Protsenko wrote:
> On Tue, Oct 6, 2026 at 6:47=E2=80=AFPM Sam Protsenko <semen.protsenko@lin=
aro.org> wrote:
>>
>> On Mon, Sep 28, 2026 at 9:11=E2=80=AFPM Alexey Klimov <alexey.klimov@lin=
aro.org> wrote:
>> >
>> > The Exynos850 SoC incorporates an APM co-processor. Communication with=
 this
>> > hardware block is done using the ACPM protocol, which handles IPC mess=
ages
>> > for clocks, power, thermal management and PMIC control. In this
>> > architecture, the ACPM firmware running on the APM acts as the central
>> > supervisor or arbiter for shared system resources, handling requests f=
rom
>> > clients or agents such as an OSPM. In this design, the OSPM is one of
>> > several clients or agents communicating with APM.
>> >
>> > Dedicated compatible string is required for the Exynos850 because
>> > its firmware utilizes a different initialisation data base offset
>> > (0x7000) compared to the existing GS101 implementation (0xa000).
>> >
>> > Additionally, the ACPM firmware implementation on Exynos850 does not c=
over
>> > all clock management operations (such as clock rate reads over ACPM IP=
C).
>> > To allow the OSPM to resolve rates for these ACPM clock IDs or sometim=
es
>> > called domains, add 'clocks' and 'clock-names' properties to reference=
 the
>> > underlying physical clocks.
>> >
>> > Add the "samsung,exynos850-acpm-ipc" compatible string, binding define=
s for
>> > Exynos850 ACPM clock IDs, clock property constraints, and disallow GS1=
01-
>> > specific PMIC child nodes for Exynos850.
>> >
>> > Signed-off-by: Alexey Klimov <alexey.klimov@linaro.org>
>> > ---
>>
>> Reviewed-by: Sam Protsenko <semen.protsenko@linaro.org>
>>
> By the way, we discussed earlier the reason for ACPM clocks:
>
>     "PMIC might be controlled by different masters (cores), e.g. when
> Linux is asleep and doesn't control PMIC via CPU, audio co-processor
> can still be up playing audio, thus it needs to control PMIC via ACPM,
> which in turn means some clocks have to be controlled over ACPM, so
> that power supervisor (APM) can decide how to handle/arbiter those
> requests from different IP-cores."
>
> FWIW, I think it may be valuable to have this explanation added either
> in the bindings doc or in the commit message. Otherwise one might
> question why this whole ACPM thing is needed at all, as we already can
> control those clocks via the regular clock driver. It's just a
> thought, and can be done in a separate patch later.

Thanks. Yes, totally agree that it is worth mentioning.
I'll update it then.

Best regards,
Alexey

