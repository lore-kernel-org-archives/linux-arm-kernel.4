Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFE4606A336
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s+MITFMD;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MkpPyLhp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=; b=s+MITFMDc69DSB57ttl2tzo5/C
	NWw2d9F2PHMN6IZ67a1IzMmOuoGnBm+Aj7++ySSvMuDBtTYvWDJtdYTSjRPJ7TaNG8Rvldc7XBsNp
	VXEhzPLxs1Q23KId9zo9J8IVlOA87gm7r1M6itEGCKRM15QEd/YCKy8Ev+00fb6Q4+sJUcFnZahIS
	3QPmCXvGu0hDsO55SXXpUfsocTmTZSoHMQlN4zKaFnKnoozYBLqlS7npWhGwEYXad6dQnel3kCpyk
	qmkECZKsPwucyuLwf2i4wgvda5FWZjTE5z2aiHp/Jol1ltPDC4qXeILUrSGchZSFreIZe4Y63X+1k
	FnNYMTwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKMS-00000000flY-25bs;
	Thu, 17 Dec 2026 22:54:08 +0000
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKMO-00000000fkr-30eb
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:54:07 +0000
Received: by mail-ed1-x532.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so1809431a12.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:54:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548042; cv=none;
        d=google.com; s=arc-20260327;
        b=JmgFaXB/b7jdL4iO9W24WoH5ysS3DepiDguzDCvly1hrdjDILRW0dls9ygwHr/umRs
         CbWN4TsBC5yIFr9GYCtgDwQoPFh6soiz+il8Z/4YSF3OSVfwaYV3yWH5Hf+NPef67XB8
         4mZqOrXZQVA4qKWV7/1Ix8tNv9mtZOhEAlUytN9Te7rXTQPX+MBo37tMFjivMdysUTJL
         gHYmfjDvcebA61RwYsfRBMXr+JBaJG0QymL6Hjyf0YuwKHIEKB+rEJmSbfGRhiRu0dDj
         ZVlgQudhDrXJFLjTEdM+dGo51I0Imrkfal0M5YT+8ivMGfN67FdkNZFWUdvMoNvY4EO0
         1Raw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        fh=M8i2Xq86FjEMgBiGmBahsV3qF1aE+mzfhYuNL0yKVYY=;
        b=Ykq9HLjI8Ik8U1wKCaAhiGmMHqhkiz4L96+oC4o5Ah12xTSfBaNgO8WY1UckbAGwB4
         k9QsxFrU0VSganFf2exo8Aju6+5C8YaKZIsnR9BvhpTUUvzR4NBkkYzIS4S1xA5QvLhL
         tcC6tfjdYkF5mOPYc8kVfVKUFNgWq3oHm3zLI+dFIyMcKtKlkjSk80kVl3a+rF3H6DC8
         sfDGRj0fR5cFLmmfrSTrDgGpWv6GDg8TG/T6gML9wrgp/dDxoCqOuCyD3QFPzgoWd8PB
         VLjJJrZqNu5kDZU82F2ngDKhIYuF1VWABc8UaZLjTgwO3s3aP53X3Qq9O4NAtoJGYOOy
         vnyg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797548042; x=1798152842; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        b=MkpPyLhpgjISvWnVPNXDr+tdUjZghAYcY4W57bX0DgEvNa/7MsMpQPc23odeSIenVZ
         EQJMm4CKIqjxIghb2aQsflZxWR30cdISo2xZOJ2Nl7c7wy6EwGIZDSDAv2GsTs6VS03M
         4R/H5SgHbqH1W51uKDBITit3rr8cbZMS6+UqE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548042; x=1798152842;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        b=nW8GLlOl6diStmEIylfTpoeRVjCkjNZHKb77iQj6J7SYlAvmBhuw9ouHOvKBgg7pz7
         k1Ddnd3tiIp16QNfe3SuaSiMeoFqJ8gNo3F+GTflU8T0l7oqd6l+Jr9KFr/NmKzAUY1/
         bMV+QK22iVzEQKqJp/q5+vjEUh08czG8PeZ1F70uftMxkU3Rb1LZF3wetN1o4XChLcKh
         szg1PhJqRyHNANW5CiEPwGlAmIouB6y+13+riBogD0I7NwA7gF/j4ZBQyIdzrHWE6r7M
         RtQf+oYeeu/fVO7A6WXfafVdlkz8AWulRbDb3OV+Q0ocf/5RL/BuxpOUYc8K2zKdH0/j
         iNZA==
X-Forwarded-Encrypted: i=1; AL+hErHPkr04kwm+I3s2+BPVUOqA98x5hPo7qyaDB6zykWmaWkWu8zrRf/4k1baSOO6/t3w0Puvxg1HMJXSJ0FAsajKE@lists.infradead.org
X-Gm-Message-State: AB4q+uHx2q7Rp7gOAqbd3vHNGD4Vh8t5pJvHv/d1TAmr4K8o7nNyAQ/3
	1iM4tgQe3bUsMwlDF82DH1g/KcQBedgqpESy6rMePuabruQJRKspopQK9r0QXPhG1+KCV+VHeUR
	+MHC6BQT8gUhukeHoIWKExy7MNAppnxAt6F7ayE15
X-Gm-Gg: AZFdTZcZW1YxvaapHD5UOFNm6NBO1CZwQrofgOt6F1J10GZ+hHxa0/6S2f1DCfpXkEb
	OOKb0V3aLS12O2Dx5b/Lh22u9/6WiOPFikOD66/Kd+vtsapov0M2SygmR0xVDxxTFfi48Rt1T2J
	U+TaIUFOPaHtYgfZLyWxNWZn6pJDn72dVC31E7PU2BprWV1zJK4c9hiB9KNAfsrUtw4FHD5sRcD
	uFb/sYshRpbJsEGZuowAHb6V1EW0aMYUUKSztSbjzBlQQPmomfEhFrvh7ZtCi57DP/I8ksH0X11
	vwwmWkfNmWiZAJ7CphaVjqYHxWLCO3gUh7GRto3y34OkHamb5P8ckSfS36WgacCNlmGEHq16NOj
	Ai8K14/taQRzPDN9ooOpeldT5wWwOZTHBxEFd0mC7wOtTr01DP5r7t31DutIErPeNK+7JJv3fSZ
	7i1gT0MYsoq5iOs/NY
X-Received: by 2002:a05:6402:5d3:b0:6c8:6d97:e61a with SMTP id
 4fb4d7f45d1cf-6cb35865dc3mr1940942a12.8.1797548042178; Thu, 17 Dec 2026
 14:54:02 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 17:54:00 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:23 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.3.I4a691041bb6d31e5ab2fde8cd4139ca72ee72c5b@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.3.I4a691041bb6d31e5ab2fde8cd4139ca72ee72c5b@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 17:54:00 -0500
X-Gm-Features: Aa3M54rsxst6spubQHi0zkA_Ha-CfT9SmtXXzZI__pBEVzQEfAswRG5sNYCPRpc
Message-ID: <CAFLszTjL_RkAgyWjn0MuCkpERKsz4r_UCwh82aQ4x2WOpMbLmQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 3/5] kbuild: fit: Add opt-in FIT_FACTOR_DTBS
 support using fdtfactor
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Alice Ryhl <aliceryhl@google.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Poimboeuf <jpoimboe@kernel.org>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Manuel Ebner <manuelebnerli@mailbox.org>, Marco Elver <elver@google.com>, 
	Mark Rutland <mark.rutland@arm.com>, Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>, Rong Xu <xur@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org, 
	workflows@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_145404_817473_030A3056 
X-CRM114-Status: GOOD (  18.62  )
X-Spam-Score: -3.1 (---)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> kbuild: fit: Add opt-in FIT_FACTOR_DTBS support using fdtfactor
>
> When packaging many board DTBs from the same SoC family into a FIT
> image, full per-board `.dtb` blobs duplicate the vast majority of the
> SoC and board-family device tree across every FDT node in `/images`.
> Because each FDT blob in a FIT image is compressed independently,
> standard per-node compression cannot deduplicate those repeated common
> nodes across boards. Factoring the common nodes into a shared base DTB
> and small per-board `.dtbo` overlays yields substantial space savings
> (for example, reducing the 47 LZ4-compressed `sc7180-trogdor` DTBs from
> 1.71 MB to 213 KB, an 87.5% reduction). In addition, some bootloaders
> (such as the Pixel 10 bootloader) specifically require a shared base DTB
> plus per-board `.dtbo` overlays rather than monolithic per-board DTBs.
>
> Add opt-in support for factoring the DTBs inside a compiled FIT image
> into shared base DTBs and per-board overlays using `fdtfactor` (from the
> upstream `dtc` project [1]) when `FIT_FACTOR_DTBS=1` is passed to make:
>
> - When `FIT_FACTOR_DTBS` is set, pass `-@ -L` to `dtc` for the DTBs
>   included in the FIT image so they retain `/__symbols__` and
>   `/__local_fixups__` metadata needed for factoring.
> - Run `$(FDTFACTOR) $(FDTFACTOR_ARGS) -F $@` (with `FDTFACTOR_ARGS`
>   defaulting to `--strip-local-fixups`) at the end of `cmd_fit` when
>   `FIT_FACTOR_DTBS` is set. `fdtfactor` transparently handles both
>   uncompressed and compressed (e.g. `gzip`, `lz4`, `xz`) FDT image nodes
>   inside the FIT.
>
> Because `fdtfactor` is a Python tool that depends on `pylibfdt` (similar
> to `scripts/make_fit.py` itself) and Kbuild does not build `pylibfdt`
> from `scripts/dtc/`, `fdtfactor` (along with a matching `pylibfdt`) is
> an optional external host dependency documented in
> `Documentation/process/changes.rst` and
> `Documentation/kbuild/kbuild.rst`.
>
> [1] https://lore.kernel.org/r/20261101220224.1436242-1-dianders@chromium.org
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  Documentation/kbuild/kbuild.rst   | 14 ++++++++++++++
>  Documentation/process/changes.rst | 10 ++++++++++
>  arch/arm64/Makefile               |  2 +-
>  scripts/Makefile.dtbs             |  8 ++++++++
>  scripts/Makefile.lib              |  7 ++++++-
>  5 files changed, 39 insertions(+), 2 deletions(-)

Reviewed-by: Simon Glass <sjg@chromium.org>

