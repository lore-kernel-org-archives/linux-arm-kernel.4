Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40462606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 20:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4nhraFd9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z50Ir9zR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+4FZC/Hi6Bym0g/roDZzK9d7c3NriOHr2slyZ6Wjz4Y=; b=4nhraFd9aSCsLB3mbEhZWw8ANA
	fKK5peg0yfEPU7VkYPDGXBoafStQBnznUgCLbru14JSuqp+0O2EVluusjC7m4AKfyKoGOtSkwN9Gm
	ZIAkdCijDiLvl+/UFLp0fRFswtsB80pi5P+jKeHyS6J8xyHnaGL6vu/pJWmi4zajRWzcUWqfnqtzV
	o+39n0WW8bJsJWeiPe/qPjR1K1XKpSfF58O4KeMwGvl6vqXiUVxwbJa9SZ9bdtoKFzACv63PYTIJJ
	88dY6unUeMNmvnde/tvr5FJdJd+rn9UyW22jpJ0j5pI5lGTFHKGlP2O8VaP+ejxftK4+dVI4qlIeC
	Ts4tStww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZ5W-0000000BYQk-3O96;
	Tue, 15 Dec 2026 20:25:30 +0000
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZ5U-0000000BYQB-1dGj
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 20:25:29 +0000
Received: by mail-dl1-x122b.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1341207c88.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 12:25:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366327; x=1797971127; darn=lists.infradead.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+4FZC/Hi6Bym0g/roDZzK9d7c3NriOHr2slyZ6Wjz4Y=;
        b=Z50Ir9zR7yCsg+Bdjv715UeSL9UFaGHeUSxkZcNVjTy9V+E0lAO4R9xjhUhyYgQ5gS
         fcWsCXrhm2kilyGJhiW2umRLejs08QZKJYD+jSuS7m2IB8DwiEeWQ9iibVLQ8jnbIJNX
         OavFeEm8eoDAKs6aoKyRSSVt7USv5/YyMhHgUtbZ4rpI3z4vdF4WyybKx9IA0uBpHO1t
         ISEI/siwoxdmRFAPOjqzdVhDOB2rIb3cMf8pCZG39d6DEmZ6FG6VEGnbucD1DUSTlUZ9
         zDNO+vFvOCy/t0ZbtBWWCUOPds4O3jsmkEmeu5TTsx+Y1Tp+7a+1zACiNVW6PhGeenEI
         EBzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366327; x=1797971127;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+4FZC/Hi6Bym0g/roDZzK9d7c3NriOHr2slyZ6Wjz4Y=;
        b=CTGDpkYQz9HWq8uveLmi3zfSemg46ei8AXIGj2YH8Ll+Gr3y+RgoEWS2ji/Sfc9/6H
         NAhsGy0tUta62QckMxya5WhLjmI+IrGYJq70Annx3TtEibOXxiG5Wo8GI3qU/Hm+qqUq
         K8ONW/nQjiZZeOKXsWwnNVBVSKH4+Jnu5tkRS62ZzvWaeVjMLkn8xr/W2qRj1AkKl+5J
         QVzYonJKskvoYvmFASIv/J5c3V4muq7JF9Ouom9t9IhjSMceKtOCi3P+IfRELw4P5cYq
         1ajWFu8YKRSsfNvd5h0g48TBqpgwZ2WTMskr8h5vKxDSbL0p7jc1wzSuD8RAZXkj2OpY
         b7+Q==
X-Gm-Message-State: AB4q+uHol5fjvg7xNk6HOmjKBWLU6/C6yjDMfqEZZ89chQp4XltmLRcl
	q9L2AJzQBFlNDtaofPZzvn1qmmfTSeYHW2/cZKjLcOzSORsMvLfU/lom
X-Gm-Gg: AZFdTZevkGaXHrdZjDgnesQi1WKS/kAXKB6Dz0Z5sb5ZV5woSgUYO/0Qt1RURhoWCyI
	FXomHttsjbhuE5/IEYdB7RfvwptqPTGprk/sW4w80FEnCUPPMxiBmDEWS3IIZMLeihPdpD9N2Oj
	i+gHBc/WggP2q98qiWCAF6CzF3+rrNE3etYuSrjLffeD7EKVF60iAA7V4E25dgg3UhyMjfzbyOD
	PtIdMcNuPGtnoQ8QN6dfwlZh2O2QzJXG3JLAQKRQIkS/+R4pUiEvj/kvDnEUUJTfbyEB9qR+2Ix
	4zpE5fi9FFmkd0Xjv/gf4zUoWWZPw/9O8glBOqQqOCjyhiUdxhaOslplwk86tl+MQfsnxgC1H35
	ZkY1w4SWWNa++qSV05v4aSmHvZoAbmhCTME9Vgoot4yM8g7DUf7PCOjEsFkLcbmT4C77e0r65xs
	EFN4pjtdXW68hr59nw7uat6mRmlH2JtlB2MVeXwPFot7p0HUeqkeVrS08X/cxwqdXcaEP9JxwHt
	9E/i5PVCuOsEOuReQCh8JASvi4jto+/ao16WrMgqSIhFN7ZZMwaEKascxHaoC9Hoba7w4jr2X4N
	yO3COQUgUS1/frhU5S9W558cMii6Akc193eGLxvLHOJwHhXbvElT4K0X/cYcgw==
X-Received: by 2002:a05:701a:ccd4:20b0:160:a80f:3ed2 with SMTP id a92af1059eb24-1b85bac923cmr563755c88.10.1797366326626;
        Tue, 15 Dec 2026 12:25:26 -0800 (PST)
Received: from strix.localnet ([197.250.59.173])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm6219684c88.1.2026.12.15.12.25.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:25:25 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, arnd@arndb.de, krzk@kernel.org,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 04/24] dt-bindings: clock: Add ZTE ZX279128S CRM clock bindings
Date: Tue, 15 Dec 2026 23:24:22 +0300
Message-ID: <nR8UNBfyRruUre-ObY-mkw@gmail.com>
In-Reply-To: <20261215160949.2137542-1-ghahramani.navid@gmail.com>
References: <20261014072109.1759502-1-ghahramani.navid@gmail.com>
 <20261215081450.828949-1-ghahramani.navid@gmail.com>
 <20261215160949.2137542-1-ghahramani.navid@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart9rtjqH6vS06SYJTZRHoNLg";
 micalg="pgp-sha256"; protocol="application/pgp-signature"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_122528_439158_FC978EAC 
X-CRM114-Status: GOOD (  24.33  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--nextPart9rtjqH6vS06SYJTZRHoNLg
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Date: Tue, 15 Dec 2026 23:24:22 +0300
Message-ID: <nR8UNBfyRruUre-ObY-mkw@gmail.com>
In-Reply-To: <20261215160949.2137542-1-ghahramani.navid@gmail.com>
MIME-Version: 1.0

Hi,

Am Dienstag, 15. Dezember 2026, 19:09:49 Ostafrikanische Zeit schrieb Navid 
Ghahremani:

> For v3 I have a small patch for the shared code in drivers/clk/zte. It
> adds a gate type for work clocks that names the register clock gate of
> the same device. The register clock stays on while the work clock is
> used, and when neither has a user any more, both bits are cleared in
> one write. I tested it on timer2: turning off the register clock first,
> which locked up the board before, worked 200 times in a row. Your
> zx297520v3 tables do not use it and their gates behave as before.

I think there is a nicer way: Use CLK_IGNORE_UNUSED or CLK_IS_CRITICAL for now 
and let a driver for the timer handle it later. Two questions / ideas first:

1) Is the timer running when you turn off pclk? If it is, it might try to 
raise an interrupt with pclk off, and that might cause the crash

2) Could another part of the board be using the timer? On zx297520v3 that 
would be some firmware running on the M0 or ZSP. On your board maybe the 
Ethernet hardware/firmware accesses the timer?

3) Does the proprietary timer potentially feed the cortex-a9-global-timer or 
cortex-a9-twd-timer? If you turn off that proprietary timer, does the Linux 
time still increase? I don't expect a cross-link between the proprietary and 
architected timer, but it is worth a check

So my proposal is this: Mark the pclks with CLK_IGNORE_UNUSED or 
CLK_IS_CRITICAL for now to prevent them from being turned off. Later, add a 
driver for the timer that consumes the clock and turns them off in the right 
order on probe and turns them on and off on timer start and stop. I suspect 
your watchdog(s) will need similar handling.

If however other devices have a similar wclk-then-pclk dependency, making the 
clk driver itself know about this restriction is certainly an option.

I am not aware of similar interactions on zx297520v3. There are some devices 
where register access will stall when pclk is off - e.g. if the sram clock is 
off, attempting to access the sram mmio region will cause the board to crash. 
But that's something the sram driver knows how to handle.

--nextPart9rtjqH6vS06SYJTZRHoNLg
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmshofYbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJED0TvMhUTxoi4QsP/iaVP7rmuClOy3TeUIPc
LBd72kjXCcdx4g8kL7kOx7mctoTYV4YMyL86g+YMd+OBMtKtV9QsXHQ77KqsGuJE
DItp4F31Ox6+eckTx0VzuikVPoGNAD4jaV00Xh5YmFiSZt0b172qjR2vUE8MPrJz
Y7niteeV+stBoaifia79+b3yZ52A836sLyzweN5cCQxnxL0lvwaLWgwJgSI0Wdcx
DtU505TyOmGtMvagxQhTZFY+epsYvpagYIsXE+uQy5hjHGwtiN9TI1TD4Fxs2YKC
MlBgS7Lw4YhBJk8pvFpjYqGU7YTpRjRnpzIHK17V/o+El/cimZxOIbEGtxl0mT2q
Rr6ZnhH22oDW34sxBUj9PLveDoApQ+ZHEnQm5X+xLisrwc72np6pClujWF3D/6Uy
D1ICYZAkfqzWUkxtiSGcECtWMroAO3kp1MXxpuIstHoj/vPd91TybHtLM/s/CZzj
BvGiCA2B6pq5gJTPkQoTMrtB3xVqZlD3WrYqkWgNIeTMM10dscTglSym4YTLf4NH
21/nRcdNNgcg2nh1aW8zTcZpqgtwGtKnHGu2sDJUscm2mN/6iL2PebqSP6p8fwdd
iHvtbGSvUT1M+2g5HYTwiMtNw17Bi5ljao+y9YbRlPRmQkqnDe/urACi8O22+zZz
9rtfiKXCAXxnGwfGOh+/eb1C
=S+Du
-----END PGP SIGNATURE-----

--nextPart9rtjqH6vS06SYJTZRHoNLg--




