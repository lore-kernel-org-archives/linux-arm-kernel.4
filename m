Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0171606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vq7lF4MD;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=B7WyW9+r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=; b=vq7lF4MDt0jmZwg93I/RtIenoc
	qCBLrJiRUoDnQQXrZL3mDudhRmr5MEqFgsbfTVSOLD22UrwwwMXDeoIsCkaohQj/EC4QnUdNbl4RL
	+6TY4yKsV/Or172rP2v53KEpaHiFmYxZTP4hp/r23HFMf0KKkwbDxvpJcbm7CoIKgJUSvgq0DaxPb
	vHi/4fYAGMSZLgkENzjOm/1nQ/Hrn5qNSXbCZHQ+uThnyDxDw2ChCEixtR+HnvtBfohJH3liLixrN
	OLqZ5bgPHhU7VFxDpTvCXZh7f6VfykK0T2earm8mtyJNXdese3UaowhQH/8JzbK9ndA0iB/wHT7sO
	kJ+BjdPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKMd-00000000fp6-2xCy;
	Thu, 17 Dec 2026 22:54:19 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKMU-00000000flm-3Ijx
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:54:13 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c567956a12fso240186566b.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:54:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548049; cv=none;
        d=google.com; s=arc-20260327;
        b=Izxml0ew+kQWISePP7mcywJVC7ERJjCBckOaenp8H0aS/gVnn9XgzJ7I8zAxUgfLJL
         ACibU+U5WnXIO4ZgrUyW6lRS0euxOuA5LfFWNMeCdMknfBXfh974u75CrBV4PsPAMu3X
         RevZR31NRFi9bwjYouMynKBRmmlfRePWMUUUfp7KSHjG89bumRpgTqvF1LhzjOIQzNSK
         5h5xVenBvG9F/kKQprDJ+H6HrqV77gRus/9bLSWCV2cyZ6sJWcxRk3ZKtQEsmAzpKDS4
         Wk5LRTc3utJlH60YhkE92LBi11dy2EzsqyjTYsbYgDWwxNdd0EVtYSSqNwhAuQhoMWqA
         R34g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
        fh=BsHe7bU/XTVwF5N8pxMQgzdCnAGGKvpB3r/QWWMugP0=;
        b=O3O8pFRwUjGm+j9rVid6ieN+h0h/ZUPqwhwd/dFBHLQa9ck9BiFI0ErPiLlgwyy2Hy
         HVqviHCQBqibP56IRt8doZ1aM0IbUs/DVghrC8WbjVc8fXjkXyiO05lJ5MMXQxOD+EVy
         oZ4RLl4JTYdRJ7Xf8oRtqWQulkuLqXoFZ5V8h/XU7eRXHGkzl+zx0qmD9oACA5qN1SAJ
         Hmi+KUa3LeUXFEJvVvFr6EQvehC9aEbeZ1CSxqaWjGW9bxWv57rCZjo1jENjoHblOS/V
         6CPUP51ABQ25SmqI9BxRll66PLxw57kgPjors0cQFYGiDLA5d7hJ+DjYZrYuOdBT5cmb
         e8Iw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797548049; x=1798152849; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
        b=B7WyW9+rVI6NEelseMO7jwsI+e/AOnWkQPcAjgqXrcpJulpxyQrHqPYl1Nji0HV/yY
         +uNeBypq+/yLJ45rnvcHR7C4VWaBEMx9Nz8kkWNZGDUtuTQNfAuwLgjwiZPFZkcvq9FH
         mULJRLEq6q7qgpvOTTkqutO7Nrz3+xitQTm24=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548049; x=1798152849;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
        b=z3Izq7MHDeVjets9S/KWf3kK6uiyy+72wFkFRbJ9MikMOmW87Kz69nTktzSGHx4sZR
         xoA0qv9awa2Ke+mE+BqpYkfw8eh6yTpFZqsie60gd8srKA5is7SaWx5AjVMcxuVUmtZq
         xQpEEV95HoHhfGgrP2dXVvze+cDV1OPWyX9L0knQ5A1LQ023pFsbLzg79EcvUdHga+ql
         8qoWR8IopiywN7nqCQaN0slqDrRWAWM6gfN36OQsrCWJmC73/ZtmaEJGaYmcW7CVK0yz
         H7CTPEJeboCRhUY3Invbvz97SRyzJqAyXQ18y1tPhlUqgLE86DHWzS2qTEFrnKTP/IQ5
         CCIA==
X-Forwarded-Encrypted: i=1; AL+hErHvcusRSNXqO1RIRjGuzVANA0q/JiadfAmfLgSPIYBeByRiO7dVPuPOjm5olatbdTJgkujnt/8UI/R1tXKHXaWe@lists.infradead.org
X-Gm-Message-State: AB4q+uEoGEqrrlKwUgyWXwjFpp0+Tas4YEZWQwcY6IDidEO5s7JsDZfP
	hUlXI+dIc9uiuXy39PGyAI+mtjUEHLXcGDspIvezu9iDeKQn5wwddb840aGlB4hQwXKmzkpRv7T
	HL7IZDBwZv1U7T4ME3hTXnYMOHS+jw/DXXdFLa8e+
X-Gm-Gg: AZFdTZdNcGZvNxXccjjFp3CoYeQ0TW4ZYGgzZC+A7ODQLcXHWd/mXERtlc/CpFAf3rD
	Wn3L4VbK+HytZQzv2Mqyvz31Zjg3MjOjvyye+6Xg/jIzroU7UIG85m0JR3D31VbX3SrTWQ3U1Q7
	TzbFCqC0ljc4nfuo+4twWc00Mz1572jlQN9Vu3Q99+eHwifaZ/e0Im3UAnPSYFf07F+zf/620Zj
	FLg1HRQbytxSKLREaL6vmsp7ZRGTKrXyy6x/GoLyMnpQ5tNAe/m4ktrh7dRmy2gxtrA/B5Ls83i
	9bMJzVx/ODks36DOo708c47jtUsifvVfJAnV9Jp+ZYRJh+xL/Dx7RbX0hBSImqkyNQR2T0XZFO6
	qKNCGegakz12sfUH6V+1BiIaLXry7AOQHJTBU3PIqbPIEqzSS6p9gOROi85+yvrh57scuOnTV8h
	IpUyPLXQWEtWw6UW2I
X-Received: by 2002:a05:6402:2115:b0:6ba:7bee:e0b0 with SMTP id
 4fb4d7f45d1cf-6cb340f682amr2141604a12.8.1797548048956; Thu, 17 Dec 2026
 14:54:08 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 17:54:07 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:27 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 17:54:07 -0500
X-Gm-Features: Aa3M54q4cYjPw8DIFRpDr4BrbB1-B4YIGRkMjWiN3CoEy_7cHDZQj_oNwlWqN1I
Message-ID: <CAFLszTgjKC1ef3Qbg5FRLgWHn78xe7+-7qg+boSgFo3_beoTZQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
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
	Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	cros-qcom-dts-watchers@chromium.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_145412_444524_9759AFE0 
X-CRM114-Status: UNSURE (   9.34  )
X-CRM114-Notice: Please train this message.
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,T_PDS_OTHER_BAD_TLD
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> arm64: dts: qcom: sc7180: Add sc7180-trogdor.fitconfig FIT config file
>
> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
> FIT image to be built with:
>
>   make \
>     FIT_CONFIG=qcom/sc7180-trogdor.fitconfig \
>     FIT_COMPRESSION=lz4 \
>     FIT_FACTOR_DTBS=1 \
>     image.fit
>
> Having an in-tree `.fitconfig` configuration file for Trogdor produces a
> FIT image matching what downstream ChromeOS build scripts
> programmatically generate, makes it easy to use `fdtfactor` on the
> Trogdor kernel image, serves as a template for future Chromebooks (which
> could encode board/SKU matching metadata in configuration match subnodes
> rather than combinatorial `compatible` strings), and helps community
> users building upstream kernels for `sc7180-trogdor` devices.
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  arch/arm64/boot/dts/qcom/sc7180-trogdor.fitconfig | 49 +++++++++++++++++++++++
>  1 file changed, 49 insertions(+)

Reviewed-by: Simon Glass <sjg@chromium.org>

