Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D0CD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 11:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f0ed2+9W;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PD+6agvU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0VKhXA/EsrUl5ntR67p56UjArLcHgAZTfec7vRNdLvw=; b=f0ed2+9WNjcxVB0aNGtfpclMVv
	o/Cr918JYOXW/NY6ZIbwTtZA6/6OtcY8SqfomSSIwzuUHWhBWIDk0Ua36Dcx3+rW41mVFjgPycrXn
	oNkQmcAyWoCoFr9okM5epLgp2EppByGpFdHi5DUpWQTJuZh0rEbna2Y35BUQAleYr3uZ4mP/QSmQp
	bW/dkKjb6hvhXxMXCpoPQ+4klhWXhAg4JIxJfKb/StkU8qKXQM8ywouRJZgt+nTFrBSJ38VrAxxfa
	PWxfuJhRfzTQ1S2WIupcCdkSVgFtgqMi/ppsrBIxtgTsK+L8w0BimQyDp2feqJQzORsmzY7cGBKQI
	P2imK5jQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxyt-0000000AUDy-0hp0;
	Tue, 22 Dec 2026 11:24:35 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxyq-0000000AUD8-3odT;
	Tue, 22 Dec 2026 11:24:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DEDCF61B7E;
	Tue, 22 Dec 2026 11:24:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD2E91F000D9;
	Tue, 22 Dec 2026 11:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938671;
	bh=0VKhXA/EsrUl5ntR67p56UjArLcHgAZTfec7vRNdLvw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PD+6agvUUUIRqVQzifT/VoiIMNzZmiuVUrVA7zmnIeEJA3KKIvyypTOsKJ5ft4Au8
	 Yl6OWjqNgtKoNTNDU7mzCT/Ye5OnFGsFLUSiFtm+si2uCXEhZairwAVNwm18+ur1YJ
	 X3u0GosrP9gOoqUOshwONPP5K+hJ1ikG/dhpVaNmNEK3+P1eO13b0iNupqMBwx++Mt
	 82lRFR6JYuKjlSUDRJp5AEJNp5a0rzVd9rnPBUckoxLCXlkWG63Vj7mmDj957SbhPP
	 r33MerRcZCAHF/w54/Db5gPM/FixYEAvSYBptc8UKmKVfll5pJ1eCopqdF6MRZJflZ
	 gzXQUx5OgCQlw==
Date: Tue, 22 Dec 2026 12:24:28 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jianxin Pan <jianxin.pan@amlogic.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: power: amlogic,meson-sec-pwrc: Add SC2
Message-ID: <20261222-tuscan-axolotl-of-radiance-acfdd6@quoll>
References: <20261219-sc2-pmdomain-v1-0-2f7aaddbde47@gmail.com>
 <20261219-sc2-pmdomain-v1-1-2f7aaddbde47@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261219-sc2-pmdomain-v1-1-2f7aaddbde47@gmail.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 11:05:34AM +0000, Mayank Raut wrote:
> Add the compatible and the power domain indices for the secure power
> controller of the Amlogic SC2 (S905X4) SoC. The indices are the domain
> numbers used by the SC2 firmware.
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
>  .../bindings/power/amlogic,meson-sec-pwrc.yaml      |  1 +
>  include/dt-bindings/power/amlogic,sc2-pwrc.h        | 21 +++++++++++++++++++++
>  2 files changed, 22 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
> index e608a0c75961..a289dbf68034 100644
> --- a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
> +++ b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
> @@ -20,6 +20,7 @@ properties:
>      enum:
>        - amlogic,meson-a1-pwrc
>        - amlogic,meson-s4-pwrc
> +      - amlogic,meson-sc2-pwrc
>        - amlogic,a4-pwrc
>        - amlogic,a5-pwrc
>        - amlogic,a9-pwrc
> diff --git a/include/dt-bindings/power/amlogic,sc2-pwrc.h b/include/dt-bindings/power/amlogic,sc2-pwrc.h
> new file mode 100644
> index 000000000000..b95e0b83f63c
> --- /dev/null
> +++ b/include/dt-bindings/power/amlogic,sc2-pwrc.h
> @@ -0,0 +1,21 @@
> +/* SPDX-License-Identifier: (GPL-2.0+ OR MIT) */

Odd license. This should be the same as in binding.


Best regards,
Krzysztof


