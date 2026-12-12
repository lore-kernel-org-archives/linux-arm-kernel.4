Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983B2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 23:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fzJTXlGf;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=KQEwxlxa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=; b=fzJTXlGfRF1o2B
	pobHktH0CvF8qpN1V8BpaiHO9CKUcW4UXKII+ughgAfh98tPDX8U97AUlMsD7NEv31Ge+4vyJiYBP
	79bt+d0sluKIS/Boe7SEA9YTxy5mVfmKIRlo9GoxJFLubtKrdWG3qtgvyB9cyUQDGVtOvuhRt8sKX
	FIX7JMxlJ2ngv3qLoo5CuPTMHtn+2w1+5+Av0MTpVpm7ZpMFylRhxm/HXIueslLgXjuoRJ2Jl5SRq
	wyhxAnTv0+TwWkjJGc/+KiqFBeld1/30C+4JNR9csuQAPurUHVLoVaAJyVskvesOuekXsE8+AWRs1
	gNNoJGWWdmm0wVkjhDUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWoB-00000003l2q-2BNW;
	Sat, 12 Dec 2026 23:47:19 +0000
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWo7-00000003l1U-3xrv
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 23:47:18 +0000
Received: by mail-yw1-x1131.google.com with SMTP id 00721157ae682-8b76a7ecf59so11116387b3.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 15:47:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797119234; cv=none;
        d=google.com; s=arc-20260327;
        b=qZZyDPAuLCRnPmCh0wSTMOBW9NtMMThGBBy46wKnDFFIwxvxtHCSF+jXPv5SQqbdCX
         AG8HxQVKMZcd6duADAjXvxYkwqqhTxjI5uc/dndhJVTc/KQIt3D9gsN611uHHQFYOGJK
         KmFR80AiNrxmX3GJPLaXAAl1qFv8eHksAFmb/ltQe2HJMObGI60gJlw9bNd779y3RlTC
         pe7GGcEDcVPNaNZJaXWz6dsgt7+Z2R6p+QfKk5R7DtLyKwEXzkQtIN97DXteHZ2TIVMk
         vtxLpE/SJHMPFMKceJ3hxAaatZ/6Lzi7xvl1I9QmXf81beygholPOKA7Plus49vF8zMC
         bvKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
        fh=t8fgXfejBgL2yK6jJgEKPsKFMddtd62OewYLXFu1qkY=;
        b=Iio3IpHXPg9VrBRVur6jrDOCXx99nM1szr1TSThgNRJO+AcTues0GBuQnY487+4sk7
         NzY8Gl8XMozC2BFDbUM8vUVOjcEuCqjIZk5rdKmXd6fG1okM4UdFUa7vA+tgf1WLgxI5
         W5q+BRK100Uplu09PUiBmJ4byY+RFvEqfPJGvlsgI2oguSlpKCPhdiXcndse7yZxoPDd
         l/5UhgebCJQtsctzH69s0sW4us45fmUU9nazWaqGBKqCtxeyLnJ3rN5jZ5vUygZTCeGa
         BJO4b6PYNNszSlKBkvOnjgcnrQoX4FILW8Lm7HFKASh9oviJD46y19mBc47JZ+wvC0Tm
         k2GA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797119234; x=1797724034; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
        b=KQEwxlxaINzCZgFdhtAe0Z+Nc/02xVhMSpioZuY91+PPFxYZOnBUedzloQHGWNRP2Y
         tKIOH7tY2T+mzWU+sVVWV3SZ2jsL2Xlr+E4lrHDY6hojns+lycMVWVbGFdtxSGI5gbu1
         D4uCh6e0fCLDimeDMBrzehe1jB+AabJ8njVdBvKgD4Mhq5kxzXINdaooCC1dNPtK4PMt
         1HsOOi59W7U2DyYB/JDWpc7XD5ltE6AdaI3YxfprBH5j6tnfJt8leMAN/w3ELLhQlZFf
         5FG81Bltx6ylZwc9Jzvlwg+OPjvkh5WWPoJhTMgBRBlhNfZW64QNM8LnENHjsp3UYasI
         SRUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797119234; x=1797724034;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
        b=y/PYfOv4TF3iX2HLaEn8x0Ms0j6q3CIBD2qmCGQqNQl143dI1tZyOkM1DwE5d3b2Je
         PY/RgFW2DKSyQegoG70teyu+V13lcTG4aIimiCNDqDBCcPMb/OTRqBPVi9qwfed+6c/C
         UlMP8lxIAym7k5L/EIbZy5Qvpja9aaL1sSaJWbjBADiS+p1VRbvxECsjjZ0gNcGvBV31
         BGTOlmTDv2RBsqtXa3VlBuVbQpPdsh7WJfc1heTb5bZf63iPbnSOWRtavhUyHSnuX0zE
         Q+elMVBsHckqKpXz/pakzB1dhxnv+V6vkOY955SkVfDPmCA+o7hBndodY6Q6pkPN3NS/
         X4Tg==
X-Forwarded-Encrypted: i=1; AL+hErHFlEPGpb+yVaJnMM+AIWgwTtVAip63/HP2mG7mdGkNBQLADrTCQZz6t3NP1+m4aWao4cbZ4p5K7FySi+WuBLWM@lists.infradead.org
X-Gm-Message-State: AB4q+uHWh+HYUmRGqiC4aeTdwY1or+CBDCmdu4X/qR893IBNpTYfSmAB
	Gktmh29VU4ye+XUwI2YGkX7+6+AzAkF9tfd/wEGaSu1paLufY4ZsHLearpg/lq2I5/BssFLm+X5
	iBt44A2Sj7PxNlqVqrEua+mIO9Fmy0dw=
X-Gm-Gg: AZFdTZc6iQoOujxAHpJlmSkqfgquayXrh9he0xwd0cveumNr1a9745hNYoceGxTjIJ8
	VLxwWpTQ6MOVfW7kt6KkqLp8ipwpi5Rr656a8XXcIQDP03CyslhAMrdHWmrVCSeAAZ2x3Bp4Lr3
	JJSmz0RuJA8AXnNLXC+Tf8VRkE1vnLZuH3iaFKUhe7An3je3aJXS3Od+2hMGDYC4Yh89BtK0Lut
	W+EMotzvYy5u7plKwxkywb9K4RBl5aw+eJ4xfK2DIsBhY4Ne2kuvdIag6mqI/zZ1CvM8XfX8zh+
	Nw0yfMNu+xQCg5nDP/6UdhLd8KinyA/ZJQhYoaSX7G0BBhjeddSISOkV38Duqtq7W9iT774MOWe
	R8DOinZS55HdpR6KRVXuo/xWwzwz+LRZ8VSjfvmzy4Hqi+8PPWJw3U5Hf7MnPwZNI7zc4Hw==
X-Received: by 2002:a05:690c:6893:b0:8b7:6073:2114 with SMTP id
 00721157ae682-8b7775757acmr6327797b3.28.1797119234508; Sat, 12 Dec 2026
 15:47:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr> <20261212-aml_pll_clock-v2-11-e23b60e8a3d8@aliel.fr>
In-Reply-To: <20261212-aml_pll_clock-v2-11-e23b60e8a3d8@aliel.fr>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 00:47:03 +0100
X-Gm-Features: Aa3M54r1LOfe753yBKdWQiUmQQdxNv9da-5e1E7E56udmu9KyNji_Usywq7hn-c
Message-ID: <CAFBinCCFR5PFMz2jGqFQ9y_Ca_i2twbDfHaq1sPbGyysPjQ8aw@mail.gmail.com>
Subject: Re: [PATCH RFC/RFT v2 11/18] dt-bindings: display: amlogic,meson-vpu:
 add clocks and clock-names
To: linux-kernel-dev@aliel.fr
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jerome Brunet <jbrunet@baylibre.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Kevin Hilman <khilman@baylibre.com>, Jian Hu <jian.hu@amlogic.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_154715_999866_FC6A522F 
X-CRM114-Status: GOOD (  18.04  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ronald,

I'm happy to see this!

On Sat, Dec 12, 2026 at 9:45=E2=80=AFPM Ronald Claveau via B4 Relay
<devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
>
> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>
> The VPU driver currently programs the video clock tree (HDMI PLL,
> vid_pll, VCLK/VCLK2 dividers, ENCI/ENCP/VDAC/HDMI-TX muxes and gates)
> through raw HHI register accesses. Converting it to the common clock
> framework requires the VPU node to reference the clocks it configures.
>
> Add the "clocks" and "clock-names" properties describing the 25 clocks
> the driver selects, reparents and gates depending on the output (CVBS
> or HDMI) and the video mode, and make them required since the hardware
> always has them.
>
> The driver keeps looking the clocks up directly in the clock controller
> node when the properties are absent, so older DTs keep working.
>
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>  .../bindings/display/amlogic,meson-vpu.yaml        | 49 ++++++++++++++++=
++++++
>  1 file changed, 49 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.=
yaml b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> index 3ae45db85ea7..98f955b2a9dc 100644
> --- a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> +++ b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> @@ -74,6 +74,37 @@ properties:
>        - const: vpu
>        - const: hhi
>
> +  clocks:
> +    maxItems: 25
> +
> +  clock-names:
> +    items:
> +      - const: vclk_sel
> +      - const: vclk_div
> +      - const: vclk_div1
> +      - const: vclk_div2
> +      - const: vclk_div4
> +      - const: vclk_div6
> +      - const: vclk_div12
> +      - const: vclk2_sel
> +      - const: vclk2_div
> +      - const: vclk2_div1
> +      - const: cts_enci_sel
> +      - const: cts_encp_sel
> +      - const: cts_vdac_sel
> +      - const: hdmi_tx_sel
> +      - const: cts_enci
> +      - const: cts_encp
> +      - const: cts_vdac
> +      - const: hdmi_tx
> +      - const: hdmi_pll_dco
> +      - const: hdmi_pll_od
> +      - const: hdmi_pll_od2
> +      - const: hdmi_pll
> +      - const: vid_pll
> +      - const: vid_pll_sel
> +      - const: vid_pll_div
Can you please include CLKID_VPU_INTR in the next revision?
This is HHI_GCLK_MPEG2 bit 25 which is still poked by
drivers/gpu/drm/meson/meson_venc.c
It seems to gate the vsync clock. IIRC with that clock disabled the
vsync IRQ never arrives.

