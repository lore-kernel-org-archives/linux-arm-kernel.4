Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AA0606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 19:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B5QFZsLz;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dmxFJ5ER
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FJsaVIJe9kpj5on3BC6yq9FAoMKVVzmdBZZt3w/wwdQ=; b=B5QFZsLzQMuLwm
	ykdI8gKdPByQMxO8radcRF8iP0Aj0k8iHrGCaKjXtFqzGcUsuYEKwq8cgyihVum2bONNwc9XO93+C
	z4I4vcKsm0tTUnDu4vbAZzZzZOdasqg+SnDta308UbQJBvWgicnXLu6o7qkGZQQ27Gs4p58BSuBBK
	i8fxPM1DUqv3yiPthlGLXwapgW/JELGcRgqLYncwV2tLCKAn8/TZmzixeA/WfGR5cVsLnb83jZO8A
	GxKfrSk5pzF0/VlGtfLldz7FNLyIOZZ5cF5OM3UDXtbO8Gndm+USWCzwY3RNobo9hJtxgvYkbdhRF
	43hPSMYK1M5SweoxXELw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizL8-00000006Hwn-1tpB;
	Wed, 30 Dec 2026 19:28:02 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizL5-00000006Hva-3gEh
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 19:28:01 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so4854312f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 11:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798658878; x=1799263678; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FJsaVIJe9kpj5on3BC6yq9FAoMKVVzmdBZZt3w/wwdQ=;
        b=dmxFJ5EReMQsXEiucLOIyUgjT+LRmgdc0Kig+9pivE345Bwf7DAgxPQ/cvW//M2vMF
         VTumT9v4yyRCrHx6haMmZ2tDZxiKom9rZcIkU4qVs81evt/nRts/EaotNhnI+41/+zjG
         nZsqak0A7VMHivAm65uqhQ78h+Eu5Z9+r8xo+v8AhaA78DMtQLyUtCKLaDKanpDsi9oE
         d9plOe40D5orWKGLtedGxBwwi5Dq6YeNoi3E01DP76YAam+USFoOtT3DFwIAXfFz/obH
         Sza9rv56/YQ0gpyuLRskklOSyy0J7Cc3Vp7/xliZ0FYLxkPbq7+PgHc+Avp4djf/uNdz
         VrdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658878; x=1799263678;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJsaVIJe9kpj5on3BC6yq9FAoMKVVzmdBZZt3w/wwdQ=;
        b=ZiAvy2BRPgBJ/EPCmI1USmucNY1GSxjXJZnZL3pzLUDZXEUeFYACu9AkkPASx17v/y
         9AwAvRFUuzMDzzhFpqMAjSc49gAlN/4XiWmynl+Yv1iMldy2ndUE8xQ0TolMgdW7zbj5
         2Z8oPNK9hMefCKGtX1cBdCw26W1yB/XRbBjKu0QRloFi1Xiw9B/Ai0uUu/NWV6L1Sy5R
         4zwbAXfCo8qCHCBGMPXI3Iw+Uc2f1S99OzsX9VZIpw5CnbleUfAB0/qq+gWlf6Rc/o7q
         xRSkO4wWHO1sXeeXJdQXA9pIedK1eRVC8/VKQaL2ucUc5iPfBjh8WafqK3sqyOM4O3gV
         I8QQ==
X-Forwarded-Encrypted: i=1; AL+hErFRsKS/SWInb+i8LAiLxWxfySwuabEEhZKQeeOOqgqQoU9dnx8Ao5AuQ6UbLYNfWnVwW/6Yw+UuAcZQPl32oDMZ@lists.infradead.org
X-Gm-Message-State: AB4q+uG0+Ryoh3eLQc72AZy72mNT2gNqgjB/pKHSzSdC51ZDRw7nNWqy
	Pcn+hXV4JRKOZhpnGVx9E7W2ELU+Yq5Csk6HgAgDMjFAB8mOv+ruoBTj9W+HF+A2p4o=
X-Gm-Gg: AZFdTZfl2Yqblkpg0D4hrTft5F3EfLh0mrjegJEC0qpLlSnW6b17FZmvfAH34gDalWI
	/Q+1oAOsgeK2nYg79kIclEVh1Lq22rIawj8edz5ApoDHNVfg3WXR/QcUHOgswAkYxtjmtTYwfkU
	3EAjf8RzVKCeM/h+92w0LSYJ7TPbr215UT5qeOactKyoILh0TZ9wHOewvfOVDvK09lDe7k1Ocwg
	7P8oE0Y8DAqdSegqVPZkbg/i6W3Xiu3kdezP6q8jx+EYyae8uIV5h4eL3LpvxRhJ29Y/tBb+lGr
	7ZJY3r1kgFg+u0Mi2oMlyxXPrqY0YKCvzQLH49yGuWE4Zf8/a6JcbM40CR6j5wFcxXNW++h9DEd
	RiJd2bhtzhJXB2wbF8Xp83NZZ+waARlYJNcFmDgf4aH/FD8RzEYDkRSykgYSzf+GgXHRR8Eyj52
	WtIh4281/mbT6u/yD6BOW+XTSuMF6nRdUuIVS5Msuxillr6Jem9XBN+md5Um0/1pzSYv0Q7a0/l
	EMx8Shabx2Tg8mBlzGJNkRCVRzQuXMkxYzB+TkqMsPIbA9Tvsd0DNd74bOCOO9FdsaylYfgrPm1
	a71fRtVR/tj+51iDXPYObVu1BplLifpW3JIb9ZMxSl/y2EihjDMb+FZ9t2R14DT+jKBKJmnMgO9
	Y4wJyJLkcZurFuMmk
X-Received: by 2002:a5d:5f51:0:b0:4b3:e5d7:215a with SMTP id ffacd0b85a97d-4f00dbfd874mr42982687f8f.24.1798658878276;
        Wed, 30 Dec 2026 11:27:58 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f169a5492csm20912066f8f.0.2026.12.30.11.27.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:27:57 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>,
 Mike Turquette <mturquette@linaro.org>, Michael
 Turquette <mturquette@baylibre.com>, Krzysztof Kozlowski <krzk@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf
 Hansson <ulfh@kernel.org>, Sergio Paracuellos
 <sergio.paracuellos@gmail.com>, Heiko Stuebner <heiko@sntech.de>, Neil
 Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, Stephen Boyd
 <sboyd@codeaurora.org>, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH 3/9] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
In-Reply-To: <875wwi4v6t.fsf@bootlin.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
 <875wwi4v6t.fsf@bootlin.com>
Date: Wed, 30 Dec 2026 20:27:56 +0100
Message-ID: <1ja4lmsh4z.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_112759_937410_424D0644 
X-CRM114-Status: GOOD (  16.77  )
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 24 Dec 2026 at 15:20, Miquel Raynal <miquel.raynal@bootlin.com> wrot=
e:

> On 18/12/2026 at 20:05:09 +01, Jerome Brunet <jbrunet@baylibre.com> wrote:
>
>> clk_change_rate() has its own copy of the parent switch sequence of
>> __clk_set_parent(). This copy has no error handling. If the hardware
>> refuses the switch, the framework continues as if the clock has the new
>> parent.
>>
>> Use __clk_set_parent() in clk_change_rate(). When the clock has
>> set_rate_and_parent(), __clk_set_parent() can now program the rate
>> together with the parent.
>>
>> If the hardware refuses the switch, the clock tree now keeps the old
>> parent, as the hardware does. clk_change_rate() still does not report
>> the error.
>>
>> Fixes: 3fa2252b7a78 ("clk: Add set_rate_and_parent() op")
>> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
>
> Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
>
> I don't know if you intend to prevent these fixes to be backported or
> not? If that's the case I would recommend to explicitly tell it with a
>  Cc: stable-no-autosel tag (I don't remember the exact line for
>  that). If you however do intend to see them backported, an explicit tag
>  might be relevant.

Good point. I don't intend to have this one backported, nor most of the
others. They are behavior changes for things that does not seem to have
bothered too many people so far.=20

>
> Cheers,
> Miqu=C3=A8l
>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

--=20
Jerome

