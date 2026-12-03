Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E369A606A337
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qYQ14bHy;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ASnqeIb7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1Kmvvf2QptJB06NTo5pXhpLcYYb3aKyYd/4EIoTHnJ4=; b=qYQ14bHyY51KyU
	INrC1NhlPix82uTtGy+4VjdueRjk4aFErQLGy46Ovk0MxXMy66QmN6M43xGfPbMPIB1Hw+LNSiaa/
	/z/bIWojSPdmzst3Qr5uTTEwJxn9tcMjswnoFF/DNwbL+Et39RVUFihvVldJxp78ZHr0J/5U4qEMO
	EnIuYmbiojxFoDKCdTQo+kM6A7xXySKbdN0LeIR7YkmBphGASnBerf2fGo2c3dJ3e3PYXNwBbbiaf
	obatxdXXQC7b8mR1ZVXtU/6x9aL9WemKeFNT6A9ARBbchaKP7FTesyX84c6+BBmmvhx7GwAxgl7JO
	IJ9oADF5CpgoGFkcf16Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8mH-0000000F8iK-2zh1;
	Thu, 03 Dec 2026 15:31:21 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8mB-0000000F8aE-3uKR
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:31:17 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so132783595e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 07:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311874; x=1796916674; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1Kmvvf2QptJB06NTo5pXhpLcYYb3aKyYd/4EIoTHnJ4=;
        b=ASnqeIb7WgE9390G2Vut8JG0JG0hy1rExRf2N8el6mjF88iU6gQgxkKpwNQnbVJ5vH
         ZAJHOjIktTIzLIrEL3283Y8Siexrdc8g8GcEotaIe3gwXgBmyuOlghfUVFqBtmUYcsyd
         q9u5FUdgBZ7KFQxSWeQRULoS3XbI+2N8W+AtT0QsINuOeCyT4vsubt0W1wGoEZRwf5IT
         UM2PpT+gx8x6GNTVYxv0BJDdJ4r4Q5a9u5Mo6uAXIoLAfhuA8mobKLzMgRzxtpSdI6qt
         V4+V6Mu7Orzqa/1ALKrvz4CdDSxcE1Oakg0pXJ9tU2/eROiJs/XhRAKXezrmL4Hu0U6O
         cQLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311874; x=1796916674;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Kmvvf2QptJB06NTo5pXhpLcYYb3aKyYd/4EIoTHnJ4=;
        b=gqQ1ClYM4B+vRVzcnKXMjCm+13COmWSNvp+RYLnLZ+J4m3XCPp8Ghana7PGBfb72lN
         jJdfCDMLNRIHtEtBTun2B+mZTWCpJ4UC36cEFoN+17qwNItlwhfCDEo3T5EMmdZf94IG
         dIpJeanNvdEjBG1/F5At/DlPweOJf9i6RJnIoyneFdNz6X7yG3G8NzZ4t3aVSsNgBmLX
         mF0hi7fLIGz9pF2nPLYxjAIoAezsKnlyHSnZJeAnf6ydeVSYIgWyTVhkw8TKhLXIPQS/
         m3cTZNODaFw/hQYWiVp7WHh6hizT8P67I8cZq1shSZj2AvUmui7Y9cHOfh9hZ/hDiS+K
         46sA==
X-Forwarded-Encrypted: i=1; AL+hErEETQ2RiCTGvtVsRVQoi6yW9XjWDEqv+hpWtJoKW6ExEYGJ/q/+xCqWjrM2VUGo+rEXiDjLuH3NsM0/jJ1sXIJY@lists.infradead.org
X-Gm-Message-State: APuU4Z8+9hih8xU0kb1VVfhOs8pGG5AYXWMvLw5IJN82/EZRWdemC6L+
	EqBJVvozXIsEGm6AJZ55Rfk3SgrMFaLWXrWUvjuV/04w6QctphPM+O0+SzyaTjJbd6k=
X-Gm-Gg: AZFdTZcT5WmFnUao2AnfqmAyfqzYX/BMO720rLFd7FpiXDIWdxP7SFaf1Qo3an5AdTr
	E9iCJd2vNQfT2lteiqSGXUbhYrIfy8FQJGtIw+wuKRMk55CShW+ZOuWmBsSJ8SSbKpQ9t7MpvvD
	kFWO7j0rtwBR62IfuOKq/0pbWjRKSublJoJlUKHhKdMGVD0DI56hSmNWe7d38obmjcDQiofk8tw
	8w1qtUnah3hJUfYTBLgr6xthTuY0V0jsemZkpb/zfxpIgd6vhv1HpLg1FZs36hu982XHPSJYzyj
	w5ovA8UMghbMd1qDXhqNF6ul+iExQxAiSMbYX32iQi/HK1oyRzb7BdpDkysZ+IF4MD59z6142Jp
	1MktwMRA47G2+Nh5e8EYtfY9PZ/xgvmINBuzzUf9+S1UYExsToEmyMG12gEPTDEz4qoOoQ7umWL
	Okr1aLeZQgvNu+dTxZB89s7iPP5DMe1ggqYmvNRirDFbjlKX/M87mN1dKrAlc1cf7WPsWRMGqeV
	u0dFv2SWr/Zr3nOr1HbUPVPNw+p5eYYt9sb7ME6nK34AsMGtTGM1Qiwavt5gW4yqlk4A+9A/8Na
	tzyHaW1kd4vLlLTZL+y4K4kvDgDcrvJEo4IUe/p0EDEwy74X
X-Received: by 2002:a05:600c:b85:b0:4a1:f720:74cd with SMTP id 5b1f17b1804b1-4bb8892ca5amr866236955e9.24.1796311874327;
        Thu, 03 Dec 2026 07:31:14 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00664e8sm81718435e9.12.2026.12.03.07.31.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFC RFT v3 07/13] clk: meson: gxbb: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-7-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-7-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186464.3767986.16469582315273042322.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1268; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=iJ3lBBGABd6jTFFiK4t+j78iQqBVJBVdvmrPlO7U0Rc=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3Vacd5UTVOpLbaomz0its5hc3D9VZJ1P53bXbUmt6
 btvrBHqKGVhEONikBVTZKnhrhZ/J6n1ZdZ0ndswc1iZQIYwcHEKwEQE+Bj+l3/UWHo948GPixPO
 bNfI3TDh1IurX65t2Sn2oLtba/nP09cZGY4meRp3uZtcuf69mVXJpnN9ylzhtoaZHfMsTOzUV6w
 RYQYA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_073115_992816_B16BA1C1 
X-CRM114-Status: GOOD (  17.35  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.
> 
> The GP0 PLL table lists contiguous multipliers, describe it with a
> pll_mult_range instead of a table.
> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/gxbb.c | 260 ++++++++++++++++++++++++++++-------------------
>  1 file changed, 158 insertions(+), 102 deletions(-)
>
> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index 2d5128c0bf9e..b7350788b73e 100644
> --- a/drivers/clk/meson/gxbb.c
> +++ b/drivers/clk/meson/gxbb.c
> @@ -115,6 +115,29 @@
>  #define HHI_BT656_CLK_CNTL		0x3d4
>  #define HHI_SAR_CLK_CNTL		0x3d8
>  
> +static struct clk_regmap gxbb_fixed_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_MPLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		/*
> +		 * CLK_DIVIDER_ONE_BASED: the register value is the divisor
> +		 * itself, so a value of 3 gives a divisor of 3.
> +		 * The hardware design sets the division factor of this prescaler
> +		 * to 3 to produce a 2G output.
> +		 */

Again paraphrasing doc.

-- 
Jerome


